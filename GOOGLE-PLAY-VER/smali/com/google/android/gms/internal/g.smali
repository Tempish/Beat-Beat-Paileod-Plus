###### Class com.google.android.gms.internal.g (com.google.android.gms.internal.g)
.class public Lcom/google/android/gms/internal/g;
.super Lcom/google/android/gms/internal/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/g$a;
    }
.end annotation


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/j;Lcom/google/android/gms/internal/k;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/f;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/j;Lcom/google/android/gms/internal/k;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Landroid/content/Context;)Lcom/google/android/gms/internal/g;
    .registers 6

    new-instance v0, Lcom/google/android/gms/internal/a;

    invoke-direct {v0}, Lcom/google/android/gms/internal/a;-><init>()V

    invoke-static {p0, p1, v0}, Lcom/google/android/gms/internal/g;->a(Ljava/lang/String;Landroid/content/Context;Lcom/google/android/gms/internal/j;)V

    new-instance v1, Lcom/google/android/gms/internal/g;

    new-instance v2, Lcom/google/android/gms/internal/m;

    const/16 v3, 0xef

    invoke-direct {v2, v3}, Lcom/google/android/gms/internal/m;-><init>(I)V

    invoke-direct {v1, p1, v0, v2}, Lcom/google/android/gms/internal/g;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/j;Lcom/google/android/gms/internal/k;)V

    return-object v1
.end method


# virtual methods
.method protected b(Landroid/content/Context;)V
    .registers 7

    const-wide/16 v0, 0x1

    invoke-super {p0, p1}, Lcom/google/android/gms/internal/f;->b(Landroid/content/Context;)V

    :try_start_5
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/g;->f(Landroid/content/Context;)Lcom/google/android/gms/internal/g$a;
    :try_end_8
    .catch Lcom/google/android/gms/common/GooglePlayServicesNotAvailableException; {:try_start_5 .. :try_end_8} :catch_2e
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_20

    move-result-object v2

    const/16 v3, 0x1c

    :try_start_b
    invoke-virtual {v2}, Lcom/google/android/gms/internal/g$a;->isLimitAdTrackingEnabled()Z

    move-result v4

    if-eqz v4, :cond_2b

    :goto_11
    invoke-virtual {p0, v3, v0, v1}, Lcom/google/android/gms/internal/g;->a(IJ)V

    invoke-virtual {v2}, Lcom/google/android/gms/internal/g$a;->getId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    const/16 v1, 0x1e

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/g;->a(ILjava/lang/String;)V

    :cond_1f
    :goto_1f
    return-void

    :catch_20
    move-exception v0

    const/16 v0, 0x1c

    const-wide/16 v1, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/google/android/gms/internal/g;->a(IJ)V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_28} :catch_29

    goto :goto_1f

    :catch_29
    move-exception v0

    goto :goto_1f

    :cond_2b
    const-wide/16 v0, 0x0

    goto :goto_11

    :catch_2e
    move-exception v0

    goto :goto_1f
.end method

.method f(Landroid/content/Context;)Lcom/google/android/gms/internal/g$a;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/google/android/gms/common/GooglePlayServicesNotAvailableException;
        }
    .end annotation

    const/4 v0, 0x0

    const/16 v7, 0x10

    :try_start_3
    invoke-static {p1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient;->getAdvertisingIdInfo(Landroid/content/Context;)Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;
    :try_end_6
    .catch Lcom/google/android/gms/common/GooglePlayServicesRepairableException; {:try_start_3 .. :try_end_6} :catch_4d

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->getId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_65

    const-string v1, "^[a-fA-F0-9]{8}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{4}-[a-fA-F0-9]{12}$"

    invoke-virtual {v2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    new-array v4, v7, [B

    move v1, v0

    :goto_18
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v0, v5, :cond_54

    const/16 v5, 0x8

    if-eq v0, v5, :cond_2e

    const/16 v5, 0xd

    if-eq v0, v5, :cond_2e

    const/16 v5, 0x12

    if-eq v0, v5, :cond_2e

    const/16 v5, 0x17

    if-ne v0, v5, :cond_30

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    :cond_30
    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v7}, Ljava/lang/Character;->digit(CI)I

    move-result v5

    shl-int/lit8 v5, v5, 0x4

    add-int/lit8 v6, v0, 0x1

    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6, v7}, Ljava/lang/Character;->digit(CI)I

    move-result v6

    add-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, 0x2

    goto :goto_18

    :catch_4d
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_54
    iget-object v0, p0, Lcom/google/android/gms/internal/g;->dw:Lcom/google/android/gms/internal/j;

    const/4 v1, 0x1

    invoke-interface {v0, v4, v1}, Lcom/google/android/gms/internal/j;->a([BZ)Ljava/lang/String;

    move-result-object v0

    :goto_5b
    new-instance v1, Lcom/google/android/gms/internal/g$a;

    invoke-virtual {v3}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->isLimitAdTrackingEnabled()Z

    move-result v2

    invoke-direct {v1, p0, v0, v2}, Lcom/google/android/gms/internal/g$a;-><init>(Lcom/google/android/gms/internal/g;Ljava/lang/String;Z)V

    return-object v1

    :cond_65
    move-object v0, v2

    goto :goto_5b
.end method

###### Class com.google.android.gms.internal.g.a (com.google.android.gms.internal.g$a)
.class Lcom/google/android/gms/internal/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field private dH:Ljava/lang/String;

.field private dI:Z

.field final synthetic dJ:Lcom/google/android/gms/internal/g;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/g;Ljava/lang/String;Z)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/gms/internal/g$a;->dJ:Lcom/google/android/gms/internal/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/g$a;->dH:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/google/android/gms/internal/g$a;->dI:Z

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/g$a;->dH:Ljava/lang/String;

    return-object v0
.end method

.method public isLimitAdTrackingEnabled()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/g$a;->dI:Z

    return v0
.end method
