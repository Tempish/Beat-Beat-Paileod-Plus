###### Class org.anddev.andengine.opengl.view.GLSurfaceView (org.anddev.andengine.opengl.view.GLSurfaceView)
.class public Lorg/anddev/andengine/opengl/view/GLSurfaceView;
.super Landroid/view/SurfaceView;
.source "GLSurfaceView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;,
        Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;,
        Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;
    }
.end annotation


# static fields
.field public static final DEBUG_CHECK_GL_ERROR:I = 0x1

.field public static final DEBUG_LOG_GL_CALLS:I = 0x2

.field public static final RENDERMODE_CONTINUOUSLY:I = 0x1

.field public static final RENDERMODE_WHEN_DIRTY:I

.field private static final sEglSemaphore:Ljava/util/concurrent/Semaphore;


# instance fields
.field private mDebugFlags:I

.field private mEGLConfigChooser:Lorg/anddev/andengine/opengl/view/EGLConfigChooser;

.field private mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

.field private mGLWrapper:Lorg/anddev/andengine/opengl/view/GLWrapper;

.field private mHasSurface:Z

.field private mRenderMode:I

.field private mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

.field private mSurfaceHeight:I

.field private mSurfaceWidth:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 186
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->sEglSemaphore:Ljava/util/concurrent/Semaphore;

    .line 145
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 211
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 212
    invoke-direct {p0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->init()V

    .line 213
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 220
    invoke-direct {p0, p1, p2}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 221
    invoke-direct {p0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->init()V

    .line 222
    return-void
.end method

.method static synthetic access$0()Ljava/util/concurrent/Semaphore;
    .registers 1

    .prologue
    .line 186
    sget-object v0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->sEglSemaphore:Ljava/util/concurrent/Semaphore;

    return-object v0
.end method

.method static synthetic access$1(Lorg/anddev/andengine/opengl/view/GLSurfaceView;)Lorg/anddev/andengine/opengl/view/EGLConfigChooser;
    .registers 2

    .prologue
    .line 193
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mEGLConfigChooser:Lorg/anddev/andengine/opengl/view/EGLConfigChooser;

    return-object v0
.end method

.method static synthetic access$2(Lorg/anddev/andengine/opengl/view/GLSurfaceView;)Lorg/anddev/andengine/opengl/view/GLWrapper;
    .registers 2

    .prologue
    .line 194
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLWrapper:Lorg/anddev/andengine/opengl/view/GLWrapper;

    return-object v0
.end method

.method private init()V
    .registers 3

    .prologue
    .line 227
    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 228
    .local v0, "holder":Landroid/view/SurfaceHolder;
    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 229
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setType(I)V

    .line 230
    const/4 v1, 0x1

    iput v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderMode:I

    .line 231
    return-void
.end method


# virtual methods
.method public getDebugFlags()I
    .registers 2

    .prologue
    .line 275
    iget v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mDebugFlags:I

    return v0
.end method

.method public getRenderMode()I
    .registers 2

    .prologue
    .line 403
    iget v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderMode:I

    return v0
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 465
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->onPause()V

    .line 466
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->requestExitAndWait()V

    .line 467
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    .line 468
    return-void
.end method

.method public onResume()V
    .registers 4

    .prologue
    .line 477
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mEGLConfigChooser:Lorg/anddev/andengine/opengl/view/EGLConfigChooser;

    if-nez v0, :cond_c

    .line 478
    new-instance v0, Lorg/anddev/andengine/opengl/view/SimpleEGLConfigChooser;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/anddev/andengine/opengl/view/SimpleEGLConfigChooser;-><init>(Z)V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mEGLConfigChooser:Lorg/anddev/andengine/opengl/view/EGLConfigChooser;

    .line 480
    :cond_c
    new-instance v0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    invoke-direct {v0, p0, v1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;-><init>(Lorg/anddev/andengine/opengl/view/GLSurfaceView;Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;)V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    .line 481
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->start()V

    .line 482
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    iget v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderMode:I

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->setRenderMode(I)V

    .line 483
    iget-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mHasSurface:Z

    if-eqz v0, :cond_2a

    .line 484
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->surfaceCreated()V

    .line 486
    :cond_2a
    iget v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mSurfaceWidth:I

    if-lez v0, :cond_3b

    iget v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mSurfaceHeight:I

    if-lez v0, :cond_3b

    .line 487
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    iget v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mSurfaceWidth:I

    iget v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mSurfaceHeight:I

    invoke-virtual {v0, v1, v2}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->onWindowResize(II)V

    .line 489
    :cond_3b
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->onResume()V

    .line 490
    return-void
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 501
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 502
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->queueEvent(Ljava/lang/Runnable;)V

    .line 504
    :cond_9
    return-void
.end method

.method public requestRender()V
    .registers 2

    .prologue
    .line 417
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->requestRender()V

    .line 418
    return-void
.end method

.method public setDebugFlags(I)V
    .registers 2
    .param p1, "debugFlags"    # I

    .prologue
    .line 266
    iput p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mDebugFlags:I

    .line 267
    return-void
.end method

.method public setEGLConfigChooser(IIIIII)V
    .registers 14
    .param p1, "redSize"    # I
    .param p2, "greenSize"    # I
    .param p3, "blueSize"    # I
    .param p4, "alphaSize"    # I
    .param p5, "depthSize"    # I
    .param p6, "stencilSize"    # I

    .prologue
    .line 366
    new-instance v0, Lorg/anddev/andengine/opengl/view/ComponentSizeChooser;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lorg/anddev/andengine/opengl/view/ComponentSizeChooser;-><init>(IIIIII)V

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->setEGLConfigChooser(Lorg/anddev/andengine/opengl/view/EGLConfigChooser;)V

    .line 367
    return-void
.end method

.method public setEGLConfigChooser(Lorg/anddev/andengine/opengl/view/EGLConfigChooser;)V
    .registers 4
    .param p1, "configChooser"    # Lorg/anddev/andengine/opengl/view/EGLConfigChooser;

    .prologue
    .line 328
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    if-eqz v0, :cond_c

    .line 329
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setRenderer has already been called for this instance."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 331
    :cond_c
    iput-object p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mEGLConfigChooser:Lorg/anddev/andengine/opengl/view/EGLConfigChooser;

    .line 332
    return-void
.end method

.method public setEGLConfigChooser(Z)V
    .registers 3
    .param p1, "needDepth"    # Z

    .prologue
    .line 349
    new-instance v0, Lorg/anddev/andengine/opengl/view/SimpleEGLConfigChooser;

    invoke-direct {v0, p1}, Lorg/anddev/andengine/opengl/view/SimpleEGLConfigChooser;-><init>(Z)V

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->setEGLConfigChooser(Lorg/anddev/andengine/opengl/view/EGLConfigChooser;)V

    .line 350
    return-void
.end method

.method public setGLWrapper(Lorg/anddev/andengine/opengl/view/GLWrapper;)V
    .registers 2
    .param p1, "glWrapper"    # Lorg/anddev/andengine/opengl/view/GLWrapper;

    .prologue
    .line 252
    iput-object p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLWrapper:Lorg/anddev/andengine/opengl/view/GLWrapper;

    .line 253
    return-void
.end method

.method public setRenderMode(I)V
    .registers 3
    .param p1, "renderMode"    # I

    .prologue
    .line 388
    iput p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderMode:I

    .line 389
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    if-eqz v0, :cond_b

    .line 390
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0, p1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->setRenderMode(I)V

    .line 392
    :cond_b
    return-void
.end method

.method public setRenderer(Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;)V
    .registers 4
    .param p1, "renderer"    # Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    .prologue
    .line 308
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    if-eqz v0, :cond_c

    .line 309
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setRenderer has already been called for this instance."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 312
    :cond_c
    iput-object p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    .line 313
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 6
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I

    .prologue
    .line 451
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 452
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0, p3, p4}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->onWindowResize(II)V

    .line 454
    :cond_9
    iput p3, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mSurfaceWidth:I

    .line 455
    iput p4, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mSurfaceHeight:I

    .line 456
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 426
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 427
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->surfaceCreated()V

    .line 429
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mHasSurface:Z

    .line 430
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 439
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    if-eqz v0, :cond_9

    .line 440
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mGLThread:Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;

    invoke-virtual {v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->surfaceDestroyed()V

    .line 442
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->mHasSurface:Z

    .line 443
    return-void
.end method

###### Class org.anddev.andengine.opengl.view.GLSurfaceView.EglHelper (org.anddev.andengine.opengl.view.GLSurfaceView$EglHelper)
.class Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/view/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "EglHelper"
.end annotation


# instance fields
.field mEgl:Ljavax/microedition/khronos/egl/EGL10;

.field mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

.field mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

.field mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field final synthetic this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/opengl/view/GLSurfaceView;)V
    .registers 2

    .prologue
    .line 764
    iput-object p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 766
    return-void
.end method


# virtual methods
.method public createSurface(Landroid/view/SurfaceHolder;)Ljavax/microedition/khronos/opengles/GL;
    .registers 8
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    .line 808
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v1, :cond_1a

    .line 813
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v5, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 814
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v1, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 820
    :cond_1a
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v4, 0x0

    invoke-interface {v1, v2, v3, p1, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 826
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v4, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v5, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 828
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-virtual {v1}, Ljavax/microedition/khronos/egl/EGLContext;->getGL()Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    .line 829
    .local v0, "gl":Ljavax/microedition/khronos/opengles/GL;
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;

    invoke-static {v1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$2(Lorg/anddev/andengine/opengl/view/GLSurfaceView;)Lorg/anddev/andengine/opengl/view/GLWrapper;

    move-result-object v1

    if-eqz v1, :cond_4c

    .line 830
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;

    invoke-static {v1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$2(Lorg/anddev/andengine/opengl/view/GLSurfaceView;)Lorg/anddev/andengine/opengl/view/GLWrapper;

    move-result-object v1

    invoke-interface {v1, v0}, Lorg/anddev/andengine/opengl/view/GLWrapper;->wrap(Ljavax/microedition/khronos/opengles/GL;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v0

    .line 842
    :cond_4c
    return-object v0
.end method

.method public finish()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 862
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eqz v0, :cond_1d

    .line 863
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 864
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 865
    iput-object v5, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 867
    :cond_1d
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    if-eqz v0, :cond_2c

    .line 868
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 869
    iput-object v5, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 871
    :cond_2c
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eqz v0, :cond_39

    .line 872
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 873
    iput-object v5, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 875
    :cond_39
    return-void
.end method

.method public start()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 777
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v1

    check-cast v1, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    .line 782
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 787
    const/4 v1, 0x2

    new-array v0, v1, [I

    .line 788
    .local v0, "version":[I
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v1, v2, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    .line 789
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;

    invoke-static {v1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$1(Lorg/anddev/andengine/opengl/view/GLSurfaceView;)Lorg/anddev/andengine/opengl/view/EGLConfigChooser;

    move-result-object v1

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v1, v2, v3}, Lorg/anddev/andengine/opengl/view/EGLConfigChooser;->chooseConfig(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v1

    iput-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    .line 795
    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v1, v2, v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 797
    iput-object v5, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 798
    return-void
.end method

.method public swap()Z
    .registers 4

    .prologue
    .line 851
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 858
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEgl:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    const/16 v1, 0x300e

    if-eq v0, v1, :cond_15

    const/4 v0, 0x1

    :goto_14
    return v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

###### Class org.anddev.andengine.opengl.view.GLSurfaceView.GLThread (org.anddev.andengine.opengl.view.GLSurfaceView$GLThread)
.class Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;
.super Ljava/lang/Thread;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/view/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GLThread"
.end annotation


# instance fields
.field private mDone:Z

.field private mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

.field private final mEventQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mHasSurface:Z

.field private mHeight:I

.field private mPaused:Z

.field private mRenderMode:I

.field private final mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

.field private mRequestRender:Z

.field private mSizeChanged:Z

.field private mWidth:I

.field final synthetic this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;


# direct methods
.method constructor <init>(Lorg/anddev/andengine/opengl/view/GLSurfaceView;Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;)V
    .registers 6
    .param p2, "renderer"    # Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 521
    iput-object p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;

    .line 522
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 754
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    .line 523
    iput-boolean v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mDone:Z

    .line 524
    iput v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mWidth:I

    .line 525
    iput v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mHeight:I

    .line 526
    iput-boolean v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 527
    iput v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderMode:I

    .line 528
    iput-object p2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    .line 529
    iput-boolean v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 530
    const-string v0, "GLThread"

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->setName(Ljava/lang/String;)V

    .line 531
    return-void
.end method

.method private getEvent()Ljava/lang/Runnable;
    .registers 3

    .prologue
    .line 737
    monitor-enter p0

    .line 738
    :try_start_1
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_14

    .line 739
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    monitor-exit p0

    .line 743
    :goto_13
    return-object v0

    .line 737
    :cond_14
    monitor-exit p0

    .line 743
    const/4 v0, 0x0

    goto :goto_13

    .line 737
    :catchall_17
    move-exception v0

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_17

    throw v0
.end method

.method private guardedRun()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 558
    new-instance v8, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    iget-object v9, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;

    invoke-direct {v8, v9}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;-><init>(Lorg/anddev/andengine/opengl/view/GLSurfaceView;)V

    iput-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    .line 559
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    invoke-virtual {v8}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->start()V

    .line 561
    const/4 v1, 0x0

    .line 562
    .local v1, "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v6, 0x1

    .line 563
    .local v6, "tellRendererSurfaceCreated":Z
    const/4 v5, 0x1

    .line 569
    .local v5, "tellRendererSurfaceChanged":Z
    :cond_11
    :goto_11
    iget-boolean v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mDone:Z

    if-eqz v8, :cond_1b

    .line 630
    :goto_15
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    invoke-virtual {v8}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->finish()V

    .line 631
    return-void

    .line 576
    :cond_1b
    const/4 v3, 0x0

    .line 577
    .local v3, "needStart":Z
    monitor-enter p0

    .line 579
    :goto_1d
    :try_start_1d
    invoke-direct {p0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->getEvent()Ljava/lang/Runnable;

    move-result-object v4

    .local v4, "r":Ljava/lang/Runnable;
    if-nez v4, :cond_3c

    .line 582
    iget-boolean v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mPaused:Z

    if-eqz v8, :cond_2d

    .line 583
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    invoke-virtual {v8}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->finish()V

    .line 584
    const/4 v3, 0x1

    .line 586
    :cond_2d
    :goto_2d
    invoke-direct {p0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->needToWait()Z

    move-result v8

    if-nez v8, :cond_40

    .line 589
    iget-boolean v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mDone:Z

    if-eqz v8, :cond_44

    .line 590
    monitor-exit p0

    goto :goto_15

    .line 577
    .end local v4    # "r":Ljava/lang/Runnable;
    :catchall_39
    move-exception v8

    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_1d .. :try_end_3b} :catchall_39

    throw v8

    .line 580
    .restart local v4    # "r":Ljava/lang/Runnable;
    :cond_3c
    :try_start_3c
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    goto :goto_1d

    .line 587
    :cond_40
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_2d

    .line 592
    :cond_44
    iget-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 593
    .local v0, "changed":Z
    iget v7, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mWidth:I

    .line 594
    .local v7, "w":I
    iget v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mHeight:I

    .line 595
    .local v2, "h":I
    const/4 v8, 0x0

    iput-boolean v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 596
    const/4 v8, 0x0

    iput-boolean v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 577
    monitor-exit p0
    :try_end_51
    .catchall {:try_start_3c .. :try_end_51} :catchall_39

    .line 598
    if-eqz v3, :cond_5a

    .line 599
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    invoke-virtual {v8}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->start()V

    .line 600
    const/4 v6, 0x1

    .line 601
    const/4 v0, 0x1

    .line 603
    :cond_5a
    if-eqz v0, :cond_6b

    .line 604
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    iget-object v9, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->this$0:Lorg/anddev/andengine/opengl/view/GLSurfaceView;

    invoke-virtual {v9}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v9

    invoke-virtual {v8, v9}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->createSurface(Landroid/view/SurfaceHolder;)Ljavax/microedition/khronos/opengles/GL;

    move-result-object v1

    .end local v1    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    check-cast v1, Ljavax/microedition/khronos/opengles/GL10;

    .line 605
    .restart local v1    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    const/4 v5, 0x1

    .line 607
    :cond_6b
    if-eqz v6, :cond_77

    .line 608
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    iget-object v9, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    iget-object v9, v9, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->mEglConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v8, v1, v9}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 609
    const/4 v6, 0x0

    .line 611
    :cond_77
    if-eqz v5, :cond_7f

    .line 612
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    invoke-interface {v8, v1, v7, v2}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 613
    const/4 v5, 0x0

    .line 615
    :cond_7f
    if-lez v7, :cond_11

    if-lez v2, :cond_11

    .line 617
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderer:Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;

    invoke-interface {v8, v1}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 623
    iget-object v8, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEglHelper:Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;

    invoke-virtual {v8}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$EglHelper;->swap()Z

    goto :goto_11
.end method

.method private needToWait()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 634
    iget-boolean v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mDone:Z

    if-eqz v2, :cond_7

    .line 646
    :cond_6
    :goto_6
    return v0

    .line 638
    :cond_7
    iget-boolean v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mPaused:Z

    if-nez v2, :cond_f

    iget-boolean v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mHasSurface:Z

    if-nez v2, :cond_11

    :cond_f
    move v0, v1

    .line 639
    goto :goto_6

    .line 642
    :cond_11
    iget v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mWidth:I

    if-lez v2, :cond_21

    iget v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mHeight:I

    if-lez v2, :cond_21

    iget-boolean v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRequestRender:Z

    if-nez v2, :cond_6

    iget v2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderMode:I

    if-eq v2, v1, :cond_6

    :cond_21
    move v0, v1

    .line 646
    goto :goto_6
.end method


# virtual methods
.method public getRenderMode()I
    .registers 2

    .prologue
    .line 662
    monitor-enter p0

    .line 663
    :try_start_1
    iget v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderMode:I

    monitor-exit p0

    return v0

    .line 662
    :catchall_5
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public onPause()V
    .registers 2

    .prologue
    .line 689
    monitor-enter p0

    .line 690
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mPaused:Z

    .line 689
    monitor-exit p0

    .line 692
    return-void

    .line 689
    :catchall_6
    move-exception v0

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public onResume()V
    .registers 2

    .prologue
    .line 695
    monitor-enter p0

    .line 696
    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mPaused:Z

    .line 697
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 695
    monitor-exit p0

    .line 699
    return-void

    .line 695
    :catchall_9
    move-exception v0

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_9

    throw v0
.end method

.method public onWindowResize(II)V
    .registers 4
    .param p1, "w"    # I
    .param p2, "h"    # I

    .prologue
    .line 702
    monitor-enter p0

    .line 703
    :try_start_1
    iput p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mWidth:I

    .line 704
    iput p2, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mHeight:I

    .line 705
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mSizeChanged:Z

    .line 706
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 702
    monitor-exit p0

    .line 708
    return-void

    .line 702
    :catchall_d
    move-exception v0

    monitor-exit p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_d

    throw v0
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 731
    monitor-enter p0

    .line 732
    :try_start_1
    iget-object v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mEventQueue:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 731
    monitor-exit p0

    .line 734
    return-void

    .line 731
    :catchall_8
    move-exception v0

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_8

    throw v0
.end method

.method public requestExitAndWait()V
    .registers 3

    .prologue
    .line 713
    monitor-enter p0

    .line 714
    const/4 v1, 0x1

    :try_start_2
    iput-boolean v1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mDone:Z

    .line 715
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 713
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_c

    .line 718
    :try_start_8
    invoke-virtual {p0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->join()V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_b} :catch_f

    .line 722
    :goto_b
    return-void

    .line 713
    :catchall_c
    move-exception v1

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v1

    .line 719
    :catch_f
    move-exception v0

    .line 720
    .local v0, "ex":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_b
.end method

.method public requestRender()V
    .registers 2

    .prologue
    .line 668
    monitor-enter p0

    .line 669
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRequestRender:Z

    .line 670
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 668
    monitor-exit p0

    .line 672
    return-void

    .line 668
    :catchall_9
    move-exception v0

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_9

    throw v0
.end method

.method public run()V
    .registers 4

    .prologue
    .line 545
    :try_start_0
    invoke-static {}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$0()Ljava/util/concurrent/Semaphore;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_7} :catch_12
    .catchall {:try_start_0 .. :try_end_7} :catchall_24

    .line 549
    :try_start_7
    invoke-direct {p0}, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->guardedRun()V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_a} :catch_1b
    .catchall {:try_start_7 .. :try_end_a} :catchall_24

    .line 553
    invoke-static {}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$0()Ljava/util/concurrent/Semaphore;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 555
    :goto_11
    return-void

    .line 546
    :catch_12
    move-exception v0

    .line 553
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$0()Ljava/util/concurrent/Semaphore;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    goto :goto_11

    .line 550
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catch_1b
    move-exception v1

    .line 553
    invoke-static {}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$0()Ljava/util/concurrent/Semaphore;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    goto :goto_11

    .line 552
    :catchall_24
    move-exception v1

    .line 553
    invoke-static {}, Lorg/anddev/andengine/opengl/view/GLSurfaceView;->access$0()Ljava/util/concurrent/Semaphore;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    .line 554
    throw v1
.end method

.method public setRenderMode(I)V
    .registers 4
    .param p1, "renderMode"    # I

    .prologue
    const/4 v0, 0x1

    .line 650
    if-ltz p1, :cond_5

    if-le p1, v0, :cond_d

    .line 651
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "renderMode"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 653
    :cond_d
    monitor-enter p0

    .line 654
    :try_start_e
    iput p1, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mRenderMode:I

    .line 655
    if-ne p1, v0, :cond_15

    .line 656
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 653
    :cond_15
    monitor-exit p0

    .line 659
    return-void

    .line 653
    :catchall_17
    move-exception v0

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_17

    throw v0
.end method

.method public surfaceCreated()V
    .registers 2

    .prologue
    .line 675
    monitor-enter p0

    .line 676
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 677
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 675
    monitor-exit p0

    .line 679
    return-void

    .line 675
    :catchall_9
    move-exception v0

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_9

    throw v0
.end method

.method public surfaceDestroyed()V
    .registers 2

    .prologue
    .line 682
    monitor-enter p0

    .line 683
    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lorg/anddev/andengine/opengl/view/GLSurfaceView$GLThread;->mHasSurface:Z

    .line 684
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 682
    monitor-exit p0

    .line 686
    return-void

    .line 682
    :catchall_9
    move-exception v0

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_9

    throw v0
.end method

###### Class org.anddev.andengine.opengl.view.GLSurfaceView.Renderer (org.anddev.andengine.opengl.view.GLSurfaceView$Renderer)
.class public interface abstract Lorg/anddev/andengine/opengl/view/GLSurfaceView$Renderer;
.super Ljava/lang/Object;
.source "GLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/anddev/andengine/opengl/view/GLSurfaceView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Renderer"
.end annotation


# virtual methods
.method public abstract onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
.end method

.method public abstract onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
.end method

.method public abstract onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
.end method
