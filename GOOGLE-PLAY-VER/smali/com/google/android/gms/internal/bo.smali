###### Class com.google.android.gms.internal.bo (com.google.android.gms.internal.bo)
.class public final Lcom/google/android/gms/internal/bo;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/bo$a;
    }
.end annotation


# instance fields
.field private final gP:Landroid/widget/MediaController;

.field private final gQ:Lcom/google/android/gms/internal/bo$a;

.field private final gR:Landroid/widget/VideoView;

.field private gS:J

.field private gT:Ljava/lang/String;

.field private final gu:Lcom/google/android/gms/internal/cv;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/cv;)V
    .registers 6

    const/4 v2, -0x1

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/google/android/gms/internal/bo;->gu:Lcom/google/android/gms/internal/cv;

    new-instance v0, Landroid/widget/VideoView;

    invoke-direct {v0, p1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x11

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget-object v1, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/bo;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/MediaController;

    invoke-direct {v0, p1}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bo;->gP:Landroid/widget/MediaController;

    new-instance v0, Lcom/google/android/gms/internal/bo$a;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/bo$a;-><init>(Lcom/google/android/gms/internal/bo;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bo;->gQ:Lcom/google/android/gms/internal/bo$a;

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gQ:Lcom/google/android/gms/internal/bo$a;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bo$a;->ah()V

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0, p0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0, p0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0, p0}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    return-void
.end method

.method private static a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-static {p0, p1, v0}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    if-nez p2, :cond_1d

    const/4 v0, 0x1

    :goto_3
    new-instance v2, Ljava/util/HashMap;

    if-eqz v0, :cond_1f

    const/4 v1, 0x2

    :goto_8
    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    const-string v1, "what"

    invoke-virtual {v2, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v0, :cond_17

    const-string v0, "extra"

    invoke-virtual {v2, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17
    const-string v0, "error"

    invoke-static {p0, v0, v2}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/util/Map;)V

    return-void

    :cond_1d
    const/4 v0, 0x0

    goto :goto_3

    :cond_1f
    const/4 v1, 0x3

    goto :goto_8
.end method

.method private static a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {v0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cv;",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "event"

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "onVideoEvent"

    invoke-virtual {p0, v0, p2}, Lcom/google/android/gms/internal/cv;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public af()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gT:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/google/android/gms/internal/bo;->gT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    :goto_f
    return-void

    :cond_10
    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gu:Lcom/google/android/gms/internal/cv;

    const-string v1, "no_src"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f
.end method

.method public ag()V
    .registers 7

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/google/android/gms/internal/bo;->gS:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_20

    long-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/google/android/gms/internal/bo;->gu:Lcom/google/android/gms/internal/cv;

    const-string v4, "timeupdate"

    const-string v5, "time"

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v4, v5, v2}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-wide v0, p0, Lcom/google/android/gms/internal/bo;->gS:J

    :cond_20
    return-void
.end method

.method public b(Landroid/view/MotionEvent;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public destroy()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gQ:Lcom/google/android/gms/internal/bo$a;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bo$a;->cancel()V

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    return-void
.end method

.method public i(Z)V
    .registers 4

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/google/android/gms/internal/bo;->gP:Landroid/widget/MediaController;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    :goto_9
    return-void

    :cond_a
    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gP:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    goto :goto_9
.end method

.method public n(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/bo;->gT:Ljava/lang/String;

    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4
    .param p1, "mediaPlayer"    # Landroid/media/MediaPlayer;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gu:Lcom/google/android/gms/internal/cv;

    const-string v1, "ended"

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;)V

    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 7
    .param p1, "mediaPlayer"    # Landroid/media/MediaPlayer;
    .param p2, "what"    # I
    .param p3, "extra"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gu:Lcom/google/android/gms/internal/cv;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 6
    .param p1, "mediaPlayer"    # Landroid/media/MediaPlayer;

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getDuration()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/google/android/gms/internal/bo;->gu:Lcom/google/android/gms/internal/cv;

    const-string v2, "canplaythrough"

    const-string v3, "duration"

    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v3, v0}, Lcom/google/android/gms/internal/bo;->a(Lcom/google/android/gms/internal/cv;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public pause()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    return-void
.end method

.method public play()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    return-void
.end method

.method public seekTo(I)V
    .registers 3
    .param p1, "timeInMilliseconds"    # I

    .prologue
    iget-object v0, p0, Lcom/google/android/gms/internal/bo;->gR:Landroid/widget/VideoView;

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    return-void
.end method

###### Class com.google.android.gms.internal.bo.a (com.google.android.gms.internal.bo$a)
.class final Lcom/google/android/gms/internal/bo$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/bo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# instance fields
.field private final ep:Ljava/lang/Runnable;

.field private volatile gU:Z


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/bo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bo$a;->gU:Z

    new-instance v0, Lcom/google/android/gms/internal/bo$a$1;

    invoke-direct {v0, p0, p1}, Lcom/google/android/gms/internal/bo$a$1;-><init>(Lcom/google/android/gms/internal/bo$a;Lcom/google/android/gms/internal/bo;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bo$a;->ep:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/bo$a;)Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/bo$a;->gU:Z

    return v0
.end method


# virtual methods
.method public ah()V
    .registers 5

    sget-object v0, Lcom/google/android/gms/internal/cr;->iE:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/gms/internal/bo$a;->ep:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public cancel()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/bo$a;->gU:Z

    sget-object v0, Lcom/google/android/gms/internal/cr;->iE:Landroid/os/Handler;

    iget-object v1, p0, Lcom/google/android/gms/internal/bo$a;->ep:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.google.android.gms.internal.bo.a.AnonymousClass1 (com.google.android.gms.internal.bo$a$1)
.class Lcom/google/android/gms/internal/bo$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/gms/internal/bo$a;-><init>(Lcom/google/android/gms/internal/bo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final gV:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/google/android/gms/internal/bo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic gW:Lcom/google/android/gms/internal/bo;

.field final synthetic gX:Lcom/google/android/gms/internal/bo$a;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/bo$a;Lcom/google/android/gms/internal/bo;)V
    .registers 5

    iput-object p1, p0, Lcom/google/android/gms/internal/bo$a$1;->gX:Lcom/google/android/gms/internal/bo$a;

    iput-object p2, p0, Lcom/google/android/gms/internal/bo$a$1;->gW:Lcom/google/android/gms/internal/bo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lcom/google/android/gms/internal/bo$a$1;->gW:Lcom/google/android/gms/internal/bo;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/bo$a$1;->gV:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/bo$a$1;->gV:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/bo;

    iget-object v1, p0, Lcom/google/android/gms/internal/bo$a$1;->gX:Lcom/google/android/gms/internal/bo$a;

    invoke-static {v1}, Lcom/google/android/gms/internal/bo$a;->a(Lcom/google/android/gms/internal/bo$a;)Z

    move-result v1

    if-nez v1, :cond_1a

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bo;->ag()V

    iget-object v0, p0, Lcom/google/android/gms/internal/bo$a$1;->gX:Lcom/google/android/gms/internal/bo$a;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/bo$a;->ah()V

    :cond_1a
    return-void
.end method
