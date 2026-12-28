package com.google.android.gms.plus.model.moments;

import com.google.android.gms.common.data.Freezable;
import com.google.android.gms.internal.gv;
import com.google.android.gms.internal.gx;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public interface Moment extends Freezable<Moment> {

    public static class Builder {
        private String AE;
        private gv AM;
        private gv AN;
        private String wF;
        private String wJ;
        private final Set<Integer> zQ = new HashSet();

        public Moment build() {
            return new gx(this.zQ, this.wJ, this.AM, this.AE, this.AN, this.wF);
        }

        public Builder setId(String id) {
            this.wJ = id;
            this.zQ.add(2);
            return this;
        }

        public Builder setResult(ItemScope result) {
            this.AM = (gv) result;
            this.zQ.add(4);
            return this;
        }

        public Builder setStartDate(String startDate) {
            this.AE = startDate;
            this.zQ.add(5);
            return this;
        }

        public Builder setTarget(ItemScope target) {
            this.AN = (gv) target;
            this.zQ.add(6);
            return this;
        }

        public Builder setType(String type) {
            this.wF = type;
            this.zQ.add(7);
            return this;
        }
    }

    String getId();

    ItemScope getResult();

    String getStartDate();

    ItemScope getTarget();

    String getType();

    boolean hasId();

    boolean hasResult();

    boolean hasStartDate();

    boolean hasTarget();

    boolean hasType();
}
