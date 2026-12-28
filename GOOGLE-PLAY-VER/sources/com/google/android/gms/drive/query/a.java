package com.google.android.gms.drive.query;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.b;
import com.google.android.gms.drive.query.internal.LogicalFilter;

/* JADX INFO: loaded from: classes.dex */
public class a implements Parcelable.Creator<Query> {
    static void a(Query query, Parcel parcel, int i) {
        int iL = b.l(parcel);
        b.c(parcel, 1000, query.kZ);
        b.a(parcel, 1, (Parcelable) query.pc, i, false);
        b.a(parcel, 3, query.pd, false);
        b.D(parcel, iL);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: M, reason: merged with bridge method [inline-methods] */
    public Query createFromParcel(Parcel parcel) {
        String strM;
        LogicalFilter logicalFilter;
        int iG;
        String str = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        int i = 0;
        LogicalFilter logicalFilter2 = null;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    LogicalFilter logicalFilter3 = (LogicalFilter) com.google.android.gms.common.internal.safeparcel.a.a(parcel, iJ, LogicalFilter.CREATOR);
                    iG = i;
                    strM = str;
                    logicalFilter = logicalFilter3;
                    break;
                case 3:
                    strM = com.google.android.gms.common.internal.safeparcel.a.m(parcel, iJ);
                    logicalFilter = logicalFilter2;
                    iG = i;
                    break;
                case 1000:
                    String str2 = str;
                    logicalFilter = logicalFilter2;
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    strM = str2;
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    strM = str;
                    logicalFilter = logicalFilter2;
                    iG = i;
                    break;
            }
            i = iG;
            logicalFilter2 = logicalFilter;
            str = strM;
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        return new Query(i, logicalFilter2, str);
    }

    @Override // android.os.Parcelable.Creator
    /* JADX INFO: renamed from: ad, reason: merged with bridge method [inline-methods] */
    public Query[] newArray(int i) {
        return new Query[i];
    }
}
