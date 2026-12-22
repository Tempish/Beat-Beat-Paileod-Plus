###### Class org.godotengine.godot.io.file.AssetData (org.godotengine.godot.io.file.AssetData)
.class public final Lorg/godotengine/godot/io/file/AssetData;
.super Lorg/godotengine/godot/io/file/DataAccess;
.source "AssetData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/file/AssetData$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0000\u0018\u0000  2\u00020\u0001:\u0001 B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0008\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0014H\u0016J\u0010\u0010\u0016\u001a\u00020\u00142\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0012\u001a\u00020\u0011H\u0016J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010\u0019\u001a\u00020\u0011H\u0016J\u0010\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dH\u0016J\u0010\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u001c\u001a\u00020\u001dH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u00020\rX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/AssetData;",
        "Lorg/godotengine/godot/io/file/DataAccess;",
        "context",
        "Landroid/content/Context;",
        "filePath",
        "",
        "accessFlag",
        "Lorg/godotengine/godot/io/file/FileAccessFlags;",
        "<init>",
        "(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V",
        "inputStream",
        "Ljava/io/InputStream;",
        "readChannel",
        "Ljava/nio/channels/ReadableByteChannel;",
        "getReadChannel$lib_templateDebug",
        "()Ljava/nio/channels/ReadableByteChannel;",
        "position",
        "",
        "length",
        "close",
        "",
        "flush",
        "seek",
        "resize",
        "Lorg/godotengine/godot/error/Error;",
        "size",
        "read",
        "",
        "buffer",
        "Ljava/nio/ByteBuffer;",
        "write",
        "",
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
.field public static final Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final filePath:Ljava/lang/String;

.field private final inputStream:Ljava/io/InputStream;

.field private final length:J

.field private position:J

.field private final readChannel:Ljava/nio/channels/ReadableByteChannel;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/io/file/AssetData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/file/AssetData$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/file/AssetData;->Companion:Lorg/godotengine/godot/io/file/AssetData$Companion;

    .line 52
    const-class v0, Lorg/godotengine/godot/io/file/AssetData;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "filePath"    # Ljava/lang/String;
    .param p3, "accessFlag"    # Lorg/godotengine/godot/io/file/FileAccessFlags;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessFlag"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    invoke-direct {p0}, Lorg/godotengine/godot/io/file/DataAccess;-><init>()V

    iput-object p2, p0, Lorg/godotengine/godot/io/file/AssetData;->filePath:Ljava/lang/String;

    .line 83
    nop

    .line 84
    sget-object v0, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    if-eq p3, v0, :cond_49

    .line 88
    sget-object v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->Companion:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;

    iget-object v1, p0, Lorg/godotengine/godot/io/file/AssetData;->filePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;->getAssetsPath$lib_templateDebug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 89
    .local v0, "assetsPath":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object v1

    const-string v2, "open(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/godotengine/godot/io/file/AssetData;->inputStream:Ljava/io/InputStream;

    .line 90
    iget-object v1, p0, Lorg/godotengine/godot/io/file/AssetData;->inputStream:Ljava/io/InputStream;

    invoke-static {v1}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/InputStream;)Ljava/nio/channels/ReadableByteChannel;

    move-result-object v1

    const-string v2, "newChannel(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/godotengine/godot/io/file/AssetData;->readChannel:Ljava/nio/channels/ReadableByteChannel;

    .line 92
    iget-object v1, p0, Lorg/godotengine/godot/io/file/AssetData;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, p0, Lorg/godotengine/godot/io/file/AssetData;->length:J

    .line 93
    .end local v0    # "assetsPath":Ljava/lang/String;
    nop

    .line 49
    return-void

    .line 85
    :cond_49
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Writing to the \'assets\' directory is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .registers 1

    .line 49
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 6

    .line 96
    nop

    .line 97
    :try_start_1
    iget-object v0, p0, Lorg/godotengine/godot/io/file/AssetData;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_7

    goto :goto_2b

    .line 98
    :catch_7
    move-exception v0

    .line 99
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    iget-object v2, p0, Lorg/godotengine/godot/io/file/AssetData;->filePath:Ljava/lang/String;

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

    .line 101
    .end local v0    # "e":Ljava/io/IOException;
    :goto_2b
    return-void
.end method

.method public flush()V
    .registers 3

    .line 104
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    const-string v1, "flush() is not supported."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return-void
.end method

.method public final getReadChannel$lib_templateDebug()Ljava/nio/channels/ReadableByteChannel;
    .registers 2

    .line 78
    iget-object v0, p0, Lorg/godotengine/godot/io/file/AssetData;->readChannel:Ljava/nio/channels/ReadableByteChannel;

    return-object v0
.end method

.method public position()J
    .registers 3

    .line 130
    iget-wide v0, p0, Lorg/godotengine/godot/io/file/AssetData;->position:J

    return-wide v0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .registers 8
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    const-string v0, "buffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    nop

    .line 136
    const/4 v0, 0x0

    :try_start_7
    iget-object v1, p0, Lorg/godotengine/godot/io/file/AssetData;->readChannel:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v1, p1}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    .line 137
    .local v1, "readBytes":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_15

    .line 138
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/godotengine/godot/io/file/AssetData;->setEndOfFile$lib_templateDebug(Z)V

    .line 139
    goto :goto_1c

    .line 141
    :cond_15
    iget-wide v2, p0, Lorg/godotengine/godot/io/file/AssetData;->position:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lorg/godotengine/godot/io/file/AssetData;->position:J
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_1b} :catch_1d

    .line 142
    move v0, v1

    .end local v1    # "readBytes":I
    :goto_1c
    goto :goto_42

    .line 144
    :catch_1d
    move-exception v1

    .line 145
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    iget-object v3, p0, Lorg/godotengine/godot/io/file/AssetData;->filePath:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Exception while reading from "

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

    .line 146
    nop

    .line 135
    .end local v1    # "e":Ljava/io/IOException;
    :goto_42
    return v0
.end method

.method public resize(J)Lorg/godotengine/godot/error/Error;
    .registers 5
    .param p1, "length"    # J

    .line 126
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    const-string v1, "resize() is not supported."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    sget-object v0, Lorg/godotengine/godot/error/Error;->ERR_UNAVAILABLE:Lorg/godotengine/godot/error/Error;

    return-object v0
.end method

.method public seek(J)V
    .registers 8
    .param p1, "position"    # J

    .line 108
    nop

    .line 109
    :try_start_1
    iget-object v0, p0, Lorg/godotengine/godot/io/file/AssetData;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->reset()V

    .line 110
    iget-object v0, p0, Lorg/godotengine/godot/io/file/AssetData;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    .line 112
    iput-wide p1, p0, Lorg/godotengine/godot/io/file/AssetData;->position:J

    .line 113
    iget-wide v0, p0, Lorg/godotengine/godot/io/file/AssetData;->position:J

    iget-wide v2, p0, Lorg/godotengine/godot/io/file/AssetData;->length:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_1e

    .line 114
    iget-wide v0, p0, Lorg/godotengine/godot/io/file/AssetData;->length:J

    iput-wide v0, p0, Lorg/godotengine/godot/io/file/AssetData;->position:J

    .line 115
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/godotengine/godot/io/file/AssetData;->setEndOfFile$lib_templateDebug(Z)V

    goto :goto_47

    .line 117
    :cond_1e
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/godotengine/godot/io/file/AssetData;->setEndOfFile$lib_templateDebug(Z)V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_22} :catch_23

    goto :goto_47

    .line 120
    :catch_23
    move-exception v0

    .line 121
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    iget-object v2, p0, Lorg/godotengine/godot/io/file/AssetData;->filePath:Ljava/lang/String;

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

    .line 123
    .end local v0    # "e":Ljava/io/IOException;
    :goto_47
    return-void
.end method

.method public size()J
    .registers 3

    .line 132
    iget-wide v0, p0, Lorg/godotengine/godot/io/file/AssetData;->length:J

    return-wide v0
.end method

.method public write(Ljava/nio/ByteBuffer;)Z
    .registers 4
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    const-string v0, "buffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    sget-object v0, Lorg/godotengine/godot/io/file/AssetData;->TAG:Ljava/lang/String;

    const-string v1, "write() is not supported."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    const/4 v0, 0x0

    return v0
.end method

###### Class org.godotengine.godot.io.file.AssetData.Companion (org.godotengine.godot.io.file.AssetData$Companion)
.class public final Lorg/godotengine/godot/io/file/AssetData$Companion;
.super Ljava/lang/Object;
.source "AssetData.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/AssetData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u000b\u001a\u00020\u0005J\u0016\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0005R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/AssetData$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "fileExists",
        "",
        "context",
        "Landroid/content/Context;",
        "path",
        "fileLastModified",
        "",
        "fileLastAccessed",
        "fileSize",
        "delete",
        "rename",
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

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/file/AssetData$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final delete(Ljava/lang/String;)Z
    .registers 3
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    const/4 v0, 0x0

    return v0
.end method

.method public final fileExists(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    sget-object v0, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess;->Companion:Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;

    invoke-virtual {v0, p2}, Lorg/godotengine/godot/io/directory/AssetsDirectoryAccess$Companion;->getAssetsPath$lib_templateDebug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    .local v0, "assetsPath":Ljava/lang/String;
    nop

    .line 57
    const/4 v1, 0x0

    :try_start_12
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1d

    return v1

    .line 61
    .local v2, "files":[Ljava/lang/String;
    :cond_1d
    array-length v3, v2
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1e} :catch_22

    if-nez v3, :cond_21

    const/4 v1, 0x1

    :cond_21
    return v1

    .line 62
    .end local v2    # "files":[Ljava/lang/String;
    :catch_22
    move-exception v2

    .line 63
    .local v2, "e":Ljava/io/IOException;
    invoke-static {}, Lorg/godotengine/godot/io/file/AssetData;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Exception on fileExists"

    move-object v5, v2

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v3, v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    return v1
.end method

.method public final fileLastAccessed(Ljava/lang/String;)J
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final fileLastModified(Ljava/lang/String;)J
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final fileSize(Ljava/lang/String;)J
    .registers 4
    .param p1, "path"    # Ljava/lang/String;

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final rename(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "from"    # Ljava/lang/String;
    .param p2, "to"    # Ljava/lang/String;

    const-string v0, "from"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "to"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    const/4 v0, 0x0

    return v0
.end method
