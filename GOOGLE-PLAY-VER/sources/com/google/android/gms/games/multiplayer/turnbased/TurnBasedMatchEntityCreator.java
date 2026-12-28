package com.google.android.gms.games.multiplayer.turnbased;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.games.GameEntity;
import com.google.android.gms.games.multiplayer.ParticipantEntity;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class TurnBasedMatchEntityCreator implements Parcelable.Creator<TurnBasedMatchEntity> {
    public static final int CONTENT_DESCRIPTION = 0;

    static void a(TurnBasedMatchEntity turnBasedMatchEntity, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, (Parcelable) turnBasedMatchEntity.getGame(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, turnBasedMatchEntity.getMatchId(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, turnBasedMatchEntity.getCreatorId(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, turnBasedMatchEntity.getCreationTimestamp());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, turnBasedMatchEntity.getLastUpdaterId(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, turnBasedMatchEntity.getLastUpdatedTimestamp());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, turnBasedMatchEntity.getPendingParticipantId(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 8, turnBasedMatchEntity.getStatus());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 10, turnBasedMatchEntity.getVariant());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 11, turnBasedMatchEntity.getVersion());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 12, turnBasedMatchEntity.getData(), false);
        com.google.android.gms.common.internal.safeparcel.b.b(parcel, 13, turnBasedMatchEntity.getParticipants(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 14, turnBasedMatchEntity.getRematchId(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 15, turnBasedMatchEntity.getPreviousMatchData(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 17, turnBasedMatchEntity.getAutoMatchCriteria(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 16, turnBasedMatchEntity.getMatchNumber());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, turnBasedMatchEntity.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 19, turnBasedMatchEntity.isLocallyModified());
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 18, turnBasedMatchEntity.getTurnStatus());
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public TurnBasedMatchEntity createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        GameEntity gameEntity = null;
        String strM = null;
        String strM2 = null;
        long jH = 0;
        String strM3 = null;
        long jH2 = 0;
        String strM4 = null;
        int iG2 = 0;
        int iG3 = 0;
        int iG4 = 0;
        byte[] bArrP = null;
        ArrayList arrayListC = null;
        String strM5 = null;
        byte[] bArrP2 = null;
        int iG5 = 0;
        Bundle bundleO = null;
        int iG6 = 0;
        boolean zC = false;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    gameEntity = (GameEntity) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, GameEntity.CREATOR);
                    break;
                case 2:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 4:
                    jH = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 5:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 6:
                    jH2 = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 7:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 8:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 10:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 11:
                    iG4 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 12:
                    bArrP = com.google.android.gms.common.internal.safeparcel.a.p(parcel, iJ);
                    break;
                case 13:
                    arrayListC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, ParticipantEntity.CREATOR);
                    break;
                case Status.INTERRUPTED /* 14 */:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 15:
                    bArrP2 = com.google.android.gms.common.internal.safeparcel.a.p(parcel, iJ);
                    break;
                case 16:
                    iG5 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 17:
                    bundleO = com.google.android.gms.common.internal.safeparcel.a.o(parcel, iJ);
                    break;
                case 18:
                    iG6 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 19:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 1000:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new TurnBasedMatchEntity(iG, gameEntity, strM, strM2, jH, strM3, jH2, strM4, iG2, iG3, iG4, bArrP, arrayListC, strM5, bArrP2, iG5, bundleO, iG6, zC);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public TurnBasedMatchEntity[] newArray(int size) {
        return new TurnBasedMatchEntity[size];
    }
}
