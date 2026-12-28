package com.google.android.gms.games.multiplayer;

import com.google.android.gms.common.api.Releasable;
import com.google.android.gms.common.api.Result;

/* JADX INFO: loaded from: classes.dex */
public interface c {

    public interface a extends Releasable, Result {
        InvitationBuffer getInvitations();
    }
}
