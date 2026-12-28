package com.google.android.gms.internal;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class ca implements Parcelable.Creator<bz> {
    static void a(bz bzVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, bzVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, bzVar.ho, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, (Parcelable) bzVar.hp, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, (Parcelable) bzVar.em, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, bzVar.adUnitId, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, (Parcelable) bzVar.applicationInfo, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 7, (Parcelable) bzVar.hq, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, bzVar.hr, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, bzVar.hs, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, bzVar.ht, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 11, (Parcelable) bzVar.ej, i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public bz createFromParcel(Parcel parcel) {
        ct ctVar = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        String strM = null;
        String strM2 = null;
        String strM3 = null;
        PackageInfo packageInfo = null;
        ApplicationInfo applicationInfo = null;
        String strM4 = null;
        x xVar = null;
        v vVar = null;
        Bundle bundleO = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    bundleO = com.google.android.gms.common.internal.safeparcel.a.o(parcel, iJ);
                    break;
                case 3:
                    vVar = (v) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, v.CREATOR);
                    break;
                case 4:
                    xVar = (x) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, x.CREATOR);
                    break;
                case 5:
                    strM4 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 6:
                    applicationInfo = (ApplicationInfo) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ApplicationInfo.CREATOR);
                    break;
                case 7:
                    packageInfo = (PackageInfo) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, PackageInfo.CREATOR);
                    break;
                case 8:
                    strM3 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 9:
                    strM2 = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 10:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 11:
                    ctVar = (ct) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ct.CREATOR);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new bz(iG, bundleO, vVar, xVar, strM4, applicationInfo, packageInfo, strM3, strM2, strM, ctVar);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: k, reason: merged with bridge method [inline-methods] */
    public bz[] newArray(int i) {
        return new bz[i];
    }
}
