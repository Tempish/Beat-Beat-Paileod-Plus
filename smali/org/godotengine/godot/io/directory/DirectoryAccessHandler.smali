###### Class org.godotengine.godot.io.directory.DirectoryAccessHandler (org.godotengine.godot.io.directory.DirectoryAccessHandler)
.class public final Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;
.super Ljava/lang/Object;
.source "DirectoryAccessHandler.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;,
        Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;,
        Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$DirectoryAccess;,
        Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDirectoryAccessHandler.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DirectoryAccessHandler.kt\norg/godotengine/godot/io/directory/DirectoryAccessHandler\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,321:1\n1#2:322\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\n\n\u0002\u0010\t\n\u0002\u0008\t\u0018\u0000 /2\u00020\u0001:\u0003/01B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u000e\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\u0011J\u0018\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J\u0018\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u001a\u001a\u00020\u00182\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0011J\u000e\u0010\u001b\u001a\u00020\u00112\u0006\u0010\u001c\u001a\u00020\u0018J\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001c\u001a\u00020\u0018J\u000e\u0010\u001f\u001a\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u0018J\u000e\u0010 \u001a\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u0018J\u0018\u0010!\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020\u00182\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0011J\u0018\u0010\"\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020\u00182\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0011J\u000e\u0010#\u001a\u00020\u00182\u0006\u0010\u001a\u001a\u00020\u0018J\u0016\u0010$\u001a\u00020\u00112\u0006\u0010\u001a\u001a\u00020\u00182\u0006\u0010%\u001a\u00020\u0018J\u0018\u0010&\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020\u00182\u0008\u0010\'\u001a\u0004\u0018\u00010\u0011J\u000e\u0010(\u001a\u00020)2\u0006\u0010\u001a\u001a\u00020\u0018J\u001e\u0010*\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020\u00182\u0006\u0010+\u001a\u00020\u00112\u0006\u0010,\u001a\u00020\u0011J\u0018\u0010-\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00020\u00182\u0008\u0010.\u001a\u0004\u0018\u00010\u0011R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00062"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "storageScopeIdentifier",
        "Lorg/godotengine/godot/io/StorageScope$Identifier;",
        "assetsDirAccess",
        "Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;",
        "fileSystemDirAccess",
        "Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;",
        "lock",
        "Ljava/util/concurrent/locks/ReentrantLock;",
        "assetsFileExists",
        "",
        "assetsPath",
        "",
        "filesystemFileExists",
        "path",
        "hasDirId",
        "accessType",
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;",
        "dirId",
        "",
        "dirOpen",
        "nativeAccessType",
        "dirNext",
        "dirAccessId",
        "dirClose",
        "",
        "dirIsDir",
        "isCurrentHidden",
        "dirExists",
        "fileExists",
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
        "AccessType",
        "DirectoryAccess",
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
.field public static final Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;

.field public static final INVALID_DIR_ID:I = -0x1

.field public static final STARTING_DIR_ID:I = 0x1

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

.field private final fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

.field private final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;

    .line 47
    const-class v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    new-instance v0, Lorg/godotengine/godot/io/StorageScope$Identifier;

    invoke-direct {v0, p1}, Lorg/godotengine/godot/io/StorageScope$Identifier;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;

    .line 148
    new-instance v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-direct {v0, p1}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    .line 149
    new-instance v0, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    iget-object v1, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;

    invoke-direct {v0, p1, v1}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;-><init>(Landroid/content/Context;Lorg/godotengine/godot/io/StorageScope$Identifier;)V

    iput-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    .line 150
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 44
    return-void
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .registers 1

    .line 44
    sget-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private final hasDirId(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;I)Z
    .registers 5
    .param p1, "accessType"    # Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .param p2, "dirId"    # I

    .line 156
    sget-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    .line 157
    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v0, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->hasDirId(I)Z

    move-result v0

    goto :goto_18

    .line 158
    :cond_12
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v0, p2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->hasDirId(I)Z

    move-result v0

    .line 156
    :goto_18
    return v0
.end method


# virtual methods
.method public final assetsFileExists(Ljava/lang/String;)Z
    .registers 5
    .param p1, "assetsPath"    # Ljava/lang/String;

    const-string v0, "assetsPath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 322
    const/4 v1, 0x0

    .line 152
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$assetsFileExists$1":I
    :try_start_d
    iget-object v2, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v2, p1}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->fileExists(Ljava/lang/String;)Z

    move-result v2
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$assetsFileExists$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    :catchall_17
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final dirClose(I)V
    .registers 9
    .param p1, "dirAccessId"    # I

    .line 195
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 196
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$dirClose$1":I
    :try_start_8
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v2, p1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromDirAccessId(I)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .local v3, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 197
    .local v2, "dirId":I
    if-eqz v3, :cond_44

    invoke-direct {p0, v3, v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->hasDirId(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;I)Z

    move-result v4

    if-nez v4, :cond_27

    goto :goto_44

    .line 202
    :cond_27
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 203
    const/4 v5, 0x1

    if-ne v4, v5, :cond_38

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirClose(I)V

    goto :goto_3d

    .line 204
    :cond_38
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->dirClose(I)V

    .line 206
    :goto_3d
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirClose$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_40
    .catchall {:try_start_8 .. :try_end_40} :catchall_61

    .line 195
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 206
    return-void

    .line 198
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirClose$1":I
    .restart local v2    # "dirId":I
    .restart local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_44
    :goto_44
    :try_start_44
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dirClose: Invalid dir id: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5c
    .catchall {:try_start_44 .. :try_end_5c} :catchall_61

    .line 199
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirClose$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    .line 195
    :catchall_61
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final dirExists(ILjava/lang/String;)Z
    .registers 9
    .param p1, "nativeAccessType"    # I
    .param p2, "path"    # Ljava/lang/String;

    .line 233
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 234
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$dirExists$1":I
    const/4 v2, 0x0

    if-nez p2, :cond_10

    .line 235
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirExists$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .line 238
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirExists$1":I
    :cond_10
    :try_start_10
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;

    invoke-virtual {v3, p2}, Lorg/godotengine/godot/io/StorageScope$Identifier;->identifyStorageScope(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;

    move-result-object v3

    .line 239
    .local v3, "storageScope":Lorg/godotengine/godot/io/StorageScope;
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v4, p1, v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(ILorg/godotengine/godot/io/StorageScope;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v4
    :try_end_1c
    .catchall {:try_start_10 .. :try_end_1c} :catchall_3f

    if-nez v4, :cond_22

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirExists$1":I
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirExists$1":I
    .restart local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :cond_22
    move-object v2, v4

    .line 241
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :try_start_23
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 242
    const/4 v5, 0x1

    if-ne v4, v5, :cond_35

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirExists(Ljava/lang/String;)Z

    move-result v4

    goto :goto_3b

    .line 243
    :cond_35
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->dirExists(Ljava/lang/String;)Z

    move-result v4
    :try_end_3b
    .catchall {:try_start_23 .. :try_end_3b} :catchall_3f

    .line 241
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirExists$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :goto_3b
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v4

    :catchall_3f
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final dirIsDir(I)Z
    .registers 9
    .param p1, "dirAccessId"    # I

    .line 208
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 209
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$dirIsDir$1":I
    :try_start_8
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v2, p1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromDirAccessId(I)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .local v3, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 210
    .local v2, "dirId":I
    if-eqz v3, :cond_43

    invoke-direct {p0, v3, v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->hasDirId(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;I)Z

    move-result v4

    if-nez v4, :cond_27

    goto :goto_43

    .line 215
    :cond_27
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 216
    const/4 v5, 0x1

    if-ne v4, v5, :cond_39

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirIsDir(I)Z

    move-result v4

    goto :goto_3f

    .line 217
    :cond_39
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->dirIsDir(I)Z

    move-result v4
    :try_end_3f
    .catchall {:try_start_8 .. :try_end_3f} :catchall_61

    .line 215
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirIsDir$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :goto_3f
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v4

    .line 211
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirIsDir$1":I
    .restart local v2    # "dirId":I
    .restart local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_43
    :goto_43
    :try_start_43
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dirIsDir: Invalid dir id: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5b
    .catchall {:try_start_43 .. :try_end_5b} :catchall_61

    .line 212
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirIsDir$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 v0, 0x0

    return v0

    .line 215
    :catchall_61
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final dirNext(I)Ljava/lang/String;
    .registers 9
    .param p1, "dirAccessId"    # I

    .line 182
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 183
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$dirNext$1":I
    :try_start_8
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v2, p1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromDirAccessId(I)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .local v3, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 184
    .local v2, "dirId":I
    if-eqz v3, :cond_43

    invoke-direct {p0, v3, v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->hasDirId(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;I)Z

    move-result v4

    if-nez v4, :cond_27

    goto :goto_43

    .line 189
    :cond_27
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 190
    const/4 v5, 0x1

    if-ne v4, v5, :cond_39

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirNext(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_3f

    .line 191
    :cond_39
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->dirNext(I)Ljava/lang/String;

    move-result-object v4
    :try_end_3f
    .catchall {:try_start_8 .. :try_end_3f} :catchall_61

    .line 189
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirNext$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :goto_3f
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v4

    .line 185
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirNext$1":I
    .restart local v2    # "dirId":I
    .restart local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_43
    :goto_43
    :try_start_43
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dirNext: Invalid dir id: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    const-string v4, ""
    :try_end_5d
    .catchall {:try_start_43 .. :try_end_5d} :catchall_61

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirNext$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v4

    .line 189
    :catchall_61
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final dirOpen(ILjava/lang/String;)I
    .registers 10
    .param p1, "nativeAccessType"    # I
    .param p2, "path"    # Ljava/lang/String;

    .line 162
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 163
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    const/4 v2, -0x1

    if-nez p2, :cond_10

    .line 164
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .line 167
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    :cond_10
    :try_start_10
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;

    invoke-virtual {v3, p2}, Lorg/godotengine/godot/io/StorageScope$Identifier;->identifyStorageScope(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;

    move-result-object v3

    .line 168
    .local v3, "storageScope":Lorg/godotengine/godot/io/StorageScope;
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v4, p1, v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(ILorg/godotengine/godot/io/StorageScope;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v4
    :try_end_1c
    .catchall {:try_start_10 .. :try_end_1c} :catchall_4b

    if-nez v4, :cond_22

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .line 170
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    .restart local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    .local v4, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_22
    :try_start_22
    sget-object v5, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v4}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v6

    aget v5, v5, v6

    .line 171
    const/4 v6, 0x1

    if-ne v5, v6, :cond_34

    iget-object v5, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v5, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->dirOpen(Ljava/lang/String;)I

    move-result v5

    goto :goto_3a

    .line 172
    :cond_34
    iget-object v5, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v5, p2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->dirOpen(Ljava/lang/String;)I

    move-result v5
    :try_end_3a
    .catchall {:try_start_22 .. :try_end_3a} :catchall_4b

    .line 170
    :goto_3a
    nop

    .line 174
    .local v5, "dirId":I
    if-ne v5, v2, :cond_42

    .line 175
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    .end local v4    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .end local v5    # "dirId":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .line 178
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    .restart local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    .restart local v4    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .restart local v5    # "dirId":I
    :cond_42
    :try_start_42
    invoke-virtual {v4, v5}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->generateDirAccessId(I)I

    move-result v2
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_4b

    .line 179
    .local v2, "dirAccessId":I
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$dirOpen$1":I
    .end local v2    # "dirAccessId":I
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    .end local v4    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .end local v5    # "dirId":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    :catchall_4b
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final fileExists(ILjava/lang/String;)Z
    .registers 9
    .param p1, "nativeAccessType"    # I
    .param p2, "path"    # Ljava/lang/String;

    .line 247
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 248
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$fileExists$1":I
    const/4 v2, 0x0

    if-nez p2, :cond_10

    .line 249
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$fileExists$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .line 252
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$fileExists$1":I
    :cond_10
    :try_start_10
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;

    invoke-virtual {v3, p2}, Lorg/godotengine/godot/io/StorageScope$Identifier;->identifyStorageScope(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;

    move-result-object v3

    .line 253
    .local v3, "storageScope":Lorg/godotengine/godot/io/StorageScope;
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v4, p1, v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(ILorg/godotengine/godot/io/StorageScope;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v4
    :try_end_1c
    .catchall {:try_start_10 .. :try_end_1c} :catchall_3f

    if-nez v4, :cond_22

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$fileExists$1":I
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$fileExists$1":I
    .restart local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :cond_22
    move-object v2, v4

    .line 255
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :try_start_23
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 256
    const/4 v5, 0x1

    if-ne v4, v5, :cond_35

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->fileExists(Ljava/lang/String;)Z

    move-result v4

    goto :goto_3b

    .line 257
    :cond_35
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->fileExists(Ljava/lang/String;)Z

    move-result v4
    :try_end_3b
    .catchall {:try_start_23 .. :try_end_3b} :catchall_3f

    .line 255
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$fileExists$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :goto_3b
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v4

    :catchall_3f
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final filesystemFileExists(Ljava/lang/String;)Z
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 322
    const/4 v1, 0x0

    .line 153
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$filesystemFileExists$1":I
    :try_start_d
    iget-object v2, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v2, p1}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->fileExists(Ljava/lang/String;)Z

    move-result v2
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$filesystemFileExists$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    :catchall_17
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final getDrive(II)Ljava/lang/String;
    .registers 8
    .param p1, "nativeAccessType"    # I
    .param p2, "drive"    # I

    .line 269
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 270
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$getDrive$1":I
    :try_start_8
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v2, p1, v4, v3, v4}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative$default(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;ILorg/godotengine/godot/io/StorageScope;ILjava/lang/Object;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v2

    if-nez v2, :cond_18

    const-string v2, ""
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_34

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$getDrive$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v2

    .line 271
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$getDrive$1":I
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_18
    :try_start_18
    sget-object v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    .line 272
    const/4 v4, 0x1

    if-ne v3, v4, :cond_2a

    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v3, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->getDrive(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_30

    .line 273
    :cond_2a
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v3, p2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->getDrive(I)Ljava/lang/String;

    move-result-object v3
    :try_end_30
    .catchall {:try_start_18 .. :try_end_30} :catchall_34

    .line 271
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$getDrive$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :goto_30
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v3

    :catchall_34
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final getDriveCount(I)I
    .registers 7
    .param p1, "nativeAccessType"    # I

    .line 261
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 262
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$getDriveCount$1":I
    :try_start_8
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v2, p1, v4, v3, v4}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative$default(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;ILorg/godotengine/godot/io/StorageScope;ILjava/lang/Object;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_33

    if-nez v2, :cond_17

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$getDriveCount$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 v0, 0x0

    return v0

    .line 263
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$getDriveCount$1":I
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_17
    :try_start_17
    sget-object v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    .line 264
    const/4 v4, 0x1

    if-ne v3, v4, :cond_29

    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->getDriveCount()I

    move-result v3

    goto :goto_2f

    .line 265
    :cond_29
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->getDriveCount()I

    move-result v3
    :try_end_2f
    .catchall {:try_start_17 .. :try_end_2f} :catchall_33

    .line 263
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$getDriveCount$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :goto_2f
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v3

    :catchall_33
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final getSpaceLeft(I)J
    .registers 7
    .param p1, "nativeAccessType"    # I

    .line 291
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 292
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$getSpaceLeft$1":I
    :try_start_8
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v2, p1, v4, v3, v4}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative$default(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;ILorg/godotengine/godot/io/StorageScope;ILjava/lang/Object;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_34

    if-nez v2, :cond_18

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$getSpaceLeft$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const-wide/16 v0, 0x0

    return-wide v0

    .line 293
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$getSpaceLeft$1":I
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_18
    :try_start_18
    sget-object v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    .line 294
    const/4 v4, 0x1

    if-ne v3, v4, :cond_2a

    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->getSpaceLeft()J

    move-result-wide v3

    goto :goto_30

    .line 295
    :cond_2a
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->getSpaceLeft()J

    move-result-wide v3
    :try_end_30
    .catchall {:try_start_18 .. :try_end_30} :catchall_34

    .line 293
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$getSpaceLeft$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :goto_30
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-wide v3

    :catchall_34
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final isCurrentHidden(I)Z
    .registers 8
    .param p1, "dirAccessId"    # I

    .line 221
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 222
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$isCurrentHidden$1":I
    :try_start_8
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v2, p1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromDirAccessId(I)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .local v3, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 223
    .local v2, "dirId":I
    if-eqz v3, :cond_43

    invoke-direct {p0, v3, v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->hasDirId(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;I)Z

    move-result v4

    if-nez v4, :cond_27

    goto :goto_43

    .line 227
    :cond_27
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 228
    const/4 v5, 0x1

    if-ne v4, v5, :cond_39

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->isCurrentHidden(I)Z

    move-result v4

    goto :goto_3f

    .line 229
    :cond_39
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, v2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->isCurrentHidden(I)Z

    move-result v4
    :try_end_3f
    .catchall {:try_start_8 .. :try_end_3f} :catchall_49

    .line 227
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$isCurrentHidden$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :goto_3f
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v4

    .line 224
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$isCurrentHidden$1":I
    .restart local v2    # "dirId":I
    .restart local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_43
    :goto_43
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$isCurrentHidden$1":I
    .end local v2    # "dirId":I
    .end local v3    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 v0, 0x0

    return v0

    .line 227
    :catchall_49
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final makeDir(ILjava/lang/String;)Z
    .registers 9
    .param p1, "nativeAccessType"    # I
    .param p2, "dir"    # Ljava/lang/String;

    .line 277
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 278
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$makeDir$1":I
    const/4 v2, 0x0

    if-nez p2, :cond_10

    .line 279
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$makeDir$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .line 282
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$makeDir$1":I
    :cond_10
    :try_start_10
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;

    invoke-virtual {v3, p2}, Lorg/godotengine/godot/io/StorageScope$Identifier;->identifyStorageScope(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;

    move-result-object v3

    .line 283
    .local v3, "storageScope":Lorg/godotengine/godot/io/StorageScope;
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v4, p1, v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(ILorg/godotengine/godot/io/StorageScope;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v4
    :try_end_1c
    .catchall {:try_start_10 .. :try_end_1c} :catchall_3f

    if-nez v4, :cond_22

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$makeDir$1":I
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$makeDir$1":I
    .restart local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :cond_22
    move-object v2, v4

    .line 285
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :try_start_23
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 286
    const/4 v5, 0x1

    if-ne v4, v5, :cond_35

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->makeDir(Ljava/lang/String;)Z

    move-result v4

    goto :goto_3b

    .line 287
    :cond_35
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->makeDir(Ljava/lang/String;)Z

    move-result v4
    :try_end_3b
    .catchall {:try_start_23 .. :try_end_3b} :catchall_3f

    .line 285
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$makeDir$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :goto_3b
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v4

    :catchall_3f
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final remove(ILjava/lang/String;)Z
    .registers 9
    .param p1, "nativeAccessType"    # I
    .param p2, "filename"    # Ljava/lang/String;

    .line 307
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 308
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$remove$1":I
    const/4 v2, 0x0

    if-nez p2, :cond_10

    .line 309
    nop

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$remove$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .line 312
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$remove$1":I
    :cond_10
    :try_start_10
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->storageScopeIdentifier:Lorg/godotengine/godot/io/StorageScope$Identifier;

    invoke-virtual {v3, p2}, Lorg/godotengine/godot/io/StorageScope$Identifier;->identifyStorageScope(Ljava/lang/String;)Lorg/godotengine/godot/io/StorageScope;

    move-result-object v3

    .line 313
    .local v3, "storageScope":Lorg/godotengine/godot/io/StorageScope;
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    invoke-virtual {v4, p1, v3}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(ILorg/godotengine/godot/io/StorageScope;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v4
    :try_end_1c
    .catchall {:try_start_10 .. :try_end_1c} :catchall_3f

    if-nez v4, :cond_22

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$remove$1":I
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$remove$1":I
    .restart local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :cond_22
    move-object v2, v4

    .line 314
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :try_start_23
    sget-object v4, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    .line 315
    const/4 v5, 0x1

    if-ne v4, v5, :cond_35

    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->remove(Ljava/lang/String;)Z

    move-result v4

    goto :goto_3b

    .line 316
    :cond_35
    iget-object v4, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v4, p2}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->remove(Ljava/lang/String;)Z

    move-result v4
    :try_end_3b
    .catchall {:try_start_23 .. :try_end_3b} :catchall_3f

    .line 314
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$remove$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .end local v3    # "storageScope":Lorg/godotengine/godot/io/StorageScope;
    :goto_3b
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v4

    :catchall_3f
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final rename(ILjava/lang/String;Ljava/lang/String;)Z
    .registers 9
    .param p1, "nativeAccessType"    # I
    .param p2, "from"    # Ljava/lang/String;
    .param p3, "to"    # Ljava/lang/String;

    const-string v0, "from"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "to"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 299
    iget-object v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x0

    .line 300
    .local v1, "$i$a$-withLock-DirectoryAccessHandler$rename$1":I
    :try_start_12
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v2, p1, v4, v3, v4}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative$default(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;ILorg/godotengine/godot/io/StorageScope;ILjava/lang/Object;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v2
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_3d

    if-nez v2, :cond_21

    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$rename$1":I
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 v0, 0x0

    return v0

    .line 301
    .restart local v1    # "$i$a$-withLock-DirectoryAccessHandler$rename$1":I
    .local v2, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_21
    :try_start_21
    sget-object v3, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    .line 302
    const/4 v4, 0x1

    if-ne v3, v4, :cond_33

    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->assetsDirAccess:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;

    invoke-virtual {v3, p2, p3}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->rename(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    goto :goto_39

    .line 303
    :cond_33
    iget-object v3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->fileSystemDirAccess:Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;

    invoke-virtual {v3, p2, p3}, Lorg/godotengine/godot/io/directory/FilesystemDirectoryAccess;->rename(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3
    :try_end_39
    .catchall {:try_start_21 .. :try_end_39} :catchall_3d

    .line 301
    .end local v1    # "$i$a$-withLock-DirectoryAccessHandler$rename$1":I
    .end local v2    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :goto_39
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v3

    :catchall_3d
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

###### Class org.godotengine.godot.io.directory.DirectoryAccessHandler.AccessType (org.godotengine.godot.io.directory.DirectoryAccessHandler$AccessType)
.class final enum Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
.super Ljava/lang/Enum;
.source "DirectoryAccessHandler.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "AccessType"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000b\u0008\u0082\u0081\u0002\u0018\u0000 \r2\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\rB\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\u0003R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\n\u00a8\u0006\u000e"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;",
        "",
        "nativeValue",
        "",
        "<init>",
        "(Ljava/lang/String;II)V",
        "getNativeValue",
        "()I",
        "ACCESS_RESOURCES",
        "ACCESS_USERDATA",
        "ACCESS_FILESYSTEM",
        "generateDirAccessId",
        "dirId",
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

.field private static final synthetic $VALUES:[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

.field public static final enum ACCESS_FILESYSTEM:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

.field public static final enum ACCESS_RESOURCES:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

.field public static final enum ACCESS_USERDATA:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

.field public static final Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

.field public static final DIR_ACCESS_ID_MULTIPLIER:I = 0xa


# instance fields
.field private final nativeValue:I


# direct methods
.method private static final synthetic $values()[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .registers 3

    sget-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_RESOURCES:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    sget-object v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_USERDATA:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_FILESYSTEM:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    filled-new-array {v0, v1, v2}, [Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 54
    new-instance v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    const-string v1, "ACCESS_RESOURCES"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_RESOURCES:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .line 59
    new-instance v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    const-string v1, "ACCESS_USERDATA"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_USERDATA:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .line 60
    new-instance v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    const-string v1, "ACCESS_FILESYSTEM"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_FILESYSTEM:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    invoke-static {}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->$values()[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->$VALUES:[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    sget-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->$VALUES:[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->Companion:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;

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

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->nativeValue:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 127
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .registers 2
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 127
    check-cast v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    return-object v0
.end method

.method public static values()[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .registers 1

    sget-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->$VALUES:[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 127
    check-cast v0, [Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    return-object v0
.end method


# virtual methods
.method public final generateDirAccessId(I)I
    .registers 4
    .param p1, "dirId"    # I

    .line 62
    mul-int/lit8 v0, p1, 0xa

    iget v1, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->nativeValue:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final getNativeValue()I
    .registers 2

    .line 53
    iget v0, p0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->nativeValue:I

    return v0
.end method

###### Class org.godotengine.godot.io.directory.DirectoryAccessHandler.AccessType.Companion (org.godotengine.godot.io.directory.DirectoryAccessHandler$AccessType$Companion)
.class public final Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;
.super Ljava/lang/Object;
.source "DirectoryAccessHandler.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001c\u0010\u0006\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0008\u0012\u0004\u0012\u00020\u00050\u00072\u0006\u0010\t\u001a\u00020\u0005J\u0012\u0010\n\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u000b\u001a\u00020\u0005H\u0002J\u001c\u0010\n\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u000b\u001a\u00020\u00052\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;",
        "",
        "<init>",
        "()V",
        "DIR_ACCESS_ID_MULTIPLIER",
        "",
        "fromDirAccessId",
        "Lkotlin/Pair;",
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;",
        "dirAccessId",
        "fromNative",
        "nativeAccessType",
        "storageScope",
        "Lorg/godotengine/godot/io/StorageScope;",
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

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;-><init>()V

    return-void
.end method

.method private final fromNative(I)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .registers 5
    .param p1, "nativeAccessType"    # I

    .line 74
    invoke-static {}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/enums/EnumEntries;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .line 75
    .local v1, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    invoke-virtual {v1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->getNativeValue()I

    move-result v2

    if-ne v2, p1, :cond_8

    .line 76
    return-object v1

    .line 79
    .end local v1    # "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_1b
    const/4 v0, 0x0

    return-object v0
.end method

.method public static synthetic fromNative$default(Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;ILorg/godotengine/godot/io/StorageScope;ILjava/lang/Object;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .registers 5

    .line 82
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    invoke-virtual {p0, p1, p2}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(ILorg/godotengine/godot/io/StorageScope;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final fromDirAccessId(I)Lkotlin/Pair;
    .registers 7
    .param p1, "dirAccessId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lkotlin/Pair<",
            "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 68
    rem-int/lit8 v0, p1, 0xa

    .line 69
    .local v0, "nativeValue":I
    div-int/lit8 v1, p1, 0xa

    .line 70
    .local v1, "dirId":I
    new-instance v2, Lkotlin/Pair;

    invoke-direct {p0, v0}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(I)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method public final fromNative(ILorg/godotengine/godot/io/StorageScope;)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    .registers 8
    .param p1, "nativeAccessType"    # I
    .param p2, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;

    .line 83
    invoke-direct {p0, p1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;->fromNative(I)Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v0

    .line 84
    .local v0, "accessType":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    const/4 v1, 0x0

    if-nez v0, :cond_22

    .line 85
    invoke-static {}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unsupported access type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    return-object v1

    .line 94
    :cond_22
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_RESOURCES:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    if-ne v0, v2, :cond_34

    .line 95
    sget-object v1, Lorg/godotengine/godot/Godot;->Companion:Lorg/godotengine/godot/Godot$Companion;

    invoke-virtual {v1}, Lorg/godotengine/godot/Godot$Companion;->isEditorBuild$lib_templateDebug()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 96
    sget-object v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_FILESYSTEM:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    goto :goto_33

    .line 98
    :cond_31
    sget-object v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_RESOURCES:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .line 95
    :goto_33
    return-object v1

    .line 108
    :cond_34
    if-eqz p2, :cond_51

    .line 109
    sget-object v2, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_54

    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    .line 112
    :pswitch_47
    goto :goto_4d

    .line 111
    :pswitch_48
    sget-object v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_FILESYSTEM:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    goto :goto_4d

    .line 110
    :pswitch_4b
    sget-object v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_RESOURCES:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    .line 109
    :goto_4d
    nop

    .line 115
    .local v1, "accessTypeFromStorageScope":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    if-eqz v1, :cond_51

    .line 116
    return-object v1

    .line 123
    .end local v1    # "accessTypeFromStorageScope":Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;
    :cond_51
    sget-object v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_FILESYSTEM:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    return-object v1

    :pswitch_data_54
    .packed-switch 0x1
        :pswitch_4b
        :pswitch_48
        :pswitch_48
        :pswitch_47
        :pswitch_47
    .end packed-switch
.end method

###### Class org.godotengine.godot.io.directory.DirectoryAccessHandler.AccessType.Companion.WhenMappings (org.godotengine.godot.io.directory.DirectoryAccessHandler$AccessType$Companion$WhenMappings)
.class public final synthetic Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion$WhenMappings;
.super Ljava/lang/Object;
.source "DirectoryAccessHandler.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/godotengine/godot/io/StorageScope;->values()[Lorg/godotengine/godot/io/StorageScope;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->ASSETS:Lorg/godotengine/godot/io/StorageScope;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    move-exception v1

    :goto_12
    :try_start_12
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->APP:Lorg/godotengine/godot/io/StorageScope;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1b} :catch_1c

    goto :goto_1d

    :catch_1c
    move-exception v1

    :goto_1d
    :try_start_1d
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->SHARED:Lorg/godotengine/godot/io/StorageScope;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_26} :catch_27

    goto :goto_28

    :catch_27
    move-exception v1

    :goto_28
    :try_start_28
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->SAF:Lorg/godotengine/godot/io/StorageScope;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception v1

    :goto_33
    :try_start_33
    sget-object v1, Lorg/godotengine/godot/io/StorageScope;->UNKNOWN:Lorg/godotengine/godot/io/StorageScope;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3c} :catch_3d

    goto :goto_3e

    :catch_3d
    move-exception v1

    :goto_3e
    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method

###### Class org.godotengine.godot.io.directory.DirectoryAccessHandler.Companion (org.godotengine.godot.io.directory.DirectoryAccessHandler$Companion)
.class public final Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;
.super Ljava/lang/Object;
.source "DirectoryAccessHandler.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "INVALID_DIR_ID",
        "",
        "STARTING_DIR_ID",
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

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$Companion;-><init>()V

    return-void
.end method

###### Class org.godotengine.godot.io.directory.DirectoryAccessHandler.DirectoryAccess (org.godotengine.godot.io.directory.DirectoryAccessHandler$DirectoryAccess)
.class public interface abstract Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$DirectoryAccess;
.super Ljava/lang/Object;
.source "DirectoryAccessHandler.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DirectoryAccess"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\n\n\u0002\u0010\t\n\u0002\u0008\u0006\u0008`\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0003H&J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0007\u001a\u00020\u0003H&J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0007\u001a\u00020\u0003H&J\u0010\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\r\u001a\u00020\u000b2\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0007\u001a\u00020\u0003H&J\u0010\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0007\u001a\u00020\u0003H&J\u0008\u0010\u0010\u001a\u00020\u0003H&J\u0010\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u0003H&J\u0010\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u0005H&J\u0008\u0010\u0015\u001a\u00020\u0016H&J\u0018\u0010\u0017\u001a\u00020\u000b2\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u0005H&J\u0010\u0010\u001a\u001a\u00020\u000b2\u0006\u0010\u001b\u001a\u00020\u0005H&\u00a8\u0006\u001c"
    }
    d2 = {
        "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$DirectoryAccess;",
        "",
        "dirOpen",
        "",
        "path",
        "",
        "dirNext",
        "dirId",
        "dirClose",
        "",
        "dirIsDir",
        "",
        "dirExists",
        "fileExists",
        "hasDirId",
        "isCurrentHidden",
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


# virtual methods
.method public abstract dirClose(I)V
.end method

.method public abstract dirExists(Ljava/lang/String;)Z
.end method

.method public abstract dirIsDir(I)Z
.end method

.method public abstract dirNext(I)Ljava/lang/String;
.end method

.method public abstract dirOpen(Ljava/lang/String;)I
.end method

.method public abstract fileExists(Ljava/lang/String;)Z
.end method

.method public abstract getDrive(I)Ljava/lang/String;
.end method

.method public abstract getDriveCount()I
.end method

.method public abstract getSpaceLeft()J
.end method

.method public abstract hasDirId(I)Z
.end method

.method public abstract isCurrentHidden(I)Z
.end method

.method public abstract makeDir(Ljava/lang/String;)Z
.end method

.method public abstract remove(Ljava/lang/String;)Z
.end method

.method public abstract rename(Ljava/lang/String;Ljava/lang/String;)Z
.end method

###### Class org.godotengine.godot.io.directory.DirectoryAccessHandler.WhenMappings (org.godotengine.godot.io.directory.DirectoryAccessHandler$WhenMappings)
.class public final synthetic Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;
.super Ljava/lang/Object;
.source "DirectoryAccessHandler.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->values()[Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ACCESS_RESOURCES:Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$AccessType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    move-exception v1

    :goto_12
    sput-object v0, Lorg/godotengine/godot/io/directory/DirectoryAccessHandler$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
