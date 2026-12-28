###### Class com.google.android.gms.internal.df (com.google.android.gms.internal.df)
.class public final Lcom/google/android/gms/internal/df;
.super Landroid/widget/ImageView;


# instance fields
.field private mq:Landroid/net/Uri;

.field private mr:I

.field private ms:I


# virtual methods
.method public bs()I
    .registers 2

    iget v0, p0, Lcom/google/android/gms/internal/df;->mr:I

    return v0
.end method

.method public d(Landroid/net/Uri;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/df;->mq:Landroid/net/Uri;

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    iget v0, p0, Lcom/google/android/gms/internal/df;->ms:I

    if-eqz v0, :cond_c

    iget v0, p0, Lcom/google/android/gms/internal/df;->ms:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_c
    return-void
.end method

.method public x(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/gms/internal/df;->mr:I

    return-void
.end method
