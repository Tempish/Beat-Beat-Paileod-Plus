###### Class com.google.android.gms.internal.es (com.google.android.gms.internal.es)
.class public final Lcom/google/android/gms/internal/es;
.super Ljava/lang/Object;


# direct methods
.method private static K(I)Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, p0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method public static ck()Z
    .registers 1

    const/16 v0, 0xb

    invoke-static {v0}, Lcom/google/android/gms/internal/es;->K(I)Z

    move-result v0

    return v0
.end method

.method public static cl()Z
    .registers 1

    const/16 v0, 0xc

    invoke-static {v0}, Lcom/google/android/gms/internal/es;->K(I)Z

    move-result v0

    return v0
.end method

.method public static cm()Z
    .registers 1

    const/16 v0, 0xd

    invoke-static {v0}, Lcom/google/android/gms/internal/es;->K(I)Z

    move-result v0

    return v0
.end method

.method public static cn()Z
    .registers 1

    const/16 v0, 0xe

    invoke-static {v0}, Lcom/google/android/gms/internal/es;->K(I)Z

    move-result v0

    return v0
.end method

.method public static co()Z
    .registers 1

    const/16 v0, 0x10

    invoke-static {v0}, Lcom/google/android/gms/internal/es;->K(I)Z

    move-result v0

    return v0
.end method

.method public static cp()Z
    .registers 1

    const/16 v0, 0x11

    invoke-static {v0}, Lcom/google/android/gms/internal/es;->K(I)Z

    move-result v0

    return v0
.end method
