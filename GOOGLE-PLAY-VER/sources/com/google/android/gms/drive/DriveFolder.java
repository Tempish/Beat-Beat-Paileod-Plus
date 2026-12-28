package com.google.android.gms.drive;

import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.drive.query.Query;

/* JADX INFO: loaded from: classes.dex */
public interface DriveFolder extends DriveResource {
    public static final String MIME_TYPE = "application/vnd.google-apps.folder";

    public interface DriveFileResult extends Result {
        DriveFile getDriveFile();
    }

    public interface DriveFolderResult extends Result {
        DriveFolder getDriveFolder();
    }

    public interface OnChildrenRetrievedCallback {
        void onChildrenRetrieved(DriveApi.MetadataBufferResult metadataBufferResult);
    }

    public interface OnCreateFileCallback {
        void onCreateFile(DriveFileResult driveFileResult);
    }

    public interface OnCreateFolderCallback {
        void onCreateFolder(DriveFolderResult driveFolderResult);
    }

    PendingResult<DriveFileResult, OnCreateFileCallback> createFile(GoogleApiClient googleApiClient, MetadataChangeSet metadataChangeSet, Contents contents);

    PendingResult<DriveFolderResult, OnCreateFolderCallback> createFolder(GoogleApiClient googleApiClient, MetadataChangeSet metadataChangeSet);

    PendingResult<DriveApi.MetadataBufferResult, OnChildrenRetrievedCallback> listChildren(GoogleApiClient googleApiClient);

    PendingResult<DriveApi.MetadataBufferResult, OnChildrenRetrievedCallback> queryChildren(GoogleApiClient googleApiClient, Query query);
}
