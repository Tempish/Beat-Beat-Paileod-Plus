package com.google.android.gms.common.api;

import android.content.Context;
import com.google.android.gms.internal.dh;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class Api {
    private final b<?> kq;
    private final ArrayList<Scope> kr;

    public interface a {
        void connect();

        void disconnect();
    }

    public interface b<T extends a> {
        T b(Context context, dh dhVar, GoogleApiClient.ApiOptions apiOptions, GoogleApiClient.ConnectionCallbacks connectionCallbacks, GoogleApiClient.OnConnectionFailedListener onConnectionFailedListener);

        int getPriority();
    }

    public Api(b<?> ClientBuilder, Scope... impliedScopes) {
        this.kq = ClientBuilder;
        this.kr = new ArrayList<>(Arrays.asList(impliedScopes));
    }

    public b<?> aV() {
        return this.kq;
    }

    public List<Scope> aW() {
        return this.kr;
    }
}
