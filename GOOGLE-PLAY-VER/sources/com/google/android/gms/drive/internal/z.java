package com.google.android.gms.drive.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.Status;

/* JADX INFO: loaded from: classes.dex */
public class z extends a {
    private final com.google.android.gms.common.api.a.c<Status> jN;

    public z(com.google.android.gms.common.api.a.c<Status> cVar) {
        this.jN = cVar;
    }

    @Override // com.google.android.gms.drive.internal.a, com.google.android.gms.drive.internal.p
    public void d(Status status) throws RemoteException {
        this.jN.a(status);
    }

    @Override // com.google.android.gms.drive.internal.a, com.google.android.gms.drive.internal.p
    public void onSuccess() throws RemoteException {
        this.jN.a(Status.kW);
    }
}
