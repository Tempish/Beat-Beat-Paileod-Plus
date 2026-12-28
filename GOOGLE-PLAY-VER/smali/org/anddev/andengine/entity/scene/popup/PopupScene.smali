###### Class org.anddev.andengine.entity.scene.popup.PopupScene (org.anddev.andengine.entity.scene.popup.PopupScene)
.class public Lorg/anddev/andengine/entity/scene/popup/PopupScene;
.super Lorg/anddev/andengine/entity/scene/CameraScene;
.source "PopupScene.java"


# direct methods
.method public constructor <init>(Lorg/anddev/andengine/engine/camera/Camera;Lorg/anddev/andengine/entity/scene/Scene;F)V
    .registers 5
    .param p1, "pCamera"    # Lorg/anddev/andengine/engine/camera/Camera;
    .param p2, "pParentScene"    # Lorg/anddev/andengine/entity/scene/Scene;
    .param p3, "pDurationSeconds"    # F

    .prologue
    .line 30
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/anddev/andengine/entity/scene/popup/PopupScene;-><init>(Lorg/anddev/andengine/engine/camera/Camera;Lorg/anddev/andengine/entity/scene/Scene;FLjava/lang/Runnable;)V

    .line 31
    return-void
.end method

.method public constructor <init>(Lorg/anddev/andengine/engine/camera/Camera;Lorg/anddev/andengine/entity/scene/Scene;FLjava/lang/Runnable;)V
    .registers 7
    .param p1, "pCamera"    # Lorg/anddev/andengine/engine/camera/Camera;
    .param p2, "pParentScene"    # Lorg/anddev/andengine/entity/scene/Scene;
    .param p3, "pDurationSeconds"    # F
    .param p4, "pRunnable"    # Ljava/lang/Runnable;

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1}, Lorg/anddev/andengine/entity/scene/CameraScene;-><init>(Lorg/anddev/andengine/engine/camera/Camera;)V

    .line 35
    invoke-virtual {p0, v0}, Lorg/anddev/andengine/entity/scene/popup/PopupScene;->setBackgroundEnabled(Z)V

    .line 37
    invoke-virtual {p2, p0, v0, v1, v1}, Lorg/anddev/andengine/entity/scene/Scene;->setChildScene(Lorg/anddev/andengine/entity/scene/Scene;ZZZ)V

    .line 39
    new-instance v0, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    new-instance v1, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;

    invoke-direct {v1, p0, p2, p4}, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;-><init>(Lorg/anddev/andengine/entity/scene/popup/PopupScene;Lorg/anddev/andengine/entity/scene/Scene;Ljava/lang/Runnable;)V

    invoke-direct {v0, p3, v1}, Lorg/anddev/andengine/engine/handler/timer/TimerHandler;-><init>(FLorg/anddev/andengine/engine/handler/timer/ITimerCallback;)V

    invoke-virtual {p0, v0}, Lorg/anddev/andengine/entity/scene/popup/PopupScene;->registerUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)V

    .line 49
    return-void
.end method

###### Class org.anddev.andengine.entity.scene.popup.PopupScene.AnonymousClass1 (org.anddev.andengine.entity.scene.popup.PopupScene$1)
.class Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;
.super Ljava/lang/Object;
.source "PopupScene.java"

# interfaces
.implements Lorg/anddev/andengine/engine/handler/timer/ITimerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/entity/scene/popup/PopupScene;-><init>(Lorg/anddev/andengine/engine/camera/Camera;Lorg/anddev/andengine/entity/scene/Scene;FLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/anddev/andengine/entity/scene/popup/PopupScene;

.field private final synthetic val$pParentScene:Lorg/anddev/andengine/entity/scene/Scene;

.field private final synthetic val$pRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lorg/anddev/andengine/entity/scene/popup/PopupScene;Lorg/anddev/andengine/entity/scene/Scene;Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;->this$0:Lorg/anddev/andengine/entity/scene/popup/PopupScene;

    iput-object p2, p0, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;->val$pParentScene:Lorg/anddev/andengine/entity/scene/Scene;

    iput-object p3, p0, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;->val$pRunnable:Ljava/lang/Runnable;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimePassed(Lorg/anddev/andengine/engine/handler/timer/TimerHandler;)V
    .registers 3
    .param p1, "pTimerHandler"    # Lorg/anddev/andengine/engine/handler/timer/TimerHandler;

    .prologue
    .line 42
    iget-object v0, p0, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;->this$0:Lorg/anddev/andengine/entity/scene/popup/PopupScene;

    invoke-virtual {v0, p1}, Lorg/anddev/andengine/entity/scene/popup/PopupScene;->unregisterUpdateHandler(Lorg/anddev/andengine/engine/handler/IUpdateHandler;)Z

    .line 43
    iget-object v0, p0, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;->val$pParentScene:Lorg/anddev/andengine/entity/scene/Scene;

    invoke-virtual {v0}, Lorg/anddev/andengine/entity/scene/Scene;->clearChildScene()V

    .line 44
    iget-object v0, p0, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;->val$pRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_13

    .line 45
    iget-object v0, p0, Lorg/anddev/andengine/entity/scene/popup/PopupScene$1;->val$pRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 47
    :cond_13
    return-void
.end method
