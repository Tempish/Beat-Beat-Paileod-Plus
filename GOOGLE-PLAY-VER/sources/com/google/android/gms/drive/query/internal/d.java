package com.google.android.gms.drive.query.internal;

import com.google.android.gms.drive.metadata.MetadataField;
import com.google.android.gms.drive.metadata.internal.MetadataBundle;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
class d {
    static MetadataField<?> b(MetadataBundle metadataBundle) {
        Set<MetadataField<?>> setCF = metadataBundle.cF();
        if (setCF.size() != 1) {
            throw new IllegalArgumentException("bundle should have exactly 1 populated field");
        }
        return setCF.iterator().next();
    }
}
