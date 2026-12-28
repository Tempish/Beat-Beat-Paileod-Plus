###### Class org.anddev.andengine.util.ProbabilityGenerator (org.anddev.andengine.util.ProbabilityGenerator)
.class public Lorg/anddev/andengine/util/ProbabilityGenerator;
.super Ljava/lang/Object;
.source "ProbabilityGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mEntries:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/util/ProbabilityGenerator$Entry",
            "<TT;>;>;"
        }
    .end annotation
.end field

.field private mProbabilitySum:F


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 12
    .local p0, "this":Lorg/anddev/andengine/util/ProbabilityGenerator;, "Lorg/anddev/andengine/util/ProbabilityGenerator<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mEntries:Ljava/util/ArrayList;

    .line 12
    return-void
.end method


# virtual methods
.method public varargs add(F[Ljava/lang/Object;)V
    .registers 5
    .param p1, "pFactor"    # F
    .param p2, "pElements"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F[TT;)V"
        }
    .end annotation

    .prologue
    .line 41
    .local p0, "this":Lorg/anddev/andengine/util/ProbabilityGenerator;, "Lorg/anddev/andengine/util/ProbabilityGenerator<TT;>;"
    iget v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mProbabilitySum:F

    add-float/2addr v0, p1

    iput v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mProbabilitySum:F

    .line 42
    iget-object v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mEntries:Ljava/util/ArrayList;

    new-instance v1, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;

    invoke-direct {v1, p1, p2}, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;-><init>(F[Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    return-void
.end method

.method public clear()V
    .registers 2

    .prologue
    .line 63
    .local p0, "this":Lorg/anddev/andengine/util/ProbabilityGenerator;, "Lorg/anddev/andengine/util/ProbabilityGenerator<TT;>;"
    const/4 v0, 0x0

    iput v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mProbabilitySum:F

    .line 64
    iget-object v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mEntries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 65
    return-void
.end method

.method public next()Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .prologue
    .local p0, "this":Lorg/anddev/andengine/util/ProbabilityGenerator;, "Lorg/anddev/andengine/util/ProbabilityGenerator<TT;>;"
    const/4 v6, 0x0

    .line 46
    iget v5, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mProbabilitySum:F

    invoke-static {v6, v5}, Lorg/anddev/andengine/util/MathUtils;->random(FF)F

    move-result v4

    .line 48
    .local v4, "random":F
    iget-object v1, p0, Lorg/anddev/andengine/util/ProbabilityGenerator;->mEntries:Ljava/util/ArrayList;

    .line 50
    .local v1, "factors":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/util/ProbabilityGenerator$Entry<TT;>;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v2, v5, -0x1

    .local v2, "i":I
    :goto_f
    if-gez v2, :cond_22

    .line 58
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;

    .line 59
    .local v3, "lastEntry":Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;, "Lorg/anddev/andengine/util/ProbabilityGenerator$Entry<TT;>;"
    invoke-virtual {v3}, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->getReturnValue()Ljava/lang/Object;

    move-result-object v5

    .end local v3    # "lastEntry":Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;, "Lorg/anddev/andengine/util/ProbabilityGenerator$Entry<TT;>;"
    :goto_21
    return-object v5

    .line 51
    :cond_22
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;

    .line 52
    .local v0, "entry":Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;, "Lorg/anddev/andengine/util/ProbabilityGenerator$Entry<TT;>;"
    iget v5, v0, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->mFactor:F

    sub-float/2addr v4, v5

    .line 53
    cmpg-float v5, v4, v6

    if-gtz v5, :cond_34

    .line 54
    invoke-virtual {v0}, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->getReturnValue()Ljava/lang/Object;

    move-result-object v5

    goto :goto_21

    .line 50
    :cond_34
    add-int/lit8 v2, v2, -0x1

    goto :goto_f
.end method

###### Class org.anddev.andengine.util.ProbabilityGenerator.Entry (org.anddev.andengine.util.ProbabilityGenerator$Entry)
.class Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;
.super Ljava/lang/Object;
.source "ProbabilityGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/ProbabilityGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Entry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final mData:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field public final mFactor:F


# direct methods
.method public constructor <init>(F[Ljava/lang/Object;)V
    .registers 3
    .param p1, "pFactor"    # F
    .param p2, "pData"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F[TT;)V"
        }
    .end annotation

    .prologue
    .line 87
    .local p0, "this":Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;, "Lorg/anddev/andengine/util/ProbabilityGenerator<TT;>.Entry<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput p1, p0, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->mFactor:F

    .line 89
    iput-object p2, p0, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->mData:[Ljava/lang/Object;

    .line 90
    return-void
.end method


# virtual methods
.method public getReturnValue()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .prologue
    .line 97
    .local p0, "this":Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;, "Lorg/anddev/andengine/util/ProbabilityGenerator<TT;>.Entry<TT;>;"
    iget-object v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->mData:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    .line 98
    iget-object v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->mData:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 100
    :goto_b
    return-object v0

    :cond_c
    iget-object v0, p0, Lorg/anddev/andengine/util/ProbabilityGenerator$Entry;->mData:[Ljava/lang/Object;

    invoke-static {v0}, Lorg/anddev/andengine/util/ArrayUtils;->random([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_b
.end method
