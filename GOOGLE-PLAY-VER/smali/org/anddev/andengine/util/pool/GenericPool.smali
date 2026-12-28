###### Class org.anddev.andengine.util.pool.GenericPool (org.anddev.andengine.util.pool.GenericPool)
.class public abstract Lorg/anddev/andengine/util/pool/GenericPool;
.super Ljava/lang/Object;
.source "GenericPool.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mAvailableItems:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack",
            "<TT;>;"
        }
    .end annotation
.end field

.field private final mGrowth:I

.field private mUnrecycledCount:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 36
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/anddev/andengine/util/pool/GenericPool;-><init>(I)V

    .line 37
    return-void
.end method

.method public constructor <init>(I)V
    .registers 3
    .param p1, "pInitialSize"    # I

    .prologue
    .line 40
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/anddev/andengine/util/pool/GenericPool;-><init>(II)V

    .line 41
    return-void
.end method

.method public constructor <init>(II)V
    .registers 5
    .param p1, "pInitialSize"    # I
    .param p2, "pGrowth"    # I

    .prologue
    .line 43
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mAvailableItems:Ljava/util/Stack;

    .line 44
    if-gez p2, :cond_14

    .line 45
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "pGrowth must be at least 0!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :cond_14
    iput p2, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mGrowth:I

    .line 50
    if-lez p1, :cond_1b

    .line 51
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/pool/GenericPool;->batchAllocatePoolItems(I)V

    .line 53
    :cond_1b
    return-void
.end method


# virtual methods
.method public declared-synchronized batchAllocatePoolItems(I)V
    .registers 5
    .param p1, "pCount"    # I

    .prologue
    .line 92
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mAvailableItems:Ljava/util/Stack;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_13

    .line 93
    .local v0, "availableItems":Ljava/util/Stack;, "Ljava/util/Stack<TT;>;"
    add-int/lit8 v1, p1, -0x1

    .local v1, "i":I
    :goto_5
    if-gez v1, :cond_9

    .line 96
    monitor-exit p0

    return-void

    .line 94
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lorg/anddev/andengine/util/pool/GenericPool;->onHandleAllocatePoolItem()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_13

    .line 93
    add-int/lit8 v1, v1, -0x1

    goto :goto_5

    .line 92
    .end local v0    # "availableItems":Ljava/util/Stack;, "Ljava/util/Stack<TT;>;"
    .end local v1    # "i":I
    :catchall_13
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method public declared-synchronized getUnrecycledCount()I
    .registers 2

    .prologue
    .line 60
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mUnrecycledCount:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized obtainPoolItem()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .prologue
    .line 101
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mAvailableItems:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v1

    if-lez v1, :cond_1a

    .line 102
    iget-object v1, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mAvailableItems:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    .line 112
    .local v0, "item":Ljava/lang/Object;, "TT;"
    :goto_f
    invoke-virtual {p0, v0}, Lorg/anddev/andengine/util/pool/GenericPool;->onHandleObtainItem(Ljava/lang/Object;)V

    .line 114
    iget v1, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mUnrecycledCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mUnrecycledCount:I
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_6c

    .line 115
    monitor-exit p0

    return-object v0

    .line 104
    .end local v0    # "item":Ljava/lang/Object;, "TT;"
    :cond_1a
    :try_start_1a
    iget v1, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mGrowth:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6f

    .line 105
    invoke-virtual {p0}, Lorg/anddev/andengine/util/pool/GenericPool;->onHandleAllocatePoolItem()Ljava/lang/Object;

    move-result-object v0

    .line 110
    .restart local v0    # "item":Ljava/lang/Object;, "TT;"
    :goto_23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "> was exhausted, with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mUnrecycledCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " item not yet recycled. Allocated "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mGrowth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " more."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/anddev/andengine/util/Debug;->i(Ljava/lang/String;)V
    :try_end_6b
    .catchall {:try_start_1a .. :try_end_6b} :catchall_6c

    goto :goto_f

    .line 101
    .end local v0    # "item":Ljava/lang/Object;, "TT;"
    :catchall_6c
    move-exception v1

    monitor-exit p0

    throw v1

    .line 107
    :cond_6f
    :try_start_6f
    iget v1, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mGrowth:I

    invoke-virtual {p0, v1}, Lorg/anddev/andengine/util/pool/GenericPool;->batchAllocatePoolItems(I)V

    .line 108
    iget-object v1, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mAvailableItems:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;
    :try_end_79
    .catchall {:try_start_6f .. :try_end_79} :catchall_6c

    move-result-object v0

    .restart local v0    # "item":Ljava/lang/Object;, "TT;"
    goto :goto_23
.end method

.method protected abstract onAllocatePoolItem()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method protected onHandleAllocatePoolItem()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .prologue
    .line 81
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    invoke-virtual {p0}, Lorg/anddev/andengine/util/pool/GenericPool;->onAllocatePoolItem()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected onHandleObtainItem(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 89
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    .local p1, "pItem":Ljava/lang/Object;, "TT;"
    return-void
.end method

.method protected onHandleRecycleItem(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 78
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    .local p1, "pItem":Ljava/lang/Object;, "TT;"
    return-void
.end method

.method public declared-synchronized recyclePoolItem(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 119
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    .local p1, "pItem":Ljava/lang/Object;, "TT;"
    monitor-enter p0

    if-nez p1, :cond_e

    .line 120
    :try_start_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot recycle null item!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_b

    .line 119
    :catchall_b
    move-exception v0

    monitor-exit p0

    throw v0

    .line 123
    :cond_e
    :try_start_e
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/pool/GenericPool;->onHandleRecycleItem(Ljava/lang/Object;)V

    .line 125
    iget-object v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mAvailableItems:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    iget v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mUnrecycledCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mUnrecycledCount:I

    .line 129
    iget v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mUnrecycledCount:I

    if-gez v0, :cond_25

    .line 130
    const-string v0, "More items recycled than obtained!"

    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;)V
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_b

    .line 132
    :cond_25
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized shufflePoolItems()V
    .registers 2

    .prologue
    .line 135
    .local p0, "this":Lorg/anddev/andengine/util/pool/GenericPool;, "Lorg/anddev/andengine/util/pool/GenericPool<TT;>;"
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lorg/anddev/andengine/util/pool/GenericPool;->mAvailableItems:Ljava/util/Stack;

    invoke-static {v0}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 136
    monitor-exit p0

    return-void

    .line 135
    :catchall_8
    move-exception v0

    monitor-exit p0

    throw v0
.end method
