###### Class com.google.android.gms.internal.hr (com.google.android.gms.internal.hr)
.class public final Lcom/google/android/gms/internal/hr;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/hr$a;
    }
.end annotation


# instance fields
.field private final CQ:I

.field private final buffer:[B

.field private position:I


# direct methods
.method private constructor <init>([BII)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/hr;->buffer:[B

    iput p2, p0, Lcom/google/android/gms/internal/hr;->position:I

    add-int v0, p2, p3

    iput v0, p0, Lcom/google/android/gms/internal/hr;->CQ:I

    return-void
.end method

.method public static an(Ljava/lang/String;)I
    .registers 3

    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0

    invoke-static {v1}, Lcom/google/android/gms/internal/hr;->by(I)I

    move-result v1

    array-length v0, v0
    :try_end_c
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_c} :catch_e

    add-int/2addr v0, v1

    return v0

    :catch_e
    move-exception v0

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "UTF-8 not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static b([BII)Lcom/google/android/gms/internal/hr;
    .registers 4

    new-instance v0, Lcom/google/android/gms/internal/hr;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/android/gms/internal/hr;-><init>([BII)V

    return-object v0
.end method

.method public static bu(I)I
    .registers 2

    if-ltz p0, :cond_7

    invoke-static {p0}, Lcom/google/android/gms/internal/hr;->by(I)I

    move-result v0

    :goto_6
    return v0

    :cond_7
    const/16 v0, 0xa

    goto :goto_6
.end method

.method public static bw(I)I
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/google/android/gms/internal/hv;->g(II)I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/hr;->by(I)I

    move-result v0

    return v0
.end method

.method public static by(I)I
    .registers 2

    and-int/lit8 v0, p0, -0x80

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    and-int/lit16 v0, p0, -0x4000

    if-nez v0, :cond_c

    const/4 v0, 0x2

    goto :goto_5

    :cond_c
    const/high16 v0, -0x200000

    and-int/2addr v0, p0

    if-nez v0, :cond_13

    const/4 v0, 0x3

    goto :goto_5

    :cond_13
    const/high16 v0, -0x10000000

    and-int/2addr v0, p0

    if-nez v0, :cond_1a

    const/4 v0, 0x4

    goto :goto_5

    :cond_1a
    const/4 v0, 0x5

    goto :goto_5
.end method

.method public static d(IJ)I
    .registers 5

    invoke-static {p0}, Lcom/google/android/gms/internal/hr;->bw(I)I

    move-result v0

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/hr;->m(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static d(ILjava/lang/String;)I
    .registers 4

    invoke-static {p0}, Lcom/google/android/gms/internal/hr;->bw(I)I

    move-result v0

    invoke-static {p1}, Lcom/google/android/gms/internal/hr;->an(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static e(II)I
    .registers 4

    invoke-static {p0}, Lcom/google/android/gms/internal/hr;->bw(I)I

    move-result v0

    invoke-static {p1}, Lcom/google/android/gms/internal/hr;->bu(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public static i([B)Lcom/google/android/gms/internal/hr;
    .registers 3

    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/google/android/gms/internal/hr;->b([BII)Lcom/google/android/gms/internal/hr;

    move-result-object v0

    return-object v0
.end method

.method public static m(J)I
    .registers 4

    invoke-static {p0, p1}, Lcom/google/android/gms/internal/hr;->p(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/hr;->o(J)I

    move-result v0

    return v0
.end method

.method public static o(J)I
    .registers 6

    const-wide/16 v2, 0x0

    const-wide/16 v0, -0x80

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_b

    const/4 v0, 0x1

    :goto_a
    return v0

    :cond_b
    const-wide/16 v0, -0x4000

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_14

    const/4 v0, 0x2

    goto :goto_a

    :cond_14
    const-wide/32 v0, -0x200000

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1e

    const/4 v0, 0x3

    goto :goto_a

    :cond_1e
    const-wide/32 v0, -0x10000000

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_28

    const/4 v0, 0x4

    goto :goto_a

    :cond_28
    const-wide v0, -0x800000000L

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_34

    const/4 v0, 0x5

    goto :goto_a

    :cond_34
    const-wide v0, -0x40000000000L

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_40

    const/4 v0, 0x6

    goto :goto_a

    :cond_40
    const-wide/high16 v0, -0x2000000000000L

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_49

    const/4 v0, 0x7

    goto :goto_a

    :cond_49
    const-wide/high16 v0, -0x100000000000000L

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_53

    const/16 v0, 0x8

    goto :goto_a

    :cond_53
    const-wide/high16 v0, -0x8000000000000000L

    and-long/2addr v0, p0

    cmp-long v0, v0, v2

    if-nez v0, :cond_5d

    const/16 v0, 0x9

    goto :goto_a

    :cond_5d
    const/16 v0, 0xa

    goto :goto_a
.end method

.method public static p(J)J
    .registers 6

    const/4 v0, 0x1

    shl-long v0, p0, v0

    const/16 v2, 0x3f

    shr-long v2, p0, v2

    xor-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public am(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length v1, v0

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/hr;->bx(I)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/hr;->j([B)V

    return-void
.end method

.method public b(B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/hr;->position:I

    iget v1, p0, Lcom/google/android/gms/internal/hr;->CQ:I

    if-ne v0, v1, :cond_10

    new-instance v0, Lcom/google/android/gms/internal/hr$a;

    iget v1, p0, Lcom/google/android/gms/internal/hr;->position:I

    iget v2, p0, Lcom/google/android/gms/internal/hr;->CQ:I

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/hr$a;-><init>(II)V

    throw v0

    :cond_10
    iget-object v0, p0, Lcom/google/android/gms/internal/hr;->buffer:[B

    iget v1, p0, Lcom/google/android/gms/internal/hr;->position:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/hr;->position:I

    aput-byte p1, v0, v1

    return-void
.end method

.method public b(IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/hr;->f(II)V

    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/internal/hr;->k(J)V

    return-void
.end method

.method public b(ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/hr;->f(II)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/hr;->am(Ljava/lang/String;)V

    return-void
.end method

.method public bt(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_6

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/hr;->bx(I)V

    :goto_5
    return-void

    :cond_6
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/hr;->n(J)V

    goto :goto_5
.end method

.method public bv(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-byte v0, p1

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/hr;->b(B)V

    return-void
.end method

.method public bx(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    and-int/lit8 v0, p1, -0x80

    if-nez v0, :cond_8

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/hr;->bv(I)V

    return-void

    :cond_8
    and-int/lit8 v0, p1, 0x7f

    or-int/lit16 v0, v0, 0x80

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/hr;->bv(I)V

    ushr-int/lit8 p1, p1, 0x7

    goto :goto_0
.end method

.method public c(IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/hr;->f(II)V

    invoke-virtual {p0, p2, p3}, Lcom/google/android/gms/internal/hr;->l(J)V

    return-void
.end method

.method public c([BII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/hr;->CQ:I

    iget v1, p0, Lcom/google/android/gms/internal/hr;->position:I

    sub-int/2addr v0, v1

    if-lt v0, p3, :cond_14

    iget-object v0, p0, Lcom/google/android/gms/internal/hr;->buffer:[B

    iget v1, p0, Lcom/google/android/gms/internal/hr;->position:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lcom/google/android/gms/internal/hr;->position:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/google/android/gms/internal/hr;->position:I

    return-void

    :cond_14
    new-instance v0, Lcom/google/android/gms/internal/hr$a;

    iget v1, p0, Lcom/google/android/gms/internal/hr;->position:I

    iget v2, p0, Lcom/google/android/gms/internal/hr;->CQ:I

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/hr$a;-><init>(II)V

    throw v0
.end method

.method public d(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/internal/hr;->f(II)V

    invoke-virtual {p0, p2}, Lcom/google/android/gms/internal/hr;->bt(I)V

    return-void
.end method

.method public f(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/hv;->g(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/hr;->bx(I)V

    return-void
.end method

.method public fJ()I
    .registers 3

    iget v0, p0, Lcom/google/android/gms/internal/hr;->CQ:I

    iget v1, p0, Lcom/google/android/gms/internal/hr;->position:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public fK()V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/hr;->fJ()I

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Did not write as much data as expected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    return-void
.end method

.method public j([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/google/android/gms/internal/hr;->c([BII)V

    return-void
.end method

.method public k(J)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/hr;->n(J)V

    return-void
.end method

.method public l(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/hr;->p(J)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/hr;->n(J)V

    return-void
.end method

.method public n(J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, -0x80

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_e

    long-to-int v0, p1

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/hr;->bv(I)V

    return-void

    :cond_e
    long-to-int v0, p1

    and-int/lit8 v0, v0, 0x7f

    or-int/lit16 v0, v0, 0x80

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/hr;->bv(I)V

    const/4 v0, 0x7

    ushr-long/2addr p1, v0

    goto :goto_0
.end method

###### Class com.google.android.gms.internal.hr.a (com.google.android.gms.internal.hr$a)
.class public Lcom/google/android/gms/internal/hr$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/hr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method constructor <init>(II)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CodedOutputStream was writing to a flat byte array and ran out of space (pos "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " limit "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
