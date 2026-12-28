package com.google.android.gms.drive;

import com.google.android.gms.common.data.DataBuffer;
import com.google.android.gms.common.data.DataHolder;
import com.google.android.gms.drive.metadata.MetadataField;
import com.google.android.gms.drive.metadata.internal.MetadataBundle;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class MetadataBuffer extends DataBuffer<Metadata> {
    private static final String[] oh;
    private final String oi;

    private static class a extends Metadata {
        private final DataHolder lb;
        private final int le;
        private final int oj;

        public a(DataHolder dataHolder, int i) {
            this.lb = dataHolder;
            this.oj = i;
            this.le = dataHolder.t(i);
        }

        @Override // com.google.android.gms.drive.Metadata
        protected <T> T a(MetadataField<T> metadataField) {
            return metadataField.c(this.lb, this.oj, this.le);
        }

        @Override // com.google.android.gms.common.data.Freezable
        /* JADX INFO: renamed from: cr, reason: merged with bridge method [inline-methods] */
        public Metadata freeze() {
            MetadataBundle metadataBundleCE = MetadataBundle.cE();
            Iterator<MetadataField<?>> it = com.google.android.gms.drive.metadata.internal.c.cD().iterator();
            while (it.hasNext()) {
                it.next().a(this.lb, metadataBundleCE, this.oj, this.le);
            }
            return new b(metadataBundleCE);
        }

        @Override // com.google.android.gms.common.data.Freezable
        public boolean isDataValid() {
            return !this.lb.isClosed();
        }
    }

    static {
        ArrayList arrayList = new ArrayList();
        Iterator<MetadataField<?>> it = com.google.android.gms.drive.metadata.internal.c.cD().iterator();
        while (it.hasNext()) {
            arrayList.addAll(it.next().cC());
        }
        oh = (String[]) arrayList.toArray(new String[0]);
    }

    public MetadataBuffer(DataHolder dataHolder, String nextPageToken) {
        super(dataHolder);
        this.oi = nextPageToken;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.android.gms.common.data.DataBuffer
    public Metadata get(int row) {
        return new a(this.lb, row);
    }

    public String getNextPageToken() {
        return this.oi;
    }
}
