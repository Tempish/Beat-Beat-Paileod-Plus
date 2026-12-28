package com.google.android.gms.common.data;

import android.database.CharArrayBuffer;
import android.net.Uri;
import com.google.android.gms.internal.ds;
import com.google.android.gms.internal.du;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    protected final DataHolder lb;
    protected final int ld;
    private final int le;

    public b(DataHolder dataHolder, int i) {
        this.lb = (DataHolder) du.f(dataHolder);
        du.n(i >= 0 && i < dataHolder.getCount());
        this.ld = i;
        this.le = dataHolder.t(this.ld);
    }

    protected boolean A(String str) {
        return this.lb.hasNull(str, this.ld, this.le);
    }

    protected void a(String str, CharArrayBuffer charArrayBuffer) {
        this.lb.copyToBuffer(str, this.ld, this.le, charArrayBuffer);
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return ds.equal(Integer.valueOf(bVar.ld), Integer.valueOf(this.ld)) && ds.equal(Integer.valueOf(bVar.le), Integer.valueOf(this.le)) && bVar.lb == this.lb;
    }

    protected boolean getBoolean(String column) {
        return this.lb.getBoolean(column, this.ld, this.le);
    }

    protected byte[] getByteArray(String column) {
        return this.lb.getByteArray(column, this.ld, this.le);
    }

    protected int getInteger(String column) {
        return this.lb.getInteger(column, this.ld, this.le);
    }

    protected long getLong(String column) {
        return this.lb.getLong(column, this.ld, this.le);
    }

    protected String getString(String column) {
        return this.lb.getString(column, this.ld, this.le);
    }

    public int hashCode() {
        return ds.hashCode(Integer.valueOf(this.ld), Integer.valueOf(this.le), this.lb);
    }

    public boolean isDataValid() {
        return !this.lb.isClosed();
    }

    protected Uri z(String str) {
        return this.lb.parseUri(str, this.ld, this.le);
    }
}
