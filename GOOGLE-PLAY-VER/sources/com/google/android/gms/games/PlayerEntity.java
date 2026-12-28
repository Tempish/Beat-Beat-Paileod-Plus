package com.google.android.gms.games;

import android.database.CharArrayBuffer;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.dg;
import com.google.android.gms.internal.ds;
import com.google.android.gms.internal.eo;
import com.google.android.gms.internal.ey;

/* JADX INFO: loaded from: classes.dex */
public final class PlayerEntity extends ey implements Player {
    public static final Parcelable.Creator<PlayerEntity> CREATOR = new a();
    private final int kZ;
    private final String pW;
    private final String qK;
    private final long qL;
    private final Uri qb;
    private final Uri qc;

    static final class a extends d {
        a() {
        }

        @Override // com.google.android.gms.games.d, android.os.Parcelable.Creator
        /* JADX INFO: renamed from: V */
        public PlayerEntity createFromParcel(Parcel parcel) {
            if (PlayerEntity.c(PlayerEntity.by()) || PlayerEntity.D(PlayerEntity.class.getCanonicalName())) {
                return super.createFromParcel(parcel);
            }
            String string = parcel.readString();
            String string2 = parcel.readString();
            String string3 = parcel.readString();
            String string4 = parcel.readString();
            return new PlayerEntity(1, string, string2, string3 == null ? null : Uri.parse(string3), string4 != null ? Uri.parse(string4) : null, parcel.readLong());
        }
    }

    PlayerEntity(int versionCode, String playerId, String displayName, Uri iconImageUri, Uri hiResImageUri, long retrievedTimestamp) {
        this.kZ = versionCode;
        this.qK = playerId;
        this.pW = displayName;
        this.qb = iconImageUri;
        this.qc = hiResImageUri;
        this.qL = retrievedTimestamp;
    }

    public PlayerEntity(Player player) {
        this.kZ = 1;
        this.qK = player.getPlayerId();
        this.pW = player.getDisplayName();
        this.qb = player.getIconImageUri();
        this.qc = player.getHiResImageUri();
        this.qL = player.getRetrievedTimestamp();
        dg.d(this.qK);
        dg.d(this.pW);
        dg.n(this.qL > 0);
    }

    static int a(Player player) {
        return ds.hashCode(player.getPlayerId(), player.getDisplayName(), player.getIconImageUri(), player.getHiResImageUri(), Long.valueOf(player.getRetrievedTimestamp()));
    }

    static boolean a(Player player, Object obj) {
        if (!(obj instanceof Player)) {
            return false;
        }
        if (player == obj) {
            return true;
        }
        Player player2 = (Player) obj;
        return ds.equal(player2.getPlayerId(), player.getPlayerId()) && ds.equal(player2.getDisplayName(), player.getDisplayName()) && ds.equal(player2.getIconImageUri(), player.getIconImageUri()) && ds.equal(player2.getHiResImageUri(), player.getHiResImageUri()) && ds.equal(Long.valueOf(player2.getRetrievedTimestamp()), Long.valueOf(player.getRetrievedTimestamp()));
    }

    static String b(Player player) {
        return ds.e(player).a("PlayerId", player.getPlayerId()).a("DisplayName", player.getDisplayName()).a("IconImageUri", player.getIconImageUri()).a("HiResImageUri", player.getHiResImageUri()).a("RetrievedTimestamp", Long.valueOf(player.getRetrievedTimestamp())).toString();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        return a(this, obj);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.google.android.gms.common.data.Freezable
    public Player freeze() {
        return this;
    }

    @Override // com.google.android.gms.games.Player
    public String getDisplayName() {
        return this.pW;
    }

    @Override // com.google.android.gms.games.Player
    public void getDisplayName(CharArrayBuffer dataOut) {
        eo.b(this.pW, dataOut);
    }

    @Override // com.google.android.gms.games.Player
    public Uri getHiResImageUri() {
        return this.qc;
    }

    @Override // com.google.android.gms.games.Player
    public Uri getIconImageUri() {
        return this.qb;
    }

    @Override // com.google.android.gms.games.Player
    public String getPlayerId() {
        return this.qK;
    }

    @Override // com.google.android.gms.games.Player
    public long getRetrievedTimestamp() {
        return this.qL;
    }

    public int getVersionCode() {
        return this.kZ;
    }

    @Override // com.google.android.gms.games.Player
    public boolean hasHiResImage() {
        return getHiResImageUri() != null;
    }

    @Override // com.google.android.gms.games.Player
    public boolean hasIconImage() {
        return getIconImageUri() != null;
    }

    public int hashCode() {
        return a(this);
    }

    @Override // com.google.android.gms.common.data.Freezable
    public boolean isDataValid() {
        return true;
    }

    public String toString() {
        return b(this);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel dest, int flags) {
        if (!bz()) {
            d.a(this, dest, flags);
            return;
        }
        dest.writeString(this.qK);
        dest.writeString(this.pW);
        dest.writeString(this.qb == null ? null : this.qb.toString());
        dest.writeString(this.qc != null ? this.qc.toString() : null);
        dest.writeLong(this.qL);
    }
}
