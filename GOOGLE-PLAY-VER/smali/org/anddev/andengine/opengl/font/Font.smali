###### Class org.anddev.andengine.opengl.font.Font (org.anddev.andengine.opengl.font.Font)
.class public Lorg/anddev/andengine/opengl/font/Font;
.super Ljava/lang/Object;
.source "Font.java"


# static fields
.field protected static final LETTER_EXTRA_WIDTH:I = 0xa

.field protected static final LETTER_LEFT_OFFSET:F = 0.0f

.field protected static final PADDING:I = 0x1


# instance fields
.field private final mBackgroundPaint:Landroid/graphics/Paint;

.field protected final mCanvas:Landroid/graphics/Canvas;

.field private final mCreateLetterTemporarySize:Lorg/anddev/andengine/opengl/font/Size;

.field private mCurrentTextureX:I

.field private mCurrentTextureY:I

.field protected final mFontMetrics:Landroid/graphics/Paint$FontMetrics;

.field private final mGetLetterBitmapTemporaryRect:Landroid/graphics/Rect;

.field private final mGetLetterBoundsTemporaryRect:Landroid/graphics/Rect;

.field private final mGetStringWidthTemporaryRect:Landroid/graphics/Rect;

.field private final mLettersPendingToBeDrawnToTexture:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/anddev/andengine/opengl/font/Letter;",
            ">;"
        }
    .end annotation
.end field

.field private final mLineGap:I

.field private final mLineHeight:I

.field private final mManagedCharacterToLetterMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<",
            "Lorg/anddev/andengine/opengl/font/Letter;",
            ">;"
        }
    .end annotation
.end field

.field protected final mPaint:Landroid/graphics/Paint;

.field private final mTemporaryTextWidthFetchers:[F

.field private final mTexture:Lorg/anddev/andengine/opengl/texture/ITexture;

.field private final mTextureHeight:F

.field private final mTextureWidth:F


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/opengl/texture/ITexture;Landroid/graphics/Typeface;FZI)V
    .registers 8
    .param p1, "pTexture"    # Lorg/anddev/andengine/opengl/texture/ITexture;
    .param p2, "pTypeface"    # Landroid/graphics/Typeface;
    .param p3, "pSize"    # F
    .param p4, "pAntiAlias"    # Z
    .param p5, "pColor"    # I

    .prologue
    const/4 v1, 0x0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureX:I

    .line 46
    iput v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureY:I

    .line 48
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mManagedCharacterToLetterMap:Landroid/util/SparseArray;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mLettersPendingToBeDrawnToTexture:Ljava/util/ArrayList;

    .line 58
    new-instance v0, Lorg/anddev/andengine/opengl/font/Size;

    invoke-direct {v0}, Lorg/anddev/andengine/opengl/font/Size;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mCreateLetterTemporarySize:Lorg/anddev/andengine/opengl/font/Size;

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetLetterBitmapTemporaryRect:Landroid/graphics/Rect;

    .line 60
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetStringWidthTemporaryRect:Landroid/graphics/Rect;

    .line 61
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetLetterBoundsTemporaryRect:Landroid/graphics/Rect;

    .line 62
    const/4 v0, 0x1

    new-array v0, v0, [F

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mTemporaryTextWidthFetchers:[F

    .line 64
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mCanvas:Landroid/graphics/Canvas;

    .line 71
    iput-object p1, p0, Lorg/anddev/andengine/opengl/font/Font;->mTexture:Lorg/anddev/andengine/opengl/texture/ITexture;

    .line 72
    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/ITexture;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mTextureWidth:F

    .line 73
    invoke-interface {p1}, Lorg/anddev/andengine/opengl/texture/ITexture;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mTextureHeight:F

    .line 75
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    .line 76
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 77
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 79
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 81
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mBackgroundPaint:Landroid/graphics/Paint;

    .line 82
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mBackgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mBackgroundPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iput-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mFontMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 86
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr v0, v1

    invoke-static {v0}, Landroid/util/FloatMath;->ceil(F)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mLineHeight:I

    .line 87
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->leading:F

    invoke-static {v0}, Landroid/util/FloatMath;->ceil(F)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mLineGap:I

    .line 88
    return-void
.end method

.method private createLetter(C)Lorg/anddev/andengine/opengl/font/Letter;
    .registers 16
    .param p1, "pCharacter"    # C

    .prologue
    .line 182
    iget v13, p0, Lorg/anddev/andengine/opengl/font/Font;->mTextureWidth:F

    .line 183
    .local v13, "textureWidth":F
    iget v12, p0, Lorg/anddev/andengine/opengl/font/Font;->mTextureHeight:F

    .line 185
    .local v12, "textureHeight":F
    iget-object v9, p0, Lorg/anddev/andengine/opengl/font/Font;->mCreateLetterTemporarySize:Lorg/anddev/andengine/opengl/font/Size;

    .line 186
    .local v9, "createLetterTemporarySize":Lorg/anddev/andengine/opengl/font/Size;
    invoke-direct {p0, p1, v9}, Lorg/anddev/andengine/opengl/font/Font;->getLetterBounds(CLorg/anddev/andengine/opengl/font/Size;)V

    .line 188
    invoke-virtual {v9}, Lorg/anddev/andengine/opengl/font/Size;->getWidth()F

    move-result v11

    .line 189
    .local v11, "letterWidth":F
    invoke-virtual {v9}, Lorg/anddev/andengine/opengl/font/Size;->getHeight()F

    move-result v10

    .line 191
    .local v10, "letterHeight":F
    iget v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureX:I

    int-to-float v1, v1

    add-float/2addr v1, v11

    cmpl-float v1, v1, v13

    if-ltz v1, :cond_2a

    .line 192
    const/4 v1, 0x0

    iput v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureX:I

    .line 193
    iget v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureY:I

    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/font/Font;->getLineGap()I

    move-result v2

    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/font/Font;->getLineHeight()I

    move-result v3

    add-int/2addr v2, v3

    add-int/2addr v1, v2

    iput v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureY:I

    .line 196
    :cond_2a
    iget v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureX:I

    int-to-float v1, v1

    div-float v5, v1, v13

    .line 197
    .local v5, "letterTextureX":F
    iget v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureY:I

    int-to-float v1, v1

    div-float v6, v1, v12

    .line 198
    .local v6, "letterTextureY":F
    div-float v7, v11, v13

    .line 199
    .local v7, "letterTextureWidth":F
    div-float v8, v10, v12

    .line 201
    .local v8, "letterTextureHeight":F
    new-instance v0, Lorg/anddev/andengine/opengl/font/Letter;

    invoke-direct {p0, p1}, Lorg/anddev/andengine/opengl/font/Font;->getLetterAdvance(C)I

    move-result v2

    float-to-int v3, v11

    float-to-int v4, v10

    move v1, p1

    invoke-direct/range {v0 .. v8}, Lorg/anddev/andengine/opengl/font/Letter;-><init>(CIIIFFFF)V

    .line 202
    .local v0, "letter":Lorg/anddev/andengine/opengl/font/Letter;
    iget v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureX:I

    int-to-float v1, v1

    add-float/2addr v1, v11

    float-to-int v1, v1

    iput v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mCurrentTextureX:I

    .line 204
    return-object v0
.end method

.method private getLetterAdvance(C)I
    .registers 5
    .param p1, "pCharacter"    # C

    .prologue
    .line 125
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/anddev/andengine/opengl/font/Font;->mTemporaryTextWidthFetchers:[F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    .line 126
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mTemporaryTextWidthFetchers:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-static {v0}, Landroid/util/FloatMath;->ceil(F)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method private getLetterBitmap(C)Landroid/graphics/Bitmap;
    .registers 12
    .param p1, "pCharacter"    # C

    .prologue
    const/4 v1, 0x0

    .line 130
    iget-object v8, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetLetterBitmapTemporaryRect:Landroid/graphics/Rect;

    .line 131
    .local v8, "getLetterBitmapTemporaryRect":Landroid/graphics/Rect;
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v7

    .line 132
    .local v7, "characterAsString":Ljava/lang/String;
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v7, v2, v3, v8}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 134
    iget v0, v8, Landroid/graphics/Rect;->right:I

    add-int/lit8 v0, v0, 0x2

    iput v0, v8, Landroid/graphics/Rect;->right:I

    .line 136
    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/font/Font;->getLineHeight()I

    move-result v9

    .line 137
    .local v9, "lineHeight":I
    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-nez v0, :cond_40

    const/4 v0, 0x3

    :goto_1f
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v9, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 138
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 141
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v3, v2

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v4, v2

    iget-object v5, p0, Lorg/anddev/andengine/opengl/font/Font;->mBackgroundPaint:Landroid/graphics/Paint;

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 144
    invoke-virtual {p0, v7}, Lorg/anddev/andengine/opengl/font/Font;->drawCharacterString(Ljava/lang/String;)V

    .line 146
    return-object v6

    .line 137
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    :cond_40
    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v0

    add-int/lit8 v0, v0, 0xa

    goto :goto_1f
.end method

.method private getLetterBounds(CLorg/anddev/andengine/opengl/font/Size;)V
    .registers 8
    .param p1, "pCharacter"    # C
    .param p2, "pSize"    # Lorg/anddev/andengine/opengl/font/Size;

    .prologue
    .line 159
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetLetterBoundsTemporaryRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 160
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetLetterBoundsTemporaryRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    add-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/font/Font;->getLineHeight()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lorg/anddev/andengine/opengl/font/Size;->set(II)V

    .line 161
    return-void
.end method


# virtual methods
.method protected drawCharacterString(Ljava/lang/String;)V
    .registers 6
    .param p1, "pCharacterAsString"    # Ljava/lang/String;

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    .line 150
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float v1, v1

    add-float/2addr v1, v3

    iget-object v2, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v3, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 151
    return-void
.end method

.method public declared-synchronized getLetter(C)Lorg/anddev/andengine/opengl/font/Letter;
    .registers 5
    .param p1, "pCharacter"    # C

    .prologue
    .line 170
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mManagedCharacterToLetterMap:Landroid/util/SparseArray;

    .line 171
    .local v1, "managedCharacterToLetterMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/anddev/andengine/opengl/font/Letter;>;"
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/anddev/andengine/opengl/font/Letter;

    .line 172
    .local v0, "letter":Lorg/anddev/andengine/opengl/font/Letter;
    if-nez v0, :cond_17

    .line 173
    invoke-direct {p0, p1}, Lorg/anddev/andengine/opengl/font/Font;->createLetter(C)Lorg/anddev/andengine/opengl/font/Letter;

    move-result-object v0

    .line 175
    iget-object v2, p0, Lorg/anddev/andengine/opengl/font/Font;->mLettersPendingToBeDrawnToTexture:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_19

    .line 178
    :cond_17
    monitor-exit p0

    return-object v0

    .line 170
    .end local v0    # "letter":Lorg/anddev/andengine/opengl/font/Letter;
    .end local v1    # "managedCharacterToLetterMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/anddev/andengine/opengl/font/Letter;>;"
    :catchall_19
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method public getLineGap()I
    .registers 2

    .prologue
    .line 95
    iget v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mLineGap:I

    return v0
.end method

.method public getLineHeight()I
    .registers 2

    .prologue
    .line 99
    iget v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mLineHeight:I

    return v0
.end method

.method public getStringWidth(Ljava/lang/String;)I
    .registers 6
    .param p1, "pText"    # Ljava/lang/String;

    .prologue
    .line 154
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetStringWidthTemporaryRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 155
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mGetStringWidthTemporaryRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public getTexture()Lorg/anddev/andengine/opengl/texture/ITexture;
    .registers 2

    .prologue
    .line 103
    iget-object v0, p0, Lorg/anddev/andengine/opengl/font/Font;->mTexture:Lorg/anddev/andengine/opengl/texture/ITexture;

    return-object v0
.end method

.method public varargs prepareLetters([C)V
    .registers 5
    .param p1, "pCharacters"    # [C

    .prologue
    .line 164
    array-length v2, p1

    const/4 v1, 0x0

    :goto_2
    if-lt v1, v2, :cond_5

    .line 167
    return-void

    .line 164
    :cond_5
    aget-char v0, p1, v1

    .line 165
    .local v0, "character":C
    invoke-virtual {p0, v0}, Lorg/anddev/andengine/opengl/font/Font;->getLetter(C)Lorg/anddev/andengine/opengl/font/Letter;

    .line 164
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public declared-synchronized reload()V
    .registers 5

    .prologue
    .line 115
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Lorg/anddev/andengine/opengl/font/Font;->mLettersPendingToBeDrawnToTexture:Ljava/util/ArrayList;

    .line 116
    .local v1, "lettersPendingToBeDrawnToTexture":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Letter;>;"
    iget-object v2, p0, Lorg/anddev/andengine/opengl/font/Font;->mManagedCharacterToLetterMap:Landroid/util/SparseArray;

    .line 119
    .local v2, "managedCharacterToLetterMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/anddev/andengine/opengl/font/Letter;>;"
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_1b

    move-result v3

    add-int/lit8 v0, v3, -0x1

    .local v0, "i":I
    :goto_b
    if-gez v0, :cond_f

    .line 122
    monitor-exit p0

    return-void

    .line 120
    :cond_f
    :try_start_f
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/anddev/andengine/opengl/font/Letter;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_1b

    .line 119
    add-int/lit8 v0, v0, -0x1

    goto :goto_b

    .line 115
    .end local v0    # "i":I
    .end local v1    # "lettersPendingToBeDrawnToTexture":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Letter;>;"
    .end local v2    # "managedCharacterToLetterMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lorg/anddev/andengine/opengl/font/Letter;>;"
    :catchall_1b
    move-exception v3

    monitor-exit p0

    throw v3
.end method

.method public declared-synchronized update(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 12
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 208
    monitor-enter p0

    :try_start_1
    iget-object v3, p0, Lorg/anddev/andengine/opengl/font/Font;->mLettersPendingToBeDrawnToTexture:Ljava/util/ArrayList;

    .line 209
    .local v3, "lettersPendingToBeDrawnToTexture":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Letter;>;"
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_20

    .line 210
    iget-object v6, p0, Lorg/anddev/andengine/opengl/font/Font;->mTexture:Lorg/anddev/andengine/opengl/texture/ITexture;

    invoke-interface {v6, p1}, Lorg/anddev/andengine/opengl/texture/ITexture;->bind(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 212
    iget v5, p0, Lorg/anddev/andengine/opengl/font/Font;->mTextureWidth:F

    .line 213
    .local v5, "textureWidth":F
    iget v4, p0, Lorg/anddev/andengine/opengl/font/Font;->mTextureHeight:F

    .line 215
    .local v4, "textureHeight":F
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/lit8 v1, v6, -0x1

    .local v1, "i":I
    :goto_18
    if-gez v1, :cond_22

    .line 224
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 225
    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_42

    .line 227
    .end local v1    # "i":I
    .end local v4    # "textureHeight":F
    .end local v5    # "textureWidth":F
    :cond_20
    monitor-exit p0

    return-void

    .line 216
    .restart local v1    # "i":I
    .restart local v4    # "textureHeight":F
    .restart local v5    # "textureWidth":F
    :cond_22
    :try_start_22
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/anddev/andengine/opengl/font/Letter;

    .line 217
    .local v2, "letter":Lorg/anddev/andengine/opengl/font/Letter;
    iget-char v6, v2, Lorg/anddev/andengine/opengl/font/Letter;->mCharacter:C

    invoke-direct {p0, v6}, Lorg/anddev/andengine/opengl/font/Font;->getLetterBitmap(C)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 220
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    const/16 v6, 0xde1

    const/4 v7, 0x0

    iget v8, v2, Lorg/anddev/andengine/opengl/font/Letter;->mTextureX:F

    mul-float/2addr v8, v5

    float-to-int v8, v8

    iget v9, v2, Lorg/anddev/andengine/opengl/font/Letter;->mTextureY:F

    mul-float/2addr v9, v4

    float-to-int v9, v9

    invoke-static {v6, v7, v8, v9, v0}, Landroid/opengl/GLUtils;->texSubImage2D(IIIILandroid/graphics/Bitmap;)V

    .line 222
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_3f
    .catchall {:try_start_22 .. :try_end_3f} :catchall_42

    .line 215
    add-int/lit8 v1, v1, -0x1

    goto :goto_18

    .line 208
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v1    # "i":I
    .end local v2    # "letter":Lorg/anddev/andengine/opengl/font/Letter;
    .end local v3    # "lettersPendingToBeDrawnToTexture":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/anddev/andengine/opengl/font/Letter;>;"
    .end local v4    # "textureHeight":F
    .end local v5    # "textureWidth":F
    :catchall_42
    move-exception v6

    monitor-exit p0

    throw v6
.end method
