package com.google.android.gms.drive;

import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Result;

/* JADX INFO: loaded from: classes.dex */
public interface DriveResource {

    public interface MetadataResult extends Result {
        Metadata getMetadata();
    }

    public interface OnMetadataRetrievedCallback {
        void onMetadataRetrieved(MetadataResult metadataResult);
    }

    public interface OnMetadataUpdatedCallback {
        void onMetadataUpdated(MetadataResult metadataResult);
    }

    DriveId getDriveId();

    PendingResult<MetadataResult, OnMetadataRetrievedCallback> getMetadata(GoogleApiClient googleApiClient);

    PendingResult<MetadataResult, OnMetadataUpdatedCallback> updateMetadata(GoogleApiClient googleApiClient, MetadataChangeSet metadataChangeSet);
}
