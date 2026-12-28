package com.google.android.gms.internal;

import android.location.Location;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class w implements Parcelable.Creator<v> {
    static void a(v vVar, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1, vVar.versionCode);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, vVar.ex);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 3, vVar.extras, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 4, vVar.ey);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 5, vVar.ez, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 6, vVar.eA);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 7, vVar.tagForChildDirectedTreatment);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 8, vVar.eB);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 9, vVar.eC, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 10, (Parcelable) vVar.eD, i, false);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 11, (Parcelable) vVar.eE, i, false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public v createFromParcel(Parcel parcel) {
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int iG = 0;
        long jH = 0;
        Bundle bundleO = null;
        int iG2 = 0;
        ArrayList<String> arrayListY = null;
        boolean zC = false;
        int iG3 = 0;
        boolean zC2 = false;
        String strM = null;
        ai aiVar = null;
        Location location = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 2:
                    jH = com.google.android.gms.common.internal.safeparcel.a.h(parcel, iJ);
                    break;
                case 3:
                    bundleO = com.google.android.gms.common.internal.safeparcel.a.o(parcel, iJ);
                    break;
                case 4:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 5:
                    arrayListY = com.google.android.gms.common.internal.safeparcel.a.y(parcel, iJ);
                    break;
                case 6:
                    zC = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 7:
                    iG3 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 8:
                    zC2 = com.google.android.gms.common.internal.safeparcel.a.c(parcel, iJ);
                    break;
                case 9:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    break;
                case 10:
                    aiVar = (ai) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, ai.CREATOR);
                    break;
                case 11:
                    location = (Location) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, Location.CREATOR);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new v(iG, jH, bundleO, iG2, arrayListY, zC, iG3, zC2, strM, aiVar, location);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public v[] newArray(int i) {
        return new v[i];
    }
}
