###### Class org.anddev.andengine.util.path.Path (org.anddev.andengine.util.path.Path)
.class public Lorg/anddev/andengine/util/path/Path;
.super Ljava/lang/Object;
.source "Path.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/util/path/Path$Step;
    }
.end annotation


# instance fields
.field private final mSteps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/util/path/Path$Step;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    .line 12
    return-void
.end method


# virtual methods
.method public append(II)V
    .registers 4
    .param p1, "pTileColumn"    # I
    .param p2, "pTileRow"    # I

    .prologue
    .line 76
    new-instance v0, Lorg/anddev/andengine/util/path/Path$Step;

    invoke-direct {v0, p0, p1, p2}, Lorg/anddev/andengine/util/path/Path$Step;-><init>(Lorg/anddev/andengine/util/path/Path;II)V

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/util/path/Path;->append(Lorg/anddev/andengine/util/path/Path$Step;)V

    .line 77
    return-void
.end method

.method public append(Lorg/anddev/andengine/util/path/Path$Step;)V
    .registers 3
    .param p1, "pStep"    # Lorg/anddev/andengine/util/path/Path$Step;

    .prologue
    .line 80
    iget-object v0, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    return-void
.end method

.method public contains(II)Z
    .registers 7
    .param p1, "pTileColumn"    # I
    .param p2, "pTileRow"    # I

    .prologue
    .line 92
    iget-object v2, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    .line 93
    .local v2, "steps":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/util/path/Path$Step;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v0, v3, -0x1

    .local v0, "i":I
    :goto_8
    if-gez v0, :cond_c

    .line 99
    const/4 v3, 0x0

    :goto_b
    return v3

    .line 94
    :cond_c
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/util/path/Path$Step;

    .line 95
    .local v1, "step":Lorg/anddev/andengine/util/path/Path$Step;
    invoke-virtual {v1}, Lorg/anddev/andengine/util/path/Path$Step;->getTileColumn()I

    move-result v3

    if-ne v3, p1, :cond_20

    invoke-virtual {v1}, Lorg/anddev/andengine/util/path/Path$Step;->getTileRow()I

    move-result v3

    if-ne v3, p2, :cond_20

    .line 96
    const/4 v3, 0x1

    goto :goto_b

    .line 93
    :cond_20
    add-int/lit8 v0, v0, -0x1

    goto :goto_8
.end method

.method public getDirectionToNextStep(I)Lorg/anddev/andengine/util/path/Direction;
    .registers 6
    .param p1, "pIndex"    # I

    .prologue
    .line 50
    invoke-virtual {p0}, Lorg/anddev/andengine/util/path/Path;->getLength()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne p1, v2, :cond_a

    .line 51
    const/4 v2, 0x0

    .line 55
    :goto_9
    return-object v2

    .line 53
    :cond_a
    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p0, v2}, Lorg/anddev/andengine/util/path/Path;->getTileColumn(I)I

    move-result v2

    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/path/Path;->getTileColumn(I)I

    move-result v3

    sub-int v0, v2, v3

    .line 54
    .local v0, "dX":I
    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p0, v2}, Lorg/anddev/andengine/util/path/Path;->getTileRow(I)I

    move-result v2

    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/path/Path;->getTileRow(I)I

    move-result v3

    sub-int v1, v2, v3

    .line 55
    .local v1, "dY":I
    invoke-static {v0, v1}, Lorg/anddev/andengine/util/path/Direction;->fromDelta(II)Lorg/anddev/andengine/util/path/Direction;

    move-result-object v2

    goto :goto_9
.end method

.method public getDirectionToPreviousStep(I)Lorg/anddev/andengine/util/path/Direction;
    .registers 6
    .param p1, "pIndex"    # I

    .prologue
    .line 40
    if-nez p1, :cond_4

    .line 41
    const/4 v2, 0x0

    .line 45
    :goto_3
    return-object v2

    .line 43
    :cond_4
    add-int/lit8 v2, p1, -0x1

    invoke-virtual {p0, v2}, Lorg/anddev/andengine/util/path/Path;->getTileColumn(I)I

    move-result v2

    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/path/Path;->getTileColumn(I)I

    move-result v3

    sub-int v0, v2, v3

    .line 44
    .local v0, "dX":I
    add-int/lit8 v2, p1, -0x1

    invoke-virtual {p0, v2}, Lorg/anddev/andengine/util/path/Path;->getTileRow(I)I

    move-result v2

    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/path/Path;->getTileRow(I)I

    move-result v3

    sub-int v1, v2, v3

    .line 45
    .local v1, "dY":I
    invoke-static {v0, v1}, Lorg/anddev/andengine/util/path/Direction;->fromDelta(II)Lorg/anddev/andengine/util/path/Direction;

    move-result-object v2

    goto :goto_3
.end method

.method public getFromTileColumn()I
    .registers 2

    .prologue
    .line 107
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/util/path/Path;->getTileColumn(I)I

    move-result v0

    return v0
.end method

.method public getFromTileRow()I
    .registers 2

    .prologue
    .line 103
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/util/path/Path;->getTileRow(I)I

    move-result v0

    return v0
.end method

.method public getLength()I
    .registers 2

    .prologue
    .line 32
    iget-object v0, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getStep(I)Lorg/anddev/andengine/util/path/Path$Step;
    .registers 3
    .param p1, "pIndex"    # I

    .prologue
    .line 36
    iget-object v0, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/util/path/Path$Step;

    return-object v0
.end method

.method public getTileColumn(I)I
    .registers 3
    .param p1, "pIndex"    # I

    .prologue
    .line 60
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/path/Path;->getStep(I)Lorg/anddev/andengine/util/path/Path$Step;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/util/path/Path$Step;->getTileColumn()I

    move-result v0

    return v0
.end method

.method public getTileRow(I)I
    .registers 3
    .param p1, "pIndex"    # I

    .prologue
    .line 64
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/path/Path;->getStep(I)Lorg/anddev/andengine/util/path/Path$Step;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/util/path/Path$Step;->getTileRow()I

    move-result v0

    return v0
.end method

.method public getToTileColumn()I
    .registers 2

    .prologue
    .line 115
    iget-object v0, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/util/path/Path;->getTileColumn(I)I

    move-result v0

    return v0
.end method

.method public getToTileRow()I
    .registers 2

    .prologue
    .line 111
    iget-object v0, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/util/path/Path;->getTileRow(I)I

    move-result v0

    return v0
.end method

.method public prepend(II)V
    .registers 4
    .param p1, "pTileColumn"    # I
    .param p2, "pTileRow"    # I

    .prologue
    .line 84
    new-instance v0, Lorg/anddev/andengine/util/path/Path$Step;

    invoke-direct {v0, p0, p1, p2}, Lorg/anddev/andengine/util/path/Path$Step;-><init>(Lorg/anddev/andengine/util/path/Path;II)V

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/util/path/Path;->prepend(Lorg/anddev/andengine/util/path/Path$Step;)V

    .line 85
    return-void
.end method

.method public prepend(Lorg/anddev/andengine/util/path/Path$Step;)V
    .registers 4
    .param p1, "pStep"    # Lorg/anddev/andengine/util/path/Path$Step;

    .prologue
    .line 88
    iget-object v0, p0, Lorg/anddev/andengine/util/path/Path;->mSteps:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 89
    return-void
.end method

###### Class org.anddev.andengine.util.path.Path.Step (org.anddev.andengine.util.path.Path$Step)
.class public Lorg/anddev/andengine/util/path/Path$Step;
.super Ljava/lang/Object;
.source "Path.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/path/Path;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Step"
.end annotation


# instance fields
.field private final mTileColumn:I

.field private final mTileRow:I

.field final synthetic this$0:Lorg/anddev/andengine/util/path/Path;


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/util/path/Path;II)V
    .registers 4
    .param p2, "pTileColumn"    # I
    .param p3, "pTileRow"    # I

    .prologue
    .line 138
    iput-object p1, p0, Lorg/anddev/andengine/util/path/Path$Step;->this$0:Lorg/anddev/andengine/util/path/Path;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    iput p2, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileColumn:I

    .line 140
    iput p3, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileRow:I

    .line 141
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "pOther"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 166
    if-ne p0, p1, :cond_5

    .line 182
    :cond_4
    :goto_4
    return v1

    .line 169
    :cond_5
    if-nez p1, :cond_9

    move v1, v2

    .line 170
    goto :goto_4

    .line 172
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-eq v3, v4, :cond_15

    move v1, v2

    .line 173
    goto :goto_4

    :cond_15
    move-object v0, p1

    .line 175
    check-cast v0, Lorg/anddev/andengine/util/path/Path$Step;

    .line 176
    .local v0, "other":Lorg/anddev/andengine/util/path/Path$Step;
    iget v3, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileColumn:I

    iget v4, v0, Lorg/anddev/andengine/util/path/Path$Step;->mTileColumn:I

    if-eq v3, v4, :cond_20

    move v1, v2

    .line 177
    goto :goto_4

    .line 179
    :cond_20
    iget v3, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileRow:I

    iget v4, v0, Lorg/anddev/andengine/util/path/Path$Step;->mTileRow:I

    if-eq v3, v4, :cond_4

    move v1, v2

    .line 180
    goto :goto_4
.end method

.method public getTileColumn()I
    .registers 2

    .prologue
    .line 148
    iget v0, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileColumn:I

    return v0
.end method

.method public getTileRow()I
    .registers 2

    .prologue
    .line 152
    iget v0, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileRow:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    .prologue
    .line 161
    iget v0, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileColumn:I

    iget v1, p0, Lorg/anddev/andengine/util/path/Path$Step;->mTileRow:I

    add-int/lit8 v1, v1, 0x10

    shl-int/2addr v0, v1

    return v0
.end method
