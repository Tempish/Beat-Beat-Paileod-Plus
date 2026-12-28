package com.google.android.gms.games.leaderboard;

import com.google.android.gms.common.api.Releasable;
import com.google.android.gms.common.api.Result;

/* JADX INFO: loaded from: classes.dex */
public interface h {

    public interface a extends Releasable, Result {
        LeaderboardBuffer cQ();
    }

    public interface b extends Result {
        LeaderboardScore cR();
    }

    public interface c extends Releasable, Result {
        Leaderboard cO();

        LeaderboardScoreBuffer cP();
    }

    public interface d extends Releasable, Result {
        i cS();
    }
}
