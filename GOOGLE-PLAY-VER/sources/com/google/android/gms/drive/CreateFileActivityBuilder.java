package com.google.android.gms.drive;

import android.content.IntentSender;
import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.drive.internal.CreateFileIntentSenderRequest;
import com.google.android.gms.drive.internal.j;
import com.google.android.gms.internal.du;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class CreateFileActivityBuilder {
    public static final String EXTRA_RESPONSE_DRIVE_ID = "response_drive_id";
    private MetadataChangeSet nY;
    private Contents nZ;
    private String oa;
    private DriveId ob;

    public IntentSender build(GoogleApiClient apiClient) {
        du.c(this.nZ, "Must provide initial contents to CreateFileActivityBuilder.");
        try {
            this.nZ.getParcelFileDescriptor().close();
        } catch (IOException e) {
        }
        this.nZ.close();
        du.a(apiClient.isConnected(), "Client must be connected");
        try {
            return ((j) apiClient.a(Drive.jL)).cu().a(new CreateFileIntentSenderRequest(this.nY.ct(), this.nZ.cq(), this.oa, this.ob));
        } catch (RemoteException e2) {
            throw new RuntimeException("Unable to connect Drive Play Service", e2);
        }
    }

    public CreateFileActivityBuilder setActivityStartFolder(DriveId folder) {
        this.ob = (DriveId) du.f(folder);
        return this;
    }

    public CreateFileActivityBuilder setActivityTitle(String title) {
        this.oa = (String) du.f(title);
        return this;
    }

    public CreateFileActivityBuilder setInitialContents(Contents contents) {
        this.nZ = (Contents) du.f(contents);
        return this;
    }

    public CreateFileActivityBuilder setInitialMetadata(MetadataChangeSet metadataChangeSet) {
        this.nY = (MetadataChangeSet) du.f(metadataChangeSet);
        return this;
    }
}
