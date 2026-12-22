###### Class org.godotengine.godot.io.StorageScope (org.godotengine.godot.io.StorageScope)
.class public final enum Lorg/godotengine/godot/io/StorageScope;
.super Ljava/lang/Enum;
.source "StorageScope.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/StorageScope$Identifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/godotengine/godot/io/StorageScope;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\t\u0008\u0080\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\tB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008\u00a8\u0006\n"
    }
    d2 = {
        "Lorg/godotengine/godot/io/StorageScope;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "ASSETS",
        "APP",
        "SHARED",
        "SAF",
        "UNKNOWN",
        "Identifier",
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

.field private static final synthetic $VALUES:[Lorg/godotengine/godot/io/StorageScope;

.field public static final enum APP:Lorg/godotengine/godot/io/StorageScope;

.field public static final enum ASSETS:Lorg/godotengine/godot/io/StorageScope;

.field public static final enum SAF:Lorg/godotengine/godot/io/StorageScope;

.field public static final enum SHARED:Lorg/godotengine/godot/io/StorageScope;

.field public static final enum UNKNOWN:Lorg/godotengine/godot/io/StorageScope;


# direct methods
.method private static final synthetic $values()[Lorg/godotengine/godot/io/StorageScope;
    .registers 5

    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->ASSETS:Lorg/godotengine/godot/io/StorageScope;

    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    sget-object v2, Lorg/godotengine/godot/io/StorageScope;->SHARED:Lorg/godotengine/godot/io/StorageScope;

    sget-object v3, Lorg/godotengine/godot/io/StorageScope;->SAF:Lorg/godotengine/godot/io/StorageScope;

    sget-object v4, Lorg/godotengine/godot/io/StorageScope;->UNKNOWN:Lorg/godotengine/godot/io/StorageScope;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/godotengine/godot/io/StorageScope;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 47
    new-instance v0, Lorg/godotengine/godot/io/StorageScope;

    const-string v1, "ASSETS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/io/StorageScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/io/StorageScope;->ASSETS:Lorg/godotengine/godot/io/StorageScope;

    .line 52
    new-instance v0, Lorg/godotengine/godot/io/StorageScope;

    const-string v1, "APP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/io/StorageScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    .line 57
    new-instance v0, Lorg/godotengine/godot/io/StorageScope;

    const-string v1, "SHARED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/io/StorageScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/io/StorageScope;->SHARED:Lorg/godotengine/godot/io/StorageScope;

    .line 62
    new-instance v0, Lorg/godotengine/godot/io/StorageScope;

    const-string v1, "SAF"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/io/StorageScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/io/StorageScope;->SAF:Lorg/godotengine/godot/io/StorageScope;

    .line 67
    new-instance v0, Lorg/godotengine/godot/io/StorageScope;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/godotengine/godot/io/StorageScope;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/godotengine/godot/io/StorageScope;->UNKNOWN:Lorg/godotengine/godot/io/StorageScope;

    invoke-static {}, Lorg/godotengine/godot/io/StorageScope;->$values()[Lorg/godotengine/godot/io/StorageScope;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/StorageScope;->$VALUES:[Lorg/godotengine/godot/io/StorageScope;

    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->$VALUES:[Lorg/godotengine/godot/io/StorageScope;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/StorageScope;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 43
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/godotengine/godot/io/StorageScope;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 172
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;
    .registers 2
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lorg/godotengine/godot/io/StorageScope;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 172
    check-cast v0, Lorg/godotengine/godot/io/StorageScope;

    return-object v0
.end method

.method public static values()[Lorg/godotengine/godot/io/StorageScope;
    .registers 1

    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->$VALUES:[Lorg/godotengine/godot/io/StorageScope;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 172
    check-cast v0, [Lorg/godotengine/godot/io/StorageScope;

    return-object v0
.end method

###### Class org.godotengine.godot.io.StorageScope.Identifier (org.godotengine.godot.io.StorageScope$Identifier)
.class public final Lorg/godotengine/godot/io/StorageScope$Identifier;
.super Ljava/lang/Object;
.source "StorageScope.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/StorageScope;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Identifier"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0007J\u0010\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0007R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lorg/godotengine/godot/io/StorageScope$Identifier;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "internalAppDir",
        "",
        "internalCacheDir",
        "externalAppDir",
        "obbDir",
        "sharedDir",
        "downloadsSharedDir",
        "documentsSharedDir",
        "canAccess",
        "",
        "path",
        "identifyStorageScope",
        "Lorg/godotengine/godot/io/StorageScope;",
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
.field public static final ACCESS_RESOURCES_PREFIX:Ljava/lang/String; = "res://"

.field public static final ASSETS_PREFIX:Ljava/lang/String; = "assets://"

.field public static final CONTENT_PREFIX:Ljava/lang/String; = "content://"

.field public static final Companion:Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;


# instance fields
.field private final documentsSharedDir:Ljava/lang/String;

.field private final downloadsSharedDir:Ljava/lang/String;

.field private final externalAppDir:Ljava/lang/String;

.field private final internalAppDir:Ljava/lang/String;

.field private final internalCacheDir:Ljava/lang/String;

.field private final obbDir:Ljava/lang/String;

.field private final sharedDir:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/StorageScope$Identifier;->Companion:Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->internalAppDir:Ljava/lang/String;

    .line 78
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->internalCacheDir:Ljava/lang/String;

    .line 79
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_29

    :cond_28
    move-object v1, v0

    :goto_29
    iput-object v1, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->externalAppDir:Ljava/lang/String;

    .line 80
    invoke-virtual {p1}, Landroid/content/Context;->getObbDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_35

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    :cond_35
    iput-object v0, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->obbDir:Ljava/lang/String;

    .line 81
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->sharedDir:Ljava/lang/String;

    .line 82
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->downloadsSharedDir:Ljava/lang/String;

    .line 83
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->documentsSharedDir:Ljava/lang/String;

    .line 69
    return-void
.end method


# virtual methods
.method public final canAccess(Ljava/lang/String;)Z
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    .line 89
    invoke-virtual {p0, p1}, Lorg/godotengine/godot/io/StorageScope$Identifier;->identifyStorageScope(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;

    move-result-object v0

    .line 90
    .local v0, "storageScope":Lorg/godotengine/godot/io/StorageScope;
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    if-eq v0, v1, :cond_f

    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->SHARED:Lorg/godotengine/godot/io/StorageScope;

    if-ne v0, v1, :cond_d

    goto :goto_f

    :cond_d
    const/4 v1, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v1, 0x1

    :goto_10
    return v1
.end method

.method public final identifyStorageScope(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;
    .registers 10
    .param p1, "path"    # Ljava/lang/String;

    .line 97
    if-nez p1, :cond_5

    .line 98
    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->UNKNOWN:Lorg/godotengine/godot/io/StorageScope;

    return-object v0

    .line 101
    :cond_5
    const-string v0, "assets://"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 102
    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->ASSETS:Lorg/godotengine/godot/io/StorageScope;

    return-object v0

    .line 105
    :cond_13
    sget-object v0, Lorg/godotengine/godot/Godot;->Companion:Lorg/godotengine/godot/Godot$Companion;

    invoke-virtual {v0}, Lorg/godotengine/godot/Godot$Companion;->isTemplateBuild$lib_templateDebug()Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "res://"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 106
    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->ASSETS:Lorg/godotengine/godot/io/StorageScope;

    return-object v0

    .line 110
    :cond_26
    const-string v0, "content://"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 111
    sget-object v0, Lorg/godotengine/godot/io/StorageScope;->SAF:Lorg/godotengine/godot/io/StorageScope;

    return-object v0

    .line 114
    :cond_31
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 115
    .local v0, "pathFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isAbsolute()Z

    move-result v4

    if-nez v4, :cond_4f

    .line 116
    new-instance v4, Ljava/io/File;

    invoke-static {}, Lorg/godotengine/godot/GodotLib;->getProjectResourceDir()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v4

    .line 117
    invoke-virtual {v0}, Ljava/io/File;->isAbsolute()Z

    move-result v4

    if-nez v4, :cond_4f

    .line 118
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->UNKNOWN:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 124
    :cond_4f
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    if-lt v4, v5, :cond_5e

    .line 125
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 126
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 129
    :cond_5e
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    .line 131
    .local v4, "canonicalPathFile":Ljava/lang/String;
    iget-object v6, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->internalAppDir:Ljava/lang/String;

    if-eqz v6, :cond_74

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->internalAppDir:Ljava/lang/String;

    invoke-static {v4, v6, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_74

    .line 132
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 135
    :cond_74
    iget-object v6, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->internalCacheDir:Ljava/lang/String;

    if-eqz v6, :cond_86

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->internalCacheDir:Ljava/lang/String;

    invoke-static {v4, v6, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_86

    .line 136
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 139
    :cond_86
    iget-object v6, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->externalAppDir:Ljava/lang/String;

    if-eqz v6, :cond_98

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->externalAppDir:Ljava/lang/String;

    invoke-static {v4, v6, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_98

    .line 140
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 143
    :cond_98
    const-string v6, "ANDROID_ROOT"

    invoke-static {v6}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 144
    .local v6, "rootDir":Ljava/lang/String;
    if-eqz v6, :cond_ac

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4, v6, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ac

    .line 145
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 148
    :cond_ac
    iget-object v7, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->obbDir:Ljava/lang/String;

    if-eqz v7, :cond_be

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->obbDir:Ljava/lang/String;

    invoke-static {v4, v7, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_be

    .line 149
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 152
    :cond_be
    iget-object v7, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->sharedDir:Ljava/lang/String;

    if-eqz v7, :cond_f2

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->sharedDir:Ljava/lang/String;

    invoke-static {v4, v7, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f2

    .line 153
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v7, v5, :cond_d4

    .line 156
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 161
    :cond_d4
    iget-object v5, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->downloadsSharedDir:Ljava/lang/String;

    if-eqz v5, :cond_e0

    iget-object v5, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->downloadsSharedDir:Ljava/lang/String;

    invoke-static {v4, v5, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ec

    .line 162
    :cond_e0
    iget-object v5, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->documentsSharedDir:Ljava/lang/String;

    if-eqz v5, :cond_ef

    iget-object v5, p0, Lorg/godotengine/godot/io/StorageScope$Identifier;->documentsSharedDir:Ljava/lang/String;

    invoke-static {v4, v5, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ef

    .line 163
    :cond_ec
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 166
    :cond_ef
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->SHARED:Lorg/godotengine/godot/io/StorageScope;

    return-object v1

    .line 169
    :cond_f2
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->UNKNOWN:Lorg/godotengine/godot/io/StorageScope;

    return-object v1
.end method

###### Class org.godotengine.godot.io.StorageScope.Identifier.Companion (org.godotengine.godot.io.StorageScope$Identifier$Companion)
.class public final Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;
.super Ljava/lang/Object;
.source "StorageScope.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/StorageScope$Identifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;",
        "",
        "<init>",
        "()V",
        "ACCESS_RESOURCES_PREFIX",
        "",
        "ASSETS_PREFIX",
        "CONTENT_PREFIX",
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

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/StorageScope$Identifier$Companion;-><init>()V

    return-void
.end method
