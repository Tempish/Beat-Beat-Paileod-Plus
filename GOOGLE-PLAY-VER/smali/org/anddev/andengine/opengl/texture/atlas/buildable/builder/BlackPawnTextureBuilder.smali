###### Class org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder (org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder)
.class public Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;
.super Ljava/lang/Object;
.source "BlackPawnTextureBuilder.java"

# interfaces
.implements Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/ITextureBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;,
        Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;",
        "A::",
        "Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas",
        "<TT;>;>",
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/ITextureBuilder",
        "<TT;TA;>;"
    }
.end annotation


# static fields
.field private static final TEXTURESOURCE_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator",
            "<",
            "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback",
            "<*>;>;"
        }
    .end annotation
.end field


# instance fields
.field private final mTextureAtlasSourceSpacing:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 25
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$1;

    invoke-direct {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$1;-><init>()V

    sput-object v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;->TEXTURESOURCE_COMPARATOR:Ljava/util/Comparator;

    .line 20
    return-void
.end method

.method public constructor <init>(I)V
    .registers 2
    .param p1, "pTextureAtlasSourceSpacing"    # I

    .prologue
    .line 47
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder<TT;TA;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput p1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;->mTextureAtlasSourceSpacing:I

    .line 49
    return-void
.end method


# virtual methods
.method public pack(Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas;Ljava/util/ArrayList;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;",
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback",
            "<TT;>;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/ITextureBuilder$TextureAtlasSourcePackingException;
        }
    .end annotation

    .prologue
    .local p0, "this":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder<TT;TA;>;"
    .local p1, "pTextureAtlas":Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas;, "TA;"
    .local p2, "pTextureAtlasSourcesWithLocationCallback":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback<TT;>;>;"
    const/4 v9, 0x0

    .line 61
    sget-object v6, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;->TEXTURESOURCE_COMPARATOR:Ljava/util/Comparator;

    invoke-static {p2, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 63
    new-instance v2, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    new-instance v6, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas;->getWidth()I

    move-result v7

    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas;->getHeight()I

    move-result v8

    invoke-direct {v6, v9, v9, v7, v8}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;-><init>(IIII)V

    invoke-direct {v2, v6}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;-><init>(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;)V

    .line 65
    .local v2, "root":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;"
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 67
    .local v4, "textureSourceCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1d
    if-lt v0, v4, :cond_20

    .line 79
    return-void

    .line 68
    :cond_20
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;

    .line 69
    .local v5, "textureSourceWithLocationCallback":Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback<TT;>;"
    invoke-virtual {v5}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;->getTextureAtlasSource()Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    move-result-object v3

    .line 71
    .local v3, "textureSource":Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;, "TT;"
    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas;->getWidth()I

    move-result v6

    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas;->getHeight()I

    move-result v7

    iget v8, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;->mTextureAtlasSourceSpacing:I

    invoke-virtual {v2, v3, v6, v7, v8}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->insert(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;III)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-result-object v1

    .line 73
    .local v1, "inserted":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;"
    if-nez v1, :cond_53

    .line 74
    new-instance v6, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/ITextureBuilder$TextureAtlasSourcePackingException;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Could not pack: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/ITextureBuilder$TextureAtlasSourcePackingException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 76
    :cond_53
    invoke-static {v1}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->access$0(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    move-result-object v6

    invoke-static {v6}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->access$0(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;)I

    move-result v6

    invoke-static {v1}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->access$0(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    move-result-object v7

    invoke-static {v7}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->access$1(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;)I

    move-result v7

    invoke-interface {p1, v3, v6, v7}, Lorg/anddev/andengine/opengl/texture/atlas/ITextureAtlas;->addTextureAtlasSource(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;II)V

    .line 77
    invoke-virtual {v5}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;->getCallback()Lorg/anddev/andengine/util/Callback;

    move-result-object v6

    invoke-interface {v6, v3}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    .line 67
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d
.end method

###### Class org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder.AnonymousClass1 (org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder$1)
.class Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$1;
.super Ljava/lang/Object;
.source "BlackPawnTextureBuilder.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback",
        "<*>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .prologue
    .line 1
    check-cast p1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;

    check-cast p2, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;

    invoke-virtual {p0, p1, p2}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$1;->compare(Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;)I

    move-result v0

    return v0
.end method

.method public compare(Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback",
            "<*>;",
            "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback",
            "<*>;)I"
        }
    .end annotation

    .prologue
    .line 28
    .local p1, "pTextureAtlasSourceWithWithLocationCallbackA":Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback<*>;"
    .local p2, "pTextureAtlasSourceWithWithLocationCallbackB":Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback<*>;"
    invoke-virtual {p2}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;->getTextureAtlasSource()Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    invoke-interface {v1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;->getTextureAtlasSource()Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    invoke-interface {v1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getWidth()I

    move-result v1

    sub-int v0, v2, v1

    .line 29
    .local v0, "deltaWidth":I
    if-eqz v0, :cond_19

    .line 32
    .end local v0    # "deltaWidth":I
    :goto_18
    return v0

    .restart local v0    # "deltaWidth":I
    :cond_19
    invoke-virtual {p2}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;->getTextureAtlasSource()Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    invoke-interface {v1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/BuildableTextureAtlas$TextureAtlasSourceWithWithLocationCallback;->getTextureAtlasSource()Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    move-result-object v1

    check-cast v1, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    invoke-interface {v1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getHeight()I

    move-result v1

    sub-int v0, v2, v1

    goto :goto_18
.end method

###### Class org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder.Node (org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder$Node)
.class public Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;
.super Ljava/lang/Object;
.source "BlackPawnTextureBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Node"
.end annotation


# instance fields
.field private mChildA:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

.field private mChildB:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

.field private final mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

.field private mTextureAtlasSource:Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;


# direct methods
.method public constructor <init>(IIII)V
    .registers 6
    .param p1, "pLeft"    # I
    .param p2, "pTop"    # I
    .param p3, "pWidth"    # I
    .param p4, "pHeight"    # I

    .prologue
    .line 179
    new-instance v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;-><init>(IIII)V

    invoke-direct {p0, v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;-><init>(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;)V

    .line 180
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;)V
    .registers 2

    .prologue
    .line 182
    .local p1, "pRect":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    iput-object p1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    .line 184
    return-void
.end method

.method static synthetic access$0(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;
    .registers 2

    .prologue
    .line 171
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    return-object v0
.end method

.method private createChildren(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;IIIII)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;
    .registers 14
    .param p1, "pTextureAtlasSource"    # Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;
    .param p2, "pTextureWidth"    # I
    .param p3, "pTextureHeight"    # I
    .param p4, "pTextureSpacing"    # I
    .param p5, "pDeltaWidth"    # I
    .param p6, "pDeltaHeight"    # I

    .prologue
    .line 285
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    .line 287
    .local v0, "rect":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;"
    if-lt p5, p6, :cond_46

    .line 289
    new-instance v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    .line 290
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getLeft()I

    move-result v2

    .line 291
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getTop()I

    move-result v3

    .line 292
    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getWidth()I

    move-result v4

    add-int/2addr v4, p4

    .line 293
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getHeight()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;-><init>(IIII)V

    .line 289
    iput-object v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildA:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    .line 296
    new-instance v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    .line 297
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getLeft()I

    move-result v2

    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getWidth()I

    move-result v3

    add-int/2addr v3, p4

    add-int/2addr v2, v3

    .line 298
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getTop()I

    move-result v3

    .line 299
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getWidth()I

    move-result v4

    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getWidth()I

    move-result v5

    add-int/2addr v5, p4

    sub-int/2addr v4, v5

    .line 300
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getHeight()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;-><init>(IIII)V

    .line 296
    iput-object v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildB:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    .line 319
    :goto_3f
    iget-object v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildA:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    invoke-virtual {v1, p1, p2, p3, p4}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->insert(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;III)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-result-object v1

    return-object v1

    .line 304
    :cond_46
    new-instance v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    .line 305
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getLeft()I

    move-result v2

    .line 306
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getTop()I

    move-result v3

    .line 307
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getWidth()I

    move-result v4

    .line 308
    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getHeight()I

    move-result v5

    add-int/2addr v5, p4

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;-><init>(IIII)V

    .line 304
    iput-object v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildA:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    .line 311
    new-instance v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    .line 312
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getLeft()I

    move-result v2

    .line 313
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getTop()I

    move-result v3

    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getHeight()I

    move-result v4

    add-int/2addr v4, p4

    add-int/2addr v3, v4

    .line 314
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getWidth()I

    move-result v4

    .line 315
    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getHeight()I

    move-result v5

    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getHeight()I

    move-result v6

    add-int/2addr v6, p4

    sub-int/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;-><init>(IIII)V

    .line 311
    iput-object v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildB:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    goto :goto_3f
.end method


# virtual methods
.method public getChildA()Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;
    .registers 2

    .prologue
    .line 195
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildA:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    return-object v0
.end method

.method public getChildB()Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;
    .registers 2

    .prologue
    .line 199
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildB:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    return-object v0
.end method

.method public getRect()Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;
    .registers 2

    .prologue
    .line 191
    iget-object v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    return-object v0
.end method

.method public insert(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;III)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;
    .registers 27
    .param p1, "pTextureAtlasSource"    # Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;
    .param p2, "pTextureWidth"    # I
    .param p3, "pTextureHeight"    # I
    .param p4, "pTextureSpacing"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .prologue
    .line 211
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildA:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    if-eqz v4, :cond_32

    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildB:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    if-eqz v4, :cond_32

    .line 212
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildA:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-virtual {v4, v0, v1, v2, v3}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->insert(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;III)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-result-object v13

    .line 213
    .local v13, "newNode":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;"
    if-eqz v13, :cond_21

    move-object/from16 p0, v13

    .line 279
    .end local v13    # "newNode":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;"
    .end local p0    # "this":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;
    :goto_20
    return-object p0

    .line 216
    .restart local v13    # "newNode":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;"
    .restart local p0    # "this":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;
    :cond_21
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mChildB:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-virtual {v4, v0, v1, v2, v3}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->insert(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;III)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-result-object p0

    goto :goto_20

    .line 219
    .end local v13    # "newNode":Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;, "Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;"
    :cond_32
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mTextureAtlasSource:Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    if-eqz v4, :cond_3b

    .line 220
    const/16 p0, 0x0

    goto :goto_20

    .line 223
    :cond_3b
    invoke-interface/range {p1 .. p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getWidth()I

    move-result v20

    .line 224
    .local v20, "textureSourceWidth":I
    invoke-interface/range {p1 .. p1}, Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;->getHeight()I

    move-result v18

    .line 226
    .local v18, "textureSourceHeight":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getWidth()I

    move-result v17

    .line 227
    .local v17, "rectWidth":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getHeight()I

    move-result v14

    .line 229
    .local v14, "rectHeight":I
    move/from16 v0, v20

    move/from16 v1, v17

    if-gt v0, v1, :cond_5d

    move/from16 v0, v18

    if-le v0, v14, :cond_60

    .line 230
    :cond_5d
    const/16 p0, 0x0

    goto :goto_20

    .line 233
    :cond_60
    add-int v21, v20, p4

    .line 234
    .local v21, "textureSourceWidthWithSpacing":I
    add-int v19, v18, p4

    .line 236
    .local v19, "textureSourceHeightWithSpacing":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getLeft()I

    move-result v15

    .line 237
    .local v15, "rectLeft":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mRect:Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;

    invoke-virtual {v4}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->getTop()I

    move-result v16

    .line 239
    .local v16, "rectTop":I
    move/from16 v0, v18

    if-ne v0, v14, :cond_9d

    add-int v4, v16, v18

    move/from16 v0, p3

    if-ne v4, v0, :cond_9d

    const/4 v11, 0x1

    .line 240
    .local v11, "fitToBottomWithoutSpacing":Z
    :goto_7f
    move/from16 v0, v20

    move/from16 v1, v17

    if-ne v0, v1, :cond_9f

    add-int v4, v15, v20

    move/from16 v0, p2

    if-ne v4, v0, :cond_9f

    const/4 v12, 0x1

    .line 242
    .local v12, "fitToRightWithoutSpacing":Z
    :goto_8c
    move/from16 v0, v21

    move/from16 v1, v17

    if-ne v0, v1, :cond_ab

    .line 243
    move/from16 v0, v19

    if-ne v0, v14, :cond_a1

    .line 244
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mTextureAtlasSource:Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    goto :goto_20

    .line 239
    .end local v11    # "fitToBottomWithoutSpacing":Z
    .end local v12    # "fitToRightWithoutSpacing":Z
    :cond_9d
    const/4 v11, 0x0

    goto :goto_7f

    .line 240
    .restart local v11    # "fitToBottomWithoutSpacing":Z
    :cond_9f
    const/4 v12, 0x0

    goto :goto_8c

    .line 246
    .restart local v12    # "fitToRightWithoutSpacing":Z
    :cond_a1
    if-eqz v11, :cond_ab

    .line 247
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mTextureAtlasSource:Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    goto/16 :goto_20

    .line 252
    :cond_ab
    if-eqz v12, :cond_df

    .line 253
    move/from16 v0, v19

    if-ne v0, v14, :cond_b9

    .line 254
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mTextureAtlasSource:Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    goto/16 :goto_20

    .line 256
    :cond_b9
    if-eqz v11, :cond_c3

    .line 257
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mTextureAtlasSource:Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    goto/16 :goto_20

    .line 259
    :cond_c3
    move/from16 v0, v19

    if-le v0, v14, :cond_cb

    .line 260
    const/16 p0, 0x0

    goto/16 :goto_20

    .line 263
    :cond_cb
    sub-int v9, v17, v20

    sub-int v10, v14, v19

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-direct/range {v4 .. v10}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->createChildren(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;IIIII)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-result-object p0

    goto/16 :goto_20

    .line 267
    :cond_df
    if-eqz v11, :cond_10d

    .line 268
    move/from16 v0, v21

    move/from16 v1, v17

    if-ne v0, v1, :cond_ef

    .line 269
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->mTextureAtlasSource:Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;

    goto/16 :goto_20

    .line 271
    :cond_ef
    move/from16 v0, v21

    move/from16 v1, v17

    if-le v0, v1, :cond_f9

    .line 272
    const/16 p0, 0x0

    goto/16 :goto_20

    .line 274
    :cond_f9
    sub-int v9, v17, v21

    sub-int v10, v14, v18

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-direct/range {v4 .. v10}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->createChildren(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;IIIII)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-result-object p0

    goto/16 :goto_20

    .line 276
    :cond_10d
    move/from16 v0, v21

    move/from16 v1, v17

    if-gt v0, v1, :cond_117

    move/from16 v0, v19

    if-le v0, v14, :cond_11b

    .line 277
    :cond_117
    const/16 p0, 0x0

    goto/16 :goto_20

    .line 279
    :cond_11b
    sub-int v9, v17, v21

    sub-int v10, v14, v19

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-direct/range {v4 .. v10}, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;->createChildren(Lorg/anddev/andengine/opengl/texture/source/ITextureAtlasSource;IIIII)Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Node;

    move-result-object p0

    goto/16 :goto_20
.end method

###### Class org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder.Rect (org.anddev.andengine.opengl.texture.atlas.buildable.builder.BlackPawnTextureBuilder$Rect)
.class public Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;
.super Ljava/lang/Object;
.source "BlackPawnTextureBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Rect"
.end annotation


# instance fields
.field private final mHeight:I

.field private final mLeft:I

.field private final mTop:I

.field private final mWidth:I


# direct methods
.method public constructor <init>(IIII)V
    .registers 5
    .param p1, "pLeft"    # I
    .param p2, "pTop"    # I
    .param p3, "pWidth"    # I
    .param p4, "pHeight"    # I

    .prologue
    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput p1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mLeft:I

    .line 109
    iput p2, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mTop:I

    .line 110
    iput p3, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mWidth:I

    .line 111
    iput p4, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mHeight:I

    .line 112
    return-void
.end method

.method static synthetic access$0(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;)I
    .registers 2

    .prologue
    .line 98
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mLeft:I

    return v0
.end method

.method static synthetic access$1(Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;)I
    .registers 2

    .prologue
    .line 99
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mTop:I

    return v0
.end method


# virtual methods
.method public getBottom()I
    .registers 3

    .prologue
    .line 139
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mTop:I

    iget v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mHeight:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getHeight()I
    .registers 2

    .prologue
    .line 123
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mHeight:I

    return v0
.end method

.method public getLeft()I
    .registers 2

    .prologue
    .line 127
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mLeft:I

    return v0
.end method

.method public getRight()I
    .registers 3

    .prologue
    .line 135
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mLeft:I

    iget v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mWidth:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getTop()I
    .registers 2

    .prologue
    .line 131
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mTop:I

    return v0
.end method

.method public getWidth()I
    .registers 2

    .prologue
    .line 119
    iget v0, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mWidth:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .prologue
    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "@: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mLeft:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mTop:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " * "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lorg/anddev/andengine/opengl/texture/atlas/buildable/builder/BlackPawnTextureBuilder$Rect;->mHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
