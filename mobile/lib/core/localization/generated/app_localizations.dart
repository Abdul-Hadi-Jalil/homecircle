import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @taskAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get taskAny;

  /// No description provided for @taskActivityCreated.
  ///
  /// In en, this message translates to:
  /// **'Request created'**
  String get taskActivityCreated;

  /// No description provided for @taskActivityUpdated.
  ///
  /// In en, this message translates to:
  /// **'Request updated'**
  String get taskActivityUpdated;

  /// No description provided for @taskActivityAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assignment changed'**
  String get taskActivityAssigned;

  /// No description provided for @taskActivityClaimed.
  ///
  /// In en, this message translates to:
  /// **'Ownership taken'**
  String get taskActivityClaimed;

  /// No description provided for @taskActivityUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Task unassigned'**
  String get taskActivityUnassigned;

  /// No description provided for @taskActivityPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority changed'**
  String get taskActivityPriority;

  /// No description provided for @taskActivityStatus.
  ///
  /// In en, this message translates to:
  /// **'Status changed'**
  String get taskActivityStatus;

  /// No description provided for @taskActivityCompleted.
  ///
  /// In en, this message translates to:
  /// **'Request completed'**
  String get taskActivityCompleted;

  /// No description provided for @taskActivityCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get taskActivityCancelled;

  /// No description provided for @taskActivityReopened.
  ///
  /// In en, this message translates to:
  /// **'Request reopened'**
  String get taskActivityReopened;

  /// No description provided for @taskActivityArchived.
  ///
  /// In en, this message translates to:
  /// **'Request archived'**
  String get taskActivityArchived;

  /// No description provided for @taskActivityRestored.
  ///
  /// In en, this message translates to:
  /// **'Request restored'**
  String get taskActivityRestored;

  /// No description provided for @taskActivityCommentAdded.
  ///
  /// In en, this message translates to:
  /// **'Comment added'**
  String get taskActivityCommentAdded;

  /// No description provided for @taskActivityCommentEdited.
  ///
  /// In en, this message translates to:
  /// **'Comment edited'**
  String get taskActivityCommentEdited;

  /// No description provided for @taskActivityCommentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Comment deleted'**
  String get taskActivityCommentDeleted;

  /// No description provided for @taskActivityPhotoAdded.
  ///
  /// In en, this message translates to:
  /// **'Photo added'**
  String get taskActivityPhotoAdded;

  /// No description provided for @taskActivityPhotoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Photo removed'**
  String get taskActivityPhotoRemoved;

  /// No description provided for @taskCommentPhotoPartial.
  ///
  /// In en, this message translates to:
  /// **'Your comment was posted, but its photo could not be uploaded. Add it to the comment from the discussion.'**
  String get taskCommentPhotoPartial;

  /// No description provided for @taskNoSavedView.
  ///
  /// In en, this message translates to:
  /// **'This view has not been saved on this device. Reconnect to load it.'**
  String get taskNoSavedView;

  /// No description provided for @taskScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Tasks & Requests'**
  String get taskScreenTitle;

  /// No description provided for @taskScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your family on track.'**
  String get taskScreenSubtitle;

  /// No description provided for @taskCreateRequest.
  ///
  /// In en, this message translates to:
  /// **'Create Request'**
  String get taskCreateRequest;

  /// No description provided for @taskEditRequest.
  ///
  /// In en, this message translates to:
  /// **'Edit Request'**
  String get taskEditRequest;

  /// No description provided for @taskDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Task details'**
  String get taskDetailsTitle;

  /// No description provided for @taskRepair.
  ///
  /// In en, this message translates to:
  /// **'Repair'**
  String get taskRepair;

  /// No description provided for @taskChore.
  ///
  /// In en, this message translates to:
  /// **'Chore'**
  String get taskChore;

  /// No description provided for @taskGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get taskGeneral;

  /// No description provided for @taskShoppingSoon.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get taskShoppingSoon;

  /// No description provided for @taskAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get taskAllTypes;

  /// No description provided for @taskLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get taskLow;

  /// No description provided for @taskNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get taskNormal;

  /// No description provided for @taskHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get taskHigh;

  /// No description provided for @taskUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get taskUrgent;

  /// No description provided for @taskOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get taskOpen;

  /// No description provided for @taskInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get taskInProgress;

  /// No description provided for @taskBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get taskBlocked;

  /// No description provided for @taskCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get taskCompleted;

  /// No description provided for @taskCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get taskCancelled;

  /// No description provided for @taskSearch.
  ///
  /// In en, this message translates to:
  /// **'Search tasks'**
  String get taskSearch;

  /// No description provided for @taskFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get taskFilters;

  /// No description provided for @taskAllTasks.
  ///
  /// In en, this message translates to:
  /// **'All Tasks'**
  String get taskAllTasks;

  /// No description provided for @taskAssignedToMe.
  ///
  /// In en, this message translates to:
  /// **'Assigned to Me'**
  String get taskAssignedToMe;

  /// No description provided for @taskUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get taskUnassigned;

  /// No description provided for @taskPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get taskPriority;

  /// No description provided for @taskStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get taskStatus;

  /// No description provided for @taskDueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get taskDueDate;

  /// No description provided for @taskOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get taskOverdue;

  /// No description provided for @taskDueBefore.
  ///
  /// In en, this message translates to:
  /// **'Due on or before'**
  String get taskDueBefore;

  /// No description provided for @taskDueAfter.
  ///
  /// In en, this message translates to:
  /// **'Due on or after'**
  String get taskDueAfter;

  /// No description provided for @taskSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get taskSort;

  /// No description provided for @taskSortPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority first'**
  String get taskSortPriority;

  /// No description provided for @taskSortUpdated.
  ///
  /// In en, this message translates to:
  /// **'Recently updated'**
  String get taskSortUpdated;

  /// No description provided for @taskSortDue.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get taskSortDue;

  /// No description provided for @taskArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get taskArchived;

  /// No description provided for @taskApplyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get taskApplyFilters;

  /// No description provided for @taskClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get taskClearFilters;

  /// No description provided for @taskTitleField.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get taskTitleField;

  /// No description provided for @taskDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get taskDescription;

  /// No description provided for @taskLocation.
  ///
  /// In en, this message translates to:
  /// **'Room / location'**
  String get taskLocation;

  /// No description provided for @taskType.
  ///
  /// In en, this message translates to:
  /// **'Request type'**
  String get taskType;

  /// No description provided for @taskAssignee.
  ///
  /// In en, this message translates to:
  /// **'Assign to'**
  String get taskAssignee;

  /// No description provided for @taskLinkedItem.
  ///
  /// In en, this message translates to:
  /// **'Linked inventory item'**
  String get taskLinkedItem;

  /// No description provided for @taskChooseItem.
  ///
  /// In en, this message translates to:
  /// **'Choose inventory item'**
  String get taskChooseItem;

  /// No description provided for @taskSearchItems.
  ///
  /// In en, this message translates to:
  /// **'Search inventory'**
  String get taskSearchItems;

  /// No description provided for @taskClearLink.
  ///
  /// In en, this message translates to:
  /// **'Remove link'**
  String get taskClearLink;

  /// No description provided for @taskNoItems.
  ///
  /// In en, this message translates to:
  /// **'No matching inventory items.'**
  String get taskNoItems;

  /// No description provided for @taskNoDueDate.
  ///
  /// In en, this message translates to:
  /// **'No due date'**
  String get taskNoDueDate;

  /// No description provided for @taskClearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get taskClearDate;

  /// No description provided for @taskSave.
  ///
  /// In en, this message translates to:
  /// **'Save request'**
  String get taskSave;

  /// No description provided for @taskSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get taskSaving;

  /// No description provided for @taskDiscardDraft.
  ///
  /// In en, this message translates to:
  /// **'Discard draft'**
  String get taskDiscardDraft;

  /// No description provided for @taskDraftNote.
  ///
  /// In en, this message translates to:
  /// **'Changes are saved as a draft on this device. They are sent only when you save. Photos are not saved in drafts.'**
  String get taskDraftNote;

  /// No description provided for @taskDraftRestored.
  ///
  /// In en, this message translates to:
  /// **'Your saved draft has been restored.'**
  String get taskDraftRestored;

  /// No description provided for @taskAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Attach photo'**
  String get taskAddPhoto;

  /// No description provided for @taskRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get taskRemovePhoto;

  /// No description provided for @taskPhotoSelected.
  ///
  /// In en, this message translates to:
  /// **'Photo selected'**
  String get taskPhotoSelected;

  /// No description provided for @taskUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading photo…'**
  String get taskUploading;

  /// No description provided for @taskPhotoLimit.
  ///
  /// In en, this message translates to:
  /// **'Choose a JPEG, PNG or WebP up to 5 MiB and 16 MP.'**
  String get taskPhotoLimit;

  /// No description provided for @taskPhotoPartial.
  ///
  /// In en, this message translates to:
  /// **'The request was saved, but its photo could not be uploaded. Add the photo from task details.'**
  String get taskPhotoPartial;

  /// No description provided for @taskTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title.'**
  String get taskTitleRequired;

  /// No description provided for @taskCommentRequired.
  ///
  /// In en, this message translates to:
  /// **'Write a comment.'**
  String get taskCommentRequired;

  /// No description provided for @taskInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid date.'**
  String get taskInvalidDate;

  /// No description provided for @taskCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Task'**
  String get taskCreate;

  /// No description provided for @taskEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get taskEdit;

  /// No description provided for @taskRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get taskRefresh;

  /// No description provided for @taskLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get taskLoadMore;

  /// No description provided for @taskEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet. Create a request to get started.'**
  String get taskEmpty;

  /// No description provided for @taskNoResults.
  ///
  /// In en, this message translates to:
  /// **'No tasks match these filters.'**
  String get taskNoResults;

  /// No description provided for @taskCached.
  ///
  /// In en, this message translates to:
  /// **'Showing saved tasks. Reconnect and refresh before making changes.'**
  String get taskCached;

  /// No description provided for @taskError.
  ///
  /// In en, this message translates to:
  /// **'Could not load or save the request. Check your connection and try again.'**
  String get taskError;

  /// No description provided for @taskNetworkError.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Saved requests and local drafts remain available.'**
  String get taskNetworkError;

  /// No description provided for @taskConflict.
  ///
  /// In en, this message translates to:
  /// **'This request changed. Refresh to review the latest version before saving again.'**
  String get taskConflict;

  /// No description provided for @taskForbidden.
  ///
  /// In en, this message translates to:
  /// **'You no longer have access, or this action is restricted to its author or an administrator.'**
  String get taskForbidden;

  /// No description provided for @taskInvalidReference.
  ///
  /// In en, this message translates to:
  /// **'Choose a current household member and an inventory item from this household.'**
  String get taskInvalidReference;

  /// No description provided for @taskAlreadyClaimed.
  ///
  /// In en, this message translates to:
  /// **'Someone has already taken ownership. Refresh to see the assignee.'**
  String get taskAlreadyClaimed;

  /// No description provided for @taskReopenRequired.
  ///
  /// In en, this message translates to:
  /// **'Reopen this request explicitly before changing its status.'**
  String get taskReopenRequired;

  /// No description provided for @taskNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer available.'**
  String get taskNotAvailable;

  /// No description provided for @taskTakeOwnership.
  ///
  /// In en, this message translates to:
  /// **'Take Ownership'**
  String get taskTakeOwnership;

  /// No description provided for @taskChangePriority.
  ///
  /// In en, this message translates to:
  /// **'Change Priority'**
  String get taskChangePriority;

  /// No description provided for @taskChangeStatus.
  ///
  /// In en, this message translates to:
  /// **'Change Status'**
  String get taskChangeStatus;

  /// No description provided for @taskComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark Completed'**
  String get taskComplete;

  /// No description provided for @taskReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get taskReopen;

  /// No description provided for @taskCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel Request'**
  String get taskCancel;

  /// No description provided for @taskArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get taskArchive;

  /// No description provided for @taskRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get taskRestore;

  /// No description provided for @taskArchiveQuestion.
  ///
  /// In en, this message translates to:
  /// **'Archive this request?'**
  String get taskArchiveQuestion;

  /// No description provided for @taskArchiveHelp.
  ///
  /// In en, this message translates to:
  /// **'It will remain available under the Archived filter.'**
  String get taskArchiveHelp;

  /// No description provided for @taskRestoreQuestion.
  ///
  /// In en, this message translates to:
  /// **'Restore this request?'**
  String get taskRestoreQuestion;

  /// No description provided for @taskConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get taskConfirm;

  /// No description provided for @taskDismiss.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get taskDismiss;

  /// No description provided for @taskKeepCondition.
  ///
  /// In en, this message translates to:
  /// **'Keep Current Condition'**
  String get taskKeepCondition;

  /// No description provided for @taskMarkWorking.
  ///
  /// In en, this message translates to:
  /// **'Mark as Working'**
  String get taskMarkWorking;

  /// No description provided for @taskConditionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Would you also like to update this item\'s condition?'**
  String get taskConditionQuestion;

  /// No description provided for @taskConditionHelp.
  ///
  /// In en, this message translates to:
  /// **'The repair is completed. Updating the linked inventory item is a separate action.'**
  String get taskConditionHelp;

  /// No description provided for @taskConditionFailed.
  ///
  /// In en, this message translates to:
  /// **'The repair remains completed. The inventory condition update failed; refresh the item and try again from inventory.'**
  String get taskConditionFailed;

  /// No description provided for @taskCompletionNote.
  ///
  /// In en, this message translates to:
  /// **'Completion note (optional)'**
  String get taskCompletionNote;

  /// No description provided for @taskCompletionHistory.
  ///
  /// In en, this message translates to:
  /// **'Completion note'**
  String get taskCompletionHistory;

  /// No description provided for @taskComments.
  ///
  /// In en, this message translates to:
  /// **'Discussion'**
  String get taskComments;

  /// No description provided for @taskAddComment.
  ///
  /// In en, this message translates to:
  /// **'Write a comment…'**
  String get taskAddComment;

  /// No description provided for @taskSendComment.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get taskSendComment;

  /// No description provided for @taskEditComment.
  ///
  /// In en, this message translates to:
  /// **'Edit comment'**
  String get taskEditComment;

  /// No description provided for @taskDeleteComment.
  ///
  /// In en, this message translates to:
  /// **'Delete comment'**
  String get taskDeleteComment;

  /// No description provided for @taskDeleteCommentQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this comment?'**
  String get taskDeleteCommentQuestion;

  /// No description provided for @taskNoComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet.'**
  String get taskNoComments;

  /// No description provided for @taskActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get taskActivity;

  /// No description provided for @taskNoActivity.
  ///
  /// In en, this message translates to:
  /// **'No activity available.'**
  String get taskNoActivity;

  /// No description provided for @taskAttachments.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get taskAttachments;

  /// No description provided for @taskNoAttachments.
  ///
  /// In en, this message translates to:
  /// **'No photos attached.'**
  String get taskNoAttachments;

  /// No description provided for @taskViewPhoto.
  ///
  /// In en, this message translates to:
  /// **'View photo'**
  String get taskViewPhoto;

  /// No description provided for @taskRefreshPhoto.
  ///
  /// In en, this message translates to:
  /// **'Refresh photo'**
  String get taskRefreshPhoto;

  /// No description provided for @taskPhotoError.
  ///
  /// In en, this message translates to:
  /// **'Photo unavailable. Refresh for a new authorized link.'**
  String get taskPhotoError;

  /// No description provided for @taskRemovePhotoQuestion.
  ///
  /// In en, this message translates to:
  /// **'Remove this photo?'**
  String get taskRemovePhotoQuestion;

  /// No description provided for @taskFormerMember.
  ///
  /// In en, this message translates to:
  /// **'Former household member'**
  String get taskFormerMember;

  /// No description provided for @taskSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get taskSystem;

  /// No description provided for @taskCreatedBy.
  ///
  /// In en, this message translates to:
  /// **'Created by'**
  String get taskCreatedBy;

  /// No description provided for @taskAssignedTo.
  ///
  /// In en, this message translates to:
  /// **'Assigned to'**
  String get taskAssignedTo;

  /// No description provided for @taskUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get taskUpdated;

  /// No description provided for @taskRelatedRepairs.
  ///
  /// In en, this message translates to:
  /// **'Related repair requests'**
  String get taskRelatedRepairs;

  /// No description provided for @taskReportRepair.
  ///
  /// In en, this message translates to:
  /// **'Report a repair'**
  String get taskReportRepair;

  /// No description provided for @taskAllRelated.
  ///
  /// In en, this message translates to:
  /// **'View all related repairs'**
  String get taskAllRelated;

  /// No description provided for @taskNoRelated.
  ///
  /// In en, this message translates to:
  /// **'No related repairs.'**
  String get taskNoRelated;

  /// No description provided for @taskReassign.
  ///
  /// In en, this message translates to:
  /// **'Assign / Reassign'**
  String get taskReassign;

  /// No description provided for @taskUnassign.
  ///
  /// In en, this message translates to:
  /// **'Unassign'**
  String get taskUnassign;

  /// No description provided for @taskReopenedHelp.
  ///
  /// In en, this message translates to:
  /// **'Reopening keeps previous completion events in Activity.'**
  String get taskReopenedHelp;

  /// No description provided for @taskCommentPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo to comment'**
  String get taskCommentPhoto;

  /// No description provided for @taskSaved.
  ///
  /// In en, this message translates to:
  /// **'Request saved.'**
  String get taskSaved;

  /// No description provided for @taskDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get taskDone;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'HomeCircle'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Everything your home needs, in one place.'**
  String get tagline;

  /// No description provided for @configurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Development configuration'**
  String get configurationTitle;

  /// No description provided for @configurationMessage.
  ///
  /// In en, this message translates to:
  /// **'Set API_BASE_URL, SUPABASE_URL and a public SUPABASE_PUBLISHABLE_KEY using --dart-define-from-file. See docs/setup.md. If values are set, check your connection and device secure storage, then restart.'**
  String get configurationMessage;

  /// No description provided for @bootstrap.
  ///
  /// In en, this message translates to:
  /// **'Getting your home ready…'**
  String get bootstrap;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get register;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get resetPassword;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get requiredField;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @shortPassword.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get shortPassword;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication could not be completed. Check your details and connection.'**
  String get authFailed;

  /// No description provided for @authSuccess.
  ///
  /// In en, this message translates to:
  /// **'Request completed. Check your email if confirmation is required.'**
  String get authSuccess;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Your password has been updated.'**
  String get passwordUpdated;

  /// No description provided for @selectHousehold.
  ///
  /// In en, this message translates to:
  /// **'Select household'**
  String get selectHousehold;

  /// No description provided for @createHousehold.
  ///
  /// In en, this message translates to:
  /// **'Create Household'**
  String get createHousehold;

  /// No description provided for @joinHousehold.
  ///
  /// In en, this message translates to:
  /// **'Join Household'**
  String get joinHousehold;

  /// No description provided for @inviteFamily.
  ///
  /// In en, this message translates to:
  /// **'Invite Family Members'**
  String get inviteFamily;

  /// No description provided for @householdName.
  ///
  /// In en, this message translates to:
  /// **'Household name'**
  String get householdName;

  /// No description provided for @noHouseholds.
  ///
  /// In en, this message translates to:
  /// **'Create a household or join your family using an invitation code.'**
  String get noHouseholds;

  /// No description provided for @householdError.
  ///
  /// In en, this message translates to:
  /// **'Household access could not be verified. Reconnect and try again.'**
  String get householdError;

  /// No description provided for @connectionProblemTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach HomeCircle'**
  String get connectionProblemTitle;

  /// No description provided for @connectionProblemBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your households. Check your connection and try again. The server can take a minute to wake up.'**
  String get connectionProblemBody;

  /// No description provided for @wakingUp.
  ///
  /// In en, this message translates to:
  /// **'Waking up your household...'**
  String get wakingUp;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @inventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventory;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @shopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get shopping;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @inventoryDetails.
  ///
  /// In en, this message translates to:
  /// **'Inventory details'**
  String get inventoryDetails;

  /// No description provided for @addInventory.
  ///
  /// In en, this message translates to:
  /// **'Add inventory item'**
  String get addInventory;

  /// No description provided for @createTask.
  ///
  /// In en, this message translates to:
  /// **'Create task'**
  String get createTask;

  /// No description provided for @taskDetails.
  ///
  /// In en, this message translates to:
  /// **'Task details'**
  String get taskDetails;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @householdSettings.
  ///
  /// In en, this message translates to:
  /// **'Household settings'**
  String get householdSettings;

  /// No description provided for @familyActivity.
  ///
  /// In en, this message translates to:
  /// **'Family Activity'**
  String get familyActivity;

  /// No description provided for @placeholder.
  ///
  /// In en, this message translates to:
  /// **'This screen is ready for a future milestone.'**
  String get placeholder;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline · cached information may be out of date. Writes are not queued.'**
  String get offline;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @switchHousehold.
  ///
  /// In en, this message translates to:
  /// **'Switch household'**
  String get switchHousehold;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @checkApi.
  ///
  /// In en, this message translates to:
  /// **'Check API connection'**
  String get checkApi;

  /// No description provided for @apiConnected.
  ///
  /// In en, this message translates to:
  /// **'API is available.'**
  String get apiConnected;

  /// No description provided for @apiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'API is unavailable. Check your connection and configuration.'**
  String get apiUnavailable;

  /// No description provided for @checkProfile.
  ///
  /// In en, this message translates to:
  /// **'Check authenticated profile'**
  String get checkProfile;

  /// No description provided for @profileConnected.
  ///
  /// In en, this message translates to:
  /// **'Your authenticated API profile is available.'**
  String get profileConnected;

  /// No description provided for @onboardTeamTitle.
  ///
  /// In en, this message translates to:
  /// **'Share responsibilities without the friction.'**
  String get onboardTeamTitle;

  /// No description provided for @onboardSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Your whole household, effortlessly in sync.'**
  String get onboardSyncTitle;

  /// No description provided for @onboardItems.
  ///
  /// In en, this message translates to:
  /// **'Keep track of household items, supplies, and everything your family needs before you run out.'**
  String get onboardItems;

  /// No description provided for @onboardTeam.
  ///
  /// In en, this message translates to:
  /// **'A little teamwork makes home easier. Create tasks, report issues, and keep everyone informed.'**
  String get onboardTeam;

  /// No description provided for @onboardSync.
  ///
  /// In en, this message translates to:
  /// **'Share messages, collaborate on shopping lists in real-time, and celebrate getting things done together.'**
  String get onboardSync;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get welcomeBack;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your family home.'**
  String get signInSubtitle;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Make room for your family.'**
  String get createAccountTitle;

  /// No description provided for @accountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your home works better together.'**
  String get accountSubtitle;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords must match.'**
  String get passwordMismatch;

  /// No description provided for @checkEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get checkEmail;

  /// No description provided for @verificationMessage.
  ///
  /// In en, this message translates to:
  /// **'We sent you a verification link to finish creating your account.'**
  String get verificationMessage;

  /// No description provided for @resendVerification.
  ///
  /// In en, this message translates to:
  /// **'Resend verification email'**
  String get resendVerification;

  /// No description provided for @resendWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait 60 seconds before requesting another email.'**
  String get resendWait;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign In'**
  String get backToLogin;

  /// No description provided for @neutralReset.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for that email, a password reset link is on its way.'**
  String get neutralReset;

  /// No description provided for @authLinkError.
  ///
  /// In en, this message translates to:
  /// **'This verification or recovery link is invalid or has expired. Request a new link and try again.'**
  String get authLinkError;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Check your email and password, and confirm your email before signing in.'**
  String get invalidCredentials;

  /// No description provided for @authRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment and try again.'**
  String get authRateLimit;

  /// No description provided for @weakPassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a stronger password that meets the project’s requirements.'**
  String get weakPassword;

  /// No description provided for @householdConnection.
  ///
  /// In en, this message translates to:
  /// **'Household Connection'**
  String get householdConnection;

  /// No description provided for @householdConnectionDescription.
  ///
  /// In en, this message translates to:
  /// **'New to HomeCircle? Creating an account connects you to your family household in the next step with an invite code.'**
  String get householdConnectionDescription;

  /// No description provided for @prepareHome.
  ///
  /// In en, this message translates to:
  /// **'Let’s set up your home'**
  String get prepareHome;

  /// No description provided for @createHomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Start a family space, become its admin, and invite everyone to join.'**
  String get createHomeDescription;

  /// No description provided for @joinHomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Already invited? Use your family’s invitation code to join their shared space.'**
  String get joinHomeDescription;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @optionalImage.
  ///
  /// In en, this message translates to:
  /// **'A default household avatar is provided. Photo uploads are optional and will be available later.'**
  String get optionalImage;

  /// No description provided for @adminNotice.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be the Household Admin'**
  String get adminNotice;

  /// No description provided for @adminDescription.
  ///
  /// In en, this message translates to:
  /// **'You can invite family members, assign roles, and manage household settings anytime.'**
  String get adminDescription;

  /// No description provided for @invitationCode.
  ///
  /// In en, this message translates to:
  /// **'Invitation code'**
  String get invitationCode;

  /// No description provided for @previewInvitation.
  ///
  /// In en, this message translates to:
  /// **'Check invitation'**
  String get previewInvitation;

  /// No description provided for @joinConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Join this household?'**
  String get joinConfirmation;

  /// No description provided for @invitationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This invitation is invalid or unavailable.'**
  String get invitationUnavailable;

  /// No description provided for @invitationExpired.
  ///
  /// In en, this message translates to:
  /// **'This invitation has expired. Ask an admin for a new code.'**
  String get invitationExpired;

  /// No description provided for @invitationRevoked.
  ///
  /// In en, this message translates to:
  /// **'This invitation was revoked. Ask an admin for a new code.'**
  String get invitationRevoked;

  /// No description provided for @invitationLimit.
  ///
  /// In en, this message translates to:
  /// **'This invitation has reached its usage limit.'**
  String get invitationLimit;

  /// No description provided for @invitationRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many code attempts. Try again in five minutes.'**
  String get invitationRateLimit;

  /// No description provided for @alreadyMember.
  ///
  /// In en, this message translates to:
  /// **'You already belong to this household. Continue to switch to it.'**
  String get alreadyMember;

  /// No description provided for @generateCode.
  ///
  /// In en, this message translates to:
  /// **'Generate New Code'**
  String get generateCode;

  /// No description provided for @revokeCode.
  ///
  /// In en, this message translates to:
  /// **'Revoke Code'**
  String get revokeCode;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Code'**
  String get copyCode;

  /// No description provided for @shareInvitation.
  ///
  /// In en, this message translates to:
  /// **'Share Invite'**
  String get shareInvitation;

  /// No description provided for @codeShownOnce.
  ///
  /// In en, this message translates to:
  /// **'Codes are shown only when generated. Generate a replacement to copy or share a code again.'**
  String get codeShownOnce;

  /// No description provided for @replaceCodeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Generate a new invitation? Existing active codes will be revoked.'**
  String get replaceCodeQuestion;

  /// No description provided for @revokeCodeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Revoke this invitation? It will no longer accept new members.'**
  String get revokeCodeQuestion;

  /// No description provided for @invitationCreated.
  ///
  /// In en, this message translates to:
  /// **'Invitation created. Copy or share it before leaving this screen.'**
  String get invitationCreated;

  /// No description provided for @expires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get expires;

  /// No description provided for @uses.
  ///
  /// In en, this message translates to:
  /// **'Uses'**
  String get uses;

  /// No description provided for @revoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get revoked;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get copied;

  /// No description provided for @invitationShare.
  ///
  /// In en, this message translates to:
  /// **'Join {household} on HomeCircle. Use this invitation code to join: {code}.'**
  String invitationShare(String household, String code);

  /// No description provided for @memberSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 member} other{{count} members}} · {role}'**
  String memberSummary(int count, String role);

  /// No description provided for @adminRole.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminRole;

  /// No description provided for @memberRole.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get memberRole;

  /// No description provided for @familyMembers.
  ///
  /// In en, this message translates to:
  /// **'Family members'**
  String get familyMembers;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileSaved;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Household updated.'**
  String get settingsSaved;

  /// No description provided for @noInvitations.
  ///
  /// In en, this message translates to:
  /// **'No invitations yet. Generate a code to invite your family.'**
  String get noInvitations;

  /// No description provided for @operationFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t complete that request. Check your connection and try again.'**
  String get operationFailed;

  /// No description provided for @permissionDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to perform this action.'**
  String get permissionDenied;

  /// No description provided for @profileAvatar.
  ///
  /// In en, this message translates to:
  /// **'Profile avatar'**
  String get profileAvatar;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @householdSaved.
  ///
  /// In en, this message translates to:
  /// **'Household created.'**
  String get householdSaved;

  /// No description provided for @selectHome.
  ///
  /// In en, this message translates to:
  /// **'Choose your household'**
  String get selectHome;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Family Member Name'**
  String get fullName;

  /// No description provided for @householdNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Our Family Home'**
  String get householdNameHint;

  /// No description provided for @shoppingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything your family needs.'**
  String get shoppingSubtitle;

  /// No description provided for @shoppingAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get shoppingAdd;

  /// No description provided for @shoppingAddToList.
  ///
  /// In en, this message translates to:
  /// **'Add to List'**
  String get shoppingAddToList;

  /// No description provided for @shoppingToBuy.
  ///
  /// In en, this message translates to:
  /// **'To Buy'**
  String get shoppingToBuy;

  /// No description provided for @shoppingPurchased.
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get shoppingPurchased;

  /// No description provided for @shoppingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get shoppingCancelled;

  /// No description provided for @shoppingQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'Add something to buy'**
  String get shoppingQuickAdd;

  /// No description provided for @shoppingName.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get shoppingName;

  /// No description provided for @shoppingQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get shoppingQuantity;

  /// No description provided for @shoppingUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get shoppingUnit;

  /// No description provided for @shoppingNoUnit.
  ///
  /// In en, this message translates to:
  /// **'No unit'**
  String get shoppingNoUnit;

  /// No description provided for @shoppingNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes & preferences'**
  String get shoppingNotes;

  /// No description provided for @shoppingMarkPurchased.
  ///
  /// In en, this message translates to:
  /// **'Mark Purchased'**
  String get shoppingMarkPurchased;

  /// No description provided for @shoppingUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo Purchase'**
  String get shoppingUndo;

  /// No description provided for @shoppingClaim.
  ///
  /// In en, this message translates to:
  /// **'I’ll Buy This'**
  String get shoppingClaim;

  /// No description provided for @shoppingActualQuantity.
  ///
  /// In en, this message translates to:
  /// **'Actual quantity (optional)'**
  String get shoppingActualQuantity;

  /// No description provided for @shoppingPrice.
  ///
  /// In en, this message translates to:
  /// **'Purchase price (optional)'**
  String get shoppingPrice;

  /// No description provided for @shoppingCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get shoppingCurrency;

  /// No description provided for @shoppingNote.
  ///
  /// In en, this message translates to:
  /// **'Completion note (optional)'**
  String get shoppingNote;

  /// No description provided for @shoppingInventoryQuestion.
  ///
  /// In en, this message translates to:
  /// **'Update household inventory?'**
  String get shoppingInventoryQuestion;

  /// No description provided for @shoppingInventoryHelp.
  ///
  /// In en, this message translates to:
  /// **'Add this purchased quantity to your linked inventory? This action applies this purchase at most once.'**
  String get shoppingInventoryHelp;

  /// No description provided for @shoppingNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get shoppingNotNow;

  /// No description provided for @shoppingUpdateInventory.
  ///
  /// In en, this message translates to:
  /// **'Update Inventory'**
  String get shoppingUpdateInventory;

  /// No description provided for @shoppingInventorySuccess.
  ///
  /// In en, this message translates to:
  /// **'Inventory update confirmed.'**
  String get shoppingInventorySuccess;

  /// No description provided for @shoppingInventoryFailure.
  ///
  /// In en, this message translates to:
  /// **'The purchase remains saved. Inventory was not confirmed updated. You can retry safely from this item.'**
  String get shoppingInventoryFailure;

  /// No description provided for @shoppingInventoryApplied.
  ///
  /// In en, this message translates to:
  /// **'This purchase has already been applied to inventory.'**
  String get shoppingInventoryApplied;

  /// No description provided for @shoppingUndoHelp.
  ///
  /// In en, this message translates to:
  /// **'Reopen this purchase? Any stock already added will remain unchanged. Review inventory separately if it needs correction.'**
  String get shoppingUndoHelp;

  /// No description provided for @shoppingUndoSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase reopened. Review inventory separately if stock was already added.'**
  String get shoppingUndoSuccess;

  /// No description provided for @shoppingPurchaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase saved.'**
  String get shoppingPurchaseSuccess;

  /// No description provided for @shoppingUnitError.
  ///
  /// In en, this message translates to:
  /// **'Choose the linked consumable’s exact unit and a quantity before purchasing. Unit conversion is not supported.'**
  String get shoppingUnitError;

  /// No description provided for @shoppingChanged.
  ///
  /// In en, this message translates to:
  /// **'This purchase changed or is closed. Refresh and reopen it before editing.'**
  String get shoppingChanged;

  /// No description provided for @shoppingDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This inventory item is already on your shopping list.'**
  String get shoppingDuplicate;

  /// No description provided for @shoppingViewExisting.
  ///
  /// In en, this message translates to:
  /// **'View Existing Request'**
  String get shoppingViewExisting;

  /// No description provided for @shoppingAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Add Another Request'**
  String get shoppingAddAnother;

  /// No description provided for @shoppingHistory.
  ///
  /// In en, this message translates to:
  /// **'Purchase history'**
  String get shoppingHistory;

  /// No description provided for @shoppingNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No saved purchase history yet.'**
  String get shoppingNoHistory;

  /// No description provided for @shoppingEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your shopping list is empty. Add something your household needs.'**
  String get shoppingEmpty;

  /// No description provided for @shoppingAllPurchased.
  ///
  /// In en, this message translates to:
  /// **'Everything in this list has been purchased.'**
  String get shoppingAllPurchased;

  /// No description provided for @shoppingRefreshNote.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh. The list also refreshes when you return to the app.'**
  String get shoppingRefreshNote;

  /// No description provided for @shoppingNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive amount with up to 12 whole digits and 3 decimal places.'**
  String get shoppingNumberError;

  /// No description provided for @shoppingPriceError.
  ///
  /// In en, this message translates to:
  /// **'Enter a nonnegative amount with up to 13 whole digits and 2 decimal places, and select a supported currency.'**
  String get shoppingPriceError;

  /// No description provided for @shoppingRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by'**
  String get shoppingRequestedBy;

  /// No description provided for @shoppingPurchasedBy.
  ///
  /// In en, this message translates to:
  /// **'Purchased by'**
  String get shoppingPurchasedBy;

  /// No description provided for @shoppingProgress.
  ///
  /// In en, this message translates to:
  /// **'{purchased} of {total} items purchased'**
  String shoppingProgress(int purchased, int total);

  /// No description provided for @shoppingOutstanding.
  ///
  /// In en, this message translates to:
  /// **'{active} to buy · {high} high priority · {mine} assigned to you'**
  String shoppingOutstanding(int active, int high, int mine);

  /// No description provided for @shoppingNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get shoppingNewest;

  /// No description provided for @shoppingListTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping List'**
  String get shoppingListTitle;

  /// No description provided for @shoppingSearch.
  ///
  /// In en, this message translates to:
  /// **'Search shopping items'**
  String get shoppingSearch;

  /// No description provided for @shoppingDraftNote.
  ///
  /// In en, this message translates to:
  /// **'Your draft is saved on this device. Changes reach your household only when you save.'**
  String get shoppingDraftNote;

  /// No description provided for @shoppingNoResults.
  ///
  /// In en, this message translates to:
  /// **'No shopping items match these filters.'**
  String get shoppingNoResults;

  /// No description provided for @shoppingBeingHandled.
  ///
  /// In en, this message translates to:
  /// **'Being Handled'**
  String get shoppingBeingHandled;

  /// No description provided for @chatTitle.
  ///
  /// In en, this message translates to:
  /// **'Family Chat'**
  String get chatTitle;

  /// No description provided for @chatComposer.
  ///
  /// In en, this message translates to:
  /// **'Message your family…'**
  String get chatComposer;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get chatSend;

  /// No description provided for @chatMembers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 member} other{{count} members}}'**
  String chatMembers(int count);

  /// No description provided for @chatReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get chatReply;

  /// No description provided for @chatCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy Text'**
  String get chatCopy;

  /// No description provided for @chatCreateTask.
  ///
  /// In en, this message translates to:
  /// **'Create Task from Message'**
  String get chatCreateTask;

  /// No description provided for @chatEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Message'**
  String get chatEdit;

  /// No description provided for @chatDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Message'**
  String get chatDelete;

  /// No description provided for @chatDeleteHelp.
  ///
  /// In en, this message translates to:
  /// **'Delete this message? Replies will show a deleted preview.'**
  String get chatDeleteHelp;

  /// No description provided for @chatDeleted.
  ///
  /// In en, this message translates to:
  /// **'This message was deleted.'**
  String get chatDeleted;

  /// No description provided for @chatReplyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Original message is unavailable or deleted.'**
  String get chatReplyUnavailable;

  /// No description provided for @chatEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get chatEdited;

  /// No description provided for @chatSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get chatSent;

  /// No description provided for @chatSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get chatSending;

  /// No description provided for @chatUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading image…'**
  String get chatUploading;

  /// No description provided for @chatAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach image'**
  String get chatAttach;

  /// No description provided for @chatViewImage.
  ///
  /// In en, this message translates to:
  /// **'View image'**
  String get chatViewImage;

  /// No description provided for @chatImageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Image unavailable. Refresh the link to try again.'**
  String get chatImageUnavailable;

  /// No description provided for @chatShareTask.
  ///
  /// In en, this message translates to:
  /// **'Share Task'**
  String get chatShareTask;

  /// No description provided for @chatTaskUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Task unavailable'**
  String get chatTaskUnavailable;

  /// No description provided for @chatOlder.
  ///
  /// In en, this message translates to:
  /// **'Load older messages'**
  String get chatOlder;

  /// No description provided for @chatEmpty.
  ///
  /// In en, this message translates to:
  /// **'Start your household conversation. Send a message to your family.'**
  String get chatEmpty;

  /// No description provided for @chatCached.
  ///
  /// In en, this message translates to:
  /// **'Showing saved messages. They may have changed since your last connection.'**
  String get chatCached;

  /// No description provided for @chatReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Realtime is reconnecting or unavailable. Messages refresh when connectivity returns.'**
  String get chatReconnecting;

  /// No description provided for @chatOffline.
  ///
  /// In en, this message translates to:
  /// **'Connection lost. Saved messages and drafts remain available.'**
  String get chatOffline;

  /// No description provided for @chatConflict.
  ///
  /// In en, this message translates to:
  /// **'This message changed. Review the refreshed message before trying again.'**
  String get chatConflict;

  /// No description provided for @chatAccessRevoked.
  ///
  /// In en, this message translates to:
  /// **'Chat access could not be confirmed. Reconnect and check your household membership.'**
  String get chatAccessRevoked;

  /// No description provided for @chatRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many chat actions. Please wait a moment and try again.'**
  String get chatRateLimited;

  /// No description provided for @chatRetryOriginal.
  ///
  /// In en, this message translates to:
  /// **'This request ID belongs to an earlier send. Retry the original message or refresh the conversation.'**
  String get chatRetryOriginal;

  /// No description provided for @chatFailure.
  ///
  /// In en, this message translates to:
  /// **'The action was not confirmed. Retry or refresh the conversation.'**
  String get chatFailure;

  /// No description provided for @chatCacheError.
  ///
  /// In en, this message translates to:
  /// **'Secure local storage is unavailable. Your latest chat or draft may not be saved on this device.'**
  String get chatCacheError;

  /// No description provided for @chatReselectImage.
  ///
  /// In en, this message translates to:
  /// **'Select image again'**
  String get chatReselectImage;

  /// No description provided for @chatDiscardPending.
  ///
  /// In en, this message translates to:
  /// **'Discard local draft'**
  String get chatDiscardPending;

  /// No description provided for @chatPendingLimit.
  ///
  /// In en, this message translates to:
  /// **'Retry or discard a failed send before adding more. Up to 20 failed sends can be saved.'**
  String get chatPendingLimit;

  /// No description provided for @chatEmptyText.
  ///
  /// In en, this message translates to:
  /// **'Enter message text.'**
  String get chatEmptyText;

  /// No description provided for @chatNewMessages.
  ///
  /// In en, this message translates to:
  /// **'{count} new messages'**
  String chatNewMessages(int count);

  /// No description provided for @chatSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get chatSave;

  /// No description provided for @chatFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send'**
  String get chatFailed;

  /// No description provided for @hubMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name} 👋'**
  String hubMorning(String name);

  /// No description provided for @hubAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name} 👋'**
  String hubAfternoon(String name);

  /// No description provided for @hubEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name} 👋'**
  String hubEvening(String name);

  /// No description provided for @hubMember.
  ///
  /// In en, this message translates to:
  /// **'Family member'**
  String get hubMember;

  /// No description provided for @hubGlance.
  ///
  /// In en, this message translates to:
  /// **'Your home at a glance'**
  String get hubGlance;

  /// No description provided for @hubQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get hubQuick;

  /// No description provided for @hubPending.
  ///
  /// In en, this message translates to:
  /// **'Pending Tasks'**
  String get hubPending;

  /// No description provided for @hubUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent Issues'**
  String get hubUrgent;

  /// No description provided for @hubShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping Items'**
  String get hubShopping;

  /// No description provided for @hubLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low-Stock Items'**
  String get hubLowStock;

  /// No description provided for @hubOutStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get hubOutStock;

  /// No description provided for @hubOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue Tasks'**
  String get hubOverdue;

  /// No description provided for @hubMine.
  ///
  /// In en, this message translates to:
  /// **'My Tasks'**
  String get hubMine;

  /// No description provided for @hubAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get hubAddItem;

  /// No description provided for @hubRequest.
  ///
  /// In en, this message translates to:
  /// **'Request Item'**
  String get hubRequest;

  /// No description provided for @hubReport.
  ///
  /// In en, this message translates to:
  /// **'Report Issue'**
  String get hubReport;

  /// No description provided for @hubMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get hubMessage;

  /// No description provided for @hubAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs Attention'**
  String get hubAttention;

  /// No description provided for @hubUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Tasks'**
  String get hubUpcoming;

  /// No description provided for @hubRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get hubRecent;

  /// No description provided for @hubViewAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get hubViewAll;

  /// No description provided for @hubEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your home starts here!'**
  String get hubEmptyTitle;

  /// No description provided for @hubEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add your first item or task to start organizing your family.'**
  String get hubEmptyBody;

  /// No description provided for @hubFirstItem.
  ///
  /// In en, this message translates to:
  /// **'Add First Item'**
  String get hubFirstItem;

  /// No description provided for @hubNoAttention.
  ///
  /// In en, this message translates to:
  /// **'Nothing needs attention right now.'**
  String get hubNoAttention;

  /// No description provided for @hubNoUpcoming.
  ///
  /// In en, this message translates to:
  /// **'No tasks due in the next seven days.'**
  String get hubNoUpcoming;

  /// No description provided for @hubCached.
  ///
  /// In en, this message translates to:
  /// **'Offline cached view — reconnect for current information.'**
  String get hubCached;

  /// No description provided for @hubUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last refreshed: {time}'**
  String hubUpdated(String time);

  /// No description provided for @hubZone.
  ///
  /// In en, this message translates to:
  /// **'Household time zone: {zone}'**
  String hubZone(String zone);

  /// No description provided for @hubActivitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'See what\'s been happening at home.'**
  String get hubActivitySubtitle;

  /// No description provided for @hubAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get hubAll;

  /// No description provided for @hubInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get hubInventory;

  /// No description provided for @hubTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get hubTasks;

  /// No description provided for @hubRepairs.
  ///
  /// In en, this message translates to:
  /// **'Repairs'**
  String get hubRepairs;

  /// No description provided for @hubMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get hubMembers;

  /// No description provided for @hubNoActivity.
  ///
  /// In en, this message translates to:
  /// **'No matching activity yet.'**
  String get hubNoActivity;

  /// No description provided for @hubDateRange.
  ///
  /// In en, this message translates to:
  /// **'Filter by date'**
  String get hubDateRange;

  /// No description provided for @hubClearDates.
  ///
  /// In en, this message translates to:
  /// **'Clear dates'**
  String get hubClearDates;

  /// No description provided for @hubToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get hubToday;

  /// No description provided for @hubYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get hubYesterday;

  /// No description provided for @hubEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get hubEarlier;

  /// No description provided for @hubFormer.
  ///
  /// In en, this message translates to:
  /// **'Former member'**
  String get hubFormer;

  /// No description provided for @hubCreated.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get hubCreated;

  /// No description provided for @hubUpdatedAction.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get hubUpdatedAction;

  /// No description provided for @hubCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get hubCompleted;

  /// No description provided for @hubPurchased.
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get hubPurchased;

  /// No description provided for @hubArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get hubArchived;

  /// No description provided for @hubRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get hubRestored;

  /// No description provided for @hubAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get hubAssigned;

  /// No description provided for @hubReopened.
  ///
  /// In en, this message translates to:
  /// **'Reopened'**
  String get hubReopened;

  /// No description provided for @hubCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get hubCancelled;

  /// No description provided for @hubJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get hubJoined;

  /// No description provided for @hubLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get hubLeft;

  /// No description provided for @hubRole.
  ///
  /// In en, this message translates to:
  /// **'Changed member role'**
  String get hubRole;

  /// No description provided for @hubComment.
  ///
  /// In en, this message translates to:
  /// **'Updated a discussion'**
  String get hubComment;

  /// No description provided for @hubPhoto.
  ///
  /// In en, this message translates to:
  /// **'Updated an attachment'**
  String get hubPhoto;

  /// No description provided for @hubStock.
  ///
  /// In en, this message translates to:
  /// **'Updated stock'**
  String get hubStock;

  /// No description provided for @hubCondition.
  ///
  /// In en, this message translates to:
  /// **'Updated condition'**
  String get hubCondition;

  /// No description provided for @hubActivityDetail.
  ///
  /// In en, this message translates to:
  /// **'{actor} · {action}'**
  String hubActivityDetail(String actor, String action);

  /// No description provided for @hubNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get hubNotifications;

  /// No description provided for @hubReadAll.
  ///
  /// In en, this message translates to:
  /// **'Mark All as Read'**
  String get hubReadAll;

  /// No description provided for @hubUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread only'**
  String get hubUnread;

  /// No description provided for @hubRead.
  ///
  /// In en, this message translates to:
  /// **'Mark read'**
  String get hubRead;

  /// No description provided for @hubDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get hubDismiss;

  /// No description provided for @hubCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up!'**
  String get hubCaughtUp;

  /// No description provided for @hubCaughtUpBody.
  ///
  /// In en, this message translates to:
  /// **'You\'re up to date with everything happening at home.'**
  String get hubCaughtUpBody;

  /// No description provided for @hubNoUnread.
  ///
  /// In en, this message translates to:
  /// **'No unread notifications.'**
  String get hubNoUnread;

  /// No description provided for @hubNotifySettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get hubNotifySettings;

  /// No description provided for @hubSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved.'**
  String get hubSaved;

  /// No description provided for @hubTaskUpdates.
  ///
  /// In en, this message translates to:
  /// **'Task updates'**
  String get hubTaskUpdates;

  /// No description provided for @hubShoppingUpdates.
  ///
  /// In en, this message translates to:
  /// **'Shopping updates'**
  String get hubShoppingUpdates;

  /// No description provided for @hubInventoryAlerts.
  ///
  /// In en, this message translates to:
  /// **'Inventory alerts'**
  String get hubInventoryAlerts;

  /// No description provided for @hubChatUpdates.
  ///
  /// In en, this message translates to:
  /// **'Family chat'**
  String get hubChatUpdates;

  /// No description provided for @hubMentions.
  ///
  /// In en, this message translates to:
  /// **'Mentions'**
  String get hubMentions;

  /// No description provided for @hubPush.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get hubPush;

  /// No description provided for @hubPushExplanation.
  ///
  /// In en, this message translates to:
  /// **'Push permission controls alerts on this device. In-app notifications are saved even when device permission is denied.'**
  String get hubPushExplanation;

  /// No description provided for @hubEnablePush.
  ///
  /// In en, this message translates to:
  /// **'Enable device notifications'**
  String get hubEnablePush;

  /// No description provided for @hubPushDenied.
  ///
  /// In en, this message translates to:
  /// **'Device notifications are disabled. You can enable them in Android system settings.'**
  String get hubPushDenied;

  /// No description provided for @hubPushUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Push is not configured on this device. In-app notifications still work.'**
  String get hubPushUnavailable;

  /// No description provided for @hubPushAllowed.
  ///
  /// In en, this message translates to:
  /// **'Device notifications are allowed.'**
  String get hubPushAllowed;

  /// No description provided for @hubPushRegistration.
  ///
  /// In en, this message translates to:
  /// **'Push registration could not be confirmed. Reopen settings to retry.'**
  String get hubPushRegistration;

  /// No description provided for @hubForeground.
  ///
  /// In en, this message translates to:
  /// **'A household update is available.'**
  String get hubForeground;

  /// No description provided for @hubOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get hubOpen;

  /// No description provided for @hubUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This record is unavailable or you no longer have access.'**
  String get hubUnavailable;

  /// No description provided for @hubLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load household updates. Refresh to try again.'**
  String get hubLoadFailed;

  /// No description provided for @hubMention.
  ///
  /// In en, this message translates to:
  /// **'Mention a member'**
  String get hubMention;

  /// No description provided for @hubRemoveMention.
  ///
  /// In en, this message translates to:
  /// **'Remove mention'**
  String get hubRemoveMention;

  /// No description provided for @hubNeedsRepair.
  ///
  /// In en, this message translates to:
  /// **'Needs Repair'**
  String get hubNeedsRepair;

  /// No description provided for @hubBroken.
  ///
  /// In en, this message translates to:
  /// **'Broken'**
  String get hubBroken;

  /// No description provided for @hubMemberAdded.
  ///
  /// In en, this message translates to:
  /// **'Added member'**
  String get hubMemberAdded;

  /// No description provided for @hubMemberRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed member'**
  String get hubMemberRemoved;

  /// No description provided for @hubUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 unread} other{{count} unread}}'**
  String hubUnreadCount(int count);

  /// No description provided for @onboardBrandTag.
  ///
  /// In en, this message translates to:
  /// **'Family Sync'**
  String get onboardBrandTag;

  /// No description provided for @onboardTab1.
  ///
  /// In en, this message translates to:
  /// **'1. Organize'**
  String get onboardTab1;

  /// No description provided for @onboardTab2.
  ///
  /// In en, this message translates to:
  /// **'2. Share'**
  String get onboardTab2;

  /// No description provided for @onboardTab3.
  ///
  /// In en, this message translates to:
  /// **'3. Connect'**
  String get onboardTab3;

  /// No description provided for @onboardStepCounter.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of 3'**
  String onboardStepCounter(int step);

  /// No description provided for @onboardHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get onboardHaveAccount;

  /// No description provided for @onboardSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get onboardSignIn;

  /// No description provided for @demoPantry.
  ///
  /// In en, this message translates to:
  /// **'Pantry & Supplies'**
  String get demoPantry;

  /// No description provided for @demoRestocked.
  ///
  /// In en, this message translates to:
  /// **'Restocked'**
  String get demoRestocked;

  /// No description provided for @demoOatMilk.
  ///
  /// In en, this message translates to:
  /// **'Oat Milk & Coffee'**
  String get demoOatMilk;

  /// No description provided for @demoDetergent.
  ///
  /// In en, this message translates to:
  /// **'Eco Detergent'**
  String get demoDetergent;

  /// No description provided for @demoTwoLeft.
  ///
  /// In en, this message translates to:
  /// **'2 Left'**
  String get demoTwoLeft;

  /// No description provided for @demoSmartAlert.
  ///
  /// In en, this message translates to:
  /// **'Smart Low Alert'**
  String get demoSmartAlert;

  /// No description provided for @demoMomUpdated.
  ///
  /// In en, this message translates to:
  /// **'Mom updated shelf'**
  String get demoMomUpdated;

  /// No description provided for @demoChores.
  ///
  /// In en, this message translates to:
  /// **'Household Chore Rotation'**
  String get demoChores;

  /// No description provided for @demoFairSplit.
  ///
  /// In en, this message translates to:
  /// **'Fair Split'**
  String get demoFairSplit;

  /// No description provided for @demoBins.
  ///
  /// In en, this message translates to:
  /// **'Take Out Bins'**
  String get demoBins;

  /// No description provided for @demoDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get demoDone;

  /// No description provided for @demoPlants.
  ///
  /// In en, this message translates to:
  /// **'Water Balcony Plants'**
  String get demoPlants;

  /// No description provided for @demoToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get demoToday;

  /// No description provided for @demoNoNagging.
  ///
  /// In en, this message translates to:
  /// **'No More Nagging'**
  String get demoNoNagging;

  /// No description provided for @demoStream.
  ///
  /// In en, this message translates to:
  /// **'Shared Family Stream'**
  String get demoStream;

  /// No description provided for @demoDadMarket.
  ///
  /// In en, this message translates to:
  /// **'Dad • Market'**
  String get demoDadMarket;

  /// No description provided for @demoTwoMin.
  ///
  /// In en, this message translates to:
  /// **'2m ago'**
  String get demoTwoMin;

  /// No description provided for @demoSourdough.
  ///
  /// In en, this message translates to:
  /// **'Grabbed the sourdough! Anything else?'**
  String get demoSourdough;

  /// No description provided for @demoEmma.
  ///
  /// In en, this message translates to:
  /// **'Emma'**
  String get demoEmma;

  /// No description provided for @demoJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get demoJustNow;

  /// No description provided for @demoAvocados.
  ///
  /// In en, this message translates to:
  /// **'Avocados are on the kitchen list! 🥑'**
  String get demoAvocados;

  /// No description provided for @demoInstantSync.
  ///
  /// In en, this message translates to:
  /// **'Instant Family Sync'**
  String get demoInstantSync;

  /// No description provided for @authBrandTag.
  ///
  /// In en, this message translates to:
  /// **'Household Sync'**
  String get authBrandTag;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordLink;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @authFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get authFailedTitle;

  /// No description provided for @invalidCredentialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid credentials'**
  String get invalidCredentialsTitle;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @householdConnectionStep.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2'**
  String get householdConnectionStep;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Abu Bakr'**
  String get fullNameHint;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'example@email.com'**
  String get emailHint;

  /// No description provided for @setupBadge.
  ///
  /// In en, this message translates to:
  /// **'Welcome to HomeCircle'**
  String get setupBadge;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s set up your home'**
  String get setupTitle;

  /// No description provided for @setupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a space for your family or join one they\'ve already created.'**
  String get setupSubtitle;

  /// No description provided for @familyTip.
  ///
  /// In en, this message translates to:
  /// **'Family Tip'**
  String get familyTip;

  /// No description provided for @familyTipBody.
  ///
  /// In en, this message translates to:
  /// **'Family members living together should join the same household rather than creating separate spaces.'**
  String get familyTipBody;

  /// No description provided for @createCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a Household'**
  String get createCardTitle;

  /// No description provided for @recommendedHeads.
  ///
  /// In en, this message translates to:
  /// **'Recommended for Heads'**
  String get recommendedHeads;

  /// No description provided for @createCardBody.
  ///
  /// In en, this message translates to:
  /// **'Start a new family space, become admin, and invite everyone to coordinate chores, groceries, and shared plans.'**
  String get createCardBody;

  /// No description provided for @adminControls.
  ///
  /// In en, this message translates to:
  /// **'Admin Controls'**
  String get adminControls;

  /// No description provided for @inviteLinkCode.
  ///
  /// In en, this message translates to:
  /// **'Invite Code'**
  String get inviteLinkCode;

  /// No description provided for @joinCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Join a Household'**
  String get joinCardTitle;

  /// No description provided for @gotInvite.
  ///
  /// In en, this message translates to:
  /// **'Got an invite?'**
  String get gotInvite;

  /// No description provided for @joinCardBody.
  ///
  /// In en, this message translates to:
  /// **'Already invited by someone? Join your family\'s existing space with an invite code.'**
  String get joinCardBody;

  /// No description provided for @enterInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Household Invitation Code'**
  String get enterInviteCode;

  /// No description provided for @codeCharacters.
  ///
  /// In en, this message translates to:
  /// **'16 Characters'**
  String get codeCharacters;

  /// No description provided for @inviteCodeHint.
  ///
  /// In en, this message translates to:
  /// **'HC-XXXX-XXXX-XXXX-XXXX'**
  String get inviteCodeHint;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @findHousehold.
  ///
  /// In en, this message translates to:
  /// **'Find Household'**
  String get findHousehold;

  /// No description provided for @foundLabel.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get foundLabel;

  /// No description provided for @membersActive.
  ///
  /// In en, this message translates to:
  /// **'{count} members active'**
  String membersActive(int count);

  /// No description provided for @invalidCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Invalid code? Contact your household admin or verify the 16-character code.'**
  String get invalidCodeHelp;

  /// No description provided for @needHelpSetup.
  ///
  /// In en, this message translates to:
  /// **'Need help setting up?'**
  String get needHelpSetup;

  /// No description provided for @askResendCode.
  ///
  /// In en, this message translates to:
  /// **'Ask another member to resend the code'**
  String get askResendCode;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @faqTitle.
  ///
  /// In en, this message translates to:
  /// **'Setting up your home'**
  String get faqTitle;

  /// No description provided for @faqJoinQ.
  ///
  /// In en, this message translates to:
  /// **'Who should create the household?'**
  String get faqJoinQ;

  /// No description provided for @faqJoinA.
  ///
  /// In en, this message translates to:
  /// **'One adult creates it and becomes the admin. Everyone else joins with an invite code.'**
  String get faqJoinA;

  /// No description provided for @faqCodeQ.
  ///
  /// In en, this message translates to:
  /// **'Where do I get an invite code?'**
  String get faqCodeQ;

  /// No description provided for @faqCodeA.
  ///
  /// In en, this message translates to:
  /// **'A household admin can generate one from Invite Family. Codes expire, so ask for a new one if yours stops working.'**
  String get faqCodeA;

  /// No description provided for @faqMultiQ.
  ///
  /// In en, this message translates to:
  /// **'Can I belong to more than one household?'**
  String get faqMultiQ;

  /// No description provided for @faqMultiA.
  ///
  /// In en, this message translates to:
  /// **'Yes. You can switch between households from your profile at any time.'**
  String get faqMultiA;

  /// No description provided for @createTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Your Household'**
  String get createTitle;

  /// No description provided for @createSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Give your family space a name and personality.'**
  String get createSubtitle;

  /// No description provided for @householdAvatar.
  ///
  /// In en, this message translates to:
  /// **'Household Avatar'**
  String get householdAvatar;

  /// No description provided for @cozyIcon.
  ///
  /// In en, this message translates to:
  /// **'Cozy Icon'**
  String get cozyIcon;

  /// No description provided for @selectedAvatar.
  ///
  /// In en, this message translates to:
  /// **'Selected: {name}'**
  String selectedAvatar(String name);

  /// No description provided for @avatarCottage.
  ///
  /// In en, this message translates to:
  /// **'Warm Family Cottage'**
  String get avatarCottage;

  /// No description provided for @avatarApartment.
  ///
  /// In en, this message translates to:
  /// **'City Loft & Nest'**
  String get avatarApartment;

  /// No description provided for @avatarForest.
  ///
  /// In en, this message translates to:
  /// **'Cabin in Woods'**
  String get avatarForest;

  /// No description provided for @avatarPets.
  ///
  /// In en, this message translates to:
  /// **'Pet Haven Hub'**
  String get avatarPets;

  /// No description provided for @avatarFavorite.
  ///
  /// In en, this message translates to:
  /// **'Heart of Family'**
  String get avatarFavorite;

  /// No description provided for @householdNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Household Name'**
  String get householdNameLabel;

  /// No description provided for @householdNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g., The Miller Nest, Sunny Haven'**
  String get householdNamePlaceholder;

  /// No description provided for @visibleToMembers.
  ///
  /// In en, this message translates to:
  /// **'Visible to all invited members and guests.'**
  String get visibleToMembers;

  /// No description provided for @householdDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Household Description'**
  String get householdDescriptionLabel;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @descriptionPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'What is this household for?'**
  String get descriptionPlaceholder;

  /// No description provided for @helpsStaySynced.
  ///
  /// In en, this message translates to:
  /// **'Helps everyone stay synced on routines and duties.'**
  String get helpsStaySynced;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @inviteSetupBadge.
  ///
  /// In en, this message translates to:
  /// **'Household Setup'**
  String get inviteSetupBadge;

  /// No description provided for @inviteYourFamily.
  ///
  /// In en, this message translates to:
  /// **'Invite Your Family'**
  String get inviteYourFamily;

  /// No description provided for @inviteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'HomeCircle works better together. Keep everyone in sync on chores, groceries, and plans.'**
  String get inviteSubtitle;

  /// No description provided for @createdByMembers.
  ///
  /// In en, this message translates to:
  /// **'Created by {name} • {count, plural, =1{1 member} other{{count} members}}'**
  String createdByMembers(String name, int count);

  /// No description provided for @membersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 member} other{{count} members}}'**
  String membersCount(int count);

  /// No description provided for @membersActiveCap.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Member Active} other{{count} Members Active}}'**
  String membersActiveCap(int count);

  /// No description provided for @inviteCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Household Invite Code'**
  String get inviteCodeTitle;

  /// No description provided for @validDays.
  ///
  /// In en, this message translates to:
  /// **'Valid {days} days'**
  String validDays(int days);

  /// No description provided for @tapToCopy.
  ///
  /// In en, this message translates to:
  /// **'Tap to copy'**
  String get tapToCopy;

  /// No description provided for @noActiveCode.
  ///
  /// In en, this message translates to:
  /// **'No code yet'**
  String get noActiveCode;

  /// No description provided for @codeShareHelp.
  ///
  /// In en, this message translates to:
  /// **'Share this code with family members so they can join your household instantly during onboarding.'**
  String get codeShareHelp;

  /// No description provided for @inviteMessagePreview.
  ///
  /// In en, this message translates to:
  /// **'Invitation Message Preview'**
  String get inviteMessagePreview;

  /// No description provided for @previewPre.
  ///
  /// In en, this message translates to:
  /// **'“Hey! Join '**
  String get previewPre;

  /// No description provided for @previewMid.
  ///
  /// In en, this message translates to:
  /// **' on HomeCircle! Use invitation code '**
  String get previewMid;

  /// No description provided for @previewPost.
  ///
  /// In en, this message translates to:
  /// **' to link our shared chores and pantry lists.”'**
  String get previewPost;

  /// No description provided for @joinedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Joined'**
  String joinedCount(int count);

  /// No description provided for @joinedOn.
  ///
  /// In en, this message translates to:
  /// **'Joined {date}'**
  String joinedOn(String date);

  /// No description provided for @joinedPill.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get joinedPill;

  /// No description provided for @revokeExisting.
  ///
  /// In en, this message translates to:
  /// **'Revoke Existing Code'**
  String get revokeExisting;

  /// No description provided for @codeExpiryNote.
  ///
  /// In en, this message translates to:
  /// **'Invitation codes expire after 7 days or can be revoked by admins at any time.'**
  String get codeExpiryNote;

  /// No description provided for @doneGoDashboard.
  ///
  /// In en, this message translates to:
  /// **'Done (Go to Dashboard)'**
  String get doneGoDashboard;

  /// No description provided for @activeCodeExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String activeCodeExpires(String date);

  /// No description provided for @agoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 minute ago} other{{n} minutes ago}}'**
  String agoMinutes(int n);

  /// No description provided for @agoHours.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 hour ago} other{{n} hours ago}}'**
  String agoHours(int n);

  /// No description provided for @agoDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day ago} other{{n} days ago}}'**
  String agoDays(int n);

  /// No description provided for @agoWeeks.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 week ago} other{{n} weeks ago}}'**
  String agoWeeks(int n);

  /// No description provided for @agoMonths.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 month ago} other{{n} months ago}}'**
  String agoMonths(int n);

  /// No description provided for @agoYears.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 year ago} other{{n} years ago}}'**
  String agoYears(int n);

  /// No description provided for @agoJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get agoJustNow;

  /// No description provided for @agoYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get agoYesterday;

  /// No description provided for @membersHeading.
  ///
  /// In en, this message translates to:
  /// **'Family Members'**
  String get membersHeading;

  /// No description provided for @membersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Admin controls and member permissions'**
  String get membersSubtitle;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @createdByName.
  ///
  /// In en, this message translates to:
  /// **'Created by {name}'**
  String createdByName(String name);

  /// No description provided for @editHousehold.
  ///
  /// In en, this message translates to:
  /// **'Edit Household'**
  String get editHousehold;

  /// No description provided for @youBadge.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youBadge;

  /// No description provided for @creatorSoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Creator • Sole Admin'**
  String get creatorSoleAdmin;

  /// No description provided for @joinedWhen.
  ///
  /// In en, this message translates to:
  /// **'Joined {when}'**
  String joinedWhen(String when);

  /// No description provided for @rolesPermissions.
  ///
  /// In en, this message translates to:
  /// **'Roles & Permissions'**
  String get rolesPermissions;

  /// No description provided for @rolesAdminsLabel.
  ///
  /// In en, this message translates to:
  /// **'Admins'**
  String get rolesAdminsLabel;

  /// No description provided for @rolesAdminsText.
  ///
  /// In en, this message translates to:
  /// **' manage household details, invite or remove members, and control settings. '**
  String get rolesAdminsText;

  /// No description provided for @rolesMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get rolesMembersLabel;

  /// No description provided for @rolesMembersText.
  ///
  /// In en, this message translates to:
  /// **' can coordinate tasks, update pantry inventory, shop, and chat freely.'**
  String get rolesMembersText;

  /// No description provided for @householdAccess.
  ///
  /// In en, this message translates to:
  /// **'Household Access'**
  String get householdAccess;

  /// No description provided for @householdAccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invite family or roommates to sync in real-time'**
  String get householdAccessSubtitle;

  /// No description provided for @inviteNewMember.
  ///
  /// In en, this message translates to:
  /// **'Invite New Member'**
  String get inviteNewMember;

  /// No description provided for @inviteNewMemberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a fast join code'**
  String get inviteNewMemberSubtitle;

  /// No description provided for @manageInviteCodes.
  ///
  /// In en, this message translates to:
  /// **'Manage Invitation Codes'**
  String get manageInviteCodes;

  /// No description provided for @activeCodeDays.
  ///
  /// In en, this message translates to:
  /// **'Active code valid for {days} more days'**
  String activeCodeDays(int days);

  /// No description provided for @noActiveCodeShort.
  ///
  /// In en, this message translates to:
  /// **'No active code'**
  String get noActiveCodeShort;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// No description provided for @dangerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Irreversible and destructive actions'**
  String get dangerSubtitle;

  /// No description provided for @leaveHousehold.
  ///
  /// In en, this message translates to:
  /// **'Leave Household'**
  String get leaveHousehold;

  /// No description provided for @leaveSoleAdminText.
  ///
  /// In en, this message translates to:
  /// **'You are currently the sole admin. You must assign another member as admin before leaving.'**
  String get leaveSoleAdminText;

  /// No description provided for @leaveText.
  ///
  /// In en, this message translates to:
  /// **'You will lose access to this household\'s lists, inventory, chores and messages.'**
  String get leaveText;

  /// No description provided for @leaveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Leave this household? You will need a new invite to join again.'**
  String get leaveConfirm;

  /// No description provided for @deleteHouseholdTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Household'**
  String get deleteHouseholdTitle;

  /// No description provided for @deleteHouseholdText.
  ///
  /// In en, this message translates to:
  /// **'Admin only. Permanently erases all lists, shared inventory items, chores, messages, and member links.'**
  String get deleteHouseholdText;

  /// No description provided for @deleteHouseholdButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Household Permanently'**
  String get deleteHouseholdButton;

  /// No description provided for @deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this household permanently? This cannot be undone.'**
  String get deleteConfirm;

  /// No description provided for @makeAdmin.
  ///
  /// In en, this message translates to:
  /// **'Make admin'**
  String get makeAdmin;

  /// No description provided for @makeMember.
  ///
  /// In en, this message translates to:
  /// **'Make member'**
  String get makeMember;

  /// No description provided for @removeMember.
  ///
  /// In en, this message translates to:
  /// **'Remove from household'**
  String get removeMember;

  /// No description provided for @removeMemberConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this household?'**
  String removeMemberConfirm(String name);

  /// No description provided for @memberOptions.
  ///
  /// In en, this message translates to:
  /// **'Member options for {name}'**
  String memberOptions(String name);

  /// No description provided for @editHouseholdTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Household'**
  String get editHouseholdTitle;

  /// No description provided for @lastAdminError.
  ///
  /// In en, this message translates to:
  /// **'A household needs at least one admin. Assign another admin first.'**
  String get lastAdminError;

  /// No description provided for @activeCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Active code'**
  String get activeCodeLabel;

  /// No description provided for @noActiveCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Generate a code to invite your family.'**
  String get noActiveCodeBody;

  /// No description provided for @hubHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get hubHistory;

  /// No description provided for @hubFrequent.
  ///
  /// In en, this message translates to:
  /// **'Frequent'**
  String get hubFrequent;

  /// No description provided for @hubGlanceSub.
  ///
  /// In en, this message translates to:
  /// **'Synchronized in real-time'**
  String get hubGlanceSub;

  /// No description provided for @hubUpdatedAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {when}'**
  String hubUpdatedAgo(String when);

  /// No description provided for @hubAddItemSub.
  ///
  /// In en, this message translates to:
  /// **'To pantry or list'**
  String get hubAddItemSub;

  /// No description provided for @hubRequestSub.
  ///
  /// In en, this message translates to:
  /// **'Ask a member'**
  String get hubRequestSub;

  /// No description provided for @hubReportSub.
  ///
  /// In en, this message translates to:
  /// **'Repairs & fixes'**
  String get hubReportSub;

  /// No description provided for @hubMessageSub.
  ///
  /// In en, this message translates to:
  /// **'Household chat'**
  String get hubMessageSub;

  /// No description provided for @hubHighCount.
  ///
  /// In en, this message translates to:
  /// **'{count} high'**
  String hubHighCount(int count);

  /// No description provided for @hubKindRepair.
  ///
  /// In en, this message translates to:
  /// **'Repair'**
  String get hubKindRepair;

  /// No description provided for @hubKindShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get hubKindShopping;

  /// No description provided for @hubKindChore.
  ///
  /// In en, this message translates to:
  /// **'Chore'**
  String get hubKindChore;

  /// No description provided for @hubKindGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get hubKindGeneral;

  /// No description provided for @hubKindInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get hubKindInventory;

  /// No description provided for @hubAssignedTo.
  ///
  /// In en, this message translates to:
  /// **'Assigned to {name}'**
  String hubAssignedTo(String name);

  /// No description provided for @hubStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String hubStatusLabel(String status);

  /// No description provided for @hubDueOn.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String hubDueOn(String date);

  /// No description provided for @hubActivityLine.
  ///
  /// In en, this message translates to:
  /// **'{actor} {action} {title}'**
  String hubActivityLine(Object action, Object actor, Object title);

  /// No description provided for @membersCountCap.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Member} other{{count} Members}}'**
  String membersCountCap(int count);

  /// No description provided for @profileNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get profileNameLabel;

  /// No description provided for @agoMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{n}m ago'**
  String agoMinutesShort(int n);

  /// No description provided for @agoHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{n}h ago'**
  String agoHoursShort(int n);

  /// No description provided for @agoDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{n}d ago'**
  String agoDaysShort(int n);

  /// No description provided for @hubLowStockShort.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get hubLowStockShort;

  /// No description provided for @hubDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get hubDueToday;

  /// No description provided for @hubDueTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Due tomorrow'**
  String get hubDueTomorrow;

  /// No description provided for @hubShoppingShort.
  ///
  /// In en, this message translates to:
  /// **'Shopping Items'**
  String get hubShoppingShort;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & Settings'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your personal details and household rules'**
  String get profileSubtitle;

  /// No description provided for @householdAdminBadge.
  ///
  /// In en, this message translates to:
  /// **'Household Admin'**
  String get householdAdminBadge;

  /// No description provided for @householdMemberBadge.
  ///
  /// In en, this message translates to:
  /// **'Household Member'**
  String get householdMemberBadge;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @myHouseholdLine.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Member active} other{{count} Members active}} • {role}'**
  String myHouseholdLine(int count, String role);

  /// No description provided for @adminControlsRole.
  ///
  /// In en, this message translates to:
  /// **'Admin controls'**
  String get adminControlsRole;

  /// No description provided for @memberAccessRole.
  ///
  /// In en, this message translates to:
  /// **'Member access'**
  String get memberAccessRole;

  /// No description provided for @manageHousehold.
  ///
  /// In en, this message translates to:
  /// **'Manage Household'**
  String get manageHousehold;

  /// No description provided for @myActivity.
  ///
  /// In en, this message translates to:
  /// **'My Activity'**
  String get myActivity;

  /// No description provided for @liveOverview.
  ///
  /// In en, this message translates to:
  /// **'Live overview'**
  String get liveOverview;

  /// No description provided for @myAssignedTasks.
  ///
  /// In en, this message translates to:
  /// **'My Assigned Tasks'**
  String get myAssignedTasks;

  /// No description provided for @myRequests.
  ///
  /// In en, this message translates to:
  /// **'My Requests'**
  String get myRequests;

  /// No description provided for @myCompletedTasks.
  ///
  /// In en, this message translates to:
  /// **'My Completed Tasks'**
  String get myCompletedTasks;

  /// No description provided for @countActive.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String countActive(int count);

  /// No description provided for @countOpen.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String countOpen(int count);

  /// No description provided for @countDone.
  ///
  /// In en, this message translates to:
  /// **'{count} done'**
  String countDone(int count);

  /// No description provided for @preferencesHeading.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesHeading;

  /// No description provided for @notifSubOn.
  ///
  /// In en, this message translates to:
  /// **'Push & In-App enabled'**
  String get notifSubOn;

  /// No description provided for @notifSubOff.
  ///
  /// In en, this message translates to:
  /// **'Push notifications off'**
  String get notifSubOff;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @languageValue.
  ///
  /// In en, this message translates to:
  /// **'English (US)'**
  String get languageValue;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @appearanceValue.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get appearanceValue;

  /// No description provided for @highContrast.
  ///
  /// In en, this message translates to:
  /// **'High Contrast Mode'**
  String get highContrast;

  /// No description provided for @highContrastOff.
  ///
  /// In en, this message translates to:
  /// **'Standard text rendering'**
  String get highContrastOff;

  /// No description provided for @highContrastOn.
  ///
  /// In en, this message translates to:
  /// **'Bold, high-contrast text'**
  String get highContrastOn;

  /// No description provided for @accountSecurity.
  ///
  /// In en, this message translates to:
  /// **'Account & Security'**
  String get accountSecurity;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @passwordChangedToast.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordChangedToast;

  /// No description provided for @privacySecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get privacySecurity;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'Your data lives in a private database. Only members of your household can see its inventory, tasks, shopping lists and messages. Photos are kept in private storage, and invitation codes are stored only as one-way hashes.'**
  String get privacyBody;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @helpMore.
  ///
  /// In en, this message translates to:
  /// **'Still stuck? Ask your household admin to send a fresh invitation or check your connection and try again.'**
  String get helpMore;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of HomeCircle?'**
  String get signOutTitle;

  /// No description provided for @signOutPre.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access '**
  String get signOutPre;

  /// No description provided for @signOutPost.
  ///
  /// In en, this message translates to:
  /// **' chores, alerts, and pantry inventory.'**
  String get signOutPost;

  /// No description provided for @madeForFamily.
  ///
  /// In en, this message translates to:
  /// **'Made for family harmony'**
  String get madeForFamily;

  /// No description provided for @quickSettings.
  ///
  /// In en, this message translates to:
  /// **'Quick Settings'**
  String get quickSettings;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @taskRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by {name}'**
  String taskRequestedBy(String name);

  /// No description provided for @taskDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Due: {when}'**
  String taskDueLabel(String when);

  /// No description provided for @taskToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get taskToday;

  /// No description provided for @taskTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get taskTomorrow;

  /// No description provided for @taskActionComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark Complete'**
  String get taskActionComplete;

  /// No description provided for @taskActionTake.
  ///
  /// In en, this message translates to:
  /// **'Take Task'**
  String get taskActionTake;

  /// No description provided for @taskActionUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Status'**
  String get taskActionUpdate;

  /// No description provided for @taskNewTask.
  ///
  /// In en, this message translates to:
  /// **'New Task'**
  String get taskNewTask;

  /// No description provided for @taskAllClear.
  ///
  /// In en, this message translates to:
  /// **'All clear for now!'**
  String get taskAllClear;

  /// No description provided for @taskAllClearBody.
  ///
  /// In en, this message translates to:
  /// **'There are no active household tasks or requests. Everything at home is running smoothly.'**
  String get taskAllClearBody;

  /// No description provided for @taskCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'Household is all caught up'**
  String get taskCaughtUp;

  /// No description provided for @taskFilteredEmpty.
  ///
  /// In en, this message translates to:
  /// **'Filtered view empty'**
  String get taskFilteredEmpty;

  /// No description provided for @taskFilteredEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No requests match your current filters.'**
  String get taskFilteredEmptyBody;

  /// No description provided for @taskOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline • Showing cached tasks'**
  String get taskOfflineTitle;

  /// No description provided for @taskCouldntRefresh.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh tasks'**
  String get taskCouldntRefresh;

  /// No description provided for @taskSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get taskSortBy;

  /// No description provided for @taskAssignedToName.
  ///
  /// In en, this message translates to:
  /// **'Assigned to {name}'**
  String taskAssignedToName(String name);

  /// No description provided for @taskKindRepairs.
  ///
  /// In en, this message translates to:
  /// **'Repairs'**
  String get taskKindRepairs;

  /// No description provided for @taskKindChores.
  ///
  /// In en, this message translates to:
  /// **'Chores'**
  String get taskKindChores;

  /// No description provided for @taskDetailsHeading.
  ///
  /// In en, this message translates to:
  /// **'Task Details'**
  String get taskDetailsHeading;

  /// No description provided for @taskCellReported.
  ///
  /// In en, this message translates to:
  /// **'Reported by'**
  String get taskCellReported;

  /// No description provided for @taskCellAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned to'**
  String get taskCellAssigned;

  /// No description provided for @taskCellDue.
  ///
  /// In en, this message translates to:
  /// **'Due by'**
  String get taskCellDue;

  /// No description provided for @taskCellLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get taskCellLocation;

  /// No description provided for @taskTapReassign.
  ///
  /// In en, this message translates to:
  /// **'Tap to reassign'**
  String get taskTapReassign;

  /// No description provided for @taskTapAssign.
  ///
  /// In en, this message translates to:
  /// **'Tap to assign'**
  String get taskTapAssign;

  /// No description provided for @taskUrgentTurnaround.
  ///
  /// In en, this message translates to:
  /// **'Urgent turnaround'**
  String get taskUrgentTurnaround;

  /// No description provided for @taskProgressState.
  ///
  /// In en, this message translates to:
  /// **'Progress State'**
  String get taskProgressState;

  /// No description provided for @taskSynchronized.
  ///
  /// In en, this message translates to:
  /// **'Synchronized'**
  String get taskSynchronized;

  /// No description provided for @taskOfflineShort.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get taskOfflineShort;

  /// No description provided for @taskSegProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get taskSegProgress;

  /// No description provided for @taskSegDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get taskSegDone;

  /// No description provided for @taskMarkCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get taskMarkCompleted;

  /// No description provided for @taskNotifyHint.
  ///
  /// In en, this message translates to:
  /// **'Your household is notified when you complete a request.'**
  String get taskNotifyHint;

  /// No description provided for @taskDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Discussion'**
  String get taskDiscussion;

  /// No description provided for @taskCommentCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 comment} other{{count} comments}}'**
  String taskCommentCount(int count);

  /// No description provided for @taskSharedWithHousehold.
  ///
  /// In en, this message translates to:
  /// **'Shared with household'**
  String get taskSharedWithHousehold;

  /// No description provided for @taskWriteUpdate.
  ///
  /// In en, this message translates to:
  /// **'Write an update...'**
  String get taskWriteUpdate;

  /// No description provided for @taskActivityLog.
  ///
  /// In en, this message translates to:
  /// **'Activity Log'**
  String get taskActivityLog;

  /// No description provided for @taskEventCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 event} other{{count} events}}'**
  String taskEventCount(int count);

  /// No description provided for @taskMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get taskMoreOptions;

  /// No description provided for @taskLoadPhoto.
  ///
  /// In en, this message translates to:
  /// **'Load photo'**
  String get taskLoadPhoto;

  /// No description provided for @taskLocationNone.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get taskLocationNone;

  /// No description provided for @taskFormIntro.
  ///
  /// In en, this message translates to:
  /// **'Let your family know what needs to be done. We\'ll alert the right household member right away!'**
  String get taskFormIntro;

  /// No description provided for @taskStepKind.
  ///
  /// In en, this message translates to:
  /// **'1. What kind of request?'**
  String get taskStepKind;

  /// No description provided for @taskRequiredTag.
  ///
  /// In en, this message translates to:
  /// **'REQUIRED'**
  String get taskRequiredTag;

  /// No description provided for @taskKindShoppingSub.
  ///
  /// In en, this message translates to:
  /// **'Need to buy'**
  String get taskKindShoppingSub;

  /// No description provided for @taskKindRepairSub.
  ///
  /// In en, this message translates to:
  /// **'Needs fixing'**
  String get taskKindRepairSub;

  /// No description provided for @taskKindChoreSub.
  ///
  /// In en, this message translates to:
  /// **'Routine tasks'**
  String get taskKindChoreSub;

  /// No description provided for @taskKindGeneralSub.
  ///
  /// In en, this message translates to:
  /// **'Other family note'**
  String get taskKindGeneralSub;

  /// No description provided for @taskWhatNeeds.
  ///
  /// In en, this message translates to:
  /// **'What needs to be done?'**
  String get taskWhatNeeds;

  /// No description provided for @taskTapEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap to edit'**
  String get taskTapEdit;

  /// No description provided for @taskDescContext.
  ///
  /// In en, this message translates to:
  /// **'Description & Context'**
  String get taskDescContext;

  /// No description provided for @taskDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Repair Diagnostics'**
  String get taskDiagnostics;

  /// No description provided for @taskRepairActive.
  ///
  /// In en, this message translates to:
  /// **'Repair Active'**
  String get taskRepairActive;

  /// No description provided for @taskAffected.
  ///
  /// In en, this message translates to:
  /// **'Affected Item / Room'**
  String get taskAffected;

  /// No description provided for @taskLinkChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get taskLinkChange;

  /// No description provided for @taskLinkPrefix.
  ///
  /// In en, this message translates to:
  /// **'Inventory link: {name}'**
  String taskLinkPrefix(String name);

  /// No description provided for @taskLinkNone.
  ///
  /// In en, this message translates to:
  /// **'Link an inventory item'**
  String get taskLinkNone;

  /// No description provided for @taskPhotoEvidence.
  ///
  /// In en, this message translates to:
  /// **'Photo Evidence'**
  String get taskPhotoEvidence;

  /// No description provided for @taskPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of 1 uploaded'**
  String taskPhotoCount(int count);

  /// No description provided for @taskAddPhotoShort.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get taskAddPhotoShort;

  /// No description provided for @taskMaxSize.
  ///
  /// In en, this message translates to:
  /// **'Max 5MB'**
  String get taskMaxSize;

  /// No description provided for @taskPriorityLevel.
  ///
  /// In en, this message translates to:
  /// **'Priority Level'**
  String get taskPriorityLevel;

  /// No description provided for @taskNeedsFast.
  ///
  /// In en, this message translates to:
  /// **'Needs fast attention'**
  String get taskNeedsFast;

  /// No description provided for @taskAssignResp.
  ///
  /// In en, this message translates to:
  /// **'Assign Responsibility'**
  String get taskAssignResp;

  /// No description provided for @taskWhoHandles.
  ///
  /// In en, this message translates to:
  /// **'Who will handle this?'**
  String get taskWhoHandles;

  /// No description provided for @taskSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Selected'**
  String taskSelectedCount(int count);

  /// No description provided for @taskAnyone.
  ///
  /// In en, this message translates to:
  /// **'Anyone'**
  String get taskAnyone;

  /// No description provided for @taskTargetCompletion.
  ///
  /// In en, this message translates to:
  /// **'Target Completion'**
  String get taskTargetCompletion;

  /// No description provided for @taskPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick date'**
  String get taskPickDate;

  /// No description provided for @taskThisWeekend.
  ///
  /// In en, this message translates to:
  /// **'This Weekend'**
  String get taskThisWeekend;

  /// No description provided for @taskDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved on this device'**
  String get taskDraftSaved;

  /// No description provided for @shoppingTapCheckbox.
  ///
  /// In en, this message translates to:
  /// **'Tap checkbox to mark purchased'**
  String get shoppingTapCheckbox;

  /// No description provided for @shoppingLinkedTo.
  ///
  /// In en, this message translates to:
  /// **'Linked to {name}'**
  String shoppingLinkedTo(String name);

  /// No description provided for @shoppingQuickHint.
  ///
  /// In en, this message translates to:
  /// **'+ Add something to buy...'**
  String get shoppingQuickHint;

  /// No description provided for @shoppingStockNote.
  ///
  /// In en, this message translates to:
  /// **'Purchasing an item notifies the household without auto-updating physical stock until confirmed.'**
  String get shoppingStockNote;

  /// No description provided for @shoppingUndoShort.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get shoppingUndoShort;

  /// No description provided for @shoppingFiltersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get shoppingFiltersTooltip;

  /// No description provided for @shoppingAddItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Shopping Item'**
  String get shoppingAddItemTitle;

  /// No description provided for @shoppingSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to Shopping List'**
  String get shoppingSheetTitle;

  /// No description provided for @shoppingSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What should we replenish next?'**
  String get shoppingSheetSubtitle;

  /// No description provided for @shoppingAutoSuggest.
  ///
  /// In en, this message translates to:
  /// **'Fast auto-suggest'**
  String get shoppingAutoSuggest;

  /// No description provided for @shoppingQtyMeasure.
  ///
  /// In en, this message translates to:
  /// **'Quantity & Measure'**
  String get shoppingQtyMeasure;

  /// No description provided for @shoppingAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get shoppingAmount;

  /// No description provided for @shoppingUrgency.
  ///
  /// In en, this message translates to:
  /// **'Urgency Level'**
  String get shoppingUrgency;

  /// No description provided for @shoppingLinkInventory.
  ///
  /// In en, this message translates to:
  /// **'Link to Inventory'**
  String get shoppingLinkInventory;

  /// No description provided for @shoppingStockHint.
  ///
  /// In en, this message translates to:
  /// **'Asks before updating stock when marked purchased'**
  String get shoppingStockHint;

  /// No description provided for @shoppingAssignedFor.
  ///
  /// In en, this message translates to:
  /// **'Assigned for trip by'**
  String get shoppingAssignedFor;

  /// No description provided for @shoppingFamilyShared.
  ///
  /// In en, this message translates to:
  /// **'Family shared'**
  String get shoppingFamilyShared;

  /// No description provided for @shoppingAddShort.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get shoppingAddShort;

  /// No description provided for @assignSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign Family Member'**
  String get assignSheetTitle;

  /// No description provided for @assignedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Assigned'**
  String assignedCount(int count);

  /// No description provided for @unassignedPool.
  ///
  /// In en, this message translates to:
  /// **'Pool'**
  String get unassignedPool;

  /// No description provided for @resetLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetLabel;

  /// No description provided for @applySelection.
  ///
  /// In en, this message translates to:
  /// **'Apply Selection'**
  String get applySelection;

  /// No description provided for @chatCreateTaskChip.
  ///
  /// In en, this message translates to:
  /// **'+ Create Task'**
  String get chatCreateTaskChip;

  /// No description provided for @chatAddShoppingChip.
  ///
  /// In en, this message translates to:
  /// **'+ Add to Shopping'**
  String get chatAddShoppingChip;

  /// No description provided for @chatViewTask.
  ///
  /// In en, this message translates to:
  /// **'View Task'**
  String get chatViewTask;

  /// No description provided for @chatSharedKind.
  ///
  /// In en, this message translates to:
  /// **'Household {kind} Task'**
  String chatSharedKind(String kind);

  /// No description provided for @hubUpdatesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 update} other{{count} updates}}'**
  String hubUpdatesCount(int count);

  /// No description provided for @hubNewCount.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String hubNewCount(int count);

  /// No description provided for @hubStaySynced.
  ///
  /// In en, this message translates to:
  /// **'Stay updated with home sync'**
  String get hubStaySynced;

  /// No description provided for @hubViewTask.
  ///
  /// In en, this message translates to:
  /// **'View Task'**
  String get hubViewTask;

  /// No description provided for @hubViewShopping.
  ///
  /// In en, this message translates to:
  /// **'View Shopping'**
  String get hubViewShopping;

  /// No description provided for @hubViewItem.
  ///
  /// In en, this message translates to:
  /// **'View Item'**
  String get hubViewItem;

  /// No description provided for @hubViewDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get hubViewDetails;

  /// No description provided for @hubOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open Chat'**
  String get hubOpenChat;

  /// No description provided for @hubPeace.
  ///
  /// In en, this message translates to:
  /// **'Peace of Mind'**
  String get hubPeace;

  /// No description provided for @hubOlderArchives.
  ///
  /// In en, this message translates to:
  /// **'Looking for older archives?'**
  String get hubOlderArchives;

  /// No description provided for @hubHistoryArchive.
  ///
  /// In en, this message translates to:
  /// **'History Archive'**
  String get hubHistoryArchive;

  /// No description provided for @hubAllCount.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String hubAllCount(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
