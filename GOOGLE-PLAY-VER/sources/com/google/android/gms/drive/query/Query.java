package com.google.android.gms.drive.query;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;
import com.google.android.gms.drive.query.internal.LogicalFilter;
import com.google.android.gms.drive.query.internal.Operator;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class Query implements SafeParcelable {
    public static final Parcelable.Creator<Query> CREATOR = new a();
    final int kZ;
    LogicalFilter pc;
    String pd;

    public static class Builder {
        private String pd;
        private final List<Filter> pe = new ArrayList();

        public Builder addFilter(Filter filter) {
            this.pe.add(filter);
            return this;
        }

        public Query build() {
            return new Query(new LogicalFilter(Operator.pw, this.pe), this.pd);
        }

        public Builder setPageToken(String token) {
            this.pd = token;
            return this;
        }
    }

    Query(int versionCode, LogicalFilter clause, String pageToken) {
        this.kZ = versionCode;
        this.pc = clause;
        this.pd = pageToken;
    }

    Query(LogicalFilter clause, String pageToken) {
        this(1, clause, pageToken);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Filter getFilter() {
        return this.pc;
    }

    public String getPageToken() {
        return this.pd;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel out, int flags) {
        a.a(this, out, flags);
    }
}
