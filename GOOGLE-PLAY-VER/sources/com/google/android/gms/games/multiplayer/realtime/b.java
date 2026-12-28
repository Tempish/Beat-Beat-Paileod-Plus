package com.google.android.gms.games.multiplayer.realtime;

import com.google.android.gms.common.data.DataHolder;

/* JADX INFO: loaded from: classes.dex */
public final class b extends com.google.android.gms.common.data.d<Room> {
    public b(DataHolder dataHolder) {
        super(dataHolder);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.common.data.d
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Room a(int i, int i2) {
        return new d(this.lb, i, i2);
    }

    @Override // com.google.android.gms.common.data.d
    protected String getPrimaryDataMarkerColumn() {
        return "external_match_id";
    }
}
