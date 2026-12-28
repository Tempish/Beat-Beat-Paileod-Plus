package com.google.android.gms.ads.search;

import android.content.Context;
import android.graphics.Color;
import android.location.Location;
import com.google.android.gms.ads.mediation.NetworkExtras;
import com.google.android.gms.internal.af;

/* JADX INFO: loaded from: classes.dex */
public final class SearchAdRequest {
    public static final int BORDER_TYPE_DASHED = 1;
    public static final int BORDER_TYPE_DOTTED = 2;
    public static final int BORDER_TYPE_NONE = 0;
    public static final int BORDER_TYPE_SOLID = 3;
    public static final int CALL_BUTTON_COLOR_DARK = 2;
    public static final int CALL_BUTTON_COLOR_LIGHT = 0;
    public static final int CALL_BUTTON_COLOR_MEDIUM = 1;
    public static final String DEVICE_ID_EMULATOR = af.DEVICE_ID_EMULATOR;
    public static final int ERROR_CODE_INTERNAL_ERROR = 0;
    public static final int ERROR_CODE_INVALID_REQUEST = 1;
    public static final int ERROR_CODE_NETWORK_ERROR = 2;
    public static final int ERROR_CODE_NO_FILL = 3;
    private final af dW;
    private final int jg;
    private final int jh;
    private final int ji;
    private final int jj;
    private final int jk;
    private final int jl;
    private final int jm;
    private final int jn;
    private final String jo;
    private final int jp;
    private final String jq;
    private final int jr;
    private final int js;
    private final String jt;

    public static final class Builder {
        private int jg;
        private int jh;
        private int ji;
        private int jj;
        private int jk;
        private int jl;
        private int jn;
        private String jo;
        private int jp;
        private String jq;
        private int jr;
        private int js;
        private String jt;
        private final af.a dX = new af.a();
        private int jm = 0;

        public Builder addNetworkExtras(NetworkExtras networkExtras) {
            this.dX.a(networkExtras);
            return this;
        }

        public Builder addTestDevice(String deviceId) {
            this.dX.h(deviceId);
            return this;
        }

        public SearchAdRequest build() {
            return new SearchAdRequest(this);
        }

        public Builder setAnchorTextColor(int anchorTextColor) {
            this.jg = anchorTextColor;
            return this;
        }

        public Builder setBackgroundColor(int backgroundColor) {
            this.jh = backgroundColor;
            this.ji = Color.argb(0, 0, 0, 0);
            this.jj = Color.argb(0, 0, 0, 0);
            return this;
        }

        public Builder setBackgroundGradient(int top, int bottom) {
            this.jh = Color.argb(0, 0, 0, 0);
            this.ji = bottom;
            this.jj = top;
            return this;
        }

        public Builder setBorderColor(int borderColor) {
            this.jk = borderColor;
            return this;
        }

        public Builder setBorderThickness(int borderThickness) {
            this.jl = borderThickness;
            return this;
        }

        public Builder setBorderType(int borderType) {
            this.jm = borderType;
            return this;
        }

        public Builder setCallButtonColor(int callButtonColor) {
            this.jn = callButtonColor;
            return this;
        }

        public Builder setCustomChannels(String channelIds) {
            this.jo = channelIds;
            return this;
        }

        public Builder setDescriptionTextColor(int descriptionTextColor) {
            this.jp = descriptionTextColor;
            return this;
        }

        public Builder setFontFace(String fontFace) {
            this.jq = fontFace;
            return this;
        }

        public Builder setHeaderTextColor(int headerTextColor) {
            this.jr = headerTextColor;
            return this;
        }

        public Builder setHeaderTextSize(int headerTextSize) {
            this.js = headerTextSize;
            return this;
        }

        public Builder setLocation(Location location) {
            this.dX.a(location);
            return this;
        }

        public Builder setQuery(String query) {
            this.jt = query;
            return this;
        }

        public Builder tagForChildDirectedTreatment(boolean tagForChildDirectedTreatment) {
            this.dX.e(tagForChildDirectedTreatment);
            return this;
        }
    }

    private SearchAdRequest(Builder builder) {
        this.jg = builder.jg;
        this.jh = builder.jh;
        this.ji = builder.ji;
        this.jj = builder.jj;
        this.jk = builder.jk;
        this.jl = builder.jl;
        this.jm = builder.jm;
        this.jn = builder.jn;
        this.jo = builder.jo;
        this.jp = builder.jp;
        this.jq = builder.jq;
        this.jr = builder.jr;
        this.js = builder.js;
        this.jt = builder.jt;
        this.dW = new af(builder.dX, this);
    }

    public int getAnchorTextColor() {
        return this.jg;
    }

    public int getBackgroundColor() {
        return this.jh;
    }

    public int getBackgroundGradientBottom() {
        return this.ji;
    }

    public int getBackgroundGradientTop() {
        return this.jj;
    }

    public int getBorderColor() {
        return this.jk;
    }

    public int getBorderThickness() {
        return this.jl;
    }

    public int getBorderType() {
        return this.jm;
    }

    public int getCallButtonColor() {
        return this.jn;
    }

    public String getCustomChannels() {
        return this.jo;
    }

    public int getDescriptionTextColor() {
        return this.jp;
    }

    public String getFontFace() {
        return this.jq;
    }

    public int getHeaderTextColor() {
        return this.jr;
    }

    public int getHeaderTextSize() {
        return this.js;
    }

    public Location getLocation() {
        return this.dW.getLocation();
    }

    public <T extends NetworkExtras> T getNetworkExtras(Class<T> cls) {
        return (T) this.dW.getNetworkExtras(cls);
    }

    public String getQuery() {
        return this.jt;
    }

    public boolean isTestDevice(Context context) {
        return this.dW.isTestDevice(context);
    }

    af v() {
        return this.dW;
    }
}
