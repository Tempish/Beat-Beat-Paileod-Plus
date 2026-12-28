package com.google.android.gms.drive;

import android.content.IntentSender;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.drive.query.Query;

/* JADX INFO: loaded from: classes.dex */
public interface DriveApi {

    public interface ContentsResult extends Result {
        Contents getContents();
    }

    public interface IntentSenderResult extends Result {
        IntentSender getIntentSender();
    }

    public interface MetadataBufferResult extends Result {
        MetadataBuffer getMetadataBuffer();
    }

    public interface OnContentsDiscardedCallback {
        void onContentsDiscarded(Status status);
    }

    public interface OnNewContentsCallback {
        void onNewContents(ContentsResult contentsResult);
    }

    public interface OnSyncFinishCallback {
        void onSyncFinish(Status status);
    }

    PendingResult<Status, OnContentsDiscardedCallback> discardContents(GoogleApiClient googleApiClient, Contents contents);

    DriveFile getFile(GoogleApiClient googleApiClient, DriveId driveId);

    DriveFolder getFolder(GoogleApiClient googleApiClient, DriveId driveId);

    DriveFolder getRootFolder(GoogleApiClient googleApiClient);

    PendingResult<ContentsResult, OnNewContentsCallback> newContents(GoogleApiClient googleApiClient);

    CreateFileActivityBuilder newCreateFileActivityBuilder();

    OpenFileActivityBuilder newOpenFileActivityBuilder();

    PendingResult<MetadataBufferResult, DriveFolder.OnChildrenRetrievedCallback> query(GoogleApiClient googleApiClient, Query query);

    PendingResult<Status, OnSyncFinishCallback> requestSync(GoogleApiClient googleApiClient);
}
