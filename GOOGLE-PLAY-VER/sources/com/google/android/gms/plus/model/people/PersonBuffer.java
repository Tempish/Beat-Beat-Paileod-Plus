package com.google.android.gms.plus.model.people;

import com.google.android.gms.common.data.DataBuffer;
import com.google.android.gms.common.data.DataHolder;
import com.google.android.gms.common.data.c;
import com.google.android.gms.internal.ha;
import com.google.android.gms.internal.hl;

/* JADX INFO: loaded from: classes.dex */
public final class PersonBuffer extends DataBuffer<Person> {
    private final c<ha> Bz;

    public PersonBuffer(DataHolder dataHolder) {
        super(dataHolder);
        if (dataHolder.getMetadata() == null || !dataHolder.getMetadata().getBoolean("com.google.android.gms.plus.IsSafeParcelable", false)) {
            this.Bz = null;
        } else {
            this.Bz = new c<>(dataHolder, ha.CREATOR);
        }
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.android.gms.common.data.DataBuffer
    public Person get(int position) {
        return this.Bz != null ? (Person) this.Bz.get(position) : new hl(this.lb, position);
    }
}
