###### Class com.google.android.gms.internal.v (com.google.android.gms.internal.v)
.class public final Lcom/google/android/gms/internal/v;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/internal/safeparcel/SafeParcelable;


# static fields
.field public static final CREATOR:Lcom/google/android/gms/internal/w;


# instance fields
.field public final eA:Z

.field public final eB:Z

.field public final eC:Ljava/lang/String;

.field public final eD:Lcom/google/android/gms/internal/ai;

.field public final eE:Landroid/location/Location;

.field public final ex:J

.field public final extras:Landroid/os/Bundle;

.field public final ey:I

.field public final ez:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final tagForChildDirectedTreatment:I

.field public final versionCode:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/w;

    invoke-direct {v0}, Lcom/google/android/gms/internal/w;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/v;->CREATOR:Lcom/google/android/gms/internal/w;

    return-void
.end method

.method constructor <init>(IJLandroid/os/Bundle;ILjava/util/List;ZIZLjava/lang/String;Lcom/google/android/gms/internal/ai;Landroid/location/Location;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJ",
            "Landroid/os/Bundle;",
            "I",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;ZIZ",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/internal/ai;",
            "Landroid/location/Location;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/v;->versionCode:I

    iput-wide p2, p0, Lcom/google/android/gms/internal/v;->ex:J

    iput-object p4, p0, Lcom/google/android/gms/internal/v;->extras:Landroid/os/Bundle;

    iput p5, p0, Lcom/google/android/gms/internal/v;->ey:I

    iput-object p6, p0, Lcom/google/android/gms/internal/v;->ez:Ljava/util/List;

    iput-boolean p7, p0, Lcom/google/android/gms/internal/v;->eA:Z

    iput p8, p0, Lcom/google/android/gms/internal/v;->tagForChildDirectedTreatment:I

    iput-boolean p9, p0, Lcom/google/android/gms/internal/v;->eB:Z

    iput-object p10, p0, Lcom/google/android/gms/internal/v;->eC:Ljava/lang/String;

    iput-object p11, p0, Lcom/google/android/gms/internal/v;->eD:Lcom/google/android/gms/internal/ai;

    iput-object p12, p0, Lcom/google/android/gms/internal/v;->eE:Landroid/location/Location;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/af;)V
    .registers 6

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lcom/google/android/gms/internal/v;->versionCode:I

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->getBirthday()Ljava/util/Date;

    move-result-object v0

    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    :goto_11
    iput-wide v0, p0, Lcom/google/android/gms/internal/v;->ex:J

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->getGender()I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/v;->ey:I

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->getKeywords()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6d

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    :goto_2c
    iput-object v0, p0, Lcom/google/android/gms/internal/v;->ez:Ljava/util/List;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/af;->isTestDevice(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/v;->eA:Z

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->S()I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/v;->tagForChildDirectedTreatment:I

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->getLocation()Landroid/location/Location;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/v;->eE:Landroid/location/Location;

    const-class v0, Lcom/google/android/gms/ads/mediation/admob/AdMobExtras;

    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/af;->getNetworkExtras(Ljava/lang/Class;)Lcom/google/android/gms/ads/mediation/NetworkExtras;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/ads/mediation/admob/AdMobExtras;

    if-eqz v0, :cond_6f

    invoke-virtual {v0}, Lcom/google/android/gms/ads/mediation/admob/AdMobExtras;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    :goto_4e
    iput-object v0, p0, Lcom/google/android/gms/internal/v;->extras:Landroid/os/Bundle;

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->getManualImpressionsEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/v;->eB:Z

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->getPublisherProvidedId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/v;->eC:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/google/android/gms/internal/af;->Q()Lcom/google/android/gms/ads/search/SearchAdRequest;

    move-result-object v0

    if-eqz v0, :cond_67

    new-instance v2, Lcom/google/android/gms/internal/ai;

    invoke-direct {v2, v0}, Lcom/google/android/gms/internal/ai;-><init>(Lcom/google/android/gms/ads/search/SearchAdRequest;)V

    :cond_67
    iput-object v2, p0, Lcom/google/android/gms/internal/v;->eD:Lcom/google/android/gms/internal/ai;

    return-void

    :cond_6a
    const-wide/16 v0, -0x1

    goto :goto_11

    :cond_6d
    move-object v0, v2

    goto :goto_2c

    :cond_6f
    move-object v0, v2

    goto :goto_4e
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .prologue
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/w;->a(Lcom/google/android/gms/internal/v;Landroid/os/Parcel;I)V

    return-void
.end method
