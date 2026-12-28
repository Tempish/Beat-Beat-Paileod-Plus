package com.google.android.gms.internal;

import android.content.Context;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.appstate.AppStateBuffer;
import com.google.android.gms.common.GooglePlayServicesClient;
import com.google.android.gms.common.GooglePlayServicesUtil;
import com.google.android.gms.common.Scopes;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.data.DataHolder;

/* JADX INFO: loaded from: classes.dex */
public final class db extends dk<dd> {
    private final String jD;

    final class a extends da {
        private final com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.InterfaceC0001b> jN;

        public a(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.InterfaceC0001b> cVar) {
            this.jN = (com.google.android.gms.common.api.a.c) du.c(cVar, "Result holder must not be null");
        }

        @Override // com.google.android.gms.internal.da, com.google.android.gms.internal.dc
        public void onStateDeleted(int statusCode, int stateKey) {
            db.this.a(db.this.new b(this.jN, new Status(statusCode), stateKey));
        }
    }

    final class b extends dk<dd>.b<com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.InterfaceC0001b>> implements com.google.android.gms.appstate.b.InterfaceC0001b {
        private final Status jP;
        private final int jQ;

        public b(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.InterfaceC0001b> cVar, Status status, int i) {
            super(cVar);
            this.jP = status;
            this.jQ = i;
        }

        @Override // com.google.android.gms.appstate.b.InterfaceC0001b
        public int aK() {
            return this.jQ;
        }

        @Override // com.google.android.gms.internal.dk.b
        protected void aQ() {
        }

        @Override // com.google.android.gms.internal.dk.b
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public void b(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.InterfaceC0001b> cVar) {
            cVar.a(this);
        }

        @Override // com.google.android.gms.common.api.Result
        public Status getStatus() {
            return this.jP;
        }
    }

    final class c extends da {
        private final com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.c> jN;

        public c(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.c> cVar) {
            this.jN = (com.google.android.gms.common.api.a.c) du.c(cVar, "Result holder must not be null");
        }

        @Override // com.google.android.gms.internal.da, com.google.android.gms.internal.dc
        public void a(DataHolder dataHolder) {
            db.this.a(db.this.new d(this.jN, new Status(dataHolder.getStatusCode()), dataHolder));
        }
    }

    final class d extends dk<dd>.c<com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.c>> implements com.google.android.gms.appstate.b.c {
        private final Status jP;
        private final AppStateBuffer jR;

        public d(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.c> cVar, Status status, DataHolder dataHolder) {
            super(cVar, dataHolder);
            this.jP = status;
            this.jR = new AppStateBuffer(dataHolder);
        }

        @Override // com.google.android.gms.internal.dk.c
        public void a(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.c> cVar, DataHolder dataHolder) {
            cVar.a(this);
        }

        @Override // com.google.android.gms.appstate.b.c
        public AppStateBuffer aN() {
            return this.jR;
        }

        @Override // com.google.android.gms.common.api.Result
        public Status getStatus() {
            return this.jP;
        }

        @Override // com.google.android.gms.common.api.Releasable
        public void release() {
            if (this.jR != null) {
                this.jR.close();
            }
        }
    }

    final class e extends da {
        private final com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e> jN;

        public e(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e> cVar) {
            this.jN = (com.google.android.gms.common.api.a.c) du.c(cVar, "Result holder must not be null");
        }

        @Override // com.google.android.gms.internal.da, com.google.android.gms.internal.dc
        public void a(int i, DataHolder dataHolder) {
            db.this.a(db.this.new f(this.jN, i, dataHolder));
        }
    }

    final class f extends dk<dd>.c<com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e>> implements com.google.android.gms.appstate.b.a, com.google.android.gms.appstate.b.d, com.google.android.gms.appstate.b.e {
        private final Status jP;
        private final int jQ;
        private final AppStateBuffer jR;

        public f(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e> cVar, int i, DataHolder dataHolder) {
            super(cVar, dataHolder);
            this.jQ = i;
            this.jP = new Status(dataHolder.getStatusCode());
            this.jR = new AppStateBuffer(dataHolder);
        }

        private boolean aR() {
            return this.jP.getStatusCode() == 2000;
        }

        @Override // com.google.android.gms.internal.dk.c
        public void a(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e> cVar, DataHolder dataHolder) {
            cVar.a(this);
        }

        @Override // com.google.android.gms.appstate.b.a, com.google.android.gms.appstate.b.d
        public int aK() {
            return this.jQ;
        }

        @Override // com.google.android.gms.appstate.b.a
        public String aL() {
            if (this.jR.getCount() == 0) {
                return null;
            }
            return this.jR.get(0).getConflictVersion();
        }

        @Override // com.google.android.gms.appstate.b.a
        public byte[] aM() {
            if (this.jR.getCount() == 0) {
                return null;
            }
            return this.jR.get(0).getConflictData();
        }

        @Override // com.google.android.gms.appstate.b.e
        public com.google.android.gms.appstate.b.d aO() {
            if (aR()) {
                return null;
            }
            return this;
        }

        @Override // com.google.android.gms.appstate.b.e
        public com.google.android.gms.appstate.b.a aP() {
            if (aR()) {
                return this;
            }
            return null;
        }

        @Override // com.google.android.gms.appstate.b.a, com.google.android.gms.appstate.b.d
        public byte[] getLocalData() {
            if (this.jR.getCount() == 0) {
                return null;
            }
            return this.jR.get(0).getLocalData();
        }

        @Override // com.google.android.gms.common.api.Result
        public Status getStatus() {
            return this.jP;
        }

        @Override // com.google.android.gms.common.api.Releasable
        public void release() {
            if (this.jR != null) {
                this.jR.close();
            }
        }
    }

    final class g extends da {
        com.google.android.gms.common.api.a.c<Status> jN;

        public g(com.google.android.gms.common.api.a.c<Status> cVar) {
            this.jN = (com.google.android.gms.common.api.a.c) du.c(cVar, "Holder must not be null");
        }

        @Override // com.google.android.gms.internal.da, com.google.android.gms.internal.dc
        public void onSignOutComplete() {
            db.this.a(db.this.new h(this.jN, new Status(0)));
        }
    }

    final class h extends dk<dd>.b<com.google.android.gms.common.api.a.c<Status>> {
        private final Status jP;

        public h(com.google.android.gms.common.api.a.c<Status> cVar, Status status) {
            super(cVar);
            this.jP = status;
        }

        @Override // com.google.android.gms.internal.dk.b
        protected void aQ() {
        }

        @Override // com.google.android.gms.internal.dk.b
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public void b(com.google.android.gms.common.api.a.c<Status> cVar) {
            cVar.a(this.jP);
        }
    }

    public db(Context context, GooglePlayServicesClient.ConnectionCallbacks connectionCallbacks, GooglePlayServicesClient.OnConnectionFailedListener onConnectionFailedListener, String str, String[] strArr) {
        super(context, connectionCallbacks, onConnectionFailedListener, strArr);
        this.jD = (String) du.f(str);
    }

    public void a(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.c> cVar) {
        try {
            bC().a(new c(cVar));
        } catch (RemoteException e2) {
            Log.w("AppStateClient", "service died");
        }
    }

    public void a(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.InterfaceC0001b> cVar, int i) {
        try {
            bC().b(new a(cVar), i);
        } catch (RemoteException e2) {
            Log.w("AppStateClient", "service died");
        }
    }

    public void a(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e> cVar, int i, String str, byte[] bArr) {
        try {
            bC().a(new e(cVar), i, str, bArr);
        } catch (RemoteException e2) {
            Log.w("AppStateClient", "service died");
        }
    }

    public void a(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e> cVar, int i, byte[] bArr) {
        e eVar;
        if (cVar == null) {
            eVar = null;
        } else {
            try {
                eVar = new e(cVar);
            } catch (RemoteException e2) {
                Log.w("AppStateClient", "service died");
                return;
            }
        }
        bC().a(eVar, i, bArr);
    }

    @Override // com.google.android.gms.internal.dk
    protected void a(dq dqVar, dk.d dVar) throws RemoteException {
        dqVar.a(dVar, GooglePlayServicesUtil.GOOGLE_PLAY_SERVICES_VERSION_CODE, getContext().getPackageName(), this.jD, bA());
    }

    @Override // com.google.android.gms.internal.dk
    protected void a(String... strArr) {
        boolean z = false;
        for (String str : strArr) {
            if (str.equals(Scopes.APP_STATE)) {
                z = true;
            }
        }
        du.a(z, String.format("App State APIs requires %s to function.", Scopes.APP_STATE));
    }

    @Override // com.google.android.gms.internal.dk
    protected String am() {
        return "com.google.android.gms.appstate.service.START";
    }

    @Override // com.google.android.gms.internal.dk
    protected String an() {
        return "com.google.android.gms.appstate.internal.IAppStateService";
    }

    public void b(com.google.android.gms.common.api.a.c<Status> cVar) {
        try {
            bC().b(new g(cVar));
        } catch (RemoteException e2) {
            Log.w("AppStateClient", "service died");
        }
    }

    public void b(com.google.android.gms.common.api.a.c<com.google.android.gms.appstate.b.e> cVar, int i) {
        try {
            bC().a(new e(cVar), i);
        } catch (RemoteException e2) {
            Log.w("AppStateClient", "service died");
        }
    }

    public int getMaxNumKeys() {
        try {
            return bC().getMaxNumKeys();
        } catch (RemoteException e2) {
            Log.w("AppStateClient", "service died");
            return 2;
        }
    }

    public int getMaxStateSize() {
        try {
            return bC().getMaxStateSize();
        } catch (RemoteException e2) {
            Log.w("AppStateClient", "service died");
            return 2;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.dk
    /* JADX INFO: renamed from: r, reason: merged with bridge method [inline-methods] */
    public dd p(IBinder iBinder) {
        return dd.a.t(iBinder);
    }
}
