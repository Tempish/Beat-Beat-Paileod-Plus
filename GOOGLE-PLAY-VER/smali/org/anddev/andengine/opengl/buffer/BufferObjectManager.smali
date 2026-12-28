###### Class org.anddev.andengine.opengl.buffer.BufferObjectManager (org.anddev.andengine.opengl.buffer.BufferObjectManager)
.class public Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;
.super Ljava/lang/Object;
.source "BufferObjectManager.java"


# static fields
.field private static mActiveInstance:Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

.field private static final mBufferObjectsLoaded:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/opengl/buffer/BufferObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final mBufferObjectsManaged:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Lorg/anddev/andengine/opengl/buffer/BufferObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final mBufferObjectsToBeLoaded:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/opengl/buffer/BufferObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final mBufferObjectsToBeUnloaded:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/opengl/buffer/BufferObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 24
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsManaged:Ljava/util/HashSet;

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsLoaded:Ljava/util/ArrayList;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeLoaded:Ljava/util/ArrayList;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeUnloaded:Ljava/util/ArrayList;

    .line 31
    const/4 v0, 0x0

    sput-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mActiveInstance:Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    .line 15
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getActiveInstance()Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;
    .registers 1

    .prologue
    .line 38
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mActiveInstance:Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    return-object v0
.end method

.method public static setActiveInstance(Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;)V
    .registers 1
    .param p0, "pActiveInstance"    # Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    .prologue
    .line 42
    sput-object p0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mActiveInstance:Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;

    .line 43
    return-void
.end method


# virtual methods
.method public declared-synchronized clear()V
    .registers 2

    .prologue
    .line 58
    monitor-enter p0

    :try_start_1
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeLoaded:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 59
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsLoaded:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 60
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsManaged:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 61
    monitor-exit p0

    return-void

    .line 58
    :catchall_12
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized loadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V
    .registers 3
    .param p1, "pBufferObject"    # Lorg/anddev/andengine/opengl/buffer/BufferObject;

    .prologue
    .line 64
    monitor-enter p0

    if-nez p1, :cond_5

    .line 75
    :goto_3
    monitor-exit p0

    return-void

    .line 68
    :cond_5
    :try_start_5
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsManaged:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 70
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeUnloaded:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_13

    goto :goto_3

    .line 64
    :catchall_13
    move-exception v0

    monitor-exit p0

    throw v0

    .line 72
    :cond_16
    :try_start_16
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsManaged:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 73
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeLoaded:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_13

    goto :goto_3
.end method

.method public varargs loadBufferObjects([Lorg/anddev/andengine/opengl/buffer/BufferObject;)V
    .registers 4
    .param p1, "pBufferObjects"    # [Lorg/anddev/andengine/opengl/buffer/BufferObject;

    .prologue
    .line 91
    array-length v1, p1

    add-int/lit8 v0, v1, -0x1

    .local v0, "i":I
    :goto_3
    if-gez v0, :cond_6

    .line 94
    return-void

    .line 92
    :cond_6
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->loadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 91
    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method public declared-synchronized reloadBufferObjects()V
    .registers 5

    .prologue
    .line 103
    monitor-enter p0

    :try_start_1
    sget-object v1, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsLoaded:Ljava/util/ArrayList;

    .line 104
    .local v1, "loadedBufferObjects":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_9
    if-gez v0, :cond_15

    .line 108
    sget-object v2, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeLoaded:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 110
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_22

    .line 111
    monitor-exit p0

    return-void

    .line 105
    :cond_15
    :try_start_15
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/opengl/buffer/BufferObject;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/anddev/andengine/opengl/buffer/BufferObject;->setLoadedToHardware(Z)V
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_22

    .line 104
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    .line 103
    .end local v0    # "i":I
    .end local v1    # "loadedBufferObjects":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    :catchall_22
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method public declared-synchronized unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V
    .registers 3
    .param p1, "pBufferObject"    # Lorg/anddev/andengine/opengl/buffer/BufferObject;

    .prologue
    .line 78
    monitor-enter p0

    if-nez p1, :cond_5

    .line 88
    :cond_3
    :goto_3
    monitor-exit p0

    return-void

    .line 81
    :cond_5
    :try_start_5
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsManaged:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 82
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsLoaded:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 83
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeUnloaded:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_1b

    goto :goto_3

    .line 78
    :catchall_1b
    move-exception v0

    monitor-exit p0

    throw v0

    .line 84
    :cond_1e
    :try_start_1e
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeLoaded:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 85
    sget-object v0, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsManaged:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_2b
    .catchall {:try_start_1e .. :try_end_2b} :catchall_1b

    goto :goto_3
.end method

.method public varargs unloadBufferObjects([Lorg/anddev/andengine/opengl/buffer/BufferObject;)V
    .registers 4
    .param p1, "pBufferObjects"    # [Lorg/anddev/andengine/opengl/buffer/BufferObject;

    .prologue
    .line 97
    array-length v1, p1

    add-int/lit8 v0, v1, -0x1

    .local v0, "i":I
    :goto_3
    if-gez v0, :cond_6

    .line 100
    return-void

    .line 98
    :cond_6
    aget-object v1, p1, v0

    invoke-virtual {p0, v1}, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->unloadBufferObject(Lorg/anddev/andengine/opengl/buffer/BufferObject;)V

    .line 97
    add-int/lit8 v0, v0, -0x1

    goto :goto_3
.end method

.method public declared-synchronized updateBufferObjects(Ljavax/microedition/khronos/opengles/GL11;)V
    .registers 12
    .param p1, "pGL11"    # Ljavax/microedition/khronos/opengles/GL11;

    .prologue
    .line 114
    monitor-enter p0

    :try_start_1
    sget-object v4, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsManaged:Ljava/util/HashSet;

    .line 115
    .local v4, "bufferObjectsManaged":Ljava/util/HashSet;, "Ljava/util/HashSet<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    sget-object v3, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsLoaded:Ljava/util/ArrayList;

    .line 116
    .local v3, "bufferObjectsLoaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    sget-object v5, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeLoaded:Ljava/util/ArrayList;

    .line 117
    .local v5, "bufferObjectsToBeLoaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    sget-object v6, Lorg/anddev/andengine/opengl/buffer/BufferObjectManager;->mBufferObjectsToBeUnloaded:Ljava/util/ArrayList;

    .line 120
    .local v6, "bufferObjectsToBeUnloaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 122
    .local v1, "bufferObjectToBeLoadedCount":I
    if-lez v1, :cond_16

    .line 123
    add-int/lit8 v8, v1, -0x1

    .local v8, "i":I
    :goto_11
    if-gez v8, :cond_22

    .line 132
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 136
    .end local v8    # "i":I
    :cond_16
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_52

    move-result v7

    .line 138
    .local v7, "bufferObjectsToBeUnloadedCount":I
    if-lez v7, :cond_20

    .line 139
    add-int/lit8 v8, v7, -0x1

    .restart local v8    # "i":I
    :goto_1e
    if-gez v8, :cond_3a

    .line 148
    .end local v8    # "i":I
    :cond_20
    monitor-exit p0

    return-void

    .line 124
    .end local v7    # "bufferObjectsToBeUnloadedCount":I
    .restart local v8    # "i":I
    :cond_22
    :try_start_22
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/opengl/buffer/BufferObject;

    .line 125
    .local v0, "bufferObjectToBeLoaded":Lorg/anddev/andengine/opengl/buffer/BufferObject;
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/buffer/BufferObject;->isLoadedToHardware()Z

    move-result v9

    if-nez v9, :cond_34

    .line 126
    invoke-virtual {v0, p1}, Lorg/anddev/andengine/opengl/buffer/BufferObject;->loadToHardware(Ljavax/microedition/khronos/opengles/GL11;)V

    .line 127
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/buffer/BufferObject;->setHardwareBufferNeedsUpdate()V

    .line 129
    :cond_34
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    add-int/lit8 v8, v8, -0x1

    goto :goto_11

    .line 140
    .end local v0    # "bufferObjectToBeLoaded":Lorg/anddev/andengine/opengl/buffer/BufferObject;
    .restart local v7    # "bufferObjectsToBeUnloadedCount":I
    :cond_3a
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/opengl/buffer/BufferObject;

    .line 141
    .local v2, "bufferObjectToBeUnloaded":Lorg/anddev/andengine/opengl/buffer/BufferObject;
    invoke-virtual {v2}, Lorg/anddev/andengine/opengl/buffer/BufferObject;->isLoadedToHardware()Z

    move-result v9

    if-eqz v9, :cond_49

    .line 142
    invoke-virtual {v2, p1}, Lorg/anddev/andengine/opengl/buffer/BufferObject;->unloadFromHardware(Ljavax/microedition/khronos/opengles/GL11;)V

    .line 144
    :cond_49
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 145
    invoke-virtual {v4, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_4f
    .catchall {:try_start_22 .. :try_end_4f} :catchall_52

    .line 139
    add-int/lit8 v8, v8, -0x1

    goto :goto_1e

    .line 114
    .end local v1    # "bufferObjectToBeLoadedCount":I
    .end local v2    # "bufferObjectToBeUnloaded":Lorg/anddev/andengine/opengl/buffer/BufferObject;
    .end local v3    # "bufferObjectsLoaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    .end local v4    # "bufferObjectsManaged":Ljava/util/HashSet;, "Ljava/util/HashSet<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    .end local v5    # "bufferObjectsToBeLoaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    .end local v6    # "bufferObjectsToBeUnloaded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/buffer/BufferObject;>;"
    .end local v7    # "bufferObjectsToBeUnloadedCount":I
    .end local v8    # "i":I
    :catchall_52
    move-exception v9

    monitor-exit p0

    throw v9
.end method
