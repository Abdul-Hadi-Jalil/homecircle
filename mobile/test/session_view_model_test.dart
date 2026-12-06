import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:homecircle/core/network/warm_up.dart';
import 'package:homecircle/features/auth/models/auth_identity.dart';
import 'package:homecircle/features/auth/viewmodels/auth_view_model.dart';

import 'support/fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const identity = AuthIdentity(id: 'user-a');

  test(
    'logout clears identity even when device revocation throws immediately',
    () async {
      final fixture = await createTestRuntime(identity: identity);
      final session = fixture.runtime.session;
      await session.start();
      session.beforeLogout = () =>
          throw StateError('Device service unavailable');
      await session.logout();
      expect(session.user, null);
      expect(session.activeHousehold, null);
      expect(fixture.auth.identity, null);
      await fixture.dispose();
    },
  );

  test('starting a session twice restores identity once', () async {
    var requests = 0;
    final fixture = await createTestRuntime(
      identity: identity,
      respond: (request) async {
        requests++;
        return householdResponse(request, [membership('a')]);
      },
    );
    await fixture.runtime.session.start();
    final initial = requests;
    await fixture.runtime.session.start();
    expect(requests, initial);
    await fixture.dispose();
  });

  test(
    'restores validated household preference among multiple memberships',
    () async {
      final fixture = await createTestRuntime(
        identity: identity,
        memberships: [membership('a'), membership('b')],
        preferences: {'homecircle.user.user-a.active': 'b'},
      );
      await fixture.runtime.session.start();
      expect(fixture.runtime.session.restoring, false);
      expect(fixture.runtime.session.activeHousehold?.id, 'b');
      expect(fixture.runtime.session.realtime.householdId, 'b');
      await fixture.dispose();
    },
  );

  test('untrusted local household IDs never establish membership', () async {
    final fixture = await createTestRuntime(
      identity: identity,
      preferences: {'homecircle.user.user-a.active': 'unauthorized'},
    );
    await fixture.runtime.session.start();
    expect(fixture.runtime.session.activeHousehold, null);
    expect(fixture.runtime.store.activeHousehold('user-a'), null);
    await fixture.dispose();
  });

  test(
    'switching clears old state immediately and validates membership again',
    () async {
      final pending = Completer<http.Response>();
      var calls = 0;
      final fixture = await createTestRuntime(
        identity: identity,
        preferences: {'homecircle.user.user-a.active': 'a'},
        respond: (request) async {
          if (request.url.path == '/api/v1/households') {
            calls++;
            if (calls > 1) return pending.future;
          }
          return householdResponse(request, [membership('a'), membership('b')]);
        },
      );
      final vm = fixture.runtime.session;
      await vm.start();
      final previousRevision = vm.scopeRevision;
      final switching = vm.selectHousehold('b');
      expect(vm.activeHousehold, null);
      expect(vm.switching, true);
      await Future<void>.delayed(Duration.zero);
      expect(vm.realtime.householdId, null);
      pending.complete(
        http.Response(
          jsonEncode([membership('a'), membership('b')]),
          200,
          headers: {'content-type': 'application/json'},
        ),
      );
      await switching;
      expect(vm.activeHousehold?.id, 'b');
      expect(vm.scopeRevision, greaterThan(previousRevision));
      expect(
        fixture.runtime.store.readCache('user-a', 'a', 'household')?['id'],
        'a',
      );
      expect(
        fixture.runtime.store.readCache('user-a', 'b', 'household')?['id'],
        'b',
      );
      await fixture.dispose();
    },
  );

  test('revocation removes active selection, cache and drafts', () async {
    var memberships = [membership('a')];
    final fixture = await createTestRuntime(
      identity: identity,
      respond: (request) async => householdResponse(request, memberships),
    );
    final vm = fixture.runtime.session;
    await vm.start();
    await fixture.runtime.store.saveDraft('user-a', 'a', 'task', {
      'title': 'Private',
    });
    memberships = [];
    await vm.refresh();
    expect(vm.activeHousehold, null);
    expect(fixture.runtime.store.readCache('user-a', 'a', 'household'), null);
    expect(fixture.runtime.store.readDraft('user-a', 'a', 'task'), null);
    await fixture.dispose();
  });

  test('late membership responses cannot restore state after logout', () async {
    final pending = Completer<http.Response>();
    final fixture = await createTestRuntime(
      identity: identity,
      respond: (request) => pending.future,
    );
    final restoring = fixture.runtime.session.start();
    await Future<void>.delayed(Duration.zero);
    await fixture.runtime.store.saveDraft('user-a', 'a', 'task', {
      'title': 'Private',
    });
    await fixture.runtime.session.logout();
    pending.complete(
      http.Response(
        jsonEncode([membership('a')]),
        200,
        headers: {'content-type': 'application/json'},
      ),
    );
    await restoring;
    expect(fixture.runtime.session.user, null);
    expect(fixture.runtime.session.activeHousehold, null);
    expect(fixture.runtime.store.readDraft('user-a', 'a', 'task'), null);
    await fixture.dispose();
  });

  test('auth ViewModel notifies loading, success and error states', () async {
    final fixture = await createTestRuntime();
    final vm = AuthViewModel(fixture.runtime.auth);
    var notifications = 0;
    vm.addListener(() => notifications++);
    await vm.submit('login', 'person@example.test', 'password', '');
    expect(vm.succeeded, true);
    expect(vm.busy, false);
    expect(notifications, 2);
    fixture.auth.fail = true;
    await vm.submit('login', 'person@example.test', 'wrong', '');
    expect(vm.failed, true);
    expect(vm.succeeded, false);
    vm.dispose();
    await fixture.dispose();
  });

  group('sign-in recovery while the server wakes up', () {
    Future<TestRuntime> runtimeFailing(
      int failures, {
      int status = 0,
      List<Duration>? delays,
      required List<int> calls,
    }) => createTestRuntime(
      identity: identity,
      retryDelays: delays ?? const [Duration.zero, Duration.zero],
      respond: (request) async {
        if (request.url.path == '/api/v1/households') {
          calls.add(1);
          if (calls.length <= failures) {
            if (status == 0) throw http.ClientException('server asleep');
            return http.Response('{}', status);
          }
        }
        return householdResponse(request, [membership('a')]);
      },
    );

    test('a transient failure is retried and lands on the household', () async {
      final calls = <int>[];
      final fixture = await runtimeFailing(2, calls: calls);
      final session = fixture.runtime.session;
      await session.start();
      expect(calls.length, 3);
      expect(session.errorCode, null);
      expect(session.activeHousehold?.id, 'a');
      expect(session.waking, false);
      await fixture.dispose();
    });

    test('server errors (502/503) are retried too', () async {
      final calls = <int>[];
      final fixture = await runtimeFailing(1, status: 503, calls: calls);
      final session = fixture.runtime.session;
      await session.start();
      expect(calls.length, 2);
      expect(session.activeHousehold?.id, 'a');
      await fixture.dispose();
    });

    test('gives up after the last retry and reports the error', () async {
      final calls = <int>[];
      final fixture = await runtimeFailing(99, calls: calls);
      final session = fixture.runtime.session;
      await session.start();
      expect(calls.length, 3);
      expect(session.errorCode, 'network');
      expect(session.activeHousehold, null);
      expect(session.waking, false);
      await fixture.dispose();
    });

    test('authorization errors are never retried', () async {
      final calls = <int>[];
      final fixture = await runtimeFailing(99, status: 401, calls: calls);
      final session = fixture.runtime.session;
      await session.start();
      expect(calls.length, 1);
      expect(session.errorCode, 'unauthorized');
      await fixture.dispose();
    });

    test('retrying is disabled when no delays are configured', () async {
      final calls = <int>[];
      final fixture = await runtimeFailing(1, delays: const [], calls: calls);
      await fixture.runtime.session.start();
      expect(calls.length, 1);
      expect(fixture.runtime.session.errorCode, 'network');
      await fixture.dispose();
    });
  });

  group('server warm-up', () {
    test('pings /ready without credentials', () async {
      http.Request? seen;
      final client = MockClient((request) async {
        seen = request;
        return http.Response('{}', 200);
      });
      await warmUpServer('https://api.example.test/', client: client);
      expect(seen?.url.toString(), 'https://api.example.test/ready');
      expect(seen?.headers.containsKey('Authorization'), false);
    });

    test('never throws when the server is unreachable', () async {
      final client = MockClient((request) async {
        throw http.ClientException('down');
      });
      await warmUpServer('https://api.example.test', client: client);
    });
  });

}
