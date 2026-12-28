package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class LineItem implements SafeParcelable {
    public static final Parcelable.Creator<LineItem> CREATOR = new f();
    String BJ;
    String BK;
    String BW;
    String BX;
    int BY;
    String description;
    private final int kZ;

    public final class Builder {
        private Builder() {
        }

        public LineItem build() {
            return LineItem.this;
        }

        public Builder setCurrencyCode(String currencyCode) {
            LineItem.this.BK = currencyCode;
            return this;
        }

        public Builder setDescription(String description) {
            LineItem.this.description = description;
            return this;
        }

        public Builder setQuantity(String quantity) {
            LineItem.this.BW = quantity;
            return this;
        }

        public Builder setRole(int role) {
            LineItem.this.BY = role;
            return this;
        }

        public Builder setTotalPrice(String totalPrice) {
            LineItem.this.BJ = totalPrice;
            return this;
        }

        public Builder setUnitPrice(String unitPrice) {
            LineItem.this.BX = unitPrice;
            return this;
        }
    }

    public interface Role {
        public static final int REGULAR = 0;
        public static final int SHIPPING = 2;
        public static final int TAX = 1;
    }

    LineItem() {
        this.kZ = 1;
        this.BY = 0;
    }

    LineItem(int versionCode, String description, String quantity, String unitPrice, String totalPrice, int role, String currencyCode) {
        this.kZ = versionCode;
        this.description = description;
        this.BW = quantity;
        this.BX = unitPrice;
        this.BJ = totalPrice;
        this.BY = role;
        this.BK = currencyCode;
    }

    public static Builder newBuilder() {
        LineItem lineItem = new LineItem();
        lineItem.getClass();
        return new Builder();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getCurrencyCode() {
        return this.BK;
    }

    public String getDescription() {
        return this.description;
    }

    public String getQuantity() {
        return this.BW;
    }

    public int getRole() {
        return this.BY;
    }

    public String getTotalPrice() {
        return this.BJ;
    }

    public String getUnitPrice() {
        return this.BX;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        f.a(this, dest, flags);
    }
}
