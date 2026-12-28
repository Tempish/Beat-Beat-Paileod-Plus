package com.google.android.gms.games.achievement;

import com.google.android.gms.common.api.Releasable;
import com.google.android.gms.common.api.Result;

/* JADX INFO: loaded from: classes.dex */
public interface b {

    public interface a extends Releasable, Result {
        AchievementBuffer cK();
    }

    /* JADX INFO: renamed from: com.google.android.gms.games.achievement.b$b, reason: collision with other inner class name */
    public interface InterfaceC0010b extends Result {
        String getAchievementId();
    }
}
