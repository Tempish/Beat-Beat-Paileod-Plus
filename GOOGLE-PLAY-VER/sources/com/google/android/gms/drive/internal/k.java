package com.google.android.gms.drive.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.drive.Contents;
import com.google.android.gms.drive.Drive;
import com.google.android.gms.drive.DriveApi;
import com.google.android.gms.drive.DriveFile;
import com.google.android.gms.drive.DriveId;

/* JADX INFO: loaded from: classes.dex */
public class k extends m implements DriveFile {

    private abstract class a extends i<Status, DriveFile.OnContentsClosedCallback> {
        private a() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.google.android.gms.common.api.a.AbstractC0002a
        public void a(DriveFile.OnContentsClosedCallback onContentsClosedCallback, Status status) {
            onContentsClosedCallback.onClose(status);
        }

        @Override // com.google.android.gms.common.api.PendingResult
        /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
        public Status b(Status status) {
            return status;
        }
    }

    private static class b extends com.google.android.gms.drive.internal.a {
        private final com.google.android.gms.common.api.a.c<DriveApi.ContentsResult> jN;
        private final DriveFile.DownloadProgressListener oy;

        public b(com.google.android.gms.common.api.a.c<DriveApi.ContentsResult> cVar, DriveFile.DownloadProgressListener downloadProgressListener) {
            this.jN = cVar;
            this.oy = downloadProgressListener;
        }

        @Override // com.google.android.gms.drive.internal.a, com.google.android.gms.drive.internal.p
        public void a(OnContentsResponse onContentsResponse) throws RemoteException {
            this.jN.a(new h.a(Status.kW, onContentsResponse.cx()));
        }

        @Override // com.google.android.gms.drive.internal.a, com.google.android.gms.drive.internal.p
        public void a(OnDownloadProgressResponse onDownloadProgressResponse) throws RemoteException {
            if (this.oy != null) {
                this.oy.onProgress(onDownloadProgressResponse.cy(), onDownloadProgressResponse.cz());
            }
        }

        @Override // com.google.android.gms.drive.internal.a, com.google.android.gms.drive.internal.p
        public void d(Status status) throws RemoteException {
            this.jN.a(new h.a(status, null));
        }
    }

    private abstract class c extends i<DriveApi.ContentsResult, DriveFile.OnContentsOpenedCallback> {
        private c() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.google.android.gms.common.api.a.AbstractC0002a
        public void a(DriveFile.OnContentsOpenedCallback onContentsOpenedCallback, DriveApi.ContentsResult contentsResult) {
            onContentsOpenedCallback.onOpen(contentsResult);
        }

        @Override // com.google.android.gms.common.api.PendingResult
        /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
        public DriveApi.ContentsResult b(Status status) {
            return new h.a(status, null);
        }
    }

    public k(DriveId driveId) {
        super(driveId);
    }

    @Override // com.google.android.gms.drive.DriveFile
    public PendingResult<Status, DriveFile.OnContentsClosedCallback> commitAndCloseContents(GoogleApiClient apiClient, final Contents contents) {
        if (contents == null) {
            throw new IllegalArgumentException("Contents must be provided.");
        }
        return apiClient.b(new a() { // from class: com.google.android.gms.drive.internal.k.2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super();
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.android.gms.common.api.a.AbstractC0002a
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void b(j jVar) {
                try {
                    contents.close();
                    jVar.cu().a(new CloseContentsRequest(contents, true), new z(this));
                } catch (RemoteException e) {
                    a(new Status(8, e.getLocalizedMessage(), null));
                }
            }
        });
    }

    @Override // com.google.android.gms.drive.DriveFile
    public PendingResult<Status, DriveApi.OnContentsDiscardedCallback> discardContents(GoogleApiClient apiClient, Contents contents) {
        return Drive.DriveApi.discardContents(apiClient, contents);
    }

    @Override // com.google.android.gms.drive.DriveFile
    public PendingResult<DriveApi.ContentsResult, DriveFile.OnContentsOpenedCallback> openContents(GoogleApiClient apiClient, final int mode, final DriveFile.DownloadProgressListener listener) {
        if (mode == 268435456 || mode == 536870912 || mode == 805306368) {
            return apiClient.a(new c() { // from class: com.google.android.gms.drive.internal.k.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super();
                }

                /* JADX INFO: Access modifiers changed from: protected */
                @Override // com.google.android.gms.common.api.a.AbstractC0002a
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public void b(j jVar) {
                    try {
                        jVar.cu().a(new OpenContentsRequest(k.this.getDriveId(), mode), new b(this, listener));
                    } catch (RemoteException e) {
                        a(new h.a(new Status(8, e.getLocalizedMessage(), null), null));
                    }
                }
            });
        }
        throw new IllegalArgumentException("Invalid mode provided.");
    }
}
