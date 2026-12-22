###### Class org.godotengine.godot.io.file.MediaStoreData (org.godotengine.godot.io.file.MediaStoreData)
.class public final Lorg/godotengine/godot/io/file/MediaStoreData;
.super Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;
.source "MediaStoreData.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/io/file/MediaStoreData$Companion;,
        Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;,
        Lorg/godotengine/godot/io/file/MediaStoreData$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0001\u0018\u0000 \u00172\u00020\u0001:\u0002\u0016\u0017B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0008\u0010\u0014\u001a\u00020\u0015H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u00020\u000fX\u0090\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/MediaStoreData;",
        "Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;",
        "context",
        "Landroid/content/Context;",
        "filePath",
        "",
        "accessFlag",
        "Lorg/godotengine/godot/io/file/FileAccessFlags;",
        "<init>",
        "(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V",
        "id",
        "",
        "uri",
        "Landroid/net/Uri;",
        "fileChannel",
        "Ljava/nio/channels/FileChannel;",
        "getFileChannel$lib_templateDebug",
        "()Ljava/nio/channels/FileChannel;",
        "parcelFileDescriptor",
        "Landroid/os/ParcelFileDescriptor;",
        "close",
        "",
        "DataItem",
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
.field private static final COLLECTION:Landroid/net/Uri;

.field public static final Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

.field private static final PROJECTION:[Ljava/lang/String;

.field private static final SELECTION_BY_ID:Ljava/lang/String; = "_id = ? "

.field private static final SELECTION_BY_PATH:Ljava/lang/String; = "_display_name = ?  AND relative_path = ?"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final fileChannel:Ljava/nio/channels/FileChannel;

.field private final filePath:Ljava/lang/String;

.field private final id:J

.field private final parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

.field private final uri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    .line 72
    const-class v0, Lorg/godotengine/godot/io/file/MediaStoreData;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->TAG:Ljava/lang/String;

    .line 74
    const-string v0, "external_primary"

    invoke-static {v0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->COLLECTION:Landroid/net/Uri;

    .line 76
    nop

    .line 77
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    .line 78
    const-string v1, "_display_name"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 77
    nop

    .line 79
    const-string v1, "relative_path"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 77
    nop

    .line 80
    const-string v1, "_size"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 77
    nop

    .line 81
    const-string v1, "date_modified"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 77
    nop

    .line 82
    const-string v1, "media_type"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 77
    nop

    .line 76
    sput-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "filePath"    # Ljava/lang/String;
    .param p3, "accessFlag"    # Lorg/godotengine/godot/io/file/FileAccessFlags;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessFlag"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-direct {p0, p2}, Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;-><init>(Ljava/lang/String;)V

    .line 58
    iput-object p2, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    .line 255
    nop

    .line 256
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 257
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    sget-object v1, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    iget-object v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    invoke-static {v1, p1, v2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->access$queryByPath(Lorg/godotengine/godot/io/file/MediaStoreData$Companion;Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 259
    .local v1, "dataItems":Ljava/util/List;
    sget-object v2, Lorg/godotengine/godot/io/file/MediaStoreData$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p3}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const-string v3, "Unable to access file "

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_ea

    new-instance v2, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v2}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v2

    .line 272
    :pswitch_35
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_44

    .line 273
    sget-object v2, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    invoke-static {v2, p1, v4}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->access$addFile(Lorg/godotengine/godot/io/file/MediaStoreData$Companion;Landroid/content/Context;Ljava/lang/String;)Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    move-result-object v2

    goto :goto_4a

    .line 275
    :cond_44
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    .line 272
    :goto_4a
    nop

    .line 278
    .local v2, "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    if-eqz v2, :cond_4f

    .line 281
    nop

    .end local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    goto :goto_75

    .line 279
    .restart local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    :cond_4f
    new-instance v4, Ljava/io/FileNotFoundException;

    iget-object v5, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 262
    .end local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    :pswitch_68
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d1

    .line 266
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    .line 267
    .restart local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    nop

    .line 259
    .end local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    :goto_75
    nop

    .line 285
    .restart local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    invoke-virtual {v2}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->getId()J

    move-result-wide v3

    iput-wide v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->id:J

    .line 286
    invoke-virtual {v2}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->getUri()Landroid/net/Uri;

    move-result-object v3

    iput-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->uri:Landroid/net/Uri;

    .line 288
    iget-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->uri:Landroid/net/Uri;

    invoke-virtual {p3}, Lorg/godotengine/godot/io/file/FileAccessFlags;->getMode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    if-eqz v3, :cond_c9

    iput-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 290
    sget-object v3, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    if-ne p3, v3, :cond_a4

    .line 291
    new-instance v3, Ljava/io/FileInputStream;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-virtual {v3}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    goto :goto_b3

    .line 293
    :cond_a4
    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    .line 290
    :goto_b3
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->fileChannel:Ljava/nio/channels/FileChannel;

    .line 296
    invoke-virtual {p3}, Lorg/godotengine/godot/io/file/FileAccessFlags;->shouldTruncate()Z

    move-result v3

    if-eqz v3, :cond_c7

    .line 297
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/MediaStoreData;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    .line 299
    .end local v0    # "contentResolver":Landroid/content/ContentResolver;
    .end local v1    # "dataItems":Ljava/util/List;
    .end local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    :cond_c7
    nop

    .line 58
    return-void

    .line 289
    .restart local v0    # "contentResolver":Landroid/content/ContentResolver;
    .restart local v1    # "dataItems":Ljava/util/List;
    .restart local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    :cond_c9
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Unable to access file descriptor"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 263
    .end local v2    # "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    :cond_d1
    new-instance v2, Ljava/io/FileNotFoundException;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v2

    :pswitch_data_ea
    .packed-switch 0x1
        :pswitch_68
        :pswitch_35
        :pswitch_35
        :pswitch_35
    .end packed-switch
.end method

.method public static final synthetic access$getCOLLECTION$cp()Landroid/net/Uri;
    .registers 1

    .line 57
    sget-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->COLLECTION:Landroid/net/Uri;

    return-object v0
.end method

.method public static final synthetic access$getPROJECTION$cp()[Ljava/lang/String;
    .registers 1

    .line 57
    sget-object v0, Lorg/godotengine/godot/io/file/MediaStoreData;->PROJECTION:[Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 8

    .line 302
    const-string v0, "Exception when closing ParcelFileDescriptor for "

    const-string v1, "."

    .line 303
    :try_start_4
    invoke-virtual {p0}, Lorg/godotengine/godot/io/file/MediaStoreData;->getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_b} :catch_35
    .catchall {:try_start_4 .. :try_end_b} :catchall_33

    .line 307
    nop

    .line 308
    :try_start_c
    iget-object v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_11} :catch_12

    goto :goto_32

    .line 309
    :catch_12
    move-exception v2

    .line 310
    .local v2, "e":Ljava/io/IOException;
    sget-object v3, Lorg/godotengine/godot/io/file/MediaStoreData;->TAG:Ljava/lang/String;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_1c
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v2

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v3, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 312
    .end local v2    # "e":Ljava/io/IOException;
    :goto_32
    goto :goto_69

    .line 307
    :catchall_33
    move-exception v2

    goto :goto_6a

    .line 304
    :catch_35
    move-exception v2

    .line 305
    .restart local v2    # "e":Ljava/io/IOException;
    :try_start_36
    sget-object v3, Lorg/godotengine/godot/io/file/MediaStoreData;->TAG:Ljava/lang/String;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception when closing file "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v2

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v3, v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_57
    .catchall {:try_start_36 .. :try_end_57} :catchall_33

    .line 307
    .end local v2    # "e":Ljava/io/IOException;
    nop

    .line 308
    :try_start_58
    iget-object v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5d} :catch_5e

    goto :goto_32

    .line 309
    :catch_5e
    move-exception v2

    .line 310
    .restart local v2    # "e":Ljava/io/IOException;
    sget-object v3, Lorg/godotengine/godot/io/file/MediaStoreData;->TAG:Ljava/lang/String;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_1c

    .line 313
    .end local v2    # "e":Ljava/io/IOException;
    :goto_69
    return-void

    .line 308
    :goto_6a
    :try_start_6a
    iget-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->parcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_6f} :catch_70

    goto :goto_90

    .line 309
    :catch_70
    move-exception v3

    .line 310
    .local v3, "e":Ljava/io/IOException;
    sget-object v4, Lorg/godotengine/godot/io/file/MediaStoreData;->TAG:Ljava/lang/String;

    iget-object v5, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->filePath:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v3

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v4, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v3    # "e":Ljava/io/IOException;
    :goto_90
    throw v2
.end method

.method public getFileChannel$lib_templateDebug()Ljava/nio/channels/FileChannel;
    .registers 2

    .line 252
    iget-object v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData;->fileChannel:Ljava/nio/channels/FileChannel;

    return-object v0
.end method

###### Class org.godotengine.godot.io.file.MediaStoreData.Companion (org.godotengine.godot.io.file.MediaStoreData$Companion)
.class public final Lorg/godotengine/godot/io/file/MediaStoreData$Companion;
.super Ljava/lang/Object;
.source "MediaStoreData.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/MediaStoreData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0008\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001b\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00050\n2\u0006\u0010\u000e\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010\u000fJ\u001b\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00050\n2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002\u00a2\u0006\u0002\u0010\u0014J\u0018\u0010\u0015\u001a\n \u0006*\u0004\u0018\u00010\u00050\u00052\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J\u0010\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J\u001e\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u00182\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u001e\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u00182\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J\u0018\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u00182\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u001fH\u0002J\u001a\u0010 \u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J\u0016\u0010!\u001a\u00020\"2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u0005J\u0016\u0010#\u001a\u00020\"2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u0005J\u0016\u0010$\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u0005J\u0016\u0010%\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000e\u001a\u00020\u0005J\u001e\u0010&\u001a\u00020\"2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\'\u001a\u00020\u00052\u0006\u0010(\u001a\u00020\u0005R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0007\u001a\n \u0006*\u0004\u0018\u00010\u00080\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00050\nX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006)"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/MediaStoreData$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "kotlin.jvm.PlatformType",
        "COLLECTION",
        "Landroid/net/Uri;",
        "PROJECTION",
        "",
        "[Ljava/lang/String;",
        "SELECTION_BY_PATH",
        "getSelectionByPathArguments",
        "path",
        "(Ljava/lang/String;)[Ljava/lang/String;",
        "SELECTION_BY_ID",
        "getSelectionByIdArgument",
        "id",
        "",
        "(J)[Ljava/lang/String;",
        "getMediaStoreDisplayName",
        "getMediaStoreRelativePath",
        "queryById",
        "",
        "Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;",
        "context",
        "Landroid/content/Context;",
        "queryByPath",
        "dataItemFromCursor",
        "query",
        "Landroid/database/Cursor;",
        "addFile",
        "delete",
        "",
        "fileExists",
        "fileLastModified",
        "fileSize",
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

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$addFile(Lorg/godotengine/godot/io/file/MediaStoreData$Companion;Landroid/content/Context;Ljava/lang/String;)Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    .registers 4
    .param p0, "$this"    # Lorg/godotengine/godot/io/file/MediaStoreData$Companion;
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .line 71
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->addFile(Landroid/content/Context;Ljava/lang/String;)Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$queryByPath(Lorg/godotengine/godot/io/file/MediaStoreData$Companion;Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .param p0, "$this"    # Lorg/godotengine/godot/io/file/MediaStoreData$Companion;
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .line 71
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final addFile(Landroid/content/Context;Ljava/lang/String;)Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    .line 167
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v1, v0

    .local v1, "$this$addFile_u24lambda_u241":Landroid/content/ContentValues;
    const/4 v2, 0x0

    .line 168
    .local v2, "$i$a$-apply-MediaStoreData$Companion$addFile$fileDetails$1":I
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "_id"

    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 169
    sget-object v4, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-direct {v4, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getMediaStoreDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "_display_name"

    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    sget-object v4, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-direct {v4, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getMediaStoreRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "relative_path"

    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    nop

    .line 167
    .end local v1    # "$this$addFile_u24lambda_u241":Landroid/content/ContentValues;
    .end local v2    # "$i$a$-apply-MediaStoreData$Companion$addFile$fileDetails$1":I
    nop

    .line 173
    .local v0, "fileDetails":Landroid/content/ContentValues;
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {}, Lorg/godotengine/godot/io/file/MediaStoreData;->access$getCOLLECTION$cp()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_39

    return-object v2

    .line 176
    :cond_39
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 177
    .local v1, "infos":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_44

    .line 178
    return-object v2

    .line 181
    :cond_44
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    return-object v2
.end method

.method private final dataItemFromCursor(Landroid/database/Cursor;)Ljava/util/List;
    .registers 27
    .param p1, "query"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;",
            ">;"
        }
    .end annotation

    .line 131
    const-string v0, "getString(...)"

    if-eqz p1, :cond_ab

    move-object/from16 v1, p1

    check-cast v1, Ljava/io/Closeable;

    :try_start_8
    move-object v2, v1

    check-cast v2, Landroid/database/Cursor;

    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 132
    .local v3, "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    .line 133
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_1e

    .line 134
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_a2

    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v3    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    invoke-static {v1, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v0

    .line 136
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    :cond_1e
    :try_start_1e
    const-string v4, "_id"

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 138
    .local v4, "idColumn":I
    const-string v6, "_display_name"

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 137
    nop

    .line 140
    .local v6, "displayNameColumn":I
    const-string v7, "relative_path"

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 139
    nop

    .line 141
    .local v7, "relativePathColumn":I
    const-string v8, "_size"

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 143
    .local v8, "sizeColumn":I
    const-string v9, "date_modified"

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 142
    nop

    .line 144
    .local v9, "dateModifiedColumn":I
    const-string v10, "media_type"

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 146
    .local v10, "mediaTypeColumn":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 147
    .local v11, "result":Ljava/util/ArrayList;
    :goto_4a
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v12

    if-eqz v12, :cond_98

    .line 148
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 149
    .local v12, "id":J
    nop

    .line 150
    new-instance v15, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    .line 151
    nop

    .line 152
    invoke-static {}, Lorg/godotengine/godot/io/file/MediaStoreData;->access$getCOLLECTION$cp()Landroid/net/Uri;

    move-result-object v14

    invoke-static {v14, v12, v13}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v14

    const-string v5, "withAppendedId(...)"

    invoke-static {v14, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    move/from16 v23, v3

    .end local v3    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    .local v23, "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    .line 156
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    .line 157
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    .line 150
    move-object/from16 v17, v14

    move-object v14, v15

    move-object/from16 v24, v0

    move-object v0, v15

    move-wide v15, v12

    move-object/from16 v18, v5

    move-object/from16 v19, v3

    invoke-direct/range {v14 .. v22}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)V

    .line 149
    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v3, v23

    move-object/from16 v0, v24

    const/4 v5, 0x0

    goto :goto_4a

    .line 161
    .end local v12    # "id":J
    .end local v23    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    .restart local v3    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    :cond_98
    move/from16 v23, v3

    .end local v3    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    .restart local v23    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    move-object v0, v11

    check-cast v0, Ljava/util/List;
    :try_end_9d
    .catchall {:try_start_1e .. :try_end_9d} :catchall_a2

    const/4 v2, 0x0

    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v4    # "idColumn":I
    .end local v6    # "displayNameColumn":I
    .end local v7    # "relativePathColumn":I
    .end local v8    # "sizeColumn":I
    .end local v9    # "dateModifiedColumn":I
    .end local v10    # "mediaTypeColumn":I
    .end local v11    # "result":Ljava/util/ArrayList;
    .end local v23    # "$i$a$-use-MediaStoreData$Companion$dataItemFromCursor$1":I
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v0

    :catchall_a2
    move-exception v0

    move-object v2, v0

    .end local p1    # "query":Landroid/database/Cursor;
    :try_start_a4
    throw v2
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a5

    .restart local p1    # "query":Landroid/database/Cursor;
    :catchall_a5
    move-exception v0

    move-object v3, v0

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    .line 163
    :cond_ab
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final getMediaStoreDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "path"    # Ljava/lang/String;

    .line 96
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final getMediaStoreRelativePath(Ljava/lang/String;)Ljava/lang/String;
    .registers 10
    .param p1, "path"    # Ljava/lang/String;

    .line 99
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    .local v0, "pathFile":Ljava/io/File;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 101
    .local v1, "environmentDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_23

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getAbsolutePath(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v4, ""

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_25

    :cond_23
    const-string v2, ""

    :cond_25
    const/4 v3, 0x1

    new-array v3, v3, [C

    const/16 v4, 0x2f

    const/4 v5, 0x0

    aput-char v4, v3, v5

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    .line 102
    .local v2, "relativePath":Ljava/lang/String;
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4d

    .line 103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 105
    :cond_4d
    return-object v2
.end method

.method private final getSelectionByIdArgument(J)[Ljava/lang/String;
    .registers 6
    .param p1, "id"    # J

    .line 94
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    return-object v0
.end method

.method private final getSelectionByPathArguments(Ljava/lang/String;)[Ljava/lang/String;
    .registers 5
    .param p1, "path"    # Ljava/lang/String;

    .line 89
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getMediaStoreDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-direct {p0, p1}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getMediaStoreRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    return-object v0
.end method

.method private final queryById(Landroid/content/Context;J)Ljava/util/List;
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J)",
            "Ljava/util/List<",
            "Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;",
            ">;"
        }
    .end annotation

    .line 109
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 110
    invoke-static {}, Lorg/godotengine/godot/io/file/MediaStoreData;->access$getCOLLECTION$cp()Landroid/net/Uri;

    move-result-object v1

    .line 111
    invoke-static {}, Lorg/godotengine/godot/io/file/MediaStoreData;->access$getPROJECTION$cp()[Ljava/lang/String;

    move-result-object v2

    .line 112
    nop

    .line 113
    invoke-direct {p0, p2, p3}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getSelectionByIdArgument(J)[Ljava/lang/String;

    move-result-object v4

    .line 114
    nop

    .line 109
    const-string v3, "_id = ? "

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 116
    .local v0, "query":Landroid/database/Cursor;
    invoke-direct {p0, v0}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->dataItemFromCursor(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method private final queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;",
            ">;"
        }
    .end annotation

    .line 120
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 121
    invoke-static {}, Lorg/godotengine/godot/io/file/MediaStoreData;->access$getCOLLECTION$cp()Landroid/net/Uri;

    move-result-object v1

    .line 122
    invoke-static {}, Lorg/godotengine/godot/io/file/MediaStoreData;->access$getPROJECTION$cp()[Ljava/lang/String;

    move-result-object v2

    .line 123
    nop

    .line 124
    invoke-direct {p0, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getSelectionByPathArguments(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 125
    nop

    .line 120
    const-string v3, "_display_name = ?  AND relative_path = ?"

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 127
    .local v0, "query":Landroid/database/Cursor;
    invoke-direct {p0, v0}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->dataItemFromCursor(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public final delete(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 186
    .local v0, "itemsToDelete":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    .line 187
    return v2

    .line 190
    :cond_16
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 191
    .local v1, "resolver":Landroid/content/ContentResolver;
    const/4 v3, 0x0

    .line 192
    .local v3, "itemsDeleted":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_36

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    .line 193
    .local v5, "item":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    invoke-virtual {v5}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->getUri()Landroid/net/Uri;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v1, v6, v7, v7}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6

    add-int/2addr v3, v6

    .end local v5    # "item":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    goto :goto_1f

    .line 196
    :cond_36
    if-lez v3, :cond_39

    const/4 v2, 0x1

    :cond_39
    return v2
.end method

.method public final fileExists(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final fileLastModified(Landroid/content/Context;Ljava/lang/String;)J
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 204
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 205
    .local v0, "result":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 206
    const-wide/16 v1, 0x0

    return-wide v1

    .line 209
    :cond_17
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    .line 210
    .local v1, "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->getDateModified()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    return-wide v2
.end method

.method public final fileSize(Landroid/content/Context;Ljava/lang/String;)J
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "path"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 215
    .local v0, "result":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 216
    const-wide/16 v1, -0x1

    return-wide v1

    .line 219
    :cond_17
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    .line 220
    .local v1, "dataItem":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->getSize()I

    move-result v2

    int-to-long v2, v2

    return-wide v2
.end method

.method public final rename(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "from"    # Ljava/lang/String;
    .param p3, "to"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "from"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "to"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->queryByPath(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 226
    .local v0, "sources":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    .line 227
    return v2

    .line 231
    :cond_1b
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    .line 234
    .local v1, "source":Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    move-object v4, v3

    .local v4, "$this$rename_u24lambda_u242":Landroid/content/ContentValues;
    const/4 v5, 0x0

    .line 235
    .local v5, "$i$a$-apply-MediaStoreData$Companion$rename$updatedDetails$1":I
    sget-object v6, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-direct {v6, p3}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getMediaStoreDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "_display_name"

    invoke-virtual {v4, v7, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    sget-object v6, Lorg/godotengine/godot/io/file/MediaStoreData;->Companion:Lorg/godotengine/godot/io/file/MediaStoreData$Companion;

    invoke-direct {v6, p3}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getMediaStoreRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "relative_path"

    invoke-virtual {v4, v7, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    nop

    .line 234
    .end local v4    # "$this$rename_u24lambda_u242":Landroid/content/ContentValues;
    .end local v5    # "$i$a$-apply-MediaStoreData$Companion$rename$updatedDetails$1":I
    nop

    .line 239
    .local v3, "updatedDetails":Landroid/content/ContentValues;
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 240
    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->getUri()Landroid/net/Uri;

    move-result-object v5

    .line 241
    nop

    .line 242
    nop

    .line 243
    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->getId()J

    move-result-wide v6

    invoke-direct {p0, v6, v7}, Lorg/godotengine/godot/io/file/MediaStoreData$Companion;->getSelectionByIdArgument(J)[Ljava/lang/String;

    move-result-object v6

    .line 239
    const-string v7, "_id = ? "

    invoke-virtual {v4, v5, v3, v7, v6}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    .line 245
    .local v4, "updated":I
    if-lez v4, :cond_5b

    const/4 v2, 0x1

    :cond_5b
    return v2
.end method

###### Class org.godotengine.godot.io.file.MediaStoreData.DataItem (org.godotengine.godot.io.file.MediaStoreData$DataItem)
.class final Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
.super Ljava/lang/Object;
.source "MediaStoreData.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/MediaStoreData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DataItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0018\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\n\u0012\u0006\u0010\u000c\u001a\u00020\n\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\nH\u00c6\u0003J\t\u0010\u001f\u001a\u00020\nH\u00c6\u0003J\t\u0010 \u001a\u00020\nH\u00c6\u0003JO\u0010!\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\"\u001a\u00020#2\u0008\u0010$\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010%\u001a\u00020\nH\u00d6\u0001J\t\u0010&\u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u000b\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0017R\u0011\u0010\u000c\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0017\u00a8\u0006\'"
    }
    d2 = {
        "Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;",
        "",
        "id",
        "",
        "uri",
        "Landroid/net/Uri;",
        "displayName",
        "",
        "relativePath",
        "size",
        "",
        "dateModified",
        "mediaType",
        "<init>",
        "(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)V",
        "getId",
        "()J",
        "getUri",
        "()Landroid/net/Uri;",
        "getDisplayName",
        "()Ljava/lang/String;",
        "getRelativePath",
        "getSize",
        "()I",
        "getDateModified",
        "getMediaType",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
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
.field private final dateModified:I

.field private final displayName:Ljava/lang/String;

.field private final id:J

.field private final mediaType:I

.field private final relativePath:Ljava/lang/String;

.field private final size:I

.field private final uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)V
    .registers 10
    .param p1, "id"    # J
    .param p3, "uri"    # Landroid/net/Uri;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "relativePath"    # Ljava/lang/String;
    .param p6, "size"    # I
    .param p7, "dateModified"    # I
    .param p8, "mediaType"    # I

    const-string v0, "uri"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "relativePath"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-wide p1, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    .line 63
    iput-object p3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    .line 64
    iput-object p4, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    .line 65
    iput-object p5, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    .line 66
    iput p6, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    .line 67
    iput p7, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    .line 68
    iput p8, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    .line 61
    return-void
.end method

.method public static synthetic copy$default(Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;IIIILjava/lang/Object;)Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    .registers 20

    move-object v0, p0

    and-int/lit8 v1, p9, 0x1

    if-eqz v1, :cond_8

    iget-wide v1, v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    goto :goto_9

    :cond_8
    move-wide v1, p1

    :goto_9
    and-int/lit8 v3, p9, 0x2

    if-eqz v3, :cond_10

    iget-object v3, v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    goto :goto_11

    :cond_10
    move-object v3, p3

    :goto_11
    and-int/lit8 v4, p9, 0x4

    if-eqz v4, :cond_18

    iget-object v4, v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    goto :goto_19

    :cond_18
    move-object v4, p4

    :goto_19
    and-int/lit8 v5, p9, 0x8

    if-eqz v5, :cond_20

    iget-object v5, v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    goto :goto_21

    :cond_20
    move-object v5, p5

    :goto_21
    and-int/lit8 v6, p9, 0x10

    if-eqz v6, :cond_28

    iget v6, v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    goto :goto_29

    :cond_28
    move v6, p6

    :goto_29
    and-int/lit8 v7, p9, 0x20

    if-eqz v7, :cond_30

    iget v7, v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    goto :goto_32

    :cond_30
    move/from16 v7, p7

    :goto_32
    and-int/lit8 v8, p9, 0x40

    if-eqz v8, :cond_39

    iget v8, v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    goto :goto_3b

    :cond_39
    move/from16 v8, p8

    :goto_3b
    move-wide p1, v1

    move-object p3, v3

    move-object p4, v4

    move-object p5, v5

    move p6, v6

    move/from16 p7, v7

    move/from16 p8, v8

    invoke-virtual/range {p0 .. p8}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->copy(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .registers 3

    iget-wide v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    return-wide v0
.end method

.method public final component2()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()I
    .registers 2

    iget v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    return v0
.end method

.method public final component6()I
    .registers 2

    iget v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    return v0
.end method

.method public final component7()I
    .registers 2

    iget v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    return v0
.end method

.method public final copy(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;
    .registers 22

    const-string v0, "uri"

    move-object/from16 v10, p3

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayName"

    move-object/from16 v11, p4

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "relativePath"

    move-object/from16 v12, p5

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    move-object v1, v0

    move-wide v2, p1

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    move-object v1, p1

    check-cast v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;

    iget-wide v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    iget-wide v5, v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_16

    return v2

    :cond_16
    iget-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    iget-object v4, v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_21

    return v2

    :cond_21
    iget-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    iget-object v4, v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    return v2

    :cond_2c
    iget-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    iget-object v4, v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37

    return v2

    :cond_37
    iget v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    iget v4, v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    if-eq v3, v4, :cond_3e

    return v2

    :cond_3e
    iget v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    iget v4, v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    if-eq v3, v4, :cond_45

    return v2

    :cond_45
    iget v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    iget v1, v1, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    if-eq v3, v1, :cond_4c

    return v2

    :cond_4c
    return v0
.end method

.method public final getDateModified()I
    .registers 2

    .line 67
    iget v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    return v0
.end method

.method public final getDisplayName()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()J
    .registers 3

    .line 62
    iget-wide v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    return-wide v0
.end method

.method public final getMediaType()I
    .registers 2

    .line 68
    iget v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    return v0
.end method

.method public final getRelativePath()Ljava/lang/String;
    .registers 2

    .line 65
    iget-object v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    return-object v0
.end method

.method public final getSize()I
    .registers 2

    .line 66
    iget v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    return v0
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    .line 63
    iget-object v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-wide v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    iget-wide v0, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->id:J

    iget-object v2, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->uri:Landroid/net/Uri;

    iget-object v3, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->displayName:Ljava/lang/String;

    iget-object v4, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->relativePath:Ljava/lang/String;

    iget v5, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->size:I

    iget v6, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->dateModified:I

    iget v7, p0, Lorg/godotengine/godot/io/file/MediaStoreData$DataItem;->mediaType:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DataItem(id="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", displayName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", relativePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dateModified="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mediaType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.godotengine.godot.io.file.MediaStoreData.WhenMappings (org.godotengine.godot.io.file.MediaStoreData$WhenMappings)
.class public final synthetic Lorg/godotengine/godot/io/file/MediaStoreData$WhenMappings;
.super Ljava/lang/Object;
.source "MediaStoreData.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/io/file/MediaStoreData;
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

    invoke-static {}, Lorg/godotengine/godot/io/file/FileAccessFlags;->values()[Lorg/godotengine/godot/io/file/FileAccessFlags;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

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
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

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
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->READ_WRITE:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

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
    sget-object v1, Lorg/godotengine/godot/io/file/FileAccessFlags;->WRITE_READ:Lorg/godotengine/godot/io/file/FileAccessFlags;

    invoke-virtual {v1}, Lorg/godotengine/godot/io/file/FileAccessFlags;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception v1

    :goto_33
    sput-object v0, Lorg/godotengine/godot/io/file/MediaStoreData$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
