###### Class org.anddev.andengine.util.TransformationPool (org.anddev.andengine.util.TransformationPool)
.class public Lorg/anddev/andengine/util/TransformationPool;
.super Ljava/lang/Object;
.source "TransformationPool.java"


# static fields
.field private static final POOL:Lorg/anddev/andengine/util/pool/GenericPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/anddev/andengine/util/pool/GenericPool",
            "<",
            "Lorg/anddev/andengine/util/Transformation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 21
    new-instance v0, Lorg/anddev/andengine/util/TransformationPool$1;

    invoke-direct {v0}, Lorg/anddev/andengine/util/TransformationPool$1;-><init>()V

    sput-object v0, Lorg/anddev/andengine/util/TransformationPool;->POOL:Lorg/anddev/andengine/util/pool/GenericPool;

    .line 12
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static obtain()Lorg/anddev/andengine/util/Transformation;
    .registers 1

    .prologue
    .line 41
    sget-object v0, Lorg/anddev/andengine/util/TransformationPool;->POOL:Lorg/anddev/andengine/util/pool/GenericPool;

    invoke-virtual {v0}, Lorg/anddev/andengine/util/pool/GenericPool;->obtainPoolItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/util/Transformation;

    return-object v0
.end method

.method public static recycle(Lorg/anddev/andengine/util/Transformation;)V
    .registers 2
    .param p0, "pTransformation"    # Lorg/anddev/andengine/util/Transformation;

    .prologue
    .line 45
    invoke-virtual {p0}, Lorg/anddev/andengine/util/Transformation;->setToIdentity()V

    .line 46
    sget-object v0, Lorg/anddev/andengine/util/TransformationPool;->POOL:Lorg/anddev/andengine/util/pool/GenericPool;

    invoke-virtual {v0, p0}, Lorg/anddev/andengine/util/pool/GenericPool;->recyclePoolItem(Ljava/lang/Object;)V

    .line 47
    return-void
.end method

###### Class org.anddev.andengine.util.TransformationPool.AnonymousClass1 (org.anddev.andengine.util.TransformationPool$1)
.class Lorg/anddev/andengine/util/TransformationPool$1;
.super Lorg/anddev/andengine/util/pool/GenericPool;
.source "TransformationPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/util/TransformationPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/anddev/andengine/util/pool/GenericPool",
        "<",
        "Lorg/anddev/andengine/util/Transformation;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Lorg/anddev/andengine/util/pool/GenericPool;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method protected bridge synthetic onAllocatePoolItem()Ljava/lang/Object;
    .registers 2

    .prologue
    .line 1
    invoke-virtual {p0}, Lorg/anddev/andengine/util/TransformationPool$1;->onAllocatePoolItem()Lorg/anddev/andengine/util/Transformation;

    move-result-object v0

    return-object v0
.end method

.method protected onAllocatePoolItem()Lorg/anddev/andengine/util/Transformation;
    .registers 2

    .prologue
    .line 24
    new-instance v0, Lorg/anddev/andengine/util/Transformation;

    invoke-direct {v0}, Lorg/anddev/andengine/util/Transformation;-><init>()V

    return-object v0
.end method
