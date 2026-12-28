package com.google.android.gms.maps;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.google.android.gms.common.GooglePlayServicesNotAvailableException;
import com.google.android.gms.dynamic.LifecycleDelegate;
import com.google.android.gms.dynamic.c;
import com.google.android.gms.dynamic.d;
import com.google.android.gms.internal.du;
import com.google.android.gms.maps.internal.IMapViewDelegate;
import com.google.android.gms.maps.internal.q;
import com.google.android.gms.maps.model.RuntimeRemoteException;

/* JADX INFO: loaded from: classes.dex */
public class MapView extends FrameLayout {
    private GoogleMap xQ;
    private final b xU;

    static class a implements LifecycleDelegate {
        private final ViewGroup xV;
        private final IMapViewDelegate xW;
        private View xX;

        public a(ViewGroup viewGroup, IMapViewDelegate iMapViewDelegate) {
            this.xW = (IMapViewDelegate) du.f(iMapViewDelegate);
            this.xV = (ViewGroup) du.f(viewGroup);
        }

        public IMapViewDelegate ec() {
            return this.xW;
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onCreate(Bundle savedInstanceState) {
            try {
                this.xW.onCreate(savedInstanceState);
                this.xX = (View) c.b(this.xW.getView());
                this.xV.removeAllViews();
                this.xV.addView(this.xX);
            } catch (RemoteException e) {
                throw new RuntimeRemoteException(e);
            }
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
            throw new UnsupportedOperationException("onCreateView not allowed on MapViewDelegate");
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onDestroy() {
            try {
                this.xW.onDestroy();
            } catch (RemoteException e) {
                throw new RuntimeRemoteException(e);
            }
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onDestroyView() {
            throw new UnsupportedOperationException("onDestroyView not allowed on MapViewDelegate");
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onInflate(Activity activity, Bundle attrs, Bundle savedInstanceState) {
            throw new UnsupportedOperationException("onInflate not allowed on MapViewDelegate");
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onLowMemory() {
            try {
                this.xW.onLowMemory();
            } catch (RemoteException e) {
                throw new RuntimeRemoteException(e);
            }
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onPause() {
            try {
                this.xW.onPause();
            } catch (RemoteException e) {
                throw new RuntimeRemoteException(e);
            }
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onResume() {
            try {
                this.xW.onResume();
            } catch (RemoteException e) {
                throw new RuntimeRemoteException(e);
            }
        }

        @Override // com.google.android.gms.dynamic.LifecycleDelegate
        public void onSaveInstanceState(Bundle outState) {
            try {
                this.xW.onSaveInstanceState(outState);
            } catch (RemoteException e) {
                throw new RuntimeRemoteException(e);
            }
        }
    }

    static class b extends com.google.android.gms.dynamic.a<a> {
        private final Context mContext;
        protected d<a> xT;
        private final ViewGroup xY;
        private final GoogleMapOptions xZ;

        b(ViewGroup viewGroup, Context context, GoogleMapOptions googleMapOptions) {
            this.xY = viewGroup;
            this.mContext = context;
            this.xZ = googleMapOptions;
        }

        @Override // com.google.android.gms.dynamic.a
        protected void a(d<a> dVar) {
            this.xT = dVar;
            eb();
        }

        public void eb() {
            if (this.xT == null || cG() != null) {
                return;
            }
            try {
                this.xT.a(new a(this.xY, q.u(this.mContext).a(c.h(this.mContext), this.xZ)));
            } catch (RemoteException e) {
                throw new RuntimeRemoteException(e);
            } catch (GooglePlayServicesNotAvailableException e2) {
            }
        }
    }

    public MapView(Context context) {
        super(context);
        this.xU = new b(this, context, null);
    }

    public MapView(Context context, AttributeSet attrs) {
        super(context, attrs);
        this.xU = new b(this, context, GoogleMapOptions.createFromAttributes(context, attrs));
    }

    public MapView(Context context, AttributeSet attrs, int defStyle) {
        super(context, attrs, defStyle);
        this.xU = new b(this, context, GoogleMapOptions.createFromAttributes(context, attrs));
    }

    public MapView(Context context, GoogleMapOptions options) {
        super(context);
        this.xU = new b(this, context, options);
    }

    public final GoogleMap getMap() {
        if (this.xQ != null) {
            return this.xQ;
        }
        this.xU.eb();
        if (this.xU.cG() == null) {
            return null;
        }
        try {
            this.xQ = new GoogleMap(this.xU.cG().ec().getMap());
            return this.xQ;
        } catch (RemoteException e) {
            throw new RuntimeRemoteException(e);
        }
    }

    public final void onCreate(Bundle savedInstanceState) {
        this.xU.onCreate(savedInstanceState);
        if (this.xU.cG() == null) {
            this.xU.a(this);
        }
    }

    public final void onDestroy() {
        this.xU.onDestroy();
    }

    public final void onLowMemory() {
        this.xU.onLowMemory();
    }

    public final void onPause() {
        this.xU.onPause();
    }

    public final void onResume() {
        this.xU.onResume();
    }

    public final void onSaveInstanceState(Bundle outState) {
        this.xU.onSaveInstanceState(outState);
    }
}
