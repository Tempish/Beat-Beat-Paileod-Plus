package com.google.android.gms.drive.metadata.internal;

import android.os.Bundle;
import android.os.Parcelable;
import com.google.android.gms.drive.metadata.MetadataField;
import java.util.Collection;

/* JADX INFO: loaded from: classes.dex */
public abstract class f<T extends Parcelable> extends MetadataField<T> {
    public f(String str, Collection<String> collection) {
        super(str, collection);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.drive.metadata.MetadataField
    public void a(Bundle bundle, T t) {
        bundle.putParcelable(getName(), t);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.google.android.gms.drive.metadata.MetadataField
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public T e(Bundle bundle) {
        return (T) bundle.getParcelable(getName());
    }
}
