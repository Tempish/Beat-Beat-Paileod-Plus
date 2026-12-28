package com.google.android.gms.games.multiplayer.turnbased;

import com.google.android.gms.common.api.Releasable;
import com.google.android.gms.common.api.Result;

/* JADX INFO: loaded from: classes.dex */
public interface b {

    public interface a extends Result {
        String getMatchId();
    }

    /* JADX INFO: renamed from: com.google.android.gms.games.multiplayer.turnbased.b$b, reason: collision with other inner class name */
    public interface InterfaceC0012b extends Result {
        TurnBasedMatch cT();
    }

    public interface c extends Result {
        TurnBasedMatch cT();
    }

    public interface d extends Result {
        TurnBasedMatch cT();
    }

    public interface e extends Releasable, Result {
        LoadMatchesResponse cU();
    }

    public interface f extends Result {
        TurnBasedMatch cT();
    }
}
