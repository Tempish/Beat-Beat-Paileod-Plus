package com.google.android.gms.common.data;

import android.database.CursorWindow;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class DataHolderCreator implements Parcelable.Creator<DataHolder> {
    public static final int CONTENT_DESCRIPTION = 0;

    static void a(DataHolder dataHolder, Parcel parcel, int i) {
        int iL = com.google.android.gms.common.internal.safeparcel.b.l(parcel);
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 1, dataHolder.bi(), false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 1000, dataHolder.getVersionCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 2, (Parcelable[]) dataHolder.bj(), i, false);
        com.google.android.gms.common.internal.safeparcel.b.c(parcel, 3, dataHolder.getStatusCode());
        com.google.android.gms.common.internal.safeparcel.b.a(parcel, 4, dataHolder.getMetadata(), false);
        com.google.android.gms.common.internal.safeparcel.b.D(parcel, iL);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public DataHolder createFromParcel(Parcel parcel) {
        int iG = 0;
        Bundle bundleO = null;
        int iK = com.google.android.gms.common.internal.safeparcel.a.k(parcel);
        CursorWindow[] cursorWindowArr = null;
        String[] strArrX = null;
        int iG2 = 0;
        while (parcel.dataPosition() < iK) {
            int iJ = com.google.android.gms.common.internal.safeparcel.a.j(parcel);
            switch (com.google.android.gms.common.internal.safeparcel.a.A(iJ)) {
                case 1:
                    strArrX = com.google.android.gms.common.internal.safeparcel.a.x(parcel, iJ);
                    break;
                case 2:
                    cursorWindowArr = (CursorWindow[]) com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ, CursorWindow.CREATOR);
                    break;
                case 3:
                    iG = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                case 4:
                    bundleO = com.google.android.gms.common.internal.safeparcel.a.o(parcel, iJ);
                    break;
                case 1000:
                    iG2 = com.google.android.gms.common.internal.safeparcel.a.g(parcel, iJ);
                    break;
                default:
                    com.google.android.gms.common.internal.safeparcel.a.b(parcel, iJ);
                    break;
            }
        }
        if (parcel.dataPosition() != iK) {
            throw new com.google.android.gms.common.internal.safeparcel.a.C0004a("Overread allowed size end=" + iK, parcel);
        }
        DataHolder dataHolder = new DataHolder(iG2, strArrX, cursorWindowArr, iG, bundleO);
        dataHolder.validateContents();
        return dataHolder;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // android.os.Parcelable.Creator
    public DataHolder[] newArray(int size) {
        return new DataHolder[size];
    }
}
