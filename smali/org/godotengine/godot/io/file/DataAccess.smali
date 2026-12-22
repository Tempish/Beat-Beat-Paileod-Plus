###### Class org.godotengine.godot.io.file.DataAccess (org.godotengine.godot.io.file.DataAccess)
.class public abstract Lorg/godotengine/godot/io/file/DataAccess;
.super Ljava/lang/Object;
.source "DataAccess.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/file/DataAccess$Companion;,
        Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008 \u0018\u0000 \u001b2\u00020\u0001:\u0002\u001b\u001cB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\n\u001a\u00020\u000bH&J\u0008\u0010\u000c\u001a\u00020\u000bH&J\u0010\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000fH&J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u000fH&J\u0008\u0010\u000e\u001a\u00020\u000fH&J\u0008\u0010\u0013\u001a\u00020\u000fH&J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H&J\u0010\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u0017H&J\u000e\u0010\u0019\u001a\u00020\u000b2\u0006\u0010\u001a\u001a\u00020\u000fR\u001a\u0010\u0004\u001a\u00020\u0005X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u001d"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/DataAccess;",
        "",
        "<init>",
        "()V",
        "endOfFile",
        "",
        "getEndOfFile$lib_templateDebug",
        "()Z",
        "setEndOfFile$lib_templateDebug",
        "(Z)V",
        "close",
        "",
        "flush",
        "seek",
        "position",
        "",
        "resize",
        "Lorg/godotengine/godot/error/Error;",
        "length",
        "size",
        "read",
        "",
        "buffer",
        "Ljava/nio/ByteBuffer;",
        "write",
        "seekFromEnd",
        "positionFromEnd",
        "Companion",
        "FileChannelDataAccess",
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
.field public static final Companion:Lorg/godotengine/godot/io/file/DataAccess$Companion;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private endOfFile:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/io/file/DataAccess$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/file/DataAccess$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/file/DataAccess;->Companion:Lorg/godotengine/godot/io/file/DataAccess$Companion;

    .line 60
    const-class v0, Lorg/godotengine/godot/io/file/DataAccess;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/file/DataAccess;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .registers 1

    .line 57
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public abstract close()V
.end method

.method public abstract flush()V
.end method

.method public final getEndOfFile$lib_templateDebug()Z
    .registers 2

    .line 195
    iget-boolean v0, p0, Lorg/godotengine/godot/io/file/DataAccess;->endOfFile:Z

    return v0
.end method

.method public abstract position()J
.end method

.method public abstract read(Ljava/nio/ByteBuffer;)I
.end method

.method public abstract resize(J)Lorg/godotengine/godot/error/Error;
.end method

.method public abstract seek(J)V
.end method

.method public final seekFromEnd(J)V
    .registers 7
    .param p1, "positionFromEnd"    # J

    .line 206
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess;->size()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 207
    .local v0, "positionFromBeginning":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_e

    .line 208
    invoke-virtual {p0, v0, v1}, Lorg/godotengine/godot/io/file/DataAccess;->seek(J)V

    .line 210
    :cond_e
    return-void
.end method

.method public final setEndOfFile$lib_templateDebug(Z)V
    .registers 2
    .param p1, "<set-?>"    # Z

    .line 195
    iput-boolean p1, p0, Lorg/godotengine/godot/io/file/DataAccess;->endOfFile:Z

    return-void
.end method

.method public abstract size()J
.end method

.method public abstract write(Ljava/nio/ByteBuffer;)Z
.end method

###### Class org.godotengine.godot.io.file.DataAccess.Companion (org.godotengine.godot.io.file.DataAccess$Companion)
.class public final Lorg/godotengine/godot/io/file/DataAccess$Companion;
.super Ljava/lang/Object;
.source "DataAccess.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/DataAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0005J(\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0011J\u001e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\u0005J\u001e\u0010\u0015\u001a\u00020\u00162\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\u0005J\u001e\u0010\u0017\u001a\u00020\u00162\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\u0005J\u001e\u0010\u0018\u001a\u00020\u00162\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\u0005J\u001e\u0010\u0019\u001a\u00020\u00132\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\u0005J&\u0010\u001a\u001a\u00020\u00132\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u001c\u001a\u00020\u0005R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/DataAccess$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "getInputStream",
        "Ljava/io/InputStream;",
        "storageScope",
        "Lorg/godotengine/godot/io/StorageScope;",
        "context",
        "Landroid/content/Context;",
        "filePath",
        "generateDataAccess",
        "Lorg/godotengine/godot/io/file/DataAccess;",
        "accessFlag",
        "Lorg/godotengine/godot/io/file/FileAccessFlags;",
        "fileExists",
        "",
        "path",
        "fileLastModified",
        "",
        "fileLastAccessed",
        "fileSize",
        "removeFile",
        "renameFile",
        "from",
        "to",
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

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/file/DataAccess$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fileExists(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "path"    # Ljava/lang/String;

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_46

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 122
    :pswitch_21
    goto :goto_44

    .line 120
    :pswitch_22
    sget-object v0, Lorg/godotengine/godot/io/file/SAFData;->Companion:Lorg/godotengine/godot/io/file/SAFData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/SAFData$Companion;->fileExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    goto :goto_44

    .line 115
    :pswitch_29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_36

    .line 116
    sget-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->fileExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    goto :goto_44

    .line 118
    :cond_36
    goto :goto_44

    .line 113
    :pswitch_37
    sget-object v0, Lorg/godotengine/godot/io/file/FileData;->Companion:Lorg/godotengine/godot/io/file/FileData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/FileData$Companion;->fileExists(Ljava/lang/String;)Z

    move-result v1

    goto :goto_44

    .line 114
    :pswitch_3e
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/AssetData$Companion;->fileExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 112
    :goto_44
    return v1

    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_37
        :pswitch_29
        :pswitch_22
        :pswitch_21
    .end packed-switch
.end method

.method public final fileLastAccessed(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;)J
    .registers 6
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "path"    # Ljava/lang/String;

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 142
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_32

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 145
    :pswitch_20
    const-wide/16 v0, 0x0

    goto :goto_30

    .line 143
    :pswitch_23
    sget-object v0, Lorg/godotengine/godot/io/file/FileData;->Companion:Lorg/godotengine/godot/io/file/FileData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/FileData$Companion;->fileLastAccessed(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_30

    .line 144
    :pswitch_2a
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/AssetData$Companion;->fileLastAccessed(Ljava/lang/String;)J

    move-result-wide v0

    .line 142
    :goto_30
    return-wide v0

    nop

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_23
        :pswitch_20
        :pswitch_20
        :pswitch_20
    .end packed-switch
.end method

.method public final fileLastModified(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;)J
    .registers 8
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "path"    # Ljava/lang/String;

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 127
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-wide/16 v1, 0x0

    packed-switch v0, :pswitch_data_46

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 137
    :pswitch_22
    goto :goto_45

    .line 135
    :pswitch_23
    sget-object v0, Lorg/godotengine/godot/io/file/SAFData;->Companion:Lorg/godotengine/godot/io/file/SAFData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/SAFData$Companion;->fileLastModified(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_45

    .line 130
    :pswitch_2a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_37

    .line 131
    sget-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->fileLastModified(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_45

    .line 133
    :cond_37
    goto :goto_45

    .line 128
    :pswitch_38
    sget-object v0, Lorg/godotengine/godot/io/file/FileData;->Companion:Lorg/godotengine/godot/io/file/FileData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/FileData$Companion;->fileLastModified(Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_45

    .line 129
    :pswitch_3f
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/AssetData$Companion;->fileLastModified(Ljava/lang/String;)J

    move-result-wide v1

    .line 127
    :goto_45
    return-wide v1

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_38
        :pswitch_2a
        :pswitch_23
        :pswitch_22
    .end packed-switch
.end method

.method public final fileSize(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;)J
    .registers 8
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "path"    # Ljava/lang/String;

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-wide/16 v1, -0x1

    packed-switch v0, :pswitch_data_46

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 160
    :pswitch_22
    goto :goto_45

    .line 158
    :pswitch_23
    sget-object v0, Lorg/godotengine/godot/io/file/SAFData;->Companion:Lorg/godotengine/godot/io/file/SAFData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/SAFData$Companion;->fileSize(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_45

    .line 153
    :pswitch_2a
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_37

    .line 154
    sget-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->fileSize(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_45

    .line 156
    :cond_37
    goto :goto_45

    .line 151
    :pswitch_38
    sget-object v0, Lorg/godotengine/godot/io/file/FileData;->Companion:Lorg/godotengine/godot/io/file/FileData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/FileData$Companion;->fileSize(Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_45

    .line 152
    :pswitch_3f
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/AssetData$Companion;->fileSize(Ljava/lang/String;)J

    move-result-wide v1

    .line 150
    :goto_45
    return-wide v1

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_38
        :pswitch_2a
        :pswitch_23
        :pswitch_22
    .end packed-switch
.end method

.method public final generateDataAccess(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)Lorg/godotengine/godot/io/file/DataAccess;
    .registers 8
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "filePath"    # Ljava/lang/String;
    .param p4, "accessFlag"    # Lorg/godotengine/godot/io/file/FileAccessFlags;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessFlag"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_52

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 107
    :pswitch_26
    goto :goto_51

    .line 105
    :pswitch_27
    new-instance v0, Lorg/godotengine/godot/io/file/SAFData;

    invoke-direct {v0, p2, p3, p4}, Lorg/godotengine/godot/io/file/SAFData;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    move-object v1, v0

    check-cast v1, Lorg/godotengine/godot/io/file/DataAccess;

    goto :goto_51

    .line 100
    :pswitch_30
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_3c

    .line 101
    new-instance v1, Lorg/godotengine/godot/io/file/MediaStoreData;

    invoke-direct {v1, p2, p3, p4}, Lorg/godotengine/godot/io/file/MediaStoreData;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    goto :goto_3d

    .line 103
    :cond_3c
    nop

    :goto_3d
    check-cast v1, Lorg/godotengine/godot/io/file/DataAccess;

    goto :goto_51

    .line 98
    :pswitch_40
    new-instance v0, Lorg/godotengine/godot/io/file/FileData;

    invoke-direct {v0, p3, p4}, Lorg/godotengine/godot/io/file/FileData;-><init>(Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    move-object v1, v0

    check-cast v1, Lorg/godotengine/godot/io/file/DataAccess;

    goto :goto_51

    .line 99
    :pswitch_49
    new-instance v0, Lorg/godotengine/godot/io/file/AssetData;

    invoke-direct {v0, p2, p3, p4}, Lorg/godotengine/godot/io/file/AssetData;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    move-object v1, v0

    check-cast v1, Lorg/godotengine/godot/io/file/DataAccess;

    .line 97
    :goto_51
    return-object v1

    :pswitch_data_52
    .packed-switch 0x1
        :pswitch_49
        :pswitch_40
        :pswitch_30
        :pswitch_27
        :pswitch_26
    .end packed-switch
.end method

.method public final getInputStream(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    .registers 7
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "filePath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_70

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 86
    :pswitch_21
    goto :goto_6e

    .line 82
    :pswitch_22
    new-instance v0, Lorg/godotengine/godot/io/file/SAFData;

    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-direct {v0, p2, p3, v1}, Lorg/godotengine/godot/io/file/SAFData;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    .line 83
    .local v0, "safData":Lorg/godotengine/godot/io/file/SAFData;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/file/SAFData;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v1

    check-cast v1, Ljava/nio/channels/ReadableByteChannel;

    invoke-static {v1}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v1

    .end local v0    # "safData":Lorg/godotengine/godot/io/file/SAFData;
    goto :goto_6e

    .line 74
    :pswitch_34
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_4c

    .line 75
    new-instance v0, Lorg/godotengine/godot/io/file/MediaStoreData;

    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-direct {v0, p2, p3, v1}, Lorg/godotengine/godot/io/file/MediaStoreData;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    .line 76
    .local v0, "mediaStoreData":Lorg/godotengine/godot/io/file/MediaStoreData;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/file/MediaStoreData;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v1

    check-cast v1, Ljava/nio/channels/ReadableByteChannel;

    invoke-static {v1}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v1

    .end local v0    # "mediaStoreData":Lorg/godotengine/godot/io/file/MediaStoreData;
    goto :goto_6e

    .line 78
    :cond_4c
    goto :goto_6e

    .line 70
    :pswitch_4d
    new-instance v0, Lorg/godotengine/godot/io/file/FileData;

    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-direct {v0, p3, v1}, Lorg/godotengine/godot/io/file/FileData;-><init>(Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    .line 71
    .local v0, "fileData":Lorg/godotengine/godot/io/file/FileData;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/file/FileData;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v1

    check-cast v1, Ljava/nio/channels/ReadableByteChannel;

    invoke-static {v1}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v1

    .end local v0    # "fileData":Lorg/godotengine/godot/io/file/FileData;
    goto :goto_6e

    .line 66
    :pswitch_5f
    new-instance v0, Lorg/godotengine/godot/io/file/AssetData;

    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-direct {v0, p2, p3, v1}, Lorg/godotengine/godot/io/file/AssetData;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V

    .line 67
    .local v0, "assetData":Lorg/godotengine/godot/io/file/AssetData;
    invoke-virtual {v0}, Lorg/godotengine/godot/io/file/AssetData;->getReadChannel$lib_templateDebug()Ljava/nio/channels/ReadableByteChannel;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/channels/Channels;->newInputStream(Ljava/nio/channels/ReadableByteChannel;)Ljava/io/InputStream;

    move-result-object v1

    .line 64
    .end local v0    # "assetData":Lorg/godotengine/godot/io/file/AssetData;
    :goto_6e
    return-object v1

    nop

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_5f
        :pswitch_4d
        :pswitch_34
        :pswitch_22
        :pswitch_21
    .end packed-switch
.end method

.method public final removeFile(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "path"    # Ljava/lang/String;

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_46

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 175
    :pswitch_21
    goto :goto_44

    .line 173
    :pswitch_22
    sget-object v0, Lorg/godotengine/godot/io/file/SAFData;->Companion:Lorg/godotengine/godot/io/file/SAFData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/SAFData$Companion;->delete(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    goto :goto_44

    .line 168
    :pswitch_29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_36

    .line 169
    sget-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-virtual {v0, p2, p3}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->delete(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    goto :goto_44

    .line 171
    :cond_36
    goto :goto_44

    .line 166
    :pswitch_37
    sget-object v0, Lorg/godotengine/godot/io/file/FileData;->Companion:Lorg/godotengine/godot/io/file/FileData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/FileData$Companion;->delete(Ljava/lang/String;)Z

    move-result v1

    goto :goto_44

    .line 167
    :pswitch_3e
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p3}, Lorg/godotengine/godot/io/file/AssetData$Companion;->delete(Ljava/lang/String;)Z

    move-result v1

    .line 165
    :goto_44
    return v1

    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_37
        :pswitch_29
        :pswitch_22
        :pswitch_21
    .end packed-switch
.end method

.method public final renameFile(Lorg/godotengine/godot/io/StorageScope;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8
    .param p1, "storageScope"    # Lorg/godotengine/godot/io/StorageScope;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "from"    # Ljava/lang/String;
    .param p4, "to"    # Ljava/lang/String;

    const-string v0, "storageScope"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "from"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "to"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 180
    sget-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/godotengine/godot/io/StorageScope;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_4a

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 190
    :pswitch_26
    goto :goto_49

    .line 188
    :pswitch_27
    sget-object v0, Lorg/godotengine/godot/io/file/SAFData;->Companion:Lorg/godotengine/godot/io/file/SAFData$Companion;

    invoke-virtual {v0, p2, p3, p4}, Lorg/godotengine/godot/io/file/SAFData$Companion;->rename(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    goto :goto_49

    .line 183
    :pswitch_2e
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_3b

    .line 184
    sget-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-virtual {v0, p2, p3, p4}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->rename(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    goto :goto_49

    .line 186
    :cond_3b
    goto :goto_49

    .line 181
    :pswitch_3c
    sget-object v0, Lorg/godotengine/godot/io/file/FileData;->Companion:Lorg/godotengine/godot/io/file/FileData$Companion;

    invoke-virtual {v0, p3, p4}, Lorg/godotengine/godot/io/file/FileData$Companion;->rename(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    goto :goto_49

    .line 182
    :pswitch_43
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    invoke-virtual {v0, p3, p4}, Lorg/godotengine/godot/io/file/AssetData$Companion;->rename(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 180
    :goto_49
    return v1

    :pswitch_data_4a
    .packed-switch 0x1
        :pswitch_43
        :pswitch_3c
        :pswitch_2e
        :pswitch_27
        :pswitch_26
    .end packed-switch
.end method

###### Class org.godotengine.godot.io.file.DataAccess.Companion.WhenMappings (org.godotengine.godot.io.file.DataAccess$Companion$WhenMappings)
.class public final synthetic Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;
.super Ljava/lang/Object;
.source "DataAccess.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/DataAccess$Companion;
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
    sput-object v0, Lorg/godotengine/godot/io/file/DataAccess$Companion$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method

###### Class org.godotengine.godot.io.file.DataAccess.FileChannelDataAccess (org.godotengine.godot.io.file.DataAccess$FileChannelDataAccess)
.class public abstract Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;
.super Lorg/godotengine/godot/io/file/DataAccess;
.source "DataAccess.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/DataAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "FileChannelDataAccess"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008&\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\n\u001a\u00020\u000bH\u0016J\u0008\u0010\u000c\u001a\u00020\u000bH\u0016J\u0010\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u000fH\u0016J\u0008\u0010\u000e\u001a\u00020\u000fH\u0016J\u0008\u0010\u0013\u001a\u00020\u000fH\u0016J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0016J\u0010\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0016\u001a\u00020\u0017H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0006\u001a\u00020\u0007X\u00a0\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u001a"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;",
        "Lorg/godotengine/godot/io/file/DataAccess;",
        "filePath",
        "",
        "<init>",
        "(Ljava/lang/String;)V",
        "fileChannel",
        "Ljava/nio/channels/FileChannel;",
        "getFileChannel$lib_templateDebug",
        "()Ljava/nio/channels/FileChannel;",
        "close",
        "",
        "flush",
        "seek",
        "position",
        "",
        "resize",
        "Lorg/godotengine/godot/error/Error;",
        "length",
        "size",
        "read",
        "",
        "buffer",
        "Ljava/nio/ByteBuffer;",
        "write",
        "",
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
.field private final filePath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "filePath"    # Ljava/lang/String;

    const-string v0, "filePath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 212
    invoke-direct {p0}, Lorg/godotengine/godot/io/file/DataAccess;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 6

    .line 216
    nop

    .line 217
    :try_start_1
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_8} :catch_9

    goto :goto_2f

    .line 218
    :catch_9
    move-exception v0

    .line 219
    .local v0, "e":Ljava/io/IOException;
    invoke-static {}, Lorg/godotengine/godot/io/file/DataAccess;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception when closing file "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 221
    .end local v0    # "e":Ljava/io/IOException;
    :goto_2f
    return-void
.end method

.method public flush()V
    .registers 6

    .line 224
    nop

    .line 225
    :try_start_1
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_9} :catch_a

    goto :goto_30

    .line 226
    :catch_a
    move-exception v0

    .line 227
    .local v0, "e":Ljava/io/IOException;
    invoke-static {}, Lorg/godotengine/godot/io/file/DataAccess;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception when flushing file "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 229
    .end local v0    # "e":Ljava/io/IOException;
    :goto_30
    return-void
.end method

.method public abstract getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;
.end method

.method public position()J
    .registers 6

    .line 255
    nop

    .line 256
    :try_start_1
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_9} :catch_a

    goto :goto_33

    .line 257
    :catch_a
    move-exception v0

    .line 259
    .local v0, "e":Ljava/io/IOException;
    invoke-static {}, Lorg/godotengine/godot/io/file/DataAccess;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    .line 260
    iget-object v2, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception when retrieving position for file "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 261
    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    .line 258
    invoke-static {v1, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    const-wide/16 v1, 0x0

    move-wide v0, v1

    .line 255
    .end local v0    # "e":Ljava/io/IOException;
    :goto_33
    return-wide v0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .registers 8
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    const-string v0, "buffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 275
    nop

    .line 276
    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    .line 277
    .local v1, "readBytes":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_17

    .line 278
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->setEndOfFile$lib_templateDebug(Z)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_16} :catch_19

    .line 279
    goto :goto_18

    .line 281
    :cond_17
    move v0, v1

    .end local v1    # "readBytes":I
    :goto_18
    goto :goto_40

    .line 283
    :catch_19
    move-exception v1

    .line 284
    .local v1, "e":Ljava/io/IOException;
    invoke-static {}, Lorg/godotengine/godot/io/file/DataAccess;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Exception while reading from file "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    nop

    .line 275
    .end local v1    # "e":Ljava/io/IOException;
    :goto_40
    return v0
.end method

.method public resize(J)Lorg/godotengine/godot/error/Error;
    .registers 5
    .param p1, "length"    # J

    .line 240
    nop

    .line 241
    :try_start_1
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    .line 242
    sget-object v0, Lorg/godotengine/godot/error/Error;->OK:Lorg/godotengine/godot/error/Error;
    :try_end_a
    .catch Ljava/nio/channels/NonWritableChannelException; {:try_start_1 .. :try_end_a} :catch_1a
    .catch Ljava/nio/channels/ClosedChannelException; {:try_start_1 .. :try_end_a} :catch_15
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_a} :catch_10
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_a} :catch_b

    goto :goto_1e

    .line 249
    :catch_b
    move-exception v0

    .line 250
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lorg/godotengine/godot/error/Error;->FAILED:Lorg/godotengine/godot/error/Error;

    move-object v0, v1

    goto :goto_1e

    .line 247
    .end local v0    # "e":Ljava/io/IOException;
    :catch_10
    move-exception v0

    .line 248
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v1, Lorg/godotengine/godot/error/Error;->ERR_INVALID_PARAMETER:Lorg/godotengine/godot/error/Error;

    move-object v0, v1

    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_1e

    .line 245
    :catch_15
    move-exception v0

    .line 246
    .local v0, "e":Ljava/nio/channels/ClosedChannelException;
    sget-object v1, Lorg/godotengine/godot/error/Error;->ERR_FILE_CANT_OPEN:Lorg/godotengine/godot/error/Error;

    move-object v0, v1

    .end local v0    # "e":Ljava/nio/channels/ClosedChannelException;
    goto :goto_1e

    .line 243
    :catch_1a
    move-exception v0

    .line 244
    .local v0, "e":Ljava/nio/channels/NonWritableChannelException;
    sget-object v1, Lorg/godotengine/godot/error/Error;->ERR_FILE_CANT_OPEN:Lorg/godotengine/godot/error/Error;

    move-object v0, v1

    .line 240
    .end local v0    # "e":Ljava/nio/channels/NonWritableChannelException;
    :goto_1e
    return-object v0
.end method

.method public seek(J)V
    .registers 8
    .param p1, "position"    # J

    .line 232
    nop

    .line 233
    :try_start_1
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_8} :catch_9

    goto :goto_2f

    .line 234
    :catch_9
    move-exception v0

    .line 235
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lorg/godotengine/godot/io/file/DataAccess;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception when seeking file "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 237
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2f
    return-void
.end method

.method public size()J
    .registers 6

    .line 267
    nop

    .line 268
    :try_start_1
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_9} :catch_a

    goto :goto_33

    .line 269
    :catch_a
    move-exception v0

    .line 270
    .local v0, "e":Ljava/io/IOException;
    invoke-static {}, Lorg/godotengine/godot/io/file/DataAccess;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception when retrieving size for file "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v1, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    const-wide/16 v1, 0x0

    move-wide v0, v1

    .line 272
    .end local v0    # "e":Ljava/io/IOException;
    :goto_33
    return-wide v0
.end method

.method public write(Ljava/nio/ByteBuffer;)Z
    .registers 8
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    const-string v0, "buffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 290
    nop

    .line 291
    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    move-result v1

    .line 292
    .local v1, "writtenBytes":I
    if-lez v1, :cond_14

    .line 293
    invoke-virtual {p0, v0}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->setEndOfFile$lib_templateDebug(Z)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_14} :catch_16

    .line 295
    :cond_14
    const/4 v0, 0x1

    return v0

    .line 296
    .end local v1    # "writtenBytes":I
    :catch_16
    move-exception v1

    .line 297
    .local v1, "e":Ljava/io/IOException;
    invoke-static {}, Lorg/godotengine/godot/io/file/DataAccess;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;->filePath:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Exception while writing to file "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 298
    return v0
.end method
