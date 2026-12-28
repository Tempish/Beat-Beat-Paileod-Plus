###### Class org.anddev.andengine.opengl.view.RenderSurfaceView (org.anddev.andengine.opengl.view.RenderSurfaceView)
.class public Lorg/anddev/andengine/opengl/view/RenderSurfaceView;
.super Lorg/anddev/andengine/opengl/view/GLSurfaceView;
.source "RenderSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;
    }
.end annotation


# instance fields
.field private mRenderer:Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "pContext"    # Landroid/content/Context;

    .prologue
    .line 36
    invoke-direct {p0, p1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 37
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p1, "pContext"    # Landroid/content/Context;
    .param p2, "pAttrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 40
    invoke-direct {p0, p1, p2}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 4
    .param p1, "pWidthMeasureSpec"    # I
    .param p2, "pHeightMeasureSpec"    # I

    .prologue
    .line 54
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->mRenderer:Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;

    invoke-static {v0}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;->access$0(Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;)Lorg/anddev/andengine/engine/Engine;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/Engine;->getEngineOptions()Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/options/EngineOptions;->getResolutionPolicy()Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Lorg/anddev/andengine/engine/options/resolutionpolicy/IResolutionPolicy;->onMeasure(Lorg/anddev/andengine/opengl/view/RenderSurfaceView;II)V

    .line 55
    return-void
.end method

.method public setMeasuredDimensionProxy(II)V
    .registers 3
    .param p1, "pMeasuredWidth"    # I
    .param p2, "pMeasuredHeight"    # I

    .prologue
    .line 58
    invoke-virtual {p0, p1, p2}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->setMeasuredDimension(II)V

    .line 59
    return-void
.end method

.method public setRenderer(Lorg/anddev/andengine/engine/Engine;)V
    .registers 3
    .param p1, "pEngine"    # Lorg/anddev/andengine/engine/Engine;

    .prologue
    .line 44
    invoke-virtual {p0, p1}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 45
    new-instance v0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;

    invoke-direct {v0, p1}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;-><init>(Lorg/anddev/andengine/engine/Engine;)V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->mRenderer:Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;

    .line 46
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->mRenderer:Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/opengl/view/RenderSurfaceView;->setRenderer(Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;)V

    .line 47
    return-void
.end method

###### Class org.anddev.andengine.opengl.view.RenderSurfaceView.Renderer (org.anddev.andengine.opengl.view.RenderSurfaceView$Renderer)
.class public Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;
.super Ljava/lang/Object;
.source "RenderSurfaceView.java"

# interfaces
.implements Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/view/RenderSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Renderer"
.end annotation


# instance fields
.field private final mEngine:Lorg/anddev/andengine/engine/Engine;


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/engine/Engine;)V
    .registers 2
    .param p1, "pEngine"    # Lorg/anddev/andengine/engine/Engine;

    .prologue
    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;->mEngine:Lorg/anddev/andengine/engine/Engine;

    .line 101
    return-void
.end method

.method static synthetic access$0(Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;)Lorg/anddev/andengine/engine/Engine;
    .registers 2

    .prologue
    .line 93
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;->mEngine:Lorg/anddev/andengine/engine/Engine;

    return-object v0
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 4
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 154
    :try_start_0
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v1, p1}, Lorg/anddev/andengine/engine/Engine;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_5} :catch_6

    .line 158
    :goto_5
    return-void

    .line 155
    :catch_6
    move-exception v0

    .line 156
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v1, "GLThread interrupted!"

    invoke-static {v1, v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .registers 7
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "pWidth"    # I
    .param p3, "pHeight"    # I

    .prologue
    const/4 v2, 0x0

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSurfaceChanged: pWidth="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  pHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->d(Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0, p2, p3}, Lorg/anddev/andengine/engine/Engine;->setSurfaceSize(II)V

    .line 115
    invoke-interface {p1, v2, v2, p2, p3}, Ljavax/microedition/khronos/opengles/GL10;->glViewport(IIII)V

    .line 116
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glLoadIdentity()V

    .line 117
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .registers 4
    .param p1, "pGL"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "pConfig"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 121
    const-string v0, "onSurfaceCreated"

    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->d(Ljava/lang/String;)V

    .line 122
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->reset(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 124
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->setPerspectiveCorrectionHintFastest(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 132
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->setShadeModelFlat(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 134
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->disableLightning(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 135
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->disableDither(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 136
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->disableDepthTest(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 137
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->disableMultisample(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 139
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableBlend(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 140
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableTextures(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 141
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableTexCoordArray(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 142
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableVertexArray(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 144
    invoke-static {p1}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableCulling(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 145
    const/16 v0, 0x901

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL10;->glFrontFace(I)V

    .line 146
    const/16 v0, 0x405

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL10;->glCullFace(I)V

    .line 148
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/RenderSurfaceView$Renderer;->mEngine:Lorg/anddev/andengine/engine/Engine;

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/Engine;->getEngineOptions()Lorg/anddev/andengine/engine/options/EngineOptions;

    move-result-object v0

    invoke-virtual {v0}, Lorg/anddev/andengine/engine/options/EngineOptions;->getRenderOptions()Lorg/anddev/andengine/engine/options/RenderOptions;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/anddev/andengine/opengl/util/GLHelper;->enableExtensions(Ljavax/microedition/khronos/opengles/GL10;Lorg/anddev/andengine/engine/options/RenderOptions;)V

    .line 149
    return-void
.end method
