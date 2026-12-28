package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Set;
import org.anddev.andengine.util.constants.TimeConstants;

/* JADX INFO: loaded from: classes.dex */
public class hb implements Parcelable.Creator<ha> {
    static void a(ha haVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        Set<Integer> setEF = haVar.eF();
        if (setEF.contains(1)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, haVar.getVersionCode());
        }
        if (setEF.contains(2)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, haVar.getAboutMe(), true);
        }
        if (setEF.contains(3)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, (Parcelable) haVar.fa(), i, true);
        }
        if (setEF.contains(4)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, haVar.getBirthday(), true);
        }
        if (setEF.contains(5)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, haVar.getBraggingRights(), true);
        }
        if (setEF.contains(6)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 6, haVar.getCircledByCount());
        }
        if (setEF.contains(7)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, (Parcelable) haVar.fb(), i, true);
        }
        if (setEF.contains(8)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, haVar.getCurrentLocation(), true);
        }
        if (setEF.contains(9)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, haVar.getDisplayName(), true);
        }
        if (setEF.contains(12)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 12, haVar.getGender());
        }
        if (setEF.contains(14)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 14, haVar.getId(), true);
        }
        if (setEF.contains(15)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 15, (Parcelable) haVar.fc(), i, true);
        }
        if (setEF.contains(16)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 16, haVar.isPlusUser());
        }
        if (setEF.contains(19)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 19, (Parcelable) haVar.fd(), i, true);
        }
        if (setEF.contains(18)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 18, haVar.getLanguage(), true);
        }
        if (setEF.contains(21)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 21, haVar.getObjectType());
        }
        if (setEF.contains(20)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 20, haVar.getNickname(), true);
        }
        if (setEF.contains(23)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 23, haVar.ff(), true);
        }
        if (setEF.contains(22)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 22, haVar.fe(), true);
        }
        if (setEF.contains(25)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 25, haVar.getRelationshipStatus());
        }
        if (setEF.contains(24)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 24, haVar.getPlusOneCount());
        }
        if (setEF.contains(27)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 27, haVar.getUrl(), true);
        }
        if (setEF.contains(26)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 26, haVar.getTagline(), true);
        }
        if (setEF.contains(29)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 29, haVar.isVerified());
        }
        if (setEF.contains(28)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 28, haVar.fg(), true);
        }
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aT, reason: merged with bridge method [inline-methods] */
    public ha[] newArray(int i) {
        return new ha[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: al, reason: merged with bridge method [inline-methods] */
    public ha createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        HashSet hashSet = new HashSet();
        int iG = 0;
        String strM = null;
        ha.a aVar = null;
        String strM2 = null;
        String strM3 = null;
        int iG2 = 0;
        ha.b bVar = null;
        String strM4 = null;
        String strM5 = null;
        int iG3 = 0;
        String strM6 = null;
        ha.c cVar = null;
        boolean zC = false;
        String strM7 = null;
        ha.d dVar = null;
        String strM8 = null;
        int iG4 = 0;
        ArrayList arrayListC = null;
        ArrayList arrayListC2 = null;
        int iG5 = 0;
        int iG6 = 0;
        String strM9 = null;
        String strM10 = null;
        ArrayList arrayListC3 = null;
        boolean zC2 = false;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(1);
                    break;
                case 2:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(2);
                    break;
                case 3:
                    ha.a aVar2 = (ha.a) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ha.a.CREATOR);
                    hashSet.add(3);
                    aVar = aVar2;
                    break;
                case 4:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(4);
                    break;
                case 5:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(5);
                    break;
                case 6:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(6);
                    break;
                case 7:
                    ha.b bVar2 = (ha.b) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ha.b.CREATOR);
                    hashSet.add(7);
                    bVar = bVar2;
                    break;
                case 8:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(8);
                    break;
                case 9:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(9);
                    break;
                case 10:
                case 11:
                case 13:
                case 17:
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
                case 12:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(12);
                    break;
                case Status.INTERRUPTED /* 14 */:
                    strM6 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(14);
                    break;
                case 15:
                    ha.c cVar2 = (ha.c) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ha.c.CREATOR);
                    hashSet.add(15);
                    cVar = cVar2;
                    break;
                case 16:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    hashSet.add(16);
                    break;
                case 18:
                    strM7 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(18);
                    break;
                case 19:
                    ha.d dVar2 = (ha.d) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ha.d.CREATOR);
                    hashSet.add(19);
                    dVar = dVar2;
                    break;
                case 20:
                    strM8 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(20);
                    break;
                case 21:
                    iG4 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(21);
                    break;
                case 22:
                    arrayListC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, ha.f.CREATOR);
                    hashSet.add(22);
                    break;
                case 23:
                    arrayListC2 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, ha.g.CREATOR);
                    hashSet.add(23);
                    break;
                case TimeConstants.HOURSPERDAY /* 24 */:
                    iG5 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(24);
                    break;
                case 25:
                    iG6 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(25);
                    break;
                case 26:
                    strM9 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(26);
                    break;
                case 27:
                    strM10 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(27);
                    break;
                case 28:
                    arrayListC3 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, ha.h.CREATOR);
                    hashSet.add(28);
                    break;
                case 29:
                    zC2 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    hashSet.add(29);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new ha(hashSet, iG, strM, aVar, strM2, strM3, iG2, bVar, strM4, strM5, iG3, strM6, cVar, zC, strM7, dVar, strM8, iG4, arrayListC, arrayListC2, iG5, iG6, strM9, strM10, arrayListC3, zC2);
    }
}
