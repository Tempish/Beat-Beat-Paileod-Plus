###### Class org.anddev.andengine.sensor.accelerometer.AccelerometerData (org.anddev.andengine.sensor.accelerometer.AccelerometerData)
.class public Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;
.super Lorg/anddev/andengine/sensor/BaseSensorData;
.source "AccelerometerData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;
    }
.end annotation


# static fields
.field private static final AXISSWAPS:[Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 22
    const/4 v0, 0x4

    new-array v0, v0, [Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;

    sput-object v0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->AXISSWAPS:[Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;

    .line 25
    sget-object v0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->AXISSWAPS:[Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;

    const/4 v1, 0x0

    new-instance v2, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$1;

    invoke-direct {v2}, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$1;-><init>()V

    aput-object v2, v0, v1

    .line 35
    sget-object v0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->AXISSWAPS:[Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;

    const/4 v1, 0x1

    new-instance v2, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$2;

    invoke-direct {v2}, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$2;-><init>()V

    aput-object v2, v0, v1

    .line 45
    sget-object v0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->AXISSWAPS:[Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;

    const/4 v1, 0x2

    new-instance v2, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$3;

    invoke-direct {v2}, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$3;-><init>()V

    aput-object v2, v0, v1

    .line 55
    sget-object v0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->AXISSWAPS:[Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;

    const/4 v1, 0x3

    new-instance v2, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$4;

    invoke-direct {v2}, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$4;-><init>()V

    aput-object v2, v0, v1

    .line 17
    return-void
.end method

.method public constructor <init>(I)V
    .registers 3
    .param p1, "pDisplayOrientation"    # I

    .prologue
    .line 75
    const/4 v0, 0x3

    invoke-direct {p0, v0, p1}, Lorg/anddev/andengine/sensor/BaseSensorData;-><init>(II)V

    .line 76
    return-void
.end method


# virtual methods
.method public getX()F
    .registers 3

    .prologue
    .line 83
    iget-object v0, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public getY()F
    .registers 3

    .prologue
    .line 87
    iget-object v0, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getZ()F
    .registers 3

    .prologue
    .line 91
    iget-object v0, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method public setValues([F)V
    .registers 4
    .param p1, "pValues"    # [F

    .prologue
    .line 108
    invoke-super {p0, p1}, Lorg/anddev/andengine/sensor/BaseSensorData;->setValues([F)V

    .line 110
    sget-object v0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->AXISSWAPS:[Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;

    iget v1, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mDisplayRotation:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    invoke-interface {v0, v1}, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;->swapAxis([F)V

    .line 111
    return-void
.end method

.method public setX(F)V
    .registers 4
    .param p1, "pX"    # F

    .prologue
    .line 95
    iget-object v0, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 96
    return-void
.end method

.method public setY(F)V
    .registers 4
    .param p1, "pY"    # F

    .prologue
    .line 99
    iget-object v0, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    const/4 v1, 0x1

    aput p1, v0, v1

    .line 100
    return-void
.end method

.method public setZ(F)V
    .registers 4
    .param p1, "pZ"    # F

    .prologue
    .line 103
    iget-object v0, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    const/4 v1, 0x2

    aput p1, v0, v1

    .line 104
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .prologue
    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Accelerometer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;->mValues:[F

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.anddev.andengine.sensor.accelerometer.AccelerometerData.AnonymousClass1 (org.anddev.andengine.sensor.accelerometer.AccelerometerData$1)
.class Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$1;
.super Ljava/lang/Object;
.source "AccelerometerData.java"

# interfaces
.implements Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public swapAxis([F)V
    .registers 7
    .param p1, "pValues"    # [F

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 28
    aget v2, p1, v3

    neg-float v0, v2

    .line 29
    .local v0, "x":F
    aget v1, p1, v4

    .line 30
    .local v1, "y":F
    aput v0, p1, v3

    .line 31
    aput v1, p1, v4

    .line 32
    return-void
.end method

###### Class org.anddev.andengine.sensor.accelerometer.AccelerometerData.AnonymousClass2 (org.anddev.andengine.sensor.accelerometer.AccelerometerData$2)
.class Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$2;
.super Ljava/lang/Object;
.source "AccelerometerData.java"

# interfaces
.implements Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public swapAxis([F)V
    .registers 6
    .param p1, "pValues"    # [F

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 38
    aget v0, p1, v3

    .line 39
    .local v0, "x":F
    aget v1, p1, v2

    .line 40
    .local v1, "y":F
    aput v0, p1, v2

    .line 41
    aput v1, p1, v3

    .line 42
    return-void
.end method

###### Class org.anddev.andengine.sensor.accelerometer.AccelerometerData.AnonymousClass3 (org.anddev.andengine.sensor.accelerometer.AccelerometerData$3)
.class Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$3;
.super Ljava/lang/Object;
.source "AccelerometerData.java"

# interfaces
.implements Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public swapAxis([F)V
    .registers 7
    .param p1, "pValues"    # [F

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 48
    aget v0, p1, v3

    .line 49
    .local v0, "x":F
    aget v2, p1, v4

    neg-float v1, v2

    .line 50
    .local v1, "y":F
    aput v0, p1, v3

    .line 51
    aput v1, p1, v4

    .line 52
    return-void
.end method

###### Class org.anddev.andengine.sensor.accelerometer.AccelerometerData.AnonymousClass4 (org.anddev.andengine.sensor.accelerometer.AccelerometerData$4)
.class Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$4;
.super Ljava/lang/Object;
.source "AccelerometerData.java"

# interfaces
.implements Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public swapAxis([F)V
    .registers 7
    .param p1, "pValues"    # [F

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 58
    aget v2, p1, v4

    neg-float v0, v2

    .line 59
    .local v0, "x":F
    aget v2, p1, v3

    neg-float v1, v2

    .line 60
    .local v1, "y":F
    aput v0, p1, v3

    .line 61
    aput v1, p1, v4

    .line 62
    return-void
.end method

###### Class org.anddev.andengine.sensor.accelerometer.AccelerometerData.IAxisSwap (org.anddev.andengine.sensor.accelerometer.AccelerometerData$IAxisSwap)
.class interface abstract Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData$IAxisSwap;
.super Ljava/lang/Object;
.source "AccelerometerData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/sensor/accelerometer/AccelerometerData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "IAxisSwap"
.end annotation


# virtual methods
.method public abstract swapAxis([F)V
.end method
