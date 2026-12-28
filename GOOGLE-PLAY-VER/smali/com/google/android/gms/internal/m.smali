###### Class com.google.android.gms.internal.m (com.google.android.gms.internal.m)
.class Lcom/google/android/gms/internal/m;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/k;


# instance fields
.field private dR:Lcom/google/android/gms/internal/hr;

.field private dS:[B

.field private final dT:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/m;->dT:I

    invoke-virtual {p0}, Lcom/google/android/gms/internal/m;->reset()V

    return-void
.end method


# virtual methods
.method public b(IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/m;->dR:Lcom/google/android/gms/internal/hr;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/hr;->b(IJ)V

    return-void
.end method

.method public b(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/m;->dR:Lcom/google/android/gms/internal/hr;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/hr;->b(ILjava/lang/String;)V

    return-void
.end method

.method public h()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/google/android/gms/internal/m;->dR:Lcom/google/android/gms/internal/hr;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/hr;->fJ()I

    move-result v0

    if-gez v0, :cond_f

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_f
    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/google/android/gms/internal/m;->dS:[B

    :goto_13
    return-object v0

    :cond_14
    iget-object v1, p0, Lcom/google/android/gms/internal/m;->dS:[B

    array-length v1, v1

    sub-int v0, v1, v0

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/google/android/gms/internal/m;->dS:[B

    array-length v2, v0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_13
.end method

.method public reset()V
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/m;->dT:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/google/android/gms/internal/m;->dS:[B

    iget-object v0, p0, Lcom/google/android/gms/internal/m;->dS:[B

    invoke-static {v0}, Lcom/google/android/gms/internal/hr;->i([B)Lcom/google/android/gms/internal/hr;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/m;->dR:Lcom/google/android/gms/internal/hr;

    return-void
.end method
