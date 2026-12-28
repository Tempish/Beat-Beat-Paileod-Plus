###### Class org.anddev.andengine.extension.input.touch.controller.MultiTouch (org.anddev.andengine.extension.input.touch.controller.MultiTouch)
.class public Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;
.super Ljava/lang/Object;
.source "MultiTouch.java"


# static fields
.field private static SUPPORTED:Ljava/lang/Boolean;

.field private static SUPPORTED_DISTINCT:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    const/4 v0, 0x0

    .line 25
    sput-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED:Ljava/lang/Boolean;

    .line 26
    sput-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED_DISTINCT:Ljava/lang/Boolean;

    .line 16
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .registers 2
    .param p0, "pContext"    # Landroid/content/Context;

    .prologue
    .line 49
    sget-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED:Ljava/lang/Boolean;

    if-nez v0, :cond_1a

    .line 50
    const/4 v0, 0x5

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->isAndroidVersionOrHigher(I)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "android.hardware.touchscreen.multitouch"

    invoke-static {p0, v0}, Lorg/anddev/andengine/util/SystemUtils;->hasSystemFeature(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v0, 0x1

    :goto_14
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED:Ljava/lang/Boolean;

    .line 53
    :cond_1a
    sget-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 50
    :cond_21
    const/4 v0, 0x0

    goto :goto_14
.end method

.method public static isSupportedByAndroidVersion()Z
    .registers 1

    .prologue
    .line 45
    const/4 v0, 0x5

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->isAndroidVersionOrHigher(I)Z

    move-result v0

    return v0
.end method

.method public static isSupportedDistinct(Landroid/content/Context;)Z
    .registers 2
    .param p0, "pContext"    # Landroid/content/Context;

    .prologue
    .line 57
    sget-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED_DISTINCT:Ljava/lang/Boolean;

    if-nez v0, :cond_1a

    .line 58
    const/4 v0, 0x7

    invoke-static {v0}, Lorg/anddev/andengine/util/SystemUtils;->isAndroidVersionOrHigher(I)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "android.hardware.touchscreen.multitouch.distinct"

    invoke-static {p0, v0}, Lorg/anddev/andengine/util/SystemUtils;->hasSystemFeature(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v0, 0x1

    :goto_14
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED_DISTINCT:Ljava/lang/Boolean;

    .line 61
    :cond_1a
    sget-object v0, Lorg/anddev/andengine/extension/input/touch/controller/MultiTouch;->SUPPORTED_DISTINCT:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 58
    :cond_21
    const/4 v0, 0x0

    goto :goto_14
.end method
