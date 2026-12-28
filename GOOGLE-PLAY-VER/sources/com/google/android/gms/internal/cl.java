package com.google.android.gms.internal;

/* JADX INFO: loaded from: classes.dex */
public abstract class cl {
    private final Runnable ep = new Runnable() { // from class: com.google.android.gms.internal.cl.1
        @Override // java.lang.Runnable
        public final void run() {
            cl.this.it = Thread.currentThread();
            cl.this.ai();
        }
    };
    private volatile Thread it;

    public abstract void ai();

    public final void cancel() {
        onStop();
        if (this.it != null) {
            this.it.interrupt();
        }
    }

    public abstract void onStop();

    public final void start() {
        cm.execute(this.ep);
    }
}
