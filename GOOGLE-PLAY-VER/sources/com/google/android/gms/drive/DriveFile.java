package com.google.android.gms.drive;

import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public interface DriveFile extends DriveResource {
    public static final int MODE_READ_ONLY = 268435456;
    public static final int MODE_READ_WRITE = 805306368;
    public static final int MODE_WRITE_ONLY = 536870912;

    public interface DownloadProgressListener {
        void onProgress(long j, long j2);
    }

    public interface OnContentsClosedCallback {
        void onClose(Status status);
    }

    public interface OnContentsOpenedCallback {
        void onOpen(DriveApi.ContentsResult contentsResult);
    }

    PendingResult<Status, OnContentsClosedCallback> commitAndCloseContents(GoogleApiClient googleApiClient, Contents contents);

    PendingResult<Status, DriveApi.OnContentsDiscardedCallback> discardContents(GoogleApiClient googleApiClient, Contents contents);

    PendingResult<DriveApi.ContentsResult, OnContentsOpenedCallback> openContents(GoogleApiClient googleApiClient, int i, DownloadProgressListener downloadProgressListener);
}
