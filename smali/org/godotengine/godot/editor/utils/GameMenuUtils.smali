###### Class org.godotengine.godot.editor.utils.GameMenuUtils (org.godotengine.godot.editor.utils.GameMenuUtils)
.class public final Lorg/godotengine/godot/editor/utils/GameMenuUtils;
.super Ljava/lang/Object;
.source "GameMenuUtils.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001!B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0011\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0087 J\t\u0010\u000b\u001a\u00020\u0008H\u0087 J\u0011\u0010\u000c\u001a\u00020\u00082\u0006\u0010\r\u001a\u00020\u000eH\u0087 J\u0011\u0010\u000f\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u000eH\u0087 J\u0011\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00020\nH\u0087 J\u0011\u0010\u0013\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0087 J\u0011\u0010\u0014\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u000eH\u0087 J\t\u0010\u0015\u001a\u00020\u0008H\u0087 J\t\u0010\u0016\u001a\u00020\u0008H\u0087 J\t\u0010\u0017\u001a\u00020\u0008H\u0087 J\u0011\u0010\u0018\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0087 J\t\u0010\u0019\u001a\u00020\u0008H\u0087 J\u0011\u0010\u001a\u001a\u00020\u00082\u0006\u0010\u001b\u001a\u00020\u001cH\u0087 J\u0006\u0010\u001d\u001a\u00020\u001eJ\u000e\u0010\u001f\u001a\u00020\u00082\u0006\u0010 \u001a\u00020\u001eR\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lorg/godotengine/godot/editor/utils/GameMenuUtils;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "setSuspend",
        "",
        "enabled",
        "",
        "nextFrame",
        "setNodeType",
        "type",
        "",
        "setSelectMode",
        "mode",
        "setSelectionVisible",
        "visible",
        "setCameraOverride",
        "setCameraManipulateMode",
        "resetCamera2DPosition",
        "resetCamera3DPosition",
        "playMainScene",
        "setDebugMuteAudio",
        "resetTimeScale",
        "setTimeScale",
        "scale",
        "",
        "fetchGameEmbedMode",
        "Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;",
        "saveGameEmbedMode",
        "gameEmbedMode",
        "GameEmbedMode",
        "lib_templateDebug"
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
.field public static final INSTANCE:Lorg/godotengine/godot/editor/utils/GameMenuUtils;

.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils;

    invoke-direct {v0}, Lorg/godotengine/godot/editor/utils/GameMenuUtils;-><init>()V

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils;->INSTANCE:Lorg/godotengine/godot/editor/utils/GameMenuUtils;

    .line 42
    const-class v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final native nextFrame()V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native playMainScene()V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native resetCamera2DPosition()V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native resetCamera3DPosition()V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native resetTimeScale()V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setCameraManipulateMode(I)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setCameraOverride(Z)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setDebugMuteAudio(Z)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setNodeType(I)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setSelectMode(I)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setSelectionVisible(Z)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setSuspend(Z)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method public static final native setTimeScale(D)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method


# virtual methods
.method public final fetchGameEmbedMode()Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    .registers 5

    .line 111
    nop

    .line 112
    :try_start_1
    const-string v0, "run/window_placement/game_embed_mode"

    invoke-static {v0}, Lorg/godotengine/godot/GodotLib;->getEditorSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 113
    .local v0, "gameEmbedModeValue":I
    sget-object v1, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->Companion:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;

    invoke-virtual {v1, v0}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;->fromNativeValue$lib_templateDebug(I)Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    move-result-object v1

    if-nez v1, :cond_15

    sget-object v1, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->AUTO:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_15} :catch_16

    .line 114
    .local v1, "gameEmbedMode":Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    :cond_15
    return-object v1

    .line 115
    .end local v0    # "gameEmbedModeValue":I
    .end local v1    # "gameEmbedMode":Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    :catch_16
    move-exception v0

    .line 116
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lorg/godotengine/godot/editor/utils/GameMenuUtils;->TAG:Ljava/lang/String;

    const-string v2, "Unable to retrieve game embed mode"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 117
    sget-object v1, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->AUTO:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    return-object v1
.end method

.method public final saveGameEmbedMode(Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;)V
    .registers 4
    .param p1, "gameEmbedMode"    # Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    const-string v0, "gameEmbedMode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    invoke-virtual {p1}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->getNativeValue$lib_templateDebug()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "run/window_placement/game_embed_mode"

    invoke-static {v1, v0}, Lorg/godotengine/godot/GodotLib;->setEditorSetting(Ljava/lang/String;Ljava/lang/Object;)V

    .line 128
    return-void
.end method

###### Class org.godotengine.godot.editor.utils.GameMenuUtils.GameEmbedMode (org.godotengine.godot.editor.utils.GameMenuUtils$GameEmbedMode)
.class public final enum Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
.super Ljava/lang/Enum;
.source "GameMenuUtils.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/editor/utils/GameMenuUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "GameEmbedMode"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\u0008\u0086\u0081\u0002\u0018\u0000 \u000b2\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u000bB\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0014\u0010\u0002\u001a\u00020\u0003X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000c"
    }
    d2 = {
        "Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;",
        "",
        "nativeValue",
        "",
        "<init>",
        "(Ljava/lang/String;II)V",
        "getNativeValue$lib_templateDebug",
        "()I",
        "DISABLED",
        "AUTO",
        "ENABLED",
        "Companion",
        "lib_templateDebug"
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

.field public static final enum AUTO:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

.field public static final Companion:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;

.field public static final enum DISABLED:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

.field public static final enum ENABLED:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

.field public static final SETTING_KEY:Ljava/lang/String; = "run/window_placement/game_embed_mode"


# instance fields
.field private final nativeValue:I


# direct methods
.method private static final synthetic $values()[Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    .registers 3

    sget-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->DISABLED:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    sget-object v1, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->AUTO:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    sget-object v2, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->ENABLED:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    filled-new-array {v0, v1, v2}, [Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 48
    new-instance v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    const/4 v1, -0x1

    const-string v2, "DISABLED"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->DISABLED:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    new-instance v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    const-string v1, "AUTO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->AUTO:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    new-instance v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    const-string v1, "ENABLED"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3, v2}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->ENABLED:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    invoke-static {}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->$values()[Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->$VALUES:[Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    sget-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->$VALUES:[Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->Companion:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "nativeValue"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->nativeValue:I

    return-void
.end method

.method public static final fromNativeValue$lib_templateDebug(I)Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    .registers 2
    .param p0, "nativeValue"    # I
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->Companion:Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;

    invoke-virtual {v0, p0}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;->fromNativeValue$lib_templateDebug(I)Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    move-result-object v0

    .line 61
    return-object v0
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 63
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    .registers 2
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 63
    check-cast v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    return-object v0
.end method

.method public static values()[Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    .registers 1

    sget-object v0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->$VALUES:[Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 63
    check-cast v0, [Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    return-object v0
.end method


# virtual methods
.method public final getNativeValue$lib_templateDebug()I
    .registers 2

    .line 47
    iget v0, p0, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->nativeValue:I

    return v0
.end method

###### Class org.godotengine.godot.editor.utils.GameMenuUtils.GameEmbedMode.Companion (org.godotengine.godot.editor.utils.GameMenuUtils$GameEmbedMode$Companion)
.class public final Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;
.super Ljava/lang/Object;
.source "GameMenuUtils.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0017\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0001\u00a2\u0006\u0002\u0008\nR\u000e\u0010\u0004\u001a\u00020\u0005X\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;",
        "",
        "<init>",
        "()V",
        "SETTING_KEY",
        "",
        "fromNativeValue",
        "Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;",
        "nativeValue",
        "",
        "fromNativeValue$lib_templateDebug",
        "lib_templateDebug"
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

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromNativeValue$lib_templateDebug(I)Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    .registers 5
    .param p1, "nativeValue"    # I
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 55
    invoke-static {}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/enums/EnumEntries;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;

    .line 56
    .local v1, "mode":Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    invoke-virtual {v1}, Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;->getNativeValue$lib_templateDebug()I

    move-result v2

    if-ne v2, p1, :cond_8

    .line 57
    return-object v1

    .line 60
    .end local v1    # "mode":Lorg/godotengine/godot/editor/utils/GameMenuUtils$GameEmbedMode;
    :cond_1b
    const/4 v0, 0x0

    return-object v0
.end method
