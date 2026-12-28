###### Class org.anddev.andengine.util.DataUtils (org.anddev.andengine.util.DataUtils)
.class public Lorg/anddev/andengine/util/DataUtils;
.super Ljava/lang/Object;
.source "DataUtils.java"

# interfaces
.implements Lorg/anddev/andengine/util/constants/DataConstants;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static unsignedByteToInt(B)I
    .registers 2
    .param p0, "bByte"    # B

    .prologue
    .line 34
    and-int/lit16 v0, p0, 0xff

    return v0
.end method
