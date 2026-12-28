package com.google.android.gms.common.api;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.util.Pair;
import com.google.android.gms.internal.du;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: com.google.android.gms.common.api.a$a, reason: collision with other inner class name */
    public static abstract class AbstractC0002a<R extends Result, C, A extends Api.a> implements GoogleApiClient.a<A>, PendingResult<R, C>, c<R> {
        private final Api.b<A> ks;
        private R ky;
        private boolean kz;
        private final Object kt = new Object();
        private final CountDownLatch kv = new CountDownLatch(1);
        private final ArrayList<PendingResult.a> kw = new ArrayList<>();
        private final ArrayList<C> kx = new ArrayList<>();
        private final b<R, C> ku = (b<R, C>) new b<R, C>() { // from class: com.google.android.gms.common.api.a.a.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // com.google.android.gms.common.api.a.b
            public void a(C c, R r) {
                AbstractC0002a.this.a(c, r);
            }
        };

        public AbstractC0002a(Api.b<A> bVar) {
            this.ks = bVar;
        }

        private void aX() {
            if (this.ky == null || !(this.ky instanceof Releasable)) {
                return;
            }
            ((Releasable) this.ky).release();
        }

        @Override // com.google.android.gms.common.api.GoogleApiClient.a
        public final void a(A a) {
            b(a);
        }

        @Override // com.google.android.gms.common.api.a.c
        public final void a(R r) {
            du.a(!isReady(), "Results have already been reported.");
            synchronized (this.kt) {
                this.ky = r;
                this.kv.countDown();
                if (!this.kz) {
                    Iterator<C> it = this.kx.iterator();
                    while (it.hasNext()) {
                        this.ku.b(it.next(), this.ky);
                    }
                }
                Iterator<PendingResult.a> it2 = this.kw.iterator();
                while (it2.hasNext()) {
                    it2.next().c(this.ky.getStatus());
                }
                this.kx.clear();
                this.kw.clear();
                if (this.kz) {
                    aX();
                }
            }
        }

        protected abstract void a(C c, R r);

        @Override // com.google.android.gms.common.api.GoogleApiClient.a
        public final Api.b<A> aV() {
            return this.ks;
        }

        @Override // com.google.android.gms.common.api.PendingResult
        public final void addResultCallback(C callback) {
            synchronized (this.kt) {
                if (!isReady()) {
                    this.kx.add(callback);
                } else if (!this.kz) {
                    this.ku.b(callback, this.ky);
                }
            }
        }

        @Override // com.google.android.gms.common.api.PendingResult
        public final R await() {
            du.a(!this.kz, "Results have already been released.");
            try {
                this.kv.await();
            } catch (InterruptedException e) {
                a((Result) b(Status.kX));
            }
            du.a(isReady(), "Result is not ready.");
            return this.ky;
        }

        @Override // com.google.android.gms.common.api.PendingResult
        public final R await(long time, TimeUnit units) {
            du.a(!this.kz, "Results have already been released.");
            try {
                if (!this.kv.await(time, units)) {
                    a((Result) b(Status.kY));
                }
            } catch (InterruptedException e) {
                a((Result) b(Status.kX));
            }
            du.a(isReady(), "Result is not ready.");
            return this.ky;
        }

        protected abstract void b(A a);

        public final boolean isReady() {
            return this.kv.getCount() == 0;
        }

        @Override // com.google.android.gms.common.api.PendingResult, com.google.android.gms.common.api.Releasable
        public final void release() {
            synchronized (this.kt) {
                this.kz = true;
                aX();
            }
        }
    }

    static abstract class b<R, C> extends Handler {
        public b() {
            this(Looper.getMainLooper());
        }

        public b(Looper looper) {
            super(looper);
        }

        protected abstract void a(C c, R r);

        public void b(C c, R r) {
            sendMessage(obtainMessage(1, new Pair(c, r)));
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.os.Handler
        public void handleMessage(Message msg) {
            switch (msg.what) {
                case 1:
                    Pair pair = (Pair) msg.obj;
                    a(pair.first, pair.second);
                    break;
                default:
                    Log.wtf("GoogleApi", "Don't know how to handle this message.");
                    break;
            }
        }
    }

    public interface c<R> {
        void a(R r);
    }
}
