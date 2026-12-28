package com.google.android.gms.drive.internal;

import com.google.android.gms.internal.hq;
import com.google.android.gms.internal.hr;
import com.google.android.gms.internal.hs;
import com.google.android.gms.internal.ht;
import com.google.android.gms.internal.hv;
import java.io.IOException;
import org.anddev.andengine.util.constants.TimeConstants;

/* JADX INFO: loaded from: classes.dex */
public final class q extends ht {
    public static final q[] oG = new q[0];
    public int versionCode = 1;
    public String oH = "";
    public long oI = -1;
    public long oJ = -1;
    private int oK = -1;

    public static q e(byte[] bArr) throws hs {
        return (q) ht.a(new q(), bArr);
    }

    @Override // com.google.android.gms.internal.ht
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public q b(hq hqVar) throws IOException {
        while (true) {
            int iFz = hqVar.fz();
            switch (iFz) {
                case 0:
                    break;
                case 8:
                    this.versionCode = hqVar.fB();
                    break;
                case 18:
                    this.oH = hqVar.readString();
                    break;
                case TimeConstants.HOURSPERDAY /* 24 */:
                    this.oI = hqVar.fC();
                    break;
                case 32:
                    this.oJ = hqVar.fC();
                    break;
                default:
                    if (!hv.a(hqVar, iFz)) {
                    }
                    break;
            }
        }
        return this;
    }

    @Override // com.google.android.gms.internal.ht
    public void a(hr hrVar) throws IOException {
        hrVar.d(1, this.versionCode);
        hrVar.b(2, this.oH);
        hrVar.c(3, this.oI);
        hrVar.c(4, this.oJ);
    }

    @Override // com.google.android.gms.internal.ht
    public int cw() {
        int iE = 0 + hr.e(1, this.versionCode) + hr.d(2, this.oH) + hr.d(3, this.oI) + hr.d(4, this.oJ);
        this.oK = iE;
        return iE;
    }
}
