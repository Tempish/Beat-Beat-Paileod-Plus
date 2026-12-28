package com.google.android.gms.games.multiplayer.turnbased;

import android.os.Bundle;
import com.google.android.gms.common.data.DataHolder;
import com.google.android.gms.games.multiplayer.InvitationBuffer;
import com.google.android.gms.internal.fi;

/* JADX INFO: loaded from: classes.dex */
public final class LoadMatchesResponse {
    private final InvitationBuffer sV;
    private final TurnBasedMatchBuffer sW;
    private final TurnBasedMatchBuffer sX;
    private final TurnBasedMatchBuffer sY;

    public LoadMatchesResponse(Bundle matchData) {
        DataHolder dataHolderA = a(matchData, 0);
        if (dataHolderA != null) {
            this.sV = new InvitationBuffer(dataHolderA);
        } else {
            this.sV = null;
        }
        DataHolder dataHolderA2 = a(matchData, 1);
        if (dataHolderA2 != null) {
            this.sW = new TurnBasedMatchBuffer(dataHolderA2);
        } else {
            this.sW = null;
        }
        DataHolder dataHolderA3 = a(matchData, 2);
        if (dataHolderA3 != null) {
            this.sX = new TurnBasedMatchBuffer(dataHolderA3);
        } else {
            this.sX = null;
        }
        DataHolder dataHolderA4 = a(matchData, 3);
        if (dataHolderA4 != null) {
            this.sY = new TurnBasedMatchBuffer(dataHolderA4);
        } else {
            this.sY = null;
        }
    }

    private static DataHolder a(Bundle bundle, int i) {
        String strAt = fi.at(i);
        if (bundle.containsKey(strAt)) {
            return (DataHolder) bundle.getParcelable(strAt);
        }
        return null;
    }

    public TurnBasedMatchBuffer getCompletedMatches() {
        return this.sY;
    }

    public InvitationBuffer getInvitations() {
        return this.sV;
    }

    public TurnBasedMatchBuffer getMyTurnMatches() {
        return this.sW;
    }

    public TurnBasedMatchBuffer getTheirTurnMatches() {
        return this.sX;
    }
}
