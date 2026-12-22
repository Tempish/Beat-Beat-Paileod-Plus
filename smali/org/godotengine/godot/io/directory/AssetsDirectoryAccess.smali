###### Class org.godotengine.godot.io.directory.AssetsDirectoryAccess (org.godotengine.godot.io.directory.AssetsDirectoryAccess)
.class public final Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;
.super Ljava/lang/Object;
.source "AssetsDirectoryAccess.kt"

# interfaces
.implements Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$DirectoryAccess;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;,
        Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\t\n\u0002\u0008\u0008\u0008\u0000\u0018\u0000 \'2\u00020\u0001:\u0002\'(B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\nH\u0016J\u0010\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\nH\u0016J\u0010\u0010\u0017\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\nH\u0016J\u0010\u0010\u0018\u001a\u00020\u00132\u0006\u0010\u0010\u001a\u00020\nH\u0016J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0010\u001a\u00020\nH\u0016J\u0008\u0010\u001b\u001a\u00020\nH\u0016J\u0010\u0010\u001c\u001a\u00020\u00132\u0006\u0010\u001d\u001a\u00020\nH\u0016J\u0010\u0010\u001e\u001a\u00020\u000f2\u0006\u0010\u001f\u001a\u00020\u0013H\u0016J\u0008\u0010 \u001a\u00020!H\u0016J\u0018\u0010\"\u001a\u00020\u000f2\u0006\u0010#\u001a\u00020\u00132\u0006\u0010$\u001a\u00020\u0013H\u0016J\u0010\u0010%\u001a\u00020\u000f2\u0006\u0010&\u001a\u00020\u0013H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006)"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;",
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$DirectoryAccess;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "assetManager",
        "Landroid/content/res/AssetManager;",
        "kotlin.jvm.PlatformType",
        "lastDirId",
        "",
        "dirs",
        "Landroid/util/SparseArray;",
        "Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;",
        "hasDirId",
        "",
        "dirId",
        "dirOpen",
        "path",
        "",
        "dirExists",
        "fileExists",
        "dirIsDir",
        "isCurrentHidden",
        "dirNext",
        "dirClose",
        "",
        "getDriveCount",
        "getDrive",
        "drive",
        "makeDir",
        "dir",
        "getSpaceLeft",
        "",
        "rename",
        "from",
        "to",
        "remove",
        "filename",
        "Companion",
        "AssetDir",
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
.field public static final Companion:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final assetManager:Landroid/content/res/AssetManager;

.field private final context:Landroid/content/Context;

.field private final dirs:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;",
            ">;"
        }
    .end annotation
.end field

.field private lastDirId:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->Companion:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;

    .line 49
    const-class v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->context:Landroid/content/Context;

    .line 64
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->assetManager:Landroid/content/res/AssetManager;

    .line 66
    const/4 v0, 0x1

    iput v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->lastDirId:I

    .line 67
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirs:Landroid/util/SparseArray;

    .line 46
    return-void
.end method


# virtual methods
.method public dirClose(I)V
    .registers 3
    .param p1, "dirId"    # I

    .line 156
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 157
    return-void
.end method

.method public dirExists(Ljava/lang/String;)Z
    .registers 8
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    sget-object v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->Companion:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;

    invoke-virtual {v0, p1}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;->getAssetsPath$lib_templateDebug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 94
    .local v0, "assetsPath":Ljava/lang/String;
    nop

    .line 95
    const/4 v1, 0x0

    :try_start_d
    iget-object v2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->assetManager:Landroid/content/res/AssetManager;

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_16

    return v1

    .line 99
    .local v2, "files":[Ljava/lang/String;
    :cond_16
    array-length v3, v2
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_17} :catch_1d

    const/4 v4, 0x1

    if-nez v3, :cond_1b

    move v1, v4

    :cond_1b
    xor-int/2addr v1, v4

    return v1

    .line 100
    .end local v2    # "files":[Ljava/lang/String;
    :catch_1d
    move-exception v2

    .line 101
    .local v2, "e":Ljava/io/IOException;
    sget-object v3, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->TAG:Ljava/lang/String;

    const-string v4, "Exception on dirExists"

    move-object v5, v2

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v3, v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    return v1
.end method

.method public dirIsDir(I)Z
    .registers 9
    .param p1, "dirId"    # I

    .line 109
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "get(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    .line 111
    .local v0, "ad":Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getCurrent()I

    move-result v1

    .line 112
    .local v1, "idx":I
    if-lez v1, :cond_15

    .line 113
    add-int/lit8 v1, v1, -0x1

    .line 116
    :cond_15
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getFiles()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1e

    .line 117
    return v3

    .line 120
    :cond_1e
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getFiles()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    .line 123
    .local v2, "fileName":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getPath()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    move-object v4, v2

    goto :goto_4d

    :cond_32
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 124
    .local v4, "filePath":Ljava/lang/String;
    :goto_4d
    iget-object v5, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->assetManager:Landroid/content/res/AssetManager;

    invoke-virtual {v5, v4}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 125
    .local v5, "fileContents":[Ljava/lang/String;
    if-eqz v5, :cond_57

    array-length v6, v5

    goto :goto_58

    :cond_57
    move v6, v3

    :goto_58
    if-lez v6, :cond_5b

    const/4 v3, 0x1

    :cond_5b
    return v3
.end method

.method public dirNext(I)Ljava/lang/String;
    .registers 6
    .param p1, "dirId"    # I

    .line 145
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "get(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    .line 147
    .local v0, "ad":Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getCurrent()I

    move-result v1

    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getFiles()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    if-lt v1, v2, :cond_24

    .line 148
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getCurrent()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->setCurrent(I)V

    .line 149
    const-string v1, ""

    return-object v1

    .line 152
    :cond_24
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getFiles()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getCurrent()I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {v0, v3}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->setCurrent(I)V

    aget-object v1, v1, v2

    return-object v1
.end method

.method public dirOpen(Ljava/lang/String;)I
    .registers 13
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    sget-object v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->Companion:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;

    invoke-virtual {v0, p1}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;->getAssetsPath$lib_templateDebug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 73
    .local v0, "assetsPath":Ljava/lang/String;
    nop

    .line 74
    const/4 v7, -0x1

    :try_start_d
    iget-object v1, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->assetManager:Landroid/content/res/AssetManager;

    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_16

    return v7

    :cond_16
    move-object v8, v1

    .line 78
    .local v8, "files":[Ljava/lang/String;
    array-length v1, v8

    const/4 v9, 0x1

    if-nez v1, :cond_1d

    move v1, v9

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    if-eqz v1, :cond_21

    .line 79
    return v7

    .line 82
    :cond_21
    new-instance v10, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, v10

    move-object v2, v0

    move-object v3, v8

    invoke-direct/range {v1 .. v6}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;-><init>(Ljava/lang/String;[Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v1, v10

    .line 84
    .local v1, "ad":Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
    iget-object v2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirs:Landroid/util/SparseArray;

    iget v3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->lastDirId:I

    add-int/2addr v3, v9

    iput v3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->lastDirId:I

    iget v3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->lastDirId:I

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 85
    iget v2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->lastDirId:I
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_3b} :catch_3c

    return v2

    .line 86
    .end local v1    # "ad":Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
    .end local v8    # "files":[Ljava/lang/String;
    :catch_3c
    move-exception v1

    .line 87
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->TAG:Ljava/lang/String;

    const-string v3, "Exception on dirOpen"

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    return v7
.end method

.method public fileExists(Ljava/lang/String;)Z
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    iget-object v1, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lorg/godotengine/godot/io/file/AssetData$Companion;->fileExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getDrive(I)Ljava/lang/String;
    .registers 3
    .param p1, "drive"    # I

    .line 161
    const-string v0, ""

    return-object v0
.end method

.method public getDriveCount()I
    .registers 2

    .line 159
    const/4 v0, 0x0

    return v0
.end method

.method public getSpaceLeft()J
    .registers 3

    .line 165
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public hasDirId(I)Z
    .registers 3
    .param p1, "dirId"    # I

    .line 69
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public isCurrentHidden(I)Z
    .registers 10
    .param p1, "dirId"    # I

    .line 129
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirs:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    .line 131
    .local v0, "ad":Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getCurrent()I

    move-result v1

    .line 132
    .local v1, "idx":I
    if-lez v1, :cond_10

    .line 133
    add-int/lit8 v1, v1, -0x1

    .line 136
    :cond_10
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getFiles()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x0

    if-lt v1, v2, :cond_19

    .line 137
    return v3

    .line 140
    :cond_19
    invoke-virtual {v0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->getFiles()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    .line 141
    .local v2, "fileName":Ljava/lang/String;
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/16 v7, 0x2e

    invoke-static {v4, v7, v3, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v3

    return v3
.end method

.method public makeDir(Ljava/lang/String;)Z
    .registers 3
    .param p1, "dir"    # Ljava/lang/String;

    const-string v0, "dir"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    const/4 v0, 0x0

    return v0
.end method

.method public remove(Ljava/lang/String;)Z
    .registers 3
    .param p1, "filename"    # Ljava/lang/String;

    const-string v0, "filename"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 169
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p1}, Lorg/godotengine/godot/io/file/AssetData$Companion;->delete(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "from"    # Ljava/lang/String;
    .param p2, "to"    # Ljava/lang/String;

    const-string v0, "from"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "to"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p1, p2}, Lorg/godotengine/godot/io/file/AssetData$Companion;->rename(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

###### Class org.godotengine.godot.io.directory.AssetsDirectoryAccess.AssetDir (org.godotengine.godot.io.directory.AssetsDirectoryAccess$AssetDir)
.class final Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
.super Ljava/lang/Object;
.source "AssetsDirectoryAccess.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AssetDir"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\u0014\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\rJ\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J2\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0017J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0019\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0005\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u001d"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;",
        "",
        "path",
        "",
        "files",
        "",
        "current",
        "",
        "<init>",
        "(Ljava/lang/String;[Ljava/lang/String;I)V",
        "getPath",
        "()Ljava/lang/String;",
        "getFiles",
        "()[Ljava/lang/String;",
        "[Ljava/lang/String;",
        "getCurrent",
        "()I",
        "setCurrent",
        "(I)V",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Ljava/lang/String;[Ljava/lang/String;I)Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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


# instance fields
.field private current:I

.field private final files:[Ljava/lang/String;

.field private final path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "files"    # [Ljava/lang/String;
    .param p3, "current"    # I

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "files"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    iput-object p2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    iput p3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;[Ljava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    .line 62
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_5

    const/4 p3, 0x0

    :cond_5
    invoke-direct {p0, p1, p2, p3}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;-><init>(Ljava/lang/String;[Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic copy$default(Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;Ljava/lang/String;[Ljava/lang/String;IILjava/lang/Object;)Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget p3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->copy(Ljava/lang/String;[Ljava/lang/String;I)Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    return v0
.end method

.method public final copy(Ljava/lang/String;[Ljava/lang/String;I)Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;
    .registers 5

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "files"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    invoke-direct {v0, p1, p2, p3}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;-><init>(Ljava/lang/String;[Ljava/lang/String;I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;

    iget-object v3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    iget-object v4, v1, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    return v2

    :cond_18
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    iget-object v4, v1, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    return v2

    :cond_23
    iget v3, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    iget v1, v1, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    if-eq v3, v1, :cond_2a

    return v2

    :cond_2a
    return v0
.end method

.method public final getCurrent()I
    .registers 2

    .line 62
    iget v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    return v0
.end method

.method public final getFiles()[Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    return-object v0
.end method

.method public final getPath()Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final setCurrent(I)V
    .registers 2
    .param p1, "<set-?>"    # I

    .line 62
    iput p1, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->path:Ljava/lang/String;

    iget-object v1, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->files:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$AssetDir;->current:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AssetDir(path="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", files="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", current="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.godotengine.godot.io.directory.AssetsDirectoryAccess.Companion (org.godotengine.godot.io.directory.AssetsDirectoryAccess$Companion)
.class public final Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;
.super Ljava/lang/Object;
.source "AssetsDirectoryAccess.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0015\u0010\u0007\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008\tR\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "getAssetsPath",
        "originalPath",
        "getAssetsPath$lib_templateDebug",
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

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAssetsPath$lib_templateDebug(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "originalPath"    # Ljava/lang/String;

    const-string v0, "originalPath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v1, "separator"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    const-string v4, "substring(...)"

    if-eqz v0, :cond_25

    .line 53
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 55
    :cond_25
    const-string v0, "assets://"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 56
    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 58
    :cond_37
    return-object p1
.end method
