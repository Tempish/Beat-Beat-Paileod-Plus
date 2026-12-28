package com.google.android.gms.common.data;

import android.os.Bundle;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class DataBuffer<T> implements Iterable<T> {
    protected final DataHolder lb;

    protected DataBuffer(DataHolder dataHolder) {
        this.lb = dataHolder;
        if (this.lb != null) {
            this.lb.c(this);
        }
    }

    public void close() {
        if (this.lb != null) {
            this.lb.close();
        }
    }

    public int describeContents() {
        return 0;
    }

    public abstract T get(int i);

    public int getCount() {
        if (this.lb == null) {
            return 0;
        }
        return this.lb.getCount();
    }

    public Bundle getMetadata() {
        return this.lb.getMetadata();
    }

    public boolean isClosed() {
        if (this.lb == null) {
            return true;
        }
        return this.lb.isClosed();
    }

    @Override // java.lang.Iterable
    public Iterator<T> iterator() {
        return new a(this);
    }
}
