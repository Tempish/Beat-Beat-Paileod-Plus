###### Class org.godotengine.godot.gl.GLSurfaceView (org.godotengine.godot.gl.GLSurfaceView)
.class public Lorg/godotengine/godot/gl/GLSurfaceView;
.super Landroid/view/SurfaceView;
.source "GLSurfaceView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback2;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;,
        Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;,
        Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;,
        Lorg/godotengine/godot/gl/GLSurfaceView$SimpleEGLConfigChooser;,
        Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;,
        Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;,
        Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;,
        Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory;,
        Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;,
        Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;,
        Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;,
        Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;,
        Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;,
        Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;
    }
.end annotation


# static fields
.field public static final DEBUG_CHECK_GL_ERROR:I = 0x1

.field public static final DEBUG_LOG_GL_CALLS:I = 0x2

.field private static final LOG_ATTACH_DETACH:Z = false

.field private static final LOG_EGL:Z = false

.field private static final LOG_PAUSE_RESUME:Z = false

.field private static final LOG_RENDERER:Z = false

.field private static final LOG_RENDERER_DRAW_FRAME:Z = false

.field private static final LOG_SURFACE:Z = false

.field private static final LOG_THREADS:Z = false

.field public static final RENDERMODE_CONTINUOUSLY:I = 0x1

.field public static final RENDERMODE_WHEN_DIRTY:I = 0x0

.field private static final TAG:Ljava/lang/String; = "GLSurfaceView"

.field private static final sGLThreadManager:Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;


# instance fields
.field private mDebugFlags:I

.field private mDetached:Z

.field private mEGLConfigChooser:Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;

.field private mEGLContextClientVersion:I

.field private mEGLContextFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

.field private mEGLWindowSurfaceFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

.field private mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

.field private mGLWrapper:Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;

.field private mPreserveEGLContextOnPause:Z

.field private mRenderer:Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

.field private final mThisWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/gl/GLSurfaceView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmDebugFlags(Lorg/godotengine/godot/gl/GLSurfaceView;)I
    .registers 1

    iget p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mDebugFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEGLConfigChooser(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;
    .registers 1

    iget-object p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLConfigChooser:Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEGLContextClientVersion(Lorg/godotengine/godot/gl/GLSurfaceView;)I
    .registers 1

    iget p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLContextClientVersion:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEGLContextFactory(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;
    .registers 1

    iget-object p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLContextFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEGLWindowSurfaceFactory(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;
    .registers 1

    iget-object p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLWindowSurfaceFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGLWrapper(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;
    .registers 1

    iget-object p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLWrapper:Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreserveEGLContextOnPause(Lorg/godotengine/godot/gl/GLSurfaceView;)Z
    .registers 1

    iget-boolean p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mPreserveEGLContextOnPause:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRenderer(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;
    .registers 1

    iget-object p0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mRenderer:Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;
    .registers 1

    sget-object v0, Lorg/godotengine/godot/gl/GLSurfaceView;->sGLThreadManager:Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1943
    new-instance v0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager-IA;)V

    sput-object v0, Lorg/godotengine/godot/gl/GLSurfaceView;->sGLThreadManager:Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 216
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 1945
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mThisWeakRef:Ljava/lang/ref/WeakReference;

    .line 217
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->init()V

    .line 218
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 225
    invoke-direct {p0, p1, p2}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 1945
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mThisWeakRef:Ljava/lang/ref/WeakReference;

    .line 226
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->init()V

    .line 227
    return-void
.end method

.method private checkRenderThreadState()V
    .registers 3

    .line 1917
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    if-nez v0, :cond_5

    .line 1921
    return-void

    .line 1918
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setRenderer has already been called for this instance."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private init()V
    .registers 2

    .line 245
    invoke-virtual {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 246
    .local v0, "holder":Landroid/view/SurfaceHolder;
    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 254
    return-void
.end method


# virtual methods
.method protected finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 232
    :try_start_0
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 235
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->requestExitAndWait()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_e

    .line 238
    :cond_9
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 239
    nop

    .line 240
    return-void

    .line 238
    :catchall_e
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 239
    throw v0
.end method

.method public getDebugFlags()I
    .registers 2

    .line 291
    iget v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mDebugFlags:I

    return v0
.end method

.method public getPreserveEGLContextOnPause()Z
    .registers 2

    .line 322
    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mPreserveEGLContextOnPause:Z

    return v0
.end method

.method public getRenderMode()I
    .registers 2

    .line 509
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->getRenderMode()I

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 637
    invoke-super {p0}, Landroid/view/SurfaceView;->onAttachedToWindow()V

    .line 641
    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mDetached:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mRenderer:Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    if-eqz v0, :cond_2c

    .line 642
    const/4 v0, 0x1

    .line 643
    .local v0, "renderMode":I
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    if-eqz v1, :cond_16

    .line 644
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->getRenderMode()I

    move-result v0

    .line 646
    :cond_16
    new-instance v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mThisWeakRef:Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;-><init>(Ljava/lang/ref/WeakReference;)V

    iput-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    .line 647
    const/4 v1, 0x1

    if-eq v0, v1, :cond_27

    .line 648
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v1, v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->setRenderMode(I)V

    .line 650
    :cond_27
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->start()V

    .line 652
    .end local v0    # "renderMode":I
    :cond_2c
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mDetached:Z

    .line 653
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 660
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 661
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->requestExitAndWait()V

    .line 663
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mDetached:Z

    .line 664
    invoke-super {p0}, Landroid/view/SurfaceView;->onDetachedFromWindow()V

    .line 665
    return-void
.end method

.method protected final pauseGLThread()V
    .registers 2

    .line 583
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->onPause()V

    .line 584
    return-void
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 628
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->queueEvent(Ljava/lang/Runnable;)V

    .line 629
    return-void
.end method

.method public requestRender()V
    .registers 2

    .line 520
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->requestRender()V

    .line 521
    return-void
.end method

.method protected final requestRenderThreadExitAndWait()V
    .registers 2

    .line 603
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 604
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->requestExitAndWait()V

    .line 606
    :cond_9
    return-void
.end method

.method protected final requestRenderThreadExitAndWait(J)Z
    .registers 4
    .param p1, "timeInMs"    # J

    .line 614
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    if-eqz v0, :cond_b

    .line 615
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1, p2}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->requestExitAndWait(J)Z

    move-result v0

    return v0

    .line 617
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method protected final resumeGLThread()V
    .registers 2

    .line 596
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->onResume()V

    .line 597
    return-void
.end method

.method public setDebugFlags(I)V
    .registers 2
    .param p1, "debugFlags"    # I

    .line 283
    iput p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mDebugFlags:I

    .line 284
    return-void
.end method

.method public setEGLConfigChooser(IIIIII)V
    .registers 16
    .param p1, "redSize"    # I
    .param p2, "greenSize"    # I
    .param p3, "blueSize"    # I
    .param p4, "alphaSize"    # I
    .param p5, "depthSize"    # I
    .param p6, "stencilSize"    # I

    .line 446
    new-instance v8, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;

    move-object v0, v8

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView;IIIIII)V

    invoke-virtual {p0, v8}, Lorg/godotengine/godot/gl/GLSurfaceView;->setEGLConfigChooser(Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;)V

    .line 448
    return-void
.end method

.method public setEGLConfigChooser(Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;)V
    .registers 2
    .param p1, "configChooser"    # Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;

    .line 409
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->checkRenderThreadState()V

    .line 410
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLConfigChooser:Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;

    .line 411
    return-void
.end method

.method public setEGLConfigChooser(Z)V
    .registers 3
    .param p1, "needDepth"    # Z

    .line 428
    new-instance v0, Lorg/godotengine/godot/gl/GLSurfaceView$SimpleEGLConfigChooser;

    invoke-direct {v0, p0, p1}, Lorg/godotengine/godot/gl/GLSurfaceView$SimpleEGLConfigChooser;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView;Z)V

    invoke-virtual {p0, v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->setEGLConfigChooser(Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;)V

    .line 429
    return-void
.end method

.method public setEGLContextClientVersion(I)V
    .registers 2
    .param p1, "version"    # I

    .line 477
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->checkRenderThreadState()V

    .line 478
    iput p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLContextClientVersion:I

    .line 479
    return-void
.end method

.method public setEGLContextFactory(Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;)V
    .registers 2
    .param p1, "factory"    # Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

    .line 378
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->checkRenderThreadState()V

    .line 379
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLContextFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

    .line 380
    return-void
.end method

.method public setEGLWindowSurfaceFactory(Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;)V
    .registers 2
    .param p1, "factory"    # Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

    .line 392
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->checkRenderThreadState()V

    .line 393
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLWindowSurfaceFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

    .line 394
    return-void
.end method

.method public setGLWrapper(Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;)V
    .registers 2
    .param p1, "glWrapper"    # Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;

    .line 270
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLWrapper:Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;

    .line 271
    return-void
.end method

.method public setPreserveEGLContextOnPause(Z)V
    .registers 2
    .param p1, "preserveOnPause"    # Z

    .line 315
    iput-boolean p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mPreserveEGLContextOnPause:Z

    .line 316
    return-void
.end method

.method public setRenderMode(I)V
    .registers 3
    .param p1, "renderMode"    # I

    .line 498
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->setRenderMode(I)V

    .line 499
    return-void
.end method

.method public setRenderer(Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;)V
    .registers 4
    .param p1, "renderer"    # Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    .line 352
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView;->checkRenderThreadState()V

    .line 353
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLConfigChooser:Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;

    if-nez v0, :cond_f

    .line 354
    new-instance v0, Lorg/godotengine/godot/gl/GLSurfaceView$SimpleEGLConfigChooser;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$SimpleEGLConfigChooser;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView;Z)V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLConfigChooser:Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;

    .line 356
    :cond_f
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLContextFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

    const/4 v1, 0x0

    if-nez v0, :cond_1b

    .line 357
    new-instance v0, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;

    invoke-direct {v0, p0, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView;Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory-IA;)V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLContextFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

    .line 359
    :cond_1b
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLWindowSurfaceFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

    if-nez v0, :cond_26

    .line 360
    new-instance v0, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory;

    invoke-direct {v0, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory-IA;)V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mEGLWindowSurfaceFactory:Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

    .line 362
    :cond_26
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mRenderer:Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    .line 363
    new-instance v0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mThisWeakRef:Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;-><init>(Ljava/lang/ref/WeakReference;)V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    .line 364
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->start()V

    .line 365
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 6
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I

    .line 545
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0, p3, p4}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->onWindowResize(II)V

    .line 546
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 528
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->surfaceCreated()V

    .line 529
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .line 537
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->surfaceDestroyed()V

    .line 538
    return-void
.end method

.method public surfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V
    .registers 2
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 568
    return-void
.end method

.method public surfaceRedrawNeededAsync(Landroid/view/SurfaceHolder;Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "finishDrawing"    # Ljava/lang/Runnable;

    .line 554
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 555
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView;->mGLThread:Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    invoke-virtual {v0, p2}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->requestRenderAndNotify(Ljava/lang/Runnable;)V

    .line 557
    :cond_9
    return-void
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.BaseConfigChooser (org.godotengine.godot.gl.GLSurfaceView$BaseConfigChooser)
.class abstract Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"

# interfaces
.implements Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "BaseConfigChooser"
.end annotation


# instance fields
.field protected mConfigSpec:[I

.field final synthetic this$0:Lorg/godotengine/godot/gl/GLSurfaceView;


# direct methods
.method public constructor <init>(Lorg/godotengine/godot/gl/GLSurfaceView;[I)V
    .registers 3
    .param p2, "configSpec"    # [I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 911
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 912
    invoke-direct {p0, p2}, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->filterConfigSpec([I)[I

    move-result-object p1

    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->mConfigSpec:[I

    .line 913
    return-void
.end method

.method private filterConfigSpec([I)[I
    .registers 7
    .param p1, "configSpec"    # [I

    .line 947
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLContextClientVersion(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_13

    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLContextClientVersion(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_13

    .line 948
    return-object p1

    .line 953
    :cond_13
    array-length v0, p1

    .line 954
    .local v0, "len":I
    add-int/lit8 v2, v0, 0x2

    new-array v2, v2, [I

    .line 955
    .local v2, "newConfigSpec":[I
    add-int/lit8 v3, v0, -0x1

    const/4 v4, 0x0

    invoke-static {p1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 956
    add-int/lit8 v3, v0, -0x1

    const/16 v4, 0x3040

    aput v4, v2, v3

    .line 957
    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    invoke-static {v3}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLContextClientVersion(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v3

    if-ne v3, v1, :cond_30

    .line 958
    const/4 v1, 0x4

    aput v1, v2, v0

    goto :goto_34

    .line 960
    :cond_30
    const/16 v1, 0x40

    aput v1, v2, v0

    .line 962
    :goto_34
    add-int/lit8 v1, v0, 0x1

    const/16 v3, 0x3038

    aput v3, v2, v1

    .line 963
    return-object v2
.end method


# virtual methods
.method public chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .registers 12
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 916
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 917
    .local v0, "num_config":[I
    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->mConfigSpec:[I

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v6, v0

    invoke-interface/range {v1 .. v6}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v1

    if-eqz v1, :cond_43

    .line 922
    const/4 v1, 0x0

    aget v7, v0, v1

    .line 924
    .local v7, "numConfigs":I
    if-lez v7, :cond_3b

    .line 929
    new-array v8, v7, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 930
    .local v8, "configs":[Ljavax/microedition/khronos/egl/EGLConfig;
    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->mConfigSpec:[I

    move-object v1, p1

    move-object v2, p2

    move-object v4, v8

    move v5, v7

    move-object v6, v0

    invoke-interface/range {v1 .. v6}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 934
    invoke-virtual {p0, p1, p2, v8}, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;->chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v1

    .line 935
    .local v1, "config":Ljavax/microedition/khronos/egl/EGLConfig;
    if-eqz v1, :cond_2b

    .line 938
    return-object v1

    .line 936
    :cond_2b
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "No config chosen"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 932
    .end local v1    # "config":Ljavax/microedition/khronos/egl/EGLConfig;
    :cond_33
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "eglChooseConfig#2 failed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 925
    .end local v8    # "configs":[Ljavax/microedition/khronos/egl/EGLConfig;
    :cond_3b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "No configs match configSpec"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 919
    .end local v7    # "numConfigs":I
    :cond_43
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "eglChooseConfig failed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method abstract chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLConfig;
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.ComponentSizeChooser (org.godotengine.godot.gl.GLSurfaceView$ComponentSizeChooser)
.class Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;
.super Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ComponentSizeChooser"
.end annotation


# instance fields
.field protected mAlphaSize:I

.field protected mBlueSize:I

.field protected mDepthSize:I

.field protected mGreenSize:I

.field protected mRedSize:I

.field protected mStencilSize:I

.field private mValue:[I

.field final synthetic this$0:Lorg/godotengine/godot/gl/GLSurfaceView;


# direct methods
.method public constructor <init>(Lorg/godotengine/godot/gl/GLSurfaceView;IIIIII)V
    .registers 23
    .param p2, "redSize"    # I
    .param p3, "greenSize"    # I
    .param p4, "blueSize"    # I
    .param p5, "alphaSize"    # I
    .param p6, "depthSize"    # I
    .param p7, "stencilSize"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 973
    move-object v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 974
    const/16 v12, 0x3026

    const/16 v14, 0x3038

    const/16 v2, 0x3024

    const/16 v4, 0x3023

    const/16 v6, 0x3022

    const/16 v8, 0x3021

    const/16 v10, 0x3025

    move/from16 v3, p2

    move/from16 v5, p3

    move/from16 v7, p4

    move/from16 v9, p5

    move/from16 v11, p6

    move/from16 v13, p7

    filled-new-array/range {v2 .. v14}, [I

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lorg/godotengine/godot/gl/GLSurfaceView$BaseConfigChooser;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView;[I)V

    .line 982
    const/4 v1, 0x1

    new-array v1, v1, [I

    iput-object v1, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mValue:[I

    .line 983
    move/from16 v1, p2

    iput v1, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mRedSize:I

    .line 984
    move/from16 v2, p3

    iput v2, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mGreenSize:I

    .line 985
    move/from16 v3, p4

    iput v3, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mBlueSize:I

    .line 986
    move/from16 v4, p5

    iput v4, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mAlphaSize:I

    .line 987
    move/from16 v5, p6

    iput v5, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mDepthSize:I

    .line 988
    move/from16 v6, p7

    iput v6, v0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mStencilSize:I

    .line 989
    return-void
.end method

.method private findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I
    .registers 8
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;
    .param p4, "attribute"    # I
    .param p5, "defaultValue"    # I

    .line 1020
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mValue:[I

    invoke-interface {p1, p2, p3, p4, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1021
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mValue:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0

    .line 1023
    :cond_e
    return p5
.end method


# virtual methods
.method public chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;[Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLConfig;
    .registers 20
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "configs"    # [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 994
    move-object/from16 v6, p0

    move-object/from16 v7, p3

    array-length v8, v7

    const/4 v0, 0x0

    move v9, v0

    :goto_7
    if-ge v9, v8, :cond_5b

    aget-object v10, v7, v9

    .line 995
    .local v10, "config":Ljavax/microedition/khronos/egl/EGLConfig;
    const/16 v4, 0x3025

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v3, v10

    invoke-direct/range {v0 .. v5}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v11

    .line 997
    .local v11, "d":I
    const/16 v4, 0x3026

    invoke-direct/range {v0 .. v5}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v12

    .line 999
    .local v12, "s":I
    iget v0, v6, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mDepthSize:I

    if-lt v11, v0, :cond_58

    iget v0, v6, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mStencilSize:I

    if-lt v12, v0, :cond_58

    .line 1000
    const/16 v4, 0x3024

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v3, v10

    invoke-direct/range {v0 .. v5}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v13

    .line 1002
    .local v13, "r":I
    const/16 v4, 0x3023

    invoke-direct/range {v0 .. v5}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v14

    .line 1004
    .local v14, "g":I
    const/16 v4, 0x3022

    invoke-direct/range {v0 .. v5}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v15

    .line 1006
    .local v15, "b":I
    const/16 v4, 0x3021

    invoke-direct/range {v0 .. v5}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->findConfigAttrib(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;II)I

    move-result v0

    .line 1008
    .local v0, "a":I
    iget v1, v6, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mRedSize:I

    if-ne v13, v1, :cond_58

    iget v1, v6, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mGreenSize:I

    if-ne v14, v1, :cond_58

    iget v1, v6, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mBlueSize:I

    if-ne v15, v1, :cond_58

    iget v1, v6, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;->mAlphaSize:I

    if-ne v0, v1, :cond_58

    .line 1010
    return-object v10

    .line 994
    .end local v0    # "a":I
    .end local v10    # "config":Ljavax/microedition/khronos/egl/EGLConfig;
    .end local v11    # "d":I
    .end local v12    # "s":I
    .end local v13    # "r":I
    .end local v14    # "g":I
    .end local v15    # "b":I
    :cond_58
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    .line 1014
    :cond_5b
    const/4 v0, 0x0

    return-object v0
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.DefaultContextFactory (org.godotengine.godot.gl.GLSurfaceView$DefaultContextFactory)
.class Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"

# interfaces
.implements Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DefaultContextFactory"
.end annotation


# instance fields
.field private EGL_CONTEXT_CLIENT_VERSION:I

.field final synthetic this$0:Lorg/godotengine/godot/gl/GLSurfaceView;


# direct methods
.method private constructor <init>(Lorg/godotengine/godot/gl/GLSurfaceView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 826
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 827
    const/16 p1, 0x3098

    iput p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;->EGL_CONTEXT_CLIENT_VERSION:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/godotengine/godot/gl/GLSurfaceView;Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView;)V

    return-void
.end method


# virtual methods
.method public createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;
    .registers 7
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .line 830
    iget v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;->EGL_CONTEXT_CLIENT_VERSION:I

    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLContextClientVersion(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v1

    const/16 v2, 0x3038

    filled-new-array {v0, v1, v2}, [I

    move-result-object v0

    .line 833
    .local v0, "attrib_list":[I
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    .line 834
    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    invoke-static {v2}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLContextClientVersion(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v2

    if-eqz v2, :cond_1a

    move-object v2, v0

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    .line 833
    :goto_1b
    invoke-interface {p1, p2, p3, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v1

    return-object v1
.end method

.method public destroyContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)V
    .registers 6
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "context"    # Ljavax/microedition/khronos/egl/EGLContext;

    .line 839
    invoke-interface {p1, p2, p3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 840
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "display:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " context: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DefaultContextFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    const-string v0, "eglDestroyContex"

    invoke-interface {p1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v1

    invoke-static {v0, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->throwEglException(Ljava/lang/String;I)V

    .line 846
    :cond_31
    return-void
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.DefaultContextFactoryIA (org.godotengine.godot.gl.GLSurfaceView$DefaultContextFactory-IA)
.class public final synthetic Lorg/godotengine/godot/gl/GLSurfaceView$DefaultContextFactory-IA;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

###### Class org.godotengine.godot.gl.GLSurfaceView.DefaultWindowSurfaceFactory (org.godotengine.godot.gl.GLSurfaceView$DefaultWindowSurfaceFactory)
.class Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"

# interfaces
.implements Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DefaultWindowSurfaceFactory"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 864
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory-IA;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public createWindowSurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLSurface;
    .registers 9
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;
    .param p4, "nativeWindow"    # Ljava/lang/Object;

    .line 868
    const/4 v0, 0x0

    .line 870
    .local v0, "result":Ljavax/microedition/khronos/egl/EGLSurface;
    const/4 v1, 0x0

    :try_start_2
    invoke-interface {p1, p2, p3, p4, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v1
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_6} :catch_8

    move-object v0, v1

    .line 879
    goto :goto_10

    .line 871
    :catch_8
    move-exception v1

    .line 878
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string v2, "GLSurfaceView"

    const-string v3, "eglCreateWindowSurface"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 880
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_10
    return-object v0
.end method

.method public destroySurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)V
    .registers 4
    .param p1, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p2, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;
    .param p3, "surface"    # Ljavax/microedition/khronos/egl/EGLSurface;

    .line 885
    invoke-interface {p1, p2, p3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 886
    return-void
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.DefaultWindowSurfaceFactoryIA (org.godotengine.godot.gl.GLSurfaceView$DefaultWindowSurfaceFactory-IA)
.class public final synthetic Lorg/godotengine/godot/gl/GLSurfaceView$DefaultWindowSurfaceFactory-IA;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

###### Class org.godotengine.godot.gl.GLSurfaceView.EGLConfigChooser (org.godotengine.godot.gl.GLSurfaceView$EGLConfigChooser)
.class public interface abstract Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EGLConfigChooser"
.end annotation


# virtual methods
.method public abstract chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.EGLContextFactory (org.godotengine.godot.gl.GLSurfaceView$EGLContextFactory)
.class public interface abstract Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EGLContextFactory"
.end annotation


# virtual methods
.method public abstract createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;
.end method

.method public abstract destroyContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)V
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.EGLWindowSurfaceFactory (org.godotengine.godot.gl.GLSurfaceView$EGLWindowSurfaceFactory)
.class public interface abstract Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EGLWindowSurfaceFactory"
.end annotation


# virtual methods
.method public abstract createWindowSurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLSurface;
.end method

.method public abstract destroySurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)V
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.EglHelper (org.godotengine.godot.gl.GLSurfaceView$EglHelper)
.class Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EglHelper"
.end annotation


# instance fields
.field mEgl:Ljavax/microedition/khronos/egl/EGL10;

.field mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

.field mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

.field mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/gl/GLSurfaceView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/gl/GLSurfaceView;",
            ">;)V"
        }
    .end annotation

    .line 1052
    .local p1, "glSurfaceViewWeakRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lorg/godotengine/godot/gl/GLSurfaceView;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1053
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    .line 1054
    return-void
.end method

.method private destroySurfaceImp()V
    .registers 6

    .line 1219
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eq v0, v1, :cond_31

    .line 1220
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 1223
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1224
    .local v0, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v0, :cond_2e

    .line 1225
    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLWindowSurfaceFactory(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

    move-result-object v1

    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v1, v2, v3, v4}, Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;->destroySurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)V

    .line 1227
    :cond_2e
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 1229
    .end local v0    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    :cond_31
    return-void
.end method

.method public static formatEglError(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4
    .param p0, "function"    # Ljava/lang/String;
    .param p1, "error"    # I

    .line 1266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/godotengine/godot/gl/EGLLogWrapper;->getErrorString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static logEglErrorAsWarning(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "function"    # Ljava/lang/String;
    .param p2, "error"    # I

    .line 1262
    invoke-static {p1, p2}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->formatEglError(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1263
    return-void
.end method

.method private throwEglException(Ljava/lang/String;)V
    .registers 3
    .param p1, "function"    # Ljava/lang/String;

    .line 1249
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    invoke-static {p1, v0}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->throwEglException(Ljava/lang/String;I)V

    .line 1250
    return-void
.end method

.method public static throwEglException(Ljava/lang/String;I)V
    .registers 4
    .param p0, "function"    # Ljava/lang/String;
    .param p1, "error"    # I

    .line 1253
    invoke-static {p0, p1}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->formatEglError(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 1258
    .local v0, "message":Ljava/lang/String;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method createGL()Ljavax/microedition/khronos/opengles/GL;
    .registers 6

    .line 1178
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {v0}, Ljavax/microedition/khronos/egl/EGLContext;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    .line 1179
    .local v0, "gl":Ljavax/microedition/khronos/opengles/GL;
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1180
    .local v1, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v1, :cond_44

    .line 1181
    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmGLWrapper(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;

    move-result-object v2

    if-eqz v2, :cond_1e

    .line 1182
    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmGLWrapper(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;

    move-result-object v2

    invoke-interface {v2, v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;->wrap(Ljavax/microedition/khronos/opengles/GL;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    .line 1185
    :cond_1e
    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmDebugFlags(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v2

    and-int/lit8 v2, v2, 0x3

    if-eqz v2, :cond_44

    .line 1186
    const/4 v2, 0x0

    .line 1187
    .local v2, "configFlags":I
    const/4 v3, 0x0

    .line 1188
    .local v3, "log":Ljava/io/Writer;
    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmDebugFlags(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v4

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_32

    .line 1189
    or-int/lit8 v2, v2, 0x1

    .line 1191
    :cond_32
    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmDebugFlags(Lorg/godotengine/godot/gl/GLSurfaceView;)I

    move-result v4

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_40

    .line 1192
    new-instance v4, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;

    invoke-direct {v4}, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;-><init>()V

    move-object v3, v4

    .line 1194
    :cond_40
    invoke-static {v0, v2, v3}, Landroid/opengl/GLDebugHelper;->wrap(Ljavax/microedition/khronos/opengles/GL;ILjava/io/Writer;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    .line 1197
    .end local v2    # "configFlags":I
    .end local v3    # "log":Ljava/io/Writer;
    :cond_44
    return-object v0
.end method

.method public createSurface()Z
    .registers 8

    .line 1121
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    if-eqz v0, :cond_7f

    .line 1124
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v0, :cond_77

    .line 1127
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    if-eqz v0, :cond_6f

    .line 1135
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->destroySurfaceImp()V

    .line 1140
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1141
    .local v0, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v0, :cond_2e

    .line 1142
    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLWindowSurfaceFactory(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;

    move-result-object v1

    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 1143
    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v5

    .line 1142
    invoke-interface {v1, v2, v3, v4, v5}, Lorg/godotengine/godot/gl/GLSurfaceView$EGLWindowSurfaceFactory;->createWindowSurface(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    goto :goto_31

    .line 1145
    :cond_2e
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 1148
    :goto_31
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    const/4 v2, 0x0

    if-eqz v1, :cond_5d

    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-ne v1, v3, :cond_3d

    goto :goto_5d

    .line 1160
    :cond_3d
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v4, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v5, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v6, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v3, v4, v5, v6}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result v1

    if-nez v1, :cond_5b

    .line 1165
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v1

    const-string v3, "EGLHelper"

    const-string v4, "eglMakeCurrent"

    invoke-static {v3, v4, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->logEglErrorAsWarning(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1166
    return v2

    .line 1169
    :cond_5b
    const/4 v1, 0x1

    return v1

    .line 1149
    :cond_5d
    :goto_5d
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v1

    .line 1150
    .local v1, "error":I
    const/16 v3, 0x300b

    if-ne v1, v3, :cond_6e

    .line 1151
    const-string v3, "EglHelper"

    const-string v4, "createWindowSurface returned EGL_BAD_NATIVE_WINDOW."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1153
    :cond_6e
    return v2

    .line 1128
    .end local v0    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    .end local v1    # "error":I
    :cond_6f
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "mEglConfig not initialized"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1125
    :cond_77
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglDisplay not initialized"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1122
    :cond_7f
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "egl not initialized"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public destroySurface()V
    .registers 1

    .line 1215
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->destroySurfaceImp()V

    .line 1216
    return-void
.end method

.method public finish()V
    .registers 7

    .line 1235
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 1236
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1237
    .local v0, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v0, :cond_1c

    .line 1238
    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLContextFactory(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

    move-result-object v2

    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v4, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v5, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v2, v3, v4, v5}, Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;->destroyContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)V

    .line 1240
    :cond_1c
    iput-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 1242
    .end local v0    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    :cond_1e
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v0, :cond_2b

    .line 1243
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 1244
    iput-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 1246
    :cond_2b
    return-void
.end method

.method public start()V
    .registers 8

    .line 1066
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 1071
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v0

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 1073
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_6f

    .line 1080
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1081
    .local v0, "version":[I
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v1, v2, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    move-result v1

    if-eqz v1, :cond_67

    .line 1084
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1085
    .local v1, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    const/4 v2, 0x0

    if-nez v1, :cond_35

    .line 1086
    iput-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 1087
    iput-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    goto :goto_53

    .line 1089
    :cond_35
    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLConfigChooser(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;

    move-result-object v3

    iget-object v4, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v3, v4, v5}, Lorg/godotengine/godot/gl/GLSurfaceView$EGLConfigChooser;->chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v3

    iput-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 1095
    invoke-static {v1}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmEGLContextFactory(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;

    move-result-object v3

    iget-object v4, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v6, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v3, v4, v5, v6}, Lorg/godotengine/godot/gl/GLSurfaceView$EGLContextFactory;->createContext(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v3

    iput-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 1097
    :goto_53
    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v3, :cond_5d

    iget-object v3, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-ne v3, v4, :cond_64

    .line 1098
    :cond_5d
    iput-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 1099
    const-string v3, "createContext"

    invoke-direct {p0, v3}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->throwEglException(Ljava/lang/String;)V

    .line 1105
    :cond_64
    iput-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 1106
    return-void

    .line 1082
    .end local v1    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    :cond_67
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "eglInitialize failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1074
    .end local v0    # "version":[I
    :cond_6f
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglGetDisplay failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public swap()I
    .registers 4

    .line 1205
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 1206
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    return v0

    .line 1208
    :cond_13
    const/16 v0, 0x3000

    return v0
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.GLThread (org.godotengine.godot.gl.GLSurfaceView$GLThread)
.class Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;
.super Ljava/lang/Thread;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "GLThread"
.end annotation


# instance fields
.field private mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

.field private mEventQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mExited:Z

.field private mFinishDrawingRunnable:Ljava/lang/Runnable;

.field private mFinishedCreatingEglSurface:Z

.field private mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/gl/GLSurfaceView;",
            ">;"
        }
    .end annotation
.end field

.field private mHasSurface:Z

.field private mHaveEglContext:Z

.field private mHaveEglSurface:Z

.field private mHeight:I

.field private mPaused:Z

.field private mRenderComplete:Z

.field private mRenderMode:I

.field private mRequestPaused:Z

.field private mRequestRender:Z

.field private mShouldExit:Z

.field private mShouldReleaseEglContext:Z

.field private mSizeChanged:Z

.field private mSurfaceIsBad:Z

.field private mWaitingForSurface:Z

.field private mWantRenderNotification:Z

.field private mWidth:I


# direct methods
.method static bridge synthetic -$$Nest$fputmExited(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;Z)V
    .registers 2

    iput-boolean p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mExited:Z

    return-void
.end method

.method constructor <init>(Ljava/lang/ref/WeakReference;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lorg/godotengine/godot/gl/GLSurfaceView;",
            ">;)V"
        }
    .end annotation

    .line 1289
    .local p1, "glSurfaceViewWeakRef":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lorg/godotengine/godot/gl/GLSurfaceView;>;"
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1866
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    .line 1867
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 1868
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1290
    const/4 v1, 0x0

    iput v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWidth:I

    .line 1291
    iput v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHeight:I

    .line 1292
    iput-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1293
    iput v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderMode:I

    .line 1294
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1295
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    .line 1296
    return-void
.end method

.method private guardedRun()V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1337
    move-object/from16 v1, p0

    new-instance v0, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    iget-object v2, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;-><init>(Ljava/lang/ref/WeakReference;)V

    iput-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    .line 1338
    const/4 v0, 0x0

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1339
    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1340
    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1343
    const/4 v2, 0x0

    .line 1344
    .local v2, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v3, 0x0

    .line 1345
    .local v3, "createEglContext":Z
    const/4 v4, 0x0

    .line 1346
    .local v4, "createEglSurface":Z
    const/4 v5, 0x0

    .line 1347
    .local v5, "createGlInterface":Z
    const/4 v6, 0x0

    .line 1348
    .local v6, "lostEglContext":Z
    const/4 v7, 0x0

    .line 1349
    .local v7, "sizeChanged":Z
    const/4 v8, 0x0

    .line 1350
    .local v8, "wantRenderNotification":Z
    const/4 v9, 0x0

    .line 1351
    .local v9, "doRenderNotification":Z
    const/4 v10, 0x0

    .line 1352
    .local v10, "askedToReleaseEglContext":Z
    const/4 v11, 0x0

    .line 1353
    .local v11, "w":I
    const/4 v12, 0x0

    .line 1354
    .local v12, "h":I
    const/4 v13, 0x0

    .line 1355
    .local v13, "event":Ljava/lang/Runnable;
    const/4 v14, 0x0

    .line 1358
    .local v14, "finishDrawingRunnable":Ljava/lang/Runnable;
    :goto_1f
    :try_start_1f
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v15

    monitor-enter v15
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_276

    .line 1360
    :goto_24
    :try_start_24
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mShouldExit:Z
    :try_end_26
    .catchall {:try_start_24 .. :try_end_26} :catchall_26f

    if-eqz v0, :cond_56

    .line 1361
    :try_start_28
    monitor-exit v15
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_51

    .line 1649
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v16

    monitor-enter v16

    .line 1650
    :try_start_2e
    const-string v0, "GLThread"

    const-string v15, "Exiting render thread"

    invoke-static {v0, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1651
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1652
    .local v0, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v0, :cond_46

    .line 1653
    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmRenderer(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    move-result-object v15

    invoke-interface {v15}, Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;->onRenderThreadExiting()V

    .line 1656
    :cond_46
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1657
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1658
    .end local v0    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    monitor-exit v16

    .line 1361
    return-void

    .line 1658
    :catchall_4e
    move-exception v0

    monitor-exit v16
    :try_end_50
    .catchall {:try_start_2e .. :try_end_50} :catchall_4e

    throw v0

    .line 1533
    :catchall_51
    move-exception v0

    move-object/from16 v17, v2

    goto/16 :goto_272

    .line 1364
    :cond_56
    :try_start_56
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_5c
    .catchall {:try_start_56 .. :try_end_5c} :catchall_26f

    move-object/from16 v17, v2

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .local v17, "gl":Ljavax/microedition/khronos/opengles/GL10;
    if-nez v0, :cond_6d

    .line 1365
    :try_start_60
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 1366
    .end local v13    # "event":Ljava/lang/Runnable;
    .local v0, "event":Ljava/lang/Runnable;
    move-object v13, v0

    const/4 v0, 0x0

    goto/16 :goto_168

    .line 1370
    .end local v0    # "event":Ljava/lang/Runnable;
    .restart local v13    # "event":Ljava/lang/Runnable;
    :cond_6d
    const/4 v0, 0x0

    .line 1371
    .local v0, "pausing":Z
    iget-boolean v2, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mPaused:Z

    move/from16 v18, v0

    .end local v0    # "pausing":Z
    .local v18, "pausing":Z
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestPaused:Z

    if-eq v2, v0, :cond_85

    .line 1372
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestPaused:Z

    .line 1373
    .end local v18    # "pausing":Z
    .restart local v0    # "pausing":Z
    iget-boolean v2, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestPaused:Z

    iput-boolean v2, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mPaused:Z

    .line 1374
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    move/from16 v18, v0

    .line 1381
    .end local v0    # "pausing":Z
    .restart local v18    # "pausing":Z
    :cond_85
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mShouldReleaseEglContext:Z

    if-eqz v0, :cond_93

    .line 1385
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1386
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1387
    const/4 v0, 0x0

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mShouldReleaseEglContext:Z

    .line 1388
    const/4 v10, 0x1

    .line 1392
    :cond_93
    if-eqz v6, :cond_9d

    .line 1393
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1394
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1395
    const/4 v0, 0x0

    move v6, v0

    .line 1399
    :cond_9d
    if-eqz v18, :cond_a6

    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_a6

    .line 1403
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1407
    :cond_a6
    if-eqz v18, :cond_c1

    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_c1

    .line 1408
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1409
    .local v0, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-nez v0, :cond_b8

    .line 1410
    const/4 v2, 0x0

    goto :goto_bc

    :cond_b8
    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmPreserveEGLContextOnPause(Lorg/godotengine/godot/gl/GLSurfaceView;)Z

    move-result v2

    .line 1411
    .local v2, "preserveEglContextOnPause":Z
    :goto_bc
    if-nez v2, :cond_c1

    .line 1412
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1420
    .end local v0    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    .end local v2    # "preserveEglContextOnPause":Z
    :cond_c1
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHasSurface:Z

    if-nez v0, :cond_dd

    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-nez v0, :cond_dd

    .line 1424
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_d0

    .line 1425
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1427
    :cond_d0
    const/4 v0, 0x1

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    .line 1428
    const/4 v0, 0x0

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    .line 1429
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1433
    :cond_dd
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHasSurface:Z

    if-eqz v0, :cond_ef

    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    if-eqz v0, :cond_ef

    .line 1437
    const/4 v0, 0x0

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWaitingForSurface:Z

    .line 1438
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1441
    :cond_ef
    if-eqz v9, :cond_ff

    .line 1445
    const/4 v0, 0x0

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1446
    const/4 v9, 0x0

    .line 1447
    const/4 v0, 0x1

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1448
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1451
    :cond_ff
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_109

    .line 1452
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    move-object v14, v0

    .line 1453
    const/4 v0, 0x0

    iput-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1457
    :cond_109
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->readyToDraw()Z

    move-result v0

    if-eqz v0, :cond_255

    .line 1460
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z
    :try_end_111
    .catchall {:try_start_60 .. :try_end_111} :catchall_274

    if-nez v0, :cond_134

    .line 1461
    if-eqz v10, :cond_118

    .line 1462
    const/4 v0, 0x0

    move v10, v0

    .end local v10    # "askedToReleaseEglContext":Z
    .local v0, "askedToReleaseEglContext":Z
    goto :goto_134

    .line 1465
    .end local v0    # "askedToReleaseEglContext":Z
    .restart local v10    # "askedToReleaseEglContext":Z
    :cond_118
    :try_start_118
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->start()V
    :try_end_11d
    .catch Ljava/lang/RuntimeException; {:try_start_118 .. :try_end_11d} :catch_12a
    .catchall {:try_start_118 .. :try_end_11d} :catchall_274

    .line 1469
    nop

    .line 1470
    const/4 v0, 0x1

    :try_start_11f
    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1471
    const/4 v3, 0x1

    .line 1473
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    goto :goto_134

    .line 1466
    :catch_12a
    move-exception v0

    .line 1467
    .local v0, "t":Ljava/lang/RuntimeException;
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;->releaseEglContextLocked(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;)V

    .line 1468
    nop

    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .end local v5    # "createGlInterface":Z
    .end local v6    # "lostEglContext":Z
    .end local v7    # "sizeChanged":Z
    .end local v8    # "wantRenderNotification":Z
    .end local v9    # "doRenderNotification":Z
    .end local v10    # "askedToReleaseEglContext":Z
    .end local v11    # "w":I
    .end local v12    # "h":I
    .end local v13    # "event":Ljava/lang/Runnable;
    .end local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    throw v0

    .line 1477
    .end local v0    # "t":Ljava/lang/RuntimeException;
    .restart local v3    # "createEglContext":Z
    .restart local v4    # "createEglSurface":Z
    .restart local v5    # "createGlInterface":Z
    .restart local v6    # "lostEglContext":Z
    .restart local v7    # "sizeChanged":Z
    .restart local v8    # "wantRenderNotification":Z
    .restart local v9    # "doRenderNotification":Z
    .restart local v10    # "askedToReleaseEglContext":Z
    .restart local v11    # "w":I
    .restart local v12    # "h":I
    .restart local v13    # "event":Ljava/lang/Runnable;
    .restart local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .restart local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :cond_134
    :goto_134
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_142

    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-nez v0, :cond_142

    .line 1478
    const/4 v0, 0x1

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1479
    const/4 v4, 0x1

    .line 1480
    const/4 v5, 0x1

    .line 1481
    const/4 v7, 0x1

    .line 1484
    :cond_142
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_263

    .line 1485
    iget-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSizeChanged:Z

    if-eqz v0, :cond_158

    .line 1486
    const/4 v7, 0x1

    .line 1487
    iget v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWidth:I

    move v11, v0

    .line 1488
    iget v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHeight:I

    move v12, v0

    .line 1489
    const/4 v0, 0x1

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1497
    const/4 v4, 0x1

    .line 1499
    const/4 v0, 0x0

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 1501
    :cond_158
    const/4 v0, 0x0

    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1502
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 1503
    iget-boolean v2, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWantRenderNotification:Z
    :try_end_164
    .catchall {:try_start_11f .. :try_end_164} :catchall_274

    if-eqz v2, :cond_168

    .line 1504
    const/4 v2, 0x1

    move v8, v2

    .line 1533
    .end local v18    # "pausing":Z
    :cond_168
    :goto_168
    :try_start_168
    monitor-exit v15
    :try_end_169
    .catchall {:try_start_168 .. :try_end_169} :catchall_251

    .line 1535
    if-eqz v13, :cond_173

    .line 1536
    :try_start_16b
    invoke-interface {v13}, Ljava/lang/Runnable;->run()V

    .line 1537
    const/4 v13, 0x0

    .line 1538
    move-object/from16 v2, v17

    goto/16 :goto_1f

    .line 1541
    :cond_173
    if-eqz v4, :cond_1ac

    .line 1545
    iget-object v2, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    invoke-virtual {v2}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->createSurface()Z

    move-result v2

    if-eqz v2, :cond_193

    .line 1546
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2
    :try_end_182
    .catchall {:try_start_16b .. :try_end_182} :catchall_276

    .line 1547
    const/4 v15, 0x1

    :try_start_183
    iput-boolean v15, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    .line 1548
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->notifyAll()V

    .line 1549
    monitor-exit v2

    .line 1558
    const/4 v2, 0x0

    move v4, v2

    .end local v4    # "createEglSurface":Z
    .local v2, "createEglSurface":Z
    goto :goto_1ac

    .line 1549
    .end local v2    # "createEglSurface":Z
    .restart local v4    # "createEglSurface":Z
    :catchall_190
    move-exception v0

    monitor-exit v2
    :try_end_192
    .catchall {:try_start_183 .. :try_end_192} :catchall_190

    :try_start_192
    throw v0

    .line 1551
    :cond_193
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2
    :try_end_198
    .catchall {:try_start_192 .. :try_end_198} :catchall_276

    .line 1552
    const/4 v15, 0x1

    :try_start_199
    iput-boolean v15, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    .line 1553
    iput-boolean v15, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    .line 1554
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->notifyAll()V

    .line 1555
    monitor-exit v2

    .line 1556
    move-object/from16 v2, v17

    goto/16 :goto_1f

    .line 1555
    :catchall_1a9
    move-exception v0

    monitor-exit v2
    :try_end_1ab
    .catchall {:try_start_199 .. :try_end_1ab} :catchall_1a9

    :try_start_1ab
    throw v0

    .line 1561
    :cond_1ac
    :goto_1ac
    if-eqz v5, :cond_1b8

    .line 1562
    iget-object v2, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    invoke-virtual {v2}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->createGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v2

    check-cast v2, Ljavax/microedition/khronos/opengles/GL10;

    .line 1564
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .local v2, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v5, 0x0

    goto :goto_1ba

    .line 1561
    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :cond_1b8
    move-object/from16 v2, v17

    .line 1568
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :goto_1ba
    if-eqz v3, :cond_1d9

    .line 1572
    iget-object v15, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v15}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1573
    .local v15, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v15, :cond_1d4

    .line 1575
    invoke-static {v15}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmRenderer(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    move-result-object v0

    move/from16 v18, v3

    .end local v3    # "createEglContext":Z
    .local v18, "createEglContext":Z
    iget-object v3, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    iget-object v3, v3, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v0, v2, v3}, Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    goto :goto_1d6

    .line 1573
    .end local v18    # "createEglContext":Z
    .restart local v3    # "createEglContext":Z
    :cond_1d4
    move/from16 v18, v3

    .line 1579
    .end local v3    # "createEglContext":Z
    .restart local v18    # "createEglContext":Z
    :goto_1d6
    const/4 v0, 0x0

    move v3, v0

    .end local v18    # "createEglContext":Z
    .local v0, "createEglContext":Z
    goto :goto_1db

    .line 1568
    .end local v0    # "createEglContext":Z
    .end local v15    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    .restart local v3    # "createEglContext":Z
    :cond_1d9
    move/from16 v18, v3

    .line 1582
    :goto_1db
    if-eqz v7, :cond_1ef

    .line 1586
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1587
    .local v0, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v0, :cond_1ee

    .line 1589
    invoke-static {v0}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmRenderer(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    move-result-object v15

    invoke-interface {v15, v2, v11, v12}, Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 1593
    :cond_1ee
    const/4 v7, 0x0

    .line 1596
    .end local v0    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    :cond_1ef
    const/4 v0, 0x0

    .line 1601
    .local v0, "swapBuffers":Z
    iget-object v15, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v15}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1602
    .restart local v15    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v15, :cond_210

    .line 1604
    move/from16 v17, v0

    .end local v0    # "swapBuffers":Z
    .local v17, "swapBuffers":Z
    invoke-static {v15}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmRenderer(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    move-result-object v0

    invoke-interface {v0, v2}, Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)Z

    move-result v0

    .line 1605
    .end local v17    # "swapBuffers":Z
    .restart local v0    # "swapBuffers":Z
    if-eqz v14, :cond_20d

    .line 1606
    invoke-interface {v14}, Ljava/lang/Runnable;->run()V

    .line 1607
    const/4 v14, 0x0

    move/from16 v17, v0

    goto :goto_212

    .line 1605
    :cond_20d
    move/from16 v17, v0

    goto :goto_212

    .line 1602
    :cond_210
    move/from16 v17, v0

    .line 1612
    .end local v0    # "swapBuffers":Z
    .end local v15    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    .restart local v17    # "swapBuffers":Z
    :goto_212
    if-eqz v17, :cond_244

    .line 1613
    iget-object v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->swap()I

    move-result v0

    move v15, v0

    .line 1614
    .local v15, "swapError":I
    sparse-switch v15, :sswitch_data_2a0

    .line 1628
    const-string v0, "GLThread"

    goto :goto_229

    .line 1621
    :sswitch_221
    const/4 v0, 0x1

    .line 1622
    .end local v6    # "lostEglContext":Z
    .local v0, "lostEglContext":Z
    move v6, v0

    move-object/from16 v19, v2

    goto :goto_246

    .line 1616
    .end local v0    # "lostEglContext":Z
    .restart local v6    # "lostEglContext":Z
    :sswitch_226
    move-object/from16 v19, v2

    goto :goto_246

    .line 1628
    :goto_229
    move-object/from16 v19, v2

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .local v19, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const-string v2, "eglSwapBuffers"

    invoke-static {v0, v2, v15}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->logEglErrorAsWarning(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1630
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2
    :try_end_235
    .catchall {:try_start_1ab .. :try_end_235} :catchall_276

    .line 1631
    const/4 v0, 0x1

    :try_start_236
    iput-boolean v0, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    .line 1632
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1633
    monitor-exit v2

    goto :goto_246

    :catchall_241
    move-exception v0

    monitor-exit v2
    :try_end_243
    .catchall {:try_start_236 .. :try_end_243} :catchall_241

    :try_start_243
    throw v0
    :try_end_244
    .catchall {:try_start_243 .. :try_end_244} :catchall_276

    .line 1612
    .end local v15    # "swapError":I
    .end local v19    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :cond_244
    move-object/from16 v19, v2

    .line 1639
    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v19    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :goto_246
    if-eqz v8, :cond_24c

    .line 1640
    const/4 v0, 0x1

    .line 1641
    .end local v9    # "doRenderNotification":Z
    .local v0, "doRenderNotification":Z
    const/4 v2, 0x0

    move v9, v0

    move v8, v2

    .line 1643
    .end local v0    # "doRenderNotification":Z
    .end local v17    # "swapBuffers":Z
    .restart local v9    # "doRenderNotification":Z
    :cond_24c
    move-object/from16 v2, v19

    const/4 v0, 0x0

    goto/16 :goto_1f

    .line 1533
    .end local v19    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .local v17, "gl":Ljavax/microedition/khronos/opengles/GL10;
    :catchall_251
    move-exception v0

    move/from16 v18, v3

    .end local v3    # "createEglContext":Z
    .restart local v18    # "createEglContext":Z
    goto :goto_272

    .line 1509
    .restart local v3    # "createEglContext":Z
    .local v18, "pausing":Z
    :cond_255
    if-eqz v14, :cond_263

    .line 1510
    :try_start_257
    const-string v0, "GLSurfaceView"

    const-string v2, "Warning, !readyToDraw() but waiting for draw finished! Early reporting draw finished."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1512
    invoke-interface {v14}, Ljava/lang/Runnable;->run()V

    .line 1513
    const/4 v0, 0x0

    move-object v14, v0

    .line 1531
    :cond_263
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 1532
    .end local v18    # "pausing":Z
    move-object/from16 v2, v17

    const/4 v0, 0x0

    goto/16 :goto_24

    .line 1533
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :catchall_26f
    move-exception v0

    move-object/from16 v17, v2

    .end local v2    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :goto_272
    monitor-exit v15
    :try_end_273
    .catchall {:try_start_257 .. :try_end_273} :catchall_274

    :try_start_273
    throw v0
    :try_end_274
    .catchall {:try_start_273 .. :try_end_274} :catchall_276

    :catchall_274
    move-exception v0

    goto :goto_272

    .line 1649
    .end local v3    # "createEglContext":Z
    .end local v4    # "createEglSurface":Z
    .end local v5    # "createGlInterface":Z
    .end local v6    # "lostEglContext":Z
    .end local v7    # "sizeChanged":Z
    .end local v8    # "wantRenderNotification":Z
    .end local v9    # "doRenderNotification":Z
    .end local v10    # "askedToReleaseEglContext":Z
    .end local v11    # "w":I
    .end local v12    # "h":I
    .end local v13    # "event":Ljava/lang/Runnable;
    .end local v14    # "finishDrawingRunnable":Ljava/lang/Runnable;
    .end local v17    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    :catchall_276
    move-exception v0

    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    monitor-enter v2

    .line 1650
    :try_start_27c
    const-string v3, "GLThread"

    const-string v4, "Exiting render thread"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1651
    iget-object v3, v1, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mGLSurfaceViewWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1652
    .local v3, "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    if-eqz v3, :cond_294

    .line 1653
    invoke-static {v3}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$fgetmRenderer(Lorg/godotengine/godot/gl/GLSurfaceView;)Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;

    move-result-object v4

    invoke-interface {v4}, Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;->onRenderThreadExiting()V

    .line 1656
    :cond_294
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglSurfaceLocked()V

    .line 1657
    invoke-direct/range {p0 .. p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->stopEglContextLocked()V

    .line 1658
    .end local v3    # "view":Lorg/godotengine/godot/gl/GLSurfaceView;
    monitor-exit v2
    :try_end_29b
    .catchall {:try_start_27c .. :try_end_29b} :catchall_29c

    .line 1659
    throw v0

    .line 1658
    :catchall_29c
    move-exception v0

    :try_start_29d
    monitor-exit v2
    :try_end_29e
    .catchall {:try_start_29d .. :try_end_29e} :catchall_29c

    throw v0

    nop

    :sswitch_data_2a0
    .sparse-switch
        0x3000 -> :sswitch_226
        0x300e -> :sswitch_221
    .end sparse-switch
.end method

.method static synthetic lambda$requestRenderAndNotify$0(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 2
    .param p0, "oldCallback"    # Ljava/lang/Runnable;
    .param p1, "finishDrawing"    # Ljava/lang/Runnable;

    .line 1718
    if-eqz p0, :cond_5

    .line 1719
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 1721
    :cond_5
    if-eqz p1, :cond_a

    .line 1722
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1724
    :cond_a
    return-void
.end method

.method private readyToDraw()Z
    .registers 3

    .line 1667
    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mPaused:Z

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHasSurface:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSurfaceIsBad:Z

    if-nez v0, :cond_1e

    iget v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWidth:I

    if-lez v0, :cond_1e

    iget v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHeight:I

    if-lez v0, :cond_1e

    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestRender:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1d

    iget v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderMode:I

    if-ne v0, v1, :cond_1e

    :cond_1d
    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    return v1
.end method

.method private stopEglContextLocked()V
    .registers 2

    .line 1330
    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_13

    .line 1331
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->finish()V

    .line 1332
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    .line 1333
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;->releaseEglContextLocked(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;)V

    .line 1335
    :cond_13
    return-void
.end method

.method private stopEglSurfaceLocked()V
    .registers 2

    .line 1319
    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_c

    .line 1320
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    .line 1321
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEglHelper:Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;

    invoke-virtual {v0}, Lorg/godotengine/godot/gl/GLSurfaceView$EglHelper;->destroySurface()V

    .line 1323
    :cond_c
    return-void
.end method


# virtual methods
.method public ableToDraw()Z
    .registers 2

    .line 1663
    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglContext:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHaveEglSurface:Z

    if-eqz v0, :cond_10

    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->readyToDraw()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public getRenderMode()I
    .registers 3

    .line 1683
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1684
    :try_start_5
    iget v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderMode:I

    monitor-exit v0

    return v1

    .line 1685
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_9

    throw v1
.end method

.method public onPause()V
    .registers 3

    .line 1753
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1757
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestPaused:Z

    .line 1758
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1759
    monitor-exit v0

    .line 1760
    return-void

    .line 1759
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public onResume()V
    .registers 4

    .line 1763
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1767
    const/4 v1, 0x0

    :try_start_6
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestPaused:Z

    .line 1768
    const/4 v2, 0x1

    iput-boolean v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1769
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1770
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1771
    monitor-exit v0

    .line 1772
    return-void

    .line 1771
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_16

    throw v1
.end method

.method public onWindowResize(II)V
    .registers 5
    .param p1, "w"    # I
    .param p2, "h"    # I

    .line 1775
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1776
    :try_start_5
    iput p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWidth:I

    .line 1777
    iput p2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHeight:I

    .line 1778
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 1779
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1780
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1787
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v1, p0, :cond_19

    .line 1788
    monitor-exit v0

    return-void

    .line 1791
    :cond_19
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1792
    monitor-exit v0

    .line 1793
    return-void

    .line 1792
    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_22

    throw v1
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 1838
    if-eqz p1, :cond_18

    .line 1841
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1842
    :try_start_7
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1843
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1844
    monitor-exit v0

    .line 1845
    return-void

    .line 1844
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_15

    throw v1

    .line 1839
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "r must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public requestExitAndWait()V
    .registers 4

    .line 1798
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1799
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mShouldExit:Z

    .line 1800
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1801
    :goto_f
    iget-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mExited:Z
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_26

    if-nez v1, :cond_24

    .line 1803
    :try_start_13
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1a
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_1a} :catch_1b
    .catchall {:try_start_13 .. :try_end_1a} :catchall_26

    .line 1806
    :goto_1a
    goto :goto_f

    .line 1804
    :catch_1b
    move-exception v1

    .line 1805
    .local v1, "ex":Ljava/lang/InterruptedException;
    :try_start_1c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .end local v1    # "ex":Ljava/lang/InterruptedException;
    goto :goto_1a

    .line 1808
    :cond_24
    monitor-exit v0

    .line 1809
    return-void

    .line 1808
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_26

    throw v1
.end method

.method public requestExitAndWait(J)Z
    .registers 6
    .param p1, "timeInMs"    # J

    .line 1813
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1814
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mShouldExit:Z

    .line 1815
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1816
    iget-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mExited:Z
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_27

    if-nez v1, :cond_23

    .line 1818
    :try_start_13
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_1a
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_1a} :catch_1b
    .catchall {:try_start_13 .. :try_end_1a} :catchall_27

    .line 1821
    goto :goto_23

    .line 1819
    :catch_1b
    move-exception v1

    .line 1820
    .local v1, "ex":Ljava/lang/InterruptedException;
    :try_start_1c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 1824
    .end local v1    # "ex":Ljava/lang/InterruptedException;
    :cond_23
    :goto_23
    iget-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mExited:Z

    monitor-exit v0

    return v1

    .line 1825
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_1c .. :try_end_29} :catchall_27

    throw v1
.end method

.method public requestReleaseEglContextLocked()V
    .registers 2

    .line 1829
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mShouldReleaseEglContext:Z

    .line 1830
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1831
    return-void
.end method

.method public requestRender()V
    .registers 3

    .line 1689
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1690
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1691
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1692
    monitor-exit v0

    .line 1693
    return-void

    .line 1692
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public requestRenderAndNotify(Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "finishDrawing"    # Ljava/lang/Runnable;

    .line 1696
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1701
    :try_start_5
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v1, p0, :cond_d

    .line 1702
    monitor-exit v0

    return-void

    .line 1705
    :cond_d
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mWantRenderNotification:Z

    .line 1706
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 1707
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderComplete:Z

    .line 1716
    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1717
    .local v1, "oldCallback":Ljava/lang/Runnable;
    new-instance v2, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    iput-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishDrawingRunnable:Ljava/lang/Runnable;

    .line 1727
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 1728
    .end local v1    # "oldCallback":Ljava/lang/Runnable;
    monitor-exit v0

    .line 1729
    return-void

    .line 1728
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_27

    throw v1
.end method

.method public run()V
    .registers 4

    .line 1300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GLThread "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->setName(Ljava/lang/String;)V

    .line 1306
    :try_start_1a
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->guardedRun()V
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_1d} :catch_2e
    .catchall {:try_start_1a .. :try_end_1d} :catchall_25

    .line 1310
    :goto_1d
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;->threadExiting(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;)V

    .line 1311
    goto :goto_30

    .line 1310
    :catchall_25
    move-exception v0

    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;->threadExiting(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;)V

    .line 1311
    throw v0

    .line 1307
    :catch_2e
    move-exception v0

    goto :goto_1d

    .line 1312
    :goto_30
    return-void
.end method

.method public setRenderMode(I)V
    .registers 4
    .param p1, "renderMode"    # I

    .line 1673
    if-ltz p1, :cond_18

    const/4 v0, 0x1

    if-gt p1, v0, :cond_18

    .line 1676
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1677
    :try_start_a
    iput p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mRenderMode:I

    .line 1678
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1679
    monitor-exit v0

    .line 1680
    return-void

    .line 1679
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_15

    throw v1

    .line 1674
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "renderMode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public surfaceCreated()V
    .registers 3

    .line 1732
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1736
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 1737
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mFinishedCreatingEglSurface:Z

    .line 1738
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1739
    monitor-exit v0

    .line 1740
    return-void

    .line 1739
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public surfaceDestroyed()V
    .registers 3

    .line 1743
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v0

    monitor-enter v0

    .line 1747
    const/4 v1, 0x0

    :try_start_6
    iput-boolean v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 1748
    invoke-static {}, Lorg/godotengine/godot/gl/GLSurfaceView;->-$$Nest$sfgetsGLThreadManager()Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1749
    monitor-exit v0

    .line 1750
    return-void

    .line 1749
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_11

    throw v1
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView$GLThread$$ExternalSyntheticLambda0 (org.godotengine.godot.gl.GLSurfaceView$GLThread$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/godotengine/godot/gl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->lambda$requestRenderAndNotify$0(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.GLThreadManager (org.godotengine.godot.gl.GLSurfaceView$GLThreadManager)
.class Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "GLThreadManager"
.end annotation


# static fields
.field private static TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1924
    const-string v0, "GLThreadManager"

    sput-object v0, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1923
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager-IA;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;-><init>()V

    return-void
.end method


# virtual methods
.method public releaseEglContextLocked(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;)V
    .registers 2
    .param p1, "thread"    # Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    .line 1939
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1940
    return-void
.end method

.method public declared-synchronized threadExiting(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;)V
    .registers 3
    .param p1, "thread"    # Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;

    monitor-enter p0

    .line 1930
    const/4 v0, 0x1

    :try_start_2
    invoke-static {p1, v0}, Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;->-$$Nest$fputmExited(Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;Z)V

    .line 1931
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_a

    .line 1932
    monitor-exit p0

    return-void

    .line 1929
    .end local p0    # "this":Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager;
    .end local p1    # "thread":Lorg/godotengine/godot/gl/GLSurfaceView$GLThread;
    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.GLThreadManagerIA (org.godotengine.godot.gl.GLSurfaceView$GLThreadManager-IA)
.class public final synthetic Lorg/godotengine/godot/gl/GLSurfaceView$GLThreadManager-IA;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

###### Class org.godotengine.godot.gl.GLSurfaceView.GLWrapper (org.godotengine.godot.gl.GLSurfaceView$GLWrapper)
.class public interface abstract Lorg/godotengine/godot/gl/GLSurfaceView$GLWrapper;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "GLWrapper"
.end annotation


# virtual methods
.method public abstract wrap(Ljavax/microedition/khronos/opengles/GL;)Ljavax/microedition/khronos/opengles/GL;
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.LogWriter (org.godotengine.godot.gl.GLSurfaceView$LogWriter)
.class Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;
.super Ljava/io/Writer;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LogWriter"
.end annotation


# instance fields
.field private mBuilder:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 1883
    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    .line 1912
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->mBuilder:Ljava/lang/StringBuilder;

    return-void
.end method

.method private flushBuilder()V
    .registers 4

    .line 1906
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->mBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1f

    .line 1907
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->mBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GLSurfaceView"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1908
    iget-object v0, p0, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->mBuilder:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->mBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1910
    :cond_1f
    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 1886
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->flushBuilder()V

    .line 1887
    return-void
.end method

.method public flush()V
    .registers 1

    .line 1890
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->flushBuilder()V

    .line 1891
    return-void
.end method

.method public write([CII)V
    .registers 7
    .param p1, "buf"    # [C
    .param p2, "offset"    # I
    .param p3, "count"    # I

    .line 1894
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-ge v0, p3, :cond_17

    .line 1895
    add-int v1, p2, v0

    aget-char v1, p1, v1

    .line 1896
    .local v1, "c":C
    const/16 v2, 0xa

    if-ne v1, v2, :cond_f

    .line 1897
    invoke-direct {p0}, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->flushBuilder()V

    goto :goto_14

    .line 1900
    :cond_f
    iget-object v2, p0, Lorg/godotengine/godot/gl/GLSurfaceView$LogWriter;->mBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1894
    .end local v1    # "c":C
    :goto_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1903
    .end local v0    # "i":I
    :cond_17
    return-void
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.Renderer (org.godotengine.godot.gl.GLSurfaceView$Renderer)
.class public interface abstract Lorg/godotengine/godot/gl/GLSurfaceView$Renderer;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Renderer"
.end annotation


# virtual methods
.method public abstract onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)Z
.end method

.method public abstract onRenderThreadExiting()V
.end method

.method public abstract onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
.end method

.method public abstract onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
.end method

###### Class org.godotengine.godot.gl.GLSurfaceView.SimpleEGLConfigChooser (org.godotengine.godot.gl.GLSurfaceView$SimpleEGLConfigChooser)
.class Lorg/godotengine/godot/gl/GLSurfaceView$SimpleEGLConfigChooser;
.super Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/gl/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimpleEGLConfigChooser"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/godotengine/godot/gl/GLSurfaceView;


# direct methods
.method public constructor <init>(Lorg/godotengine/godot/gl/GLSurfaceView;Z)V
    .registers 12
    .param p2, "withDepthBuffer"    # Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1042
    iput-object p1, p0, Lorg/godotengine/godot/gl/GLSurfaceView$SimpleEGLConfigChooser;->this$0:Lorg/godotengine/godot/gl/GLSurfaceView;

    .line 1043
    if-eqz p2, :cond_7

    const/16 v0, 0x10

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    move v7, v0

    const/4 v8, 0x0

    const/16 v3, 0x8

    const/16 v4, 0x8

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lorg/godotengine/godot/gl/GLSurfaceView$ComponentSizeChooser;-><init>(Lorg/godotengine/godot/gl/GLSurfaceView;IIIIII)V

    .line 1044
    return-void
.end method
