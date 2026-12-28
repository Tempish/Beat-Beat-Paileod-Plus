package com.google.android.gms.drive.internal;

import com.google.android.gms.drive.Metadata;
import com.google.android.gms.drive.metadata.MetadataField;
import com.google.android.gms.drive.metadata.internal.MetadataBundle;

/* JADX INFO: loaded from: classes.dex */
public final class g extends Metadata {
    private final MetadataBundle oc;

    public g(MetadataBundle metadataBundle) {
        this.oc = metadataBundle;
    }

    @Override // com.google.android.gms.drive.Metadata
    protected <T> T a(MetadataField<T> metadataField) {
        return (T) this.oc.a(metadataField);
    }

    @Override // com.google.android.gms.common.data.Freezable
    /* JADX INFO: renamed from: cr, reason: merged with bridge method [inline-methods] */
    public Metadata freeze() {
        return new g(MetadataBundle.a(this.oc));
    }

    @Override // com.google.android.gms.common.data.Freezable
    public boolean isDataValid() {
        return this.oc != null;
    }

    public String toString() {
        return "Metadata [mImpl=" + this.oc + "]";
    }
}
