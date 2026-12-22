###### Class kotlin.time.UnboundLocalDateTime (kotlin.time.UnboundLocalDateTime)
.class final Lkotlin/time/UnboundLocalDateTime;
.super Ljava/lang/Object;
.source "Instant.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkotlin/time/UnboundLocalDateTime$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0003\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0003J\u0008\u0010\u0017\u001a\u00020\u0018H\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\r\u00a8\u0006\u001a"
    }
    d2 = {
        "Lkotlin/time/UnboundLocalDateTime;",
        "",
        "year",
        "",
        "month",
        "day",
        "hour",
        "minute",
        "second",
        "nanosecond",
        "<init>",
        "(IIIIIII)V",
        "getYear",
        "()I",
        "getMonth",
        "getDay",
        "getHour",
        "getMinute",
        "getSecond",
        "getNanosecond",
        "toInstant",
        "Lkotlin/time/Instant;",
        "offsetSeconds",
        "toString",
        "",
        "Companion",
        "kotlin-stdlib"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lkotlin/time/UnboundLocalDateTime$Companion;


# instance fields
.field private final day:I

.field private final hour:I

.field private final minute:I

.field private final month:I

.field private final nanosecond:I

.field private final second:I

.field private final year:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lkotlin/time/UnboundLocalDateTime$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/time/UnboundLocalDateTime$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lkotlin/time/UnboundLocalDateTime;->Companion:Lkotlin/time/UnboundLocalDateTime$Companion;

    return-void
.end method

.method public constructor <init>(IIIIIII)V
    .registers 8
    .param p1, "year"    # I
    .param p2, "month"    # I
    .param p3, "day"    # I
    .param p4, "hour"    # I
    .param p5, "minute"    # I
    .param p6, "second"    # I
    .param p7, "nanosecond"    # I

    .line 434
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 435
    iput p1, p0, Lkotlin/time/UnboundLocalDateTime;->year:I

    .line 436
    iput p2, p0, Lkotlin/time/UnboundLocalDateTime;->month:I

    .line 437
    iput p3, p0, Lkotlin/time/UnboundLocalDateTime;->day:I

    .line 438
    iput p4, p0, Lkotlin/time/UnboundLocalDateTime;->hour:I

    .line 439
    iput p5, p0, Lkotlin/time/UnboundLocalDateTime;->minute:I

    .line 440
    iput p6, p0, Lkotlin/time/UnboundLocalDateTime;->second:I

    .line 441
    iput p7, p0, Lkotlin/time/UnboundLocalDateTime;->nanosecond:I

    .line 434
    return-void
.end method


# virtual methods
.method public final getDay()I
    .registers 2

    .line 437
    iget v0, p0, Lkotlin/time/UnboundLocalDateTime;->day:I

    return v0
.end method

.method public final getHour()I
    .registers 2

    .line 438
    iget v0, p0, Lkotlin/time/UnboundLocalDateTime;->hour:I

    return v0
.end method

.method public final getMinute()I
    .registers 2

    .line 439
    iget v0, p0, Lkotlin/time/UnboundLocalDateTime;->minute:I

    return v0
.end method

.method public final getMonth()I
    .registers 2

    .line 436
    iget v0, p0, Lkotlin/time/UnboundLocalDateTime;->month:I

    return v0
.end method

.method public final getNanosecond()I
    .registers 2

    .line 441
    iget v0, p0, Lkotlin/time/UnboundLocalDateTime;->nanosecond:I

    return v0
.end method

.method public final getSecond()I
    .registers 2

    .line 440
    iget v0, p0, Lkotlin/time/UnboundLocalDateTime;->second:I

    return v0
.end method

.method public final getYear()I
    .registers 2

    .line 435
    iget v0, p0, Lkotlin/time/UnboundLocalDateTime;->year:I

    return v0
.end method

.method public final toInstant(I)Lkotlin/time/Instant;
    .registers 16
    .param p1, "offsetSeconds"    # I

    .line 444
    move-object v0, p0

    check-cast v0, Lkotlin/time/UnboundLocalDateTime;

    .local v0, "$this$toInstant_u24lambda_u241":Lkotlin/time/UnboundLocalDateTime;
    const/4 v1, 0x0

    .line 446
    .local v1, "$i$a$-run-UnboundLocalDateTime$toInstant$epochSeconds$1":I
    move-object v2, v0

    .local v2, "$this$toInstant_u24lambda_u241_u24lambda_u240":Lkotlin/time/UnboundLocalDateTime;
    const/4 v3, 0x0

    .line 447
    .local v3, "$i$a$-run-UnboundLocalDateTime$toInstant$epochSeconds$1$epochDays$1":I
    iget v4, v2, Lkotlin/time/UnboundLocalDateTime;->year:I

    int-to-long v4, v4

    .line 448
    .local v4, "y":J
    const/16 v6, 0x16d

    int-to-long v6, v6

    mul-long/2addr v6, v4

    .line 449
    .local v6, "total":J
    const-wide/16 v8, 0x0

    cmp-long v8, v4, v8

    if-ltz v8, :cond_2d

    .line 451
    const/4 v8, 0x3

    int-to-long v8, v8

    add-long/2addr v8, v4

    const/4 v10, 0x4

    int-to-long v10, v10

    div-long/2addr v8, v10

    const/16 v10, 0x63

    int-to-long v10, v10

    add-long/2addr v10, v4

    const/16 v12, 0x64

    int-to-long v12, v12

    div-long/2addr v10, v12

    sub-long/2addr v8, v10

    const/16 v10, 0x18f

    int-to-long v10, v10

    add-long/2addr v10, v4

    const/16 v12, 0x190

    int-to-long v12, v12

    div-long/2addr v10, v12

    add-long/2addr v8, v10

    add-long/2addr v6, v8

    goto :goto_3e

    .line 454
    :cond_2d
    const/4 v8, -0x4

    int-to-long v8, v8

    div-long v8, v4, v8

    const/16 v10, -0x64

    int-to-long v10, v10

    div-long v10, v4, v10

    sub-long/2addr v8, v10

    const/16 v10, -0x190

    int-to-long v10, v10

    div-long v10, v4, v10

    add-long/2addr v8, v10

    sub-long/2addr v6, v8

    .line 458
    :goto_3e
    iget v8, v2, Lkotlin/time/UnboundLocalDateTime;->month:I

    mul-int/lit16 v8, v8, 0x16f

    add-int/lit16 v8, v8, -0x16a

    div-int/lit8 v8, v8, 0xc

    int-to-long v8, v8

    add-long/2addr v6, v8

    .line 459
    iget v8, v2, Lkotlin/time/UnboundLocalDateTime;->day:I

    add-int/lit8 v8, v8, -0x1

    int-to-long v8, v8

    add-long/2addr v6, v8

    .line 460
    iget v8, v2, Lkotlin/time/UnboundLocalDateTime;->month:I

    const/4 v9, 0x2

    if-le v8, v9, :cond_5f

    .line 461
    const-wide/16 v8, -0x1

    add-long/2addr v6, v8

    .line 462
    iget v10, v2, Lkotlin/time/UnboundLocalDateTime;->year:I

    invoke-static {v10}, Lkotlin/time/InstantKt;->isLeapYear(I)Z

    move-result v10

    if-nez v10, :cond_5f

    .line 463
    add-long/2addr v6, v8

    .line 466
    :cond_5f
    const v8, 0xafaa8

    int-to-long v8, v8

    sub-long/2addr v6, v8

    .line 446
    .end local v2    # "$this$toInstant_u24lambda_u241_u24lambda_u240":Lkotlin/time/UnboundLocalDateTime;
    .end local v3    # "$i$a$-run-UnboundLocalDateTime$toInstant$epochSeconds$1$epochDays$1":I
    .end local v4    # "y":J
    .end local v6    # "total":J
    move-wide v2, v6

    .line 468
    .local v2, "epochDays":J
    iget v4, v0, Lkotlin/time/UnboundLocalDateTime;->hour:I

    mul-int/lit16 v4, v4, 0xe10

    iget v5, v0, Lkotlin/time/UnboundLocalDateTime;->minute:I

    mul-int/lit8 v5, v5, 0x3c

    add-int/2addr v4, v5

    iget v5, v0, Lkotlin/time/UnboundLocalDateTime;->second:I

    add-int/2addr v4, v5

    .line 469
    .local v4, "daySeconds":I
    const v5, 0x15180

    int-to-long v5, v5

    mul-long/2addr v5, v2

    int-to-long v7, v4

    add-long/2addr v5, v7

    int-to-long v7, p1

    sub-long/2addr v5, v7

    .line 444
    .end local v0    # "$this$toInstant_u24lambda_u241":Lkotlin/time/UnboundLocalDateTime;
    .end local v1    # "$i$a$-run-UnboundLocalDateTime$toInstant$epochSeconds$1":I
    .end local v2    # "epochDays":J
    .end local v4    # "daySeconds":I
    move-wide v0, v5

    .line 471
    .local v0, "epochSeconds":J
    sget-object v2, Lkotlin/time/Instant;->Companion:Lkotlin/time/Instant$Companion;

    invoke-virtual {v2}, Lkotlin/time/Instant$Companion;->getMIN$kotlin_stdlib()Lkotlin/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/time/Instant;->getEpochSeconds()J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-ltz v2, :cond_a0

    sget-object v2, Lkotlin/time/Instant;->Companion:Lkotlin/time/Instant$Companion;

    invoke-virtual {v2}, Lkotlin/time/Instant$Companion;->getMAX$kotlin_stdlib()Lkotlin/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/time/Instant;->getEpochSeconds()J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-gtz v2, :cond_a0

    .line 475
    sget-object v2, Lkotlin/time/Instant;->Companion:Lkotlin/time/Instant$Companion;

    iget v3, p0, Lkotlin/time/UnboundLocalDateTime;->nanosecond:I

    invoke-virtual {v2, v0, v1, v3}, Lkotlin/time/Instant$Companion;->fromEpochSeconds(JI)Lkotlin/time/Instant;

    move-result-object v2

    return-object v2

    .line 472
    :cond_a0
    new-instance v2, Lkotlin/time/InstantFormatException;

    .line 473
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The parsed date is outside the range representable by Instant (Unix epoch second "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x29

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 472
    invoke-direct {v2, v3}, Lkotlin/time/InstantFormatException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UnboundLocalDateTime("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lkotlin/time/UnboundLocalDateTime;->year:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lkotlin/time/UnboundLocalDateTime;->month:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lkotlin/time/UnboundLocalDateTime;->day:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lkotlin/time/UnboundLocalDateTime;->hour:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lkotlin/time/UnboundLocalDateTime;->minute:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lkotlin/time/UnboundLocalDateTime;->second:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lkotlin/time/UnboundLocalDateTime;->nanosecond:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class kotlin.time.UnboundLocalDateTime.Companion (kotlin.time.UnboundLocalDateTime$Companion)
.class public final Lkotlin/time/UnboundLocalDateTime$Companion;
.super Ljava/lang/Object;
.source "Instant.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkotlin/time/UnboundLocalDateTime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lkotlin/time/UnboundLocalDateTime$Companion;",
        "",
        "<init>",
        "()V",
        "fromInstant",
        "Lkotlin/time/UnboundLocalDateTime;",
        "instant",
        "Lkotlin/time/Instant;",
        "kotlin-stdlib"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lkotlin/time/UnboundLocalDateTime$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromInstant(Lkotlin/time/Instant;)Lkotlin/time/UnboundLocalDateTime;
    .registers 41
    .param p1, "instant"    # Lkotlin/time/Instant;

    const-string v0, "instant"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 482
    invoke-virtual/range {p1 .. p1}, Lkotlin/time/Instant;->getEpochSeconds()J

    move-result-wide v2

    .line 483
    .local v2, "localSecond":J
    const-wide/32 v4, 0x15180

    div-long v6, v2, v4

    xor-long v8, v2, v4

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    const-wide/16 v8, -0x1

    if-gez v0, :cond_21

    mul-long v12, v6, v4

    cmp-long v0, v12, v2

    if-eqz v0, :cond_21

    add-long/2addr v6, v8

    .line 484
    .local v6, "epochDays":J
    :cond_21
    rem-long v12, v2, v4

    xor-long v14, v12, v4

    neg-long v8, v12

    or-long/2addr v8, v12

    and-long/2addr v8, v14

    const/16 v0, 0x3f

    shr-long/2addr v8, v0

    and-long/2addr v4, v8

    add-long/2addr v12, v4

    long-to-int v0, v12

    .line 485
    .local v0, "secsOfDay":I
    const/4 v4, 0x0

    .line 486
    .local v4, "year":I
    const/4 v5, 0x0

    .line 487
    .local v5, "month":I
    const/4 v8, 0x0

    .line 489
    .local v8, "day":I
    move-object/from16 v9, p0

    check-cast v9, Lkotlin/time/UnboundLocalDateTime$Companion;

    .local v9, "$this$fromInstant_u24lambda_u240":Lkotlin/time/UnboundLocalDateTime$Companion;
    const/4 v12, 0x0

    .line 490
    .local v12, "$i$a$-run-UnboundLocalDateTime$Companion$fromInstant$1":I
    const v13, 0xafaa8

    int-to-long v13, v13

    add-long/2addr v13, v6

    .line 492
    .local v13, "zeroDay":J
    const/16 v15, 0x3c

    int-to-long v10, v15

    sub-long/2addr v13, v10

    .line 494
    const-wide/16 v10, 0x0

    .line 495
    .local v10, "adjust":J
    const-wide/16 v18, 0x0

    cmp-long v15, v13, v18

    if-gez v15, :cond_63

    .line 496
    const-wide/16 v21, 0x1

    add-long v23, v13, v21

    move-wide/from16 v25, v2

    const v15, 0x23ab1

    .end local v2    # "localSecond":J
    .local v25, "localSecond":J
    int-to-long v1, v15

    div-long v23, v23, v1

    move v15, v4

    .end local v4    # "year":I
    .local v15, "year":I
    sub-long v3, v23, v21

    .line 497
    .local v3, "adjustCycles":J
    move/from16 v21, v5

    move-wide/from16 v22, v6

    const/16 v5, 0x190

    .end local v5    # "month":I
    .end local v6    # "epochDays":J
    .local v21, "month":I
    .local v22, "epochDays":J
    int-to-long v6, v5

    mul-long v10, v3, v6

    .line 498
    neg-long v6, v3

    mul-long/2addr v6, v1

    add-long/2addr v13, v6

    goto :goto_6c

    .line 495
    .end local v3    # "adjustCycles":J
    .end local v15    # "year":I
    .end local v21    # "month":I
    .end local v22    # "epochDays":J
    .end local v25    # "localSecond":J
    .restart local v2    # "localSecond":J
    .restart local v4    # "year":I
    .restart local v5    # "month":I
    .restart local v6    # "epochDays":J
    :cond_63
    move-wide/from16 v25, v2

    move v15, v4

    move/from16 v21, v5

    move-wide/from16 v22, v6

    const/16 v5, 0x190

    .line 500
    .end local v2    # "localSecond":J
    .end local v4    # "year":I
    .end local v5    # "month":I
    .end local v6    # "epochDays":J
    .restart local v15    # "year":I
    .restart local v21    # "month":I
    .restart local v22    # "epochDays":J
    .restart local v25    # "localSecond":J
    :goto_6c
    int-to-long v1, v5

    mul-long v3, v1, v13

    const/16 v5, 0x24f

    int-to-long v5, v5

    add-long/2addr v3, v5

    const v5, 0x23ab1

    int-to-long v5, v5

    div-long/2addr v3, v5

    .line 501
    .local v3, "yearEst":J
    const/16 v5, 0x16d

    int-to-long v5, v5

    mul-long v27, v5, v3

    const/4 v7, 0x4

    move/from16 v20, v8

    .end local v8    # "day":I
    .local v20, "day":I
    int-to-long v7, v7

    div-long v29, v3, v7

    add-long v27, v27, v29

    move-object/from16 v24, v9

    .end local v9    # "$this$fromInstant_u24lambda_u240":Lkotlin/time/UnboundLocalDateTime$Companion;
    .local v24, "$this$fromInstant_u24lambda_u240":Lkotlin/time/UnboundLocalDateTime$Companion;
    const/16 v9, 0x64

    move-wide/from16 v29, v10

    .end local v10    # "adjust":J
    .local v29, "adjust":J
    int-to-long v9, v9

    div-long v31, v3, v9

    sub-long v27, v27, v31

    div-long v31, v3, v1

    add-long v27, v27, v31

    sub-long v27, v13, v27

    .line 502
    .local v27, "doyEst":J
    const-wide/16 v18, 0x0

    cmp-long v11, v27, v18

    if-gez v11, :cond_af

    .line 503
    const-wide/16 v16, -0x1

    add-long v3, v3, v16

    .line 504
    mul-long/2addr v5, v3

    div-long v7, v3, v7

    add-long/2addr v5, v7

    div-long v7, v3, v9

    sub-long/2addr v5, v7

    div-long v1, v3, v1

    add-long/2addr v5, v1

    sub-long v27, v13, v5

    move-wide/from16 v1, v27

    goto :goto_b1

    .line 502
    :cond_af
    move-wide/from16 v1, v27

    .line 506
    .end local v27    # "doyEst":J
    .local v1, "doyEst":J
    :goto_b1
    add-long v3, v3, v29

    .line 508
    long-to-int v5, v1

    .line 511
    .local v5, "marchDoy0":I
    mul-int/lit8 v6, v5, 0x5

    add-int/lit8 v6, v6, 0x2

    div-int/lit16 v6, v6, 0x99

    .line 512
    .local v6, "marchMonth0":I
    add-int/lit8 v7, v6, 0x2

    rem-int/lit8 v7, v7, 0xc

    add-int/lit8 v7, v7, 0x1

    .line 513
    .end local v21    # "month":I
    .local v7, "month":I
    mul-int/lit16 v8, v6, 0x132

    add-int/lit8 v8, v8, 0x5

    div-int/lit8 v8, v8, 0xa

    sub-int v8, v5, v8

    add-int/lit8 v8, v8, 0x1

    .line 514
    .end local v20    # "day":I
    .restart local v8    # "day":I
    div-int/lit8 v9, v6, 0xa

    int-to-long v9, v9

    add-long/2addr v9, v3

    long-to-int v9, v9

    .line 515
    .end local v15    # "year":I
    .local v9, "year":I
    nop

    .line 489
    .end local v1    # "doyEst":J
    .end local v3    # "yearEst":J
    .end local v5    # "marchDoy0":I
    .end local v6    # "marchMonth0":I
    .end local v12    # "$i$a$-run-UnboundLocalDateTime$Companion$fromInstant$1":I
    .end local v13    # "zeroDay":J
    .end local v24    # "$this$fromInstant_u24lambda_u240":Lkotlin/time/UnboundLocalDateTime$Companion;
    .end local v29    # "adjust":J
    nop

    .line 516
    div-int/lit16 v1, v0, 0xe10

    .line 517
    .local v1, "hours":I
    mul-int/lit16 v2, v1, 0xe10

    sub-int v2, v0, v2

    .line 518
    .local v2, "secondWithoutHours":I
    div-int/lit8 v3, v2, 0x3c

    .line 519
    .local v3, "minutes":I
    mul-int/lit8 v4, v3, 0x3c

    sub-int v4, v2, v4

    .line 520
    .local v4, "second":I
    new-instance v5, Lkotlin/time/UnboundLocalDateTime;

    invoke-virtual/range {p1 .. p1}, Lkotlin/time/Instant;->getNanosecondsOfSecond()I

    move-result v38

    move-object/from16 v31, v5

    move/from16 v32, v9

    move/from16 v33, v7

    move/from16 v34, v8

    move/from16 v35, v1

    move/from16 v36, v3

    move/from16 v37, v4

    invoke-direct/range {v31 .. v38}, Lkotlin/time/UnboundLocalDateTime;-><init>(IIIIIII)V

    return-object v5
.end method
