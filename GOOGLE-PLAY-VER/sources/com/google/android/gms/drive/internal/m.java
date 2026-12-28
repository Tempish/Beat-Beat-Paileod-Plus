package com.google.android.gms.drive.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.drive.DriveId;
import com.google.android.gms.drive.DriveResource;
import com.google.android.gms.drive.Metadata;
import com.google.android.gms.drive.MetadataChangeSet;

/* JADX INFO: loaded from: classes.dex */
public class m implements DriveResource {
    private final DriveId nV;

    private abstract class a extends i<DriveResource.MetadataResult, DriveResource.OnMetadataRetrievedCallback> {
        private a() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.google.android.gms.common.api.a.AbstractC0002a
        public void a(DriveResource.OnMetadataRetrievedCallback onMetadataRetrievedCallback, DriveResource.MetadataResult metadataResult) {
            onMetadataRetrievedCallback.onMetadataRetrieved(metadataResult);
        }

        @Override // com.google.android.gms.common.api.PendingResult
        /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
        public DriveResource.MetadataResult b(Status status) {
            return new c(status, null);
        }
    }

    private static class b extends com.google.android.gms.drive.internal.a {
        private final com.google.android.gms.common.api.a.c<DriveResource.MetadataResult> jN;

        public b(com.google.android.gms.common.api.a.c<DriveResource.MetadataResult> cVar) {
            this.jN = cVar;
        }

        @Override // com.google.android.gms.drive.internal.a, com.google.android.gms.drive.internal.p
        public void a(OnMetadataResponse onMetadataResponse) throws RemoteException {
            this.jN.a(new c(Status.kW, new g(onMetadataResponse.cB())));
        }

        @Override // com.google.android.gms.drive.internal.a, com.google.android.gms.drive.internal.p
        public void d(Status status) throws RemoteException {
            this.jN.a(new c(status, null));
        }
    }

    private static class c implements DriveResource.MetadataResult {
        private final Status jP;
        private final Metadata oE;

        public c(Status status, Metadata metadata) {
            this.jP = status;
            this.oE = metadata;
        }

        @Override // com.google.android.gms.drive.DriveResource.MetadataResult
        public Metadata getMetadata() {
            return this.oE;
        }

        @Override // com.google.android.gms.common.api.Result
        public Status getStatus() {
            return this.jP;
        }
    }

    private abstract class d extends i<DriveResource.MetadataResult, DriveResource.OnMetadataUpdatedCallback> {
        private d() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.google.android.gms.common.api.a.AbstractC0002a
        public void a(DriveResource.OnMetadataUpdatedCallback onMetadataUpdatedCallback, DriveResource.MetadataResult metadataResult) {
            onMetadataUpdatedCallback.onMetadataUpdated(metadataResult);
        }

        @Override // com.google.android.gms.common.api.PendingResult
        /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
        public DriveResource.MetadataResult b(Status status) {
            return new c(status, null);
        }
    }

    public m(DriveId driveId) {
        this.nV = driveId;
    }

    @Override // com.google.android.gms.drive.DriveResource
    public DriveId getDriveId() {
        return this.nV;
    }

    @Override // com.google.android.gms.drive.DriveResource
    public PendingResult<DriveResource.MetadataResult, DriveResource.OnMetadataRetrievedCallback> getMetadata(GoogleApiClient apiClient) {
        return apiClient.a(new a() { // from class: com.google.android.gms.drive.internal.m.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.android.gms.common.api.a.AbstractC0002a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void b(j jVar) {
                try {
                    jVar.cu().a(new GetMetadataRequest(m.this.nV), new b(this));
                } catch (RemoteException e) {
                    a(new c(new Status(8, e.getLocalizedMessage(), null), null));
                }
            }
        });
    }

    @Override // com.google.android.gms.drive.DriveResource
    public PendingResult<DriveResource.MetadataResult, DriveResource.OnMetadataUpdatedCallback> updateMetadata(GoogleApiClient apiClient, final MetadataChangeSet changeSet) {
        if (changeSet == null) {
            throw new IllegalArgumentException("ChangeSet must be provided.");
        }
        return apiClient.b(new d() { // from class: com.google.android.gms.drive.internal.m.2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super();
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.android.gms.common.api.a.AbstractC0002a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void b(j jVar) {
                try {
                    jVar.cu().a(new UpdateMetadataRequest(m.this.nV, changeSet.ct()), new b(this));
                } catch (RemoteException e) {
                    a(new c(new Status(8, e.getLocalizedMessage(), null), null));
                }
            }
        });
    }
}
