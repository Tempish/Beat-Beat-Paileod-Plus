package com.google.android.gms.games.multiplayer;

import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.games.PlayerEntity;

/* JADX INFO: loaded from: classes.dex */
public class d implements Parcelable.Creator<ParticipantEntity> {
    static void a(ParticipantEntity participantEntity, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, participantEntity.getParticipantId(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, participantEntity.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, participantEntity.getDisplayName(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, (Parcelable) participantEntity.getIconImageUri(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, (Parcelable) participantEntity.getHiResImageUri(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 5, participantEntity.getStatus());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, participantEntity.dm(), false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, participantEntity.isConnectedToRoom());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, (Parcelable) participantEntity.getPlayer(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 9, participantEntity.getCapabilities());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, (Parcelable) participantEntity.getResult(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: X */
    public ParticipantEntity createFromParcel(Parcel parcel) {
        int iG = 0;
        ParticipantResult participantResult = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        PlayerEntity playerEntity = null;
        boolean zC = false;
        String strM = null;
        int iG2 = 0;
        Uri uri = null;
        Uri uri2 = null;
        String strM2 = null;
        String strM3 = null;
        int iG3 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 2:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 3:
                    uri2 = (Uri) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, Uri.CREATOR);
                    break;
                case 4:
                    uri = (Uri) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, Uri.CREATOR);
                    break;
                case 5:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 6:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 7:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 8:
                    playerEntity = (PlayerEntity) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, PlayerEntity.CREATOR);
                    break;
                case 9:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 10:
                    participantResult = (ParticipantResult) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ParticipantResult.CREATOR);
                    break;
                case 1000:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ParticipantEntity(iG3, strM3, strM2, uri2, uri, iG2, strM, zC, playerEntity, iG, participantResult);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ax, reason: merged with bridge method [inline-methods] */
    public ParticipantEntity[] newArray(int i) {
        return new ParticipantEntity[i];
    }
}
