package com.google.android.gms.games.leaderboard;

import com.google.android.gms.common.data.DataHolder;

/* JADX INFO: loaded from: classes.dex */
public final class LeaderboardBuffer extends com.google.android.gms.common.data.d<Leaderboard> {
    public LeaderboardBuffer(DataHolder dataHolder) {
        super(dataHolder);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.common.data.d
    /* JADX INFO: renamed from: getEntry, reason: merged with bridge method [inline-methods] */
    public Leaderboard a(int rowIndex, int numChildren) {
        return new b(this.lb, rowIndex, numChildren);
    }

    @Override // com.google.android.gms.common.data.d
    protected String getPrimaryDataMarkerColumn() {
        return "external_leaderboard_id";
    }
}
