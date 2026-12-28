package com.google.android.gms.wallet;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.safeparcel.SafeParcelable;

/* JADX INFO: loaded from: classes.dex */
public final class MaskedWalletRequest implements SafeParcelable {
    public static final Parcelable.Creator<MaskedWalletRequest> CREATOR = new i();
    String BK;
    String BO;
    Cart BU;
    boolean Ck;
    boolean Cl;
    boolean Cm;
    String Cn;
    String Co;
    boolean Cp;
    boolean Cq;
    CountrySpecification[] Cr;
    boolean Cs;
    boolean Ct;
    private final int kZ;

    public final class Builder {
        private Builder() {
        }

        public MaskedWalletRequest build() {
            return MaskedWalletRequest.this;
        }

        public Builder setAllowDebitCard(boolean allowDebitCard) {
            MaskedWalletRequest.this.Ct = allowDebitCard;
            return this;
        }

        public Builder setAllowPrepaidCard(boolean allowPrepaidCard) {
            MaskedWalletRequest.this.Cs = allowPrepaidCard;
            return this;
        }

        public Builder setAllowedShippingCountrySpecifications(CountrySpecification[] allowedShippingCountrySpecifications) {
            MaskedWalletRequest.this.Cr = allowedShippingCountrySpecifications;
            return this;
        }

        public Builder setCart(Cart cart) {
            MaskedWalletRequest.this.BU = cart;
            return this;
        }

        public Builder setCurrencyCode(String currencyCode) {
            MaskedWalletRequest.this.BK = currencyCode;
            return this;
        }

        public Builder setEstimatedTotalPrice(String estimatedTotalPrice) {
            MaskedWalletRequest.this.Cn = estimatedTotalPrice;
            return this;
        }

        public Builder setIsBillingAgreement(boolean isBillingAgreement) {
            MaskedWalletRequest.this.Cq = isBillingAgreement;
            return this;
        }

        public Builder setMerchantName(String merchantName) {
            MaskedWalletRequest.this.Co = merchantName;
            return this;
        }

        public Builder setMerchantTransactionId(String merchantTransactionId) {
            MaskedWalletRequest.this.BO = merchantTransactionId;
            return this;
        }

        public Builder setPhoneNumberRequired(boolean phoneNumberRequired) {
            MaskedWalletRequest.this.Ck = phoneNumberRequired;
            return this;
        }

        public Builder setShippingAddressRequired(boolean shippingAddressRequired) {
            MaskedWalletRequest.this.Cl = shippingAddressRequired;
            return this;
        }

        public Builder setShouldRetrieveWalletObjects(boolean shouldRetrieveWalletObjects) {
            MaskedWalletRequest.this.Cp = shouldRetrieveWalletObjects;
            return this;
        }

        public Builder setUseMinimalBillingAddress(boolean useMinimalBillingAddress) {
            MaskedWalletRequest.this.Cm = useMinimalBillingAddress;
            return this;
        }
    }

    MaskedWalletRequest() {
        this.kZ = 3;
        this.Cs = true;
        this.Ct = true;
    }

    MaskedWalletRequest(int versionCode, String merchantTransactionId, boolean phoneNumberRequired, boolean shippingAddressRequired, boolean useMinimalBillingAddress, String estimatedTotalPrice, String currencyCode, String merchantName, Cart cart, boolean shouldRetrieveWalletObjects, boolean isBillingAgreement, CountrySpecification[] allowedShippingCountrySpecifications, boolean allowPrepaidCard, boolean allowDebitCard) {
        this.kZ = versionCode;
        this.BO = merchantTransactionId;
        this.Ck = phoneNumberRequired;
        this.Cl = shippingAddressRequired;
        this.Cm = useMinimalBillingAddress;
        this.Cn = estimatedTotalPrice;
        this.BK = currencyCode;
        this.Co = merchantName;
        this.BU = cart;
        this.Cp = shouldRetrieveWalletObjects;
        this.Cq = isBillingAgreement;
        this.Cr = allowedShippingCountrySpecifications;
        this.Cs = allowPrepaidCard;
        this.Ct = allowDebitCard;
    }

    public static Builder newBuilder() {
        MaskedWalletRequest maskedWalletRequest = new MaskedWalletRequest();
        maskedWalletRequest.getClass();
        return new Builder();
    }

    public boolean allowDebitCard() {
        return this.Ct;
    }

    public boolean allowPrepaidCard() {
        return this.Cs;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public CountrySpecification[] getAllowedShippingCountrySpecifications() {
        return this.Cr;
    }

    public Cart getCart() {
        return this.BU;
    }

    public String getCurrencyCode() {
        return this.BK;
    }

    public String getEstimatedTotalPrice() {
        return this.Cn;
    }

    public String getMerchantName() {
        return this.Co;
    }

    public String getMerchantTransactionId() {
        return this.BO;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    public boolean isBillingAgreement() {
        return this.Cq;
    }

    public boolean isPhoneNumberRequired() {
        return this.Ck;
    }

    public boolean isShippingAddressRequired() {
        return this.Cl;
    }

    public boolean shouldRetrieveWalletObjects() {
        return this.Cp;
    }

    public boolean useMinimalBillingAddress() {
        return this.Cm;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        i.a(this, dest, flags);
    }
}
