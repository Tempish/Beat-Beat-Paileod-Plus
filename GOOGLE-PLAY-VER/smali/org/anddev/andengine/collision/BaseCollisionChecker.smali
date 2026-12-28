###### Class org.anddev.andengine.collision.BaseCollisionChecker (org.anddev.andengine.collision.BaseCollisionChecker)
.class public Lorg/anddev/andengine/collision/BaseCollisionChecker;
.super Ljava/lang/Object;
.source "BaseCollisionChecker.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAxisAlignedRectangleCollision(FFFFFFFF)Z
    .registers 9
    .param p0, "pLeftA"    # F
    .param p1, "pTopA"    # F
    .param p2, "pRightA"    # F
    .param p3, "pBottomA"    # F
    .param p4, "pLeftB"    # F
    .param p5, "pTopB"    # F
    .param p6, "pRightB"    # F
    .param p7, "pBottomB"    # F

    .prologue
    .line 36
    cmpg-float v0, p0, p6

    if-gez v0, :cond_12

    .line 37
    cmpg-float v0, p4, p2

    if-gez v0, :cond_12

    .line 38
    cmpg-float v0, p1, p7

    if-gez v0, :cond_12

    .line 39
    cmpg-float v0, p5, p3

    if-gez v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    .line 36
    goto :goto_11
.end method

.method public static relativeCCW(FFFFFF)I
    .registers 10
    .param p0, "pX1"    # F
    .param p1, "pY1"    # F
    .param p2, "pX2"    # F
    .param p3, "pY2"    # F
    .param p4, "pPX"    # F
    .param p5, "pPY"    # F

    .prologue
    const/4 v3, 0x0

    .line 80
    sub-float/2addr p2, p0

    .line 81
    sub-float/2addr p3, p1

    .line 82
    sub-float/2addr p4, p0

    .line 83
    sub-float/2addr p5, p1

    .line 84
    mul-float v1, p4, p3

    mul-float v2, p5, p2

    sub-float v0, v1, v2

    .line 85
    .local v0, "ccw":F
    cmpl-float v1, v0, v3

    if-nez v1, :cond_26

    .line 92
    mul-float v1, p4, p2

    mul-float v2, p5, p3

    add-float v0, v1, v2

    .line 93
    cmpl-float v1, v0, v3

    if-lez v1, :cond_26

    .line 101
    sub-float/2addr p4, p2

    .line 102
    sub-float/2addr p5, p3

    .line 103
    mul-float v1, p4, p2

    mul-float v2, p5, p3

    add-float v0, v1, v2

    .line 104
    cmpg-float v1, v0, v3

    if-gez v1, :cond_26

    .line 105
    const/4 v0, 0x0

    .line 109
    :cond_26
    cmpg-float v1, v0, v3

    if-gez v1, :cond_2c

    const/4 v1, -0x1

    :goto_2b
    return v1

    :cond_2c
    cmpl-float v1, v0, v3

    if-lez v1, :cond_32

    const/4 v1, 0x1

    goto :goto_2b

    :cond_32
    const/4 v1, 0x0

    goto :goto_2b
.end method
