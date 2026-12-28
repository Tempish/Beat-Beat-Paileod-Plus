package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.ads.AdSize;
import com.google.android.gms.common.api.Status;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Set;
import org.anddev.andengine.opengl.texture.compressed.pvr.PVRTexture;
import org.anddev.andengine.util.constants.TimeConstants;

/* JADX INFO: loaded from: classes.dex */
public class gw implements Parcelable.Creator<gv> {
    static void a(gv gvVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        Set<Integer> setEF = gvVar.eF();
        if (setEF.contains(1)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, gvVar.getVersionCode());
        }
        if (setEF.contains(2)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, (Parcelable) gvVar.eG(), i, true);
        }
        if (setEF.contains(3)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, gvVar.getAdditionalName(), true);
        }
        if (setEF.contains(4)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, (Parcelable) gvVar.eH(), i, true);
        }
        if (setEF.contains(5)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, gvVar.getAddressCountry(), true);
        }
        if (setEF.contains(6)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, gvVar.getAddressLocality(), true);
        }
        if (setEF.contains(7)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, gvVar.getAddressRegion(), true);
        }
        if (setEF.contains(8)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 8, gvVar.eI(), true);
        }
        if (setEF.contains(9)) {
            com.google.android.gms.common.internal.safeparcel.b.c(parcel, 9, gvVar.getAttendeeCount());
        }
        if (setEF.contains(10)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 10, gvVar.eJ(), true);
        }
        if (setEF.contains(11)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 11, (Parcelable) gvVar.eK(), i, true);
        }
        if (setEF.contains(12)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 12, gvVar.eL(), true);
        }
        if (setEF.contains(13)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 13, gvVar.getBestRating(), true);
        }
        if (setEF.contains(14)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 14, gvVar.getBirthDate(), true);
        }
        if (setEF.contains(15)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 15, (Parcelable) gvVar.eM(), i, true);
        }
        if (setEF.contains(17)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 17, gvVar.getContentSize(), true);
        }
        if (setEF.contains(16)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 16, gvVar.getCaption(), true);
        }
        if (setEF.contains(19)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 19, gvVar.eN(), true);
        }
        if (setEF.contains(18)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 18, gvVar.getContentUrl(), true);
        }
        if (setEF.contains(21)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 21, gvVar.getDateModified(), true);
        }
        if (setEF.contains(20)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 20, gvVar.getDateCreated(), true);
        }
        if (setEF.contains(23)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 23, gvVar.getDescription(), true);
        }
        if (setEF.contains(22)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 22, gvVar.getDatePublished(), true);
        }
        if (setEF.contains(25)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 25, gvVar.getEmbedUrl(), true);
        }
        if (setEF.contains(24)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 24, gvVar.getDuration(), true);
        }
        if (setEF.contains(27)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 27, gvVar.getFamilyName(), true);
        }
        if (setEF.contains(26)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 26, gvVar.getEndDate(), true);
        }
        if (setEF.contains(29)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 29, (Parcelable) gvVar.eO(), i, true);
        }
        if (setEF.contains(28)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 28, gvVar.getGender(), true);
        }
        if (setEF.contains(31)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 31, gvVar.getHeight(), true);
        }
        if (setEF.contains(30)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 30, gvVar.getGivenName(), true);
        }
        if (setEF.contains(34)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 34, (Parcelable) gvVar.eP(), i, true);
        }
        if (setEF.contains(32)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 32, gvVar.getId(), true);
        }
        if (setEF.contains(33)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 33, gvVar.getImage(), true);
        }
        if (setEF.contains(38)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 38, gvVar.getLongitude());
        }
        if (setEF.contains(39)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 39, gvVar.getName(), true);
        }
        if (setEF.contains(36)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 36, gvVar.getLatitude());
        }
        if (setEF.contains(37)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 37, (Parcelable) gvVar.eQ(), i, true);
        }
        if (setEF.contains(42)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 42, gvVar.getPlayerType(), true);
        }
        if (setEF.contains(43)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 43, gvVar.getPostOfficeBoxNumber(), true);
        }
        if (setEF.contains(40)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 40, (Parcelable) gvVar.eR(), i, true);
        }
        if (setEF.contains(41)) {
            com.google.android.gms.common.internal.safeparcel.b.b(parcel, 41, gvVar.eS(), true);
        }
        if (setEF.contains(46)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 46, (Parcelable) gvVar.eT(), i, true);
        }
        if (setEF.contains(47)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 47, gvVar.getStartDate(), true);
        }
        if (setEF.contains(44)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 44, gvVar.getPostalCode(), true);
        }
        if (setEF.contains(45)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 45, gvVar.getRatingValue(), true);
        }
        if (setEF.contains(51)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 51, gvVar.getThumbnailUrl(), true);
        }
        if (setEF.contains(50)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 50, (Parcelable) gvVar.eU(), i, true);
        }
        if (setEF.contains(49)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 49, gvVar.getText(), true);
        }
        if (setEF.contains(48)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 48, gvVar.getStreetAddress(), true);
        }
        if (setEF.contains(55)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 55, gvVar.getWidth(), true);
        }
        if (setEF.contains(54)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 54, gvVar.getUrl(), true);
        }
        if (setEF.contains(53)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 53, gvVar.getType(), true);
        }
        if (setEF.contains(52)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 52, gvVar.getTickerSymbol(), true);
        }
        if (setEF.contains(56)) {
            com.google.android.gms.common.internal.safeparcel.b.a(parcel, 56, gvVar.getWorstRating(), true);
        }
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aR, reason: merged with bridge method [inline-methods] */
    public gv[] newArray(int i) {
        return new gv[i];
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: aj, reason: merged with bridge method [inline-methods] */
    public gv createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        HashSet hashSet = new HashSet();
        int iG = 0;
        gv gvVar = null;
        ArrayList<String> arrayListY = null;
        gv gvVar2 = null;
        String strM = null;
        String strM2 = null;
        String strM3 = null;
        ArrayList arrayListC = null;
        int iG2 = 0;
        ArrayList arrayListC2 = null;
        gv gvVar3 = null;
        ArrayList arrayListC3 = null;
        String strM4 = null;
        String strM5 = null;
        gv gvVar4 = null;
        String strM6 = null;
        String strM7 = null;
        String strM8 = null;
        ArrayList arrayListC4 = null;
        String strM9 = null;
        String strM10 = null;
        String strM11 = null;
        String strM12 = null;
        String strM13 = null;
        String strM14 = null;
        String strM15 = null;
        String strM16 = null;
        String strM17 = null;
        gv gvVar5 = null;
        String strM18 = null;
        String strM19 = null;
        String strM20 = null;
        String strM21 = null;
        gv gvVar6 = null;
        double dK = 0.0d;
        gv gvVar7 = null;
        double dK2 = 0.0d;
        String strM22 = null;
        gv gvVar8 = null;
        ArrayList arrayListC5 = null;
        String strM23 = null;
        String strM24 = null;
        String strM25 = null;
        String strM26 = null;
        gv gvVar9 = null;
        String strM27 = null;
        String strM28 = null;
        String strM29 = null;
        gv gvVar10 = null;
        String strM30 = null;
        String strM31 = null;
        String strM32 = null;
        String strM33 = null;
        String strM34 = null;
        String strM35 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(1);
                    break;
                case 2:
                    gv gvVar11 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(2);
                    gvVar = gvVar11;
                    break;
                case 3:
                    arrayListY = com.google.android.gms.common.internal.safeparcel.a.y(parcel, iJ);
                    hashSet.add(3);
                    break;
                case 4:
                    gv gvVar12 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(4);
                    gvVar2 = gvVar12;
                    break;
                case 5:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(5);
                    break;
                case 6:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(6);
                    break;
                case 7:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(7);
                    break;
                case 8:
                    arrayListC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, gv.CREATOR);
                    hashSet.add(8);
                    break;
                case 9:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    hashSet.add(9);
                    break;
                case 10:
                    arrayListC2 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, gv.CREATOR);
                    hashSet.add(10);
                    break;
                case 11:
                    gv gvVar13 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(11);
                    gvVar3 = gvVar13;
                    break;
                case 12:
                    arrayListC3 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, gv.CREATOR);
                    hashSet.add(12);
                    break;
                case 13:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(13);
                    break;
                case Status.INTERRUPTED /* 14 */:
                    strM5 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(14);
                    break;
                case 15:
                    gv gvVar14 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(15);
                    gvVar4 = gvVar14;
                    break;
                case 16:
                    strM6 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(16);
                    break;
                case 17:
                    strM7 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(17);
                    break;
                case 18:
                    strM8 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(18);
                    break;
                case 19:
                    arrayListC4 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, gv.CREATOR);
                    hashSet.add(19);
                    break;
                case 20:
                    strM9 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(20);
                    break;
                case 21:
                    strM10 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(21);
                    break;
                case 22:
                    strM11 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(22);
                    break;
                case 23:
                    strM12 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(23);
                    break;
                case TimeConstants.HOURSPERDAY /* 24 */:
                    strM13 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(24);
                    break;
                case 25:
                    strM14 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(25);
                    break;
                case 26:
                    strM15 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(26);
                    break;
                case 27:
                    strM16 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(27);
                    break;
                case 28:
                    strM17 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(28);
                    break;
                case 29:
                    gv gvVar15 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(29);
                    gvVar5 = gvVar15;
                    break;
                case TimeConstants.DAYSPERMONTH /* 30 */:
                    strM18 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(30);
                    break;
                case 31:
                    strM19 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(31);
                    break;
                case 32:
                    strM20 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(32);
                    break;
                case 33:
                    strM21 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(33);
                    break;
                case 34:
                    gv gvVar16 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(34);
                    gvVar6 = gvVar16;
                    break;
                case 35:
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
                case 36:
                    dK = com.google.android.gms.common.internal.safeparcel.a.k(parcel, iJ);
                    hashSet.add(36);
                    break;
                case 37:
                    gv gvVar17 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(37);
                    gvVar7 = gvVar17;
                    break;
                case 38:
                    dK2 = com.google.android.gms.common.internal.safeparcel.a.k(parcel, iJ);
                    hashSet.add(38);
                    break;
                case 39:
                    strM22 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(39);
                    break;
                case 40:
                    gv gvVar18 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(40);
                    gvVar8 = gvVar18;
                    break;
                case 41:
                    arrayListC5 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ, gv.CREATOR);
                    hashSet.add(41);
                    break;
                case 42:
                    strM23 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(42);
                    break;
                case 43:
                    strM24 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(43);
                    break;
                case 44:
                    strM25 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(44);
                    break;
                case 45:
                    strM26 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(45);
                    break;
                case 46:
                    gv gvVar19 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(46);
                    gvVar9 = gvVar19;
                    break;
                case 47:
                    strM27 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(47);
                    break;
                case 48:
                    strM28 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(48);
                    break;
                case 49:
                    strM29 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(49);
                    break;
                case AdSize.PORTRAIT_AD_HEIGHT /* 50 */:
                    gv gvVar20 = (gv) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, gv.CREATOR);
                    hashSet.add(50);
                    gvVar10 = gvVar20;
                    break;
                case 51:
                    strM30 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(51);
                    break;
                case PVRTexture.PVRTextureHeader.SIZE /* 52 */:
                    strM31 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(52);
                    break;
                case 53:
                    strM32 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(53);
                    break;
                case 54:
                    strM33 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(54);
                    break;
                case 55:
                    strM34 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(55);
                    break;
                case 56:
                    strM35 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    hashSet.add(56);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new gv(hashSet, iG, gvVar, arrayListY, gvVar2, strM, strM2, strM3, arrayListC, iG2, arrayListC2, gvVar3, arrayListC3, strM4, strM5, gvVar4, strM6, strM7, strM8, arrayListC4, strM9, strM10, strM11, strM12, strM13, strM14, strM15, strM16, strM17, gvVar5, strM18, strM19, strM20, strM21, gvVar6, dK, gvVar7, dK2, strM22, gvVar8, arrayListC5, strM23, strM24, strM25, strM26, gvVar9, strM27, strM28, strM29, gvVar10, strM30, strM31, strM32, strM33, strM34, strM35);
    }
}
