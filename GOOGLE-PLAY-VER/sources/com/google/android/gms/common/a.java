package com.google.android.gms.common;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: loaded from: classes.dex */
public class a implements ServiceConnection {
    boolean jX = false;
    private final BlockingQueue<IBinder> jY = new LinkedBlockingQueue();

    public IBinder aS() throws InterruptedException {
        if (this.jX) {
            throw new IllegalStateException();
        }
        this.jX = true;
        return this.jY.take();
    }

    @Override // android.content.ServiceConnection
    public void onServiceConnected(ComponentName name, IBinder service) {
        try {
            this.jY.put(service);
        } catch (InterruptedException e) {
        }
    }

    @Override // android.content.ServiceConnection
    public void onServiceDisconnected(ComponentName name) {
    }
}
