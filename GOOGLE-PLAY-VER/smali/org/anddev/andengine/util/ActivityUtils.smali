###### Class org.anddev.andengine.util.ActivityUtils (org.anddev.andengine.util.ActivityUtils)
.class public Lorg/anddev/andengine/util/ActivityUtils;
.super Ljava/lang/Object;
.source "ActivityUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static doAsync(Landroid/content/Context;IILjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;)V
    .registers 12
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitleResID"    # I
    .param p2, "pMessageResID"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "II",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;)V"
        }
    .end annotation

    .prologue
    .line 73
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;IILjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V

    .line 74
    return-void
.end method

.method public static doAsync(Landroid/content/Context;IILjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
    .registers 13
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitleResID"    # I
    .param p2, "pMessageResID"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "II",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 89
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    .local p5, "pExceptionCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<Ljava/lang/Exception;>;"
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v6}, Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;IILjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V

    .line 90
    return-void
.end method

.method public static doAsync(Landroid/content/Context;IILjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V
    .registers 14
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitleResID"    # I
    .param p2, "pMessageResID"    # I
    .param p6, "pCancelable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "II",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<",
            "Ljava/lang/Exception;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 97
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    .local p5, "pExceptionCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<Ljava/lang/Exception;>;"
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object v0, p0

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    invoke-static/range {v0 .. v6}, Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V

    .line 98
    return-void
.end method

.method public static doAsync(Landroid/content/Context;IILjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Z)V
    .registers 13
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitleResID"    # I
    .param p2, "pMessageResID"    # I
    .param p5, "pCancelable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "II",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;Z)V"
        }
    .end annotation

    .prologue
    .line 81
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;IILjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V

    .line 82
    return-void
.end method

.method public static doAsync(Landroid/content/Context;IILorg/anddev/andengine/util/AsyncCallable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
    .registers 9
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitleResID"    # I
    .param p2, "pMessageResID"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "II",
            "Lorg/anddev/andengine/util/AsyncCallable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 226
    .local p3, "pAsyncCallable":Lorg/anddev/andengine/util/AsyncCallable;, "Lorg/anddev/andengine/util/AsyncCallable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    .local p5, "pExceptionCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<Ljava/lang/Exception;>;"
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v1, v2}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/app/ProgressDialog;

    move-result-object v0

    .line 227
    .local v0, "pd":Landroid/app/ProgressDialog;
    new-instance v1, Lorg/anddev/andengine/util/ActivityUtils$3;

    invoke-direct {v1, v0, p4}, Lorg/anddev/andengine/util/ActivityUtils$3;-><init>(Landroid/app/ProgressDialog;Lorg/anddev/andengine/util/Callback;)V

    invoke-interface {p3, v1, p5}, Lorg/anddev/andengine/util/AsyncCallable;->call(Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V

    .line 240
    return-void
.end method

.method public static doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;)V
    .registers 12
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitle"    # Ljava/lang/CharSequence;
    .param p2, "pMessage"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;)V"
        }
    .end annotation

    .prologue
    .line 77
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V

    .line 78
    return-void
.end method

.method public static doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
    .registers 13
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitle"    # Ljava/lang/CharSequence;
    .param p2, "pMessage"    # Ljava/lang/CharSequence;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 93
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    .local p5, "pExceptionCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<Ljava/lang/Exception;>;"
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v6}, Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V

    .line 94
    return-void
.end method

.method public static doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V
    .registers 15
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitle"    # Ljava/lang/CharSequence;
    .param p2, "pMessage"    # Ljava/lang/CharSequence;
    .param p6, "pCancelable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<",
            "Ljava/lang/Exception;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 101
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    .local p5, "pExceptionCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<Ljava/lang/Exception;>;"
    new-instance v0, Lorg/anddev/andengine/util/ActivityUtils$1;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p6

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lorg/anddev/andengine/util/ActivityUtils$1;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V

    .line 154
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/util/ActivityUtils$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 155
    return-void
.end method

.method public static doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Z)V
    .registers 13
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitle"    # Ljava/lang/CharSequence;
    .param p2, "pMessage"    # Ljava/lang/CharSequence;
    .param p5, "pCancelable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            "Ljava/util/concurrent/Callable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;Z)V"
        }
    .end annotation

    .prologue
    .line 85
    .local p3, "pCallable":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    .local p4, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V

    .line 86
    return-void
.end method

.method public static doProgressAsync(Landroid/content/Context;ILorg/anddev/andengine/util/progress/ProgressCallable;Lorg/anddev/andengine/util/Callback;)V
    .registers 5
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitleResID"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "I",
            "Lorg/anddev/andengine/util/progress/ProgressCallable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;)V"
        }
    .end annotation

    .prologue
    .line 158
    .local p2, "pCallable":Lorg/anddev/andengine/util/progress/ProgressCallable;, "Lorg/anddev/andengine/util/progress/ProgressCallable<TT;>;"
    .local p3, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lorg/anddev/andengine/util/ActivityUtils;->doProgressAsync(Landroid/content/Context;ILorg/anddev/andengine/util/progress/ProgressCallable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V

    .line 159
    return-void
.end method

.method public static doProgressAsync(Landroid/content/Context;ILorg/anddev/andengine/util/progress/ProgressCallable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
    .registers 11
    .param p0, "pContext"    # Landroid/content/Context;
    .param p1, "pTitleResID"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "I",
            "Lorg/anddev/andengine/util/progress/ProgressCallable",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<TT;>;",
            "Lorg/anddev/andengine/util/Callback",
            "<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 162
    .local p2, "pCallable":Lorg/anddev/andengine/util/progress/ProgressCallable;, "Lorg/anddev/andengine/util/progress/ProgressCallable<TT;>;"
    .local p3, "pCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<TT;>;"
    .local p4, "pExceptionCallback":Lorg/anddev/andengine/util/Callback;, "Lorg/anddev/andengine/util/Callback<Ljava/lang/Exception;>;"
    new-instance v0, Lorg/anddev/andengine/util/ActivityUtils$2;

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/anddev/andengine/util/ActivityUtils$2;-><init>(Landroid/content/Context;ILorg/anddev/andengine/util/progress/ProgressCallable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V

    .line 222
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/util/ActivityUtils$2;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 223
    return-void
.end method

.method public static keepScreenOn(Landroid/app/Activity;)V
    .registers 3
    .param p0, "pActivity"    # Landroid/app/Activity;

    .prologue
    .line 69
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 70
    return-void
.end method

.method public static requestFullscreen(Landroid/app/Activity;)V
    .registers 3
    .param p0, "pActivity"    # Landroid/app/Activity;

    .prologue
    .line 51
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 52
    .local v0, "window":Landroid/view/Window;
    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 53
    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 54
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z

    .line 55
    return-void
.end method

.method public static setScreenBrightness(Landroid/app/Activity;F)V
    .registers 4
    .param p0, "pActivity"    # Landroid/app/Activity;
    .param p1, "pScreenBrightness"    # F

    .prologue
    .line 62
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 63
    .local v0, "window":Landroid/view/Window;
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 64
    .local v1, "windowLayoutParams":Landroid/view/WindowManager$LayoutParams;
    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 65
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 66
    return-void
.end method

###### Class org.anddev.andengine.util.ActivityUtils.AnonymousClass1 (org.anddev.andengine.util.ActivityUtils$1)
.class Lorg/anddev/andengine/util/ActivityUtils$1;
.super Landroid/os/AsyncTask;
.source "ActivityUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "TT;>;"
    }
.end annotation


# instance fields
.field private mException:Ljava/lang/Exception;

.field private mPD:Landroid/app/ProgressDialog;

.field private final synthetic val$pCallable:Ljava/util/concurrent/Callable;

.field private final synthetic val$pCallback:Lorg/anddev/andengine/util/Callback;

.field private final synthetic val$pCancelable:Z

.field private final synthetic val$pContext:Landroid/content/Context;

.field private final synthetic val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

.field private final synthetic val$pMessage:Ljava/lang/CharSequence;

.field private final synthetic val$pTitle:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLjava/util/concurrent/Callable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
    .registers 9

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pContext:Landroid/content/Context;

    iput-object p2, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pTitle:Ljava/lang/CharSequence;

    iput-object p3, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pMessage:Ljava/lang/CharSequence;

    iput-boolean p4, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pCancelable:Z

    iput-object p5, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pCallable:Ljava/util/concurrent/Callable;

    iput-object p6, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    iput-object p7, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    .line 101
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 103
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mException:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/ActivityUtils$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Object;
    .registers 4
    .param p1, "params"    # [Ljava/lang/Void;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")TT;"
        }
    .end annotation

    .prologue
    .line 123
    :try_start_0
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pCallable:Ljava/util/concurrent/Callable;

    invoke-interface {v1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_7

    move-result-object v1

    .line 127
    :goto_6
    return-object v1

    .line 124
    :catch_7
    move-exception v0

    .line 125
    .local v0, "e":Ljava/lang/Exception;
    iput-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mException:Ljava/lang/Exception;

    .line 127
    const/4 v1, 0x0

    goto :goto_6
.end method

.method public onPostExecute(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 133
    .local p1, "result":Ljava/lang/Object;, "TT;"
    :try_start_0
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mPD:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_1f

    .line 138
    :goto_5
    invoke-virtual {p0}, Lorg/anddev/andengine/util/ActivityUtils$1;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 139
    new-instance v1, Lorg/anddev/andengine/ui/activity/BaseActivity$CancelledException;

    invoke-direct {v1}, Lorg/anddev/andengine/ui/activity/BaseActivity$CancelledException;-><init>()V

    iput-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mException:Ljava/lang/Exception;

    .line 142
    :cond_12
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mException:Ljava/lang/Exception;

    if-nez v1, :cond_26

    .line 143
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    invoke-interface {v1, p1}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    .line 152
    :goto_1b
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 153
    return-void

    .line 134
    :catch_1f
    move-exception v0

    .line 135
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "Error"

    invoke-static {v1, v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5

    .line 145
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_26
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    if-nez v1, :cond_32

    .line 146
    const-string v1, "Error"

    iget-object v2, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mException:Ljava/lang/Exception;

    invoke-static {v1, v2}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b

    .line 148
    :cond_32
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    iget-object v2, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mException:Ljava/lang/Exception;

    invoke-interface {v1, v2}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    goto :goto_1b
.end method

.method public onPreExecute()V
    .registers 6

    .prologue
    .line 107
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pContext:Landroid/content/Context;

    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pTitle:Ljava/lang/CharSequence;

    iget-object v2, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pMessage:Ljava/lang/CharSequence;

    const/4 v3, 0x1

    iget-boolean v4, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pCancelable:Z

    invoke-static {v0, v1, v2, v3, v4}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mPD:Landroid/app/ProgressDialog;

    .line 108
    iget-boolean v0, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pCancelable:Z

    if-eqz v0, :cond_1f

    .line 109
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->mPD:Landroid/app/ProgressDialog;

    new-instance v1, Lorg/anddev/andengine/util/ActivityUtils$1$1;

    iget-object v2, p0, Lorg/anddev/andengine/util/ActivityUtils$1;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    invoke-direct {v1, p0, v2}, Lorg/anddev/andengine/util/ActivityUtils$1$1;-><init>(Lorg/anddev/andengine/util/ActivityUtils$1;Lorg/anddev/andengine/util/Callback;)V

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 117
    :cond_1f
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 118
    return-void
.end method

###### Class org.anddev.andengine.util.ActivityUtils.AnonymousClass1.DialogInterfaceOnCancelListenerC00971 (org.anddev.andengine.util.ActivityUtils$1$1)
.class Lorg/anddev/andengine/util/ActivityUtils$1$1;
.super Ljava/lang/Object;
.source "ActivityUtils.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/ActivityUtils$1;->onPreExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/anddev/andengine/util/ActivityUtils$1;

.field private final synthetic val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;


# direct methods
.method constructor <init>(Lorg/anddev/andengine/util/ActivityUtils$1;Lorg/anddev/andengine/util/Callback;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/ActivityUtils$1$1;->this$1:Lorg/anddev/andengine/util/ActivityUtils$1;

    iput-object p2, p0, Lorg/anddev/andengine/util/ActivityUtils$1$1;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 4
    .param p1, "pDialogInterface"    # Landroid/content/DialogInterface;

    .prologue
    .line 112
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$1$1;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    new-instance v1, Lorg/anddev/andengine/ui/activity/BaseActivity$CancelledException;

    invoke-direct {v1}, Lorg/anddev/andengine/ui/activity/BaseActivity$CancelledException;-><init>()V

    invoke-interface {v0, v1}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    .line 113
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 114
    return-void
.end method

###### Class org.anddev.andengine.util.ActivityUtils.AnonymousClass2 (org.anddev.andengine.util.ActivityUtils$2)
.class Lorg/anddev/andengine/util/ActivityUtils$2;
.super Landroid/os/AsyncTask;
.source "ActivityUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/ActivityUtils;->doProgressAsync(Landroid/content/Context;ILorg/anddev/andengine/util/progress/ProgressCallable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Integer;",
        "TT;>;"
    }
.end annotation


# instance fields
.field private mException:Ljava/lang/Exception;

.field private mPD:Landroid/app/ProgressDialog;

.field private final synthetic val$pCallable:Lorg/anddev/andengine/util/progress/ProgressCallable;

.field private final synthetic val$pCallback:Lorg/anddev/andengine/util/Callback;

.field private final synthetic val$pContext:Landroid/content/Context;

.field private final synthetic val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

.field private final synthetic val$pTitleResID:I


# direct methods
.method constructor <init>(Landroid/content/Context;ILorg/anddev/andengine/util/progress/ProgressCallable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
    .registers 7

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pContext:Landroid/content/Context;

    iput p2, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pTitleResID:I

    iput-object p3, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pCallable:Lorg/anddev/andengine/util/progress/ProgressCallable;

    iput-object p4, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    iput-object p5, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    .line 162
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 164
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mException:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/ActivityUtils$2;->doInBackground([Ljava/lang/Void;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Object;
    .registers 5
    .param p1, "params"    # [Ljava/lang/Void;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")TT;"
        }
    .end annotation

    .prologue
    .line 180
    :try_start_0
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pCallable:Lorg/anddev/andengine/util/progress/ProgressCallable;

    new-instance v2, Lorg/anddev/andengine/util/ActivityUtils$2$1;

    invoke-direct {v2, p0}, Lorg/anddev/andengine/util/ActivityUtils$2$1;-><init>(Lorg/anddev/andengine/util/ActivityUtils$2;)V

    invoke-interface {v1, v2}, Lorg/anddev/andengine/util/progress/ProgressCallable;->call(Lorg/anddev/andengine/util/progress/IProgressListener;)Ljava/lang/Object;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_c

    move-result-object v1

    .line 189
    :goto_b
    return-object v1

    .line 186
    :catch_c
    move-exception v0

    .line 187
    .local v0, "e":Ljava/lang/Exception;
    iput-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mException:Ljava/lang/Exception;

    .line 189
    const/4 v1, 0x0

    goto :goto_b
.end method

.method public onPostExecute(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 200
    .local p1, "result":Ljava/lang/Object;, "TT;"
    :try_start_0
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_1f

    .line 206
    :goto_5
    invoke-virtual {p0}, Lorg/anddev/andengine/util/ActivityUtils$2;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 207
    new-instance v1, Lorg/anddev/andengine/ui/activity/BaseActivity$CancelledException;

    invoke-direct {v1}, Lorg/anddev/andengine/ui/activity/BaseActivity$CancelledException;-><init>()V

    iput-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mException:Ljava/lang/Exception;

    .line 210
    :cond_12
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mException:Ljava/lang/Exception;

    if-nez v1, :cond_26

    .line 211
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    invoke-interface {v1, p1}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    .line 220
    :goto_1b
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 221
    return-void

    .line 201
    :catch_1f
    move-exception v0

    .line 202
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "Error"

    invoke-static {v1, v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5

    .line 213
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_26
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    if-nez v1, :cond_32

    .line 214
    const-string v1, "Error"

    iget-object v2, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mException:Ljava/lang/Exception;

    invoke-static {v1, v2}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b

    .line 216
    :cond_32
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pExceptionCallback:Lorg/anddev/andengine/util/Callback;

    iget-object v2, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mException:Ljava/lang/Exception;

    invoke-interface {v1, v2}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    goto :goto_1b
.end method

.method public onPreExecute()V
    .registers 3

    .prologue
    .line 168
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    .line 169
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    iget v1, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->val$pTitleResID:I

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(I)V

    .line 170
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    const v1, 0x108004e

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIcon(I)V

    .line 171
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 172
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 173
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 174
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 175
    return-void
.end method

.method public varargs onProgressUpdate([Ljava/lang/Integer;)V
    .registers 4
    .param p1, "values"    # [Ljava/lang/Integer;

    .prologue
    .line 194
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2;->mPD:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    .line 195
    return-void
.end method

.method public bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .registers 2

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lorg/anddev/andengine/util/ActivityUtils$2;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method

###### Class org.anddev.andengine.util.ActivityUtils.AnonymousClass2.AnonymousClass1 (org.anddev.andengine.util.ActivityUtils$2$1)
.class Lorg/anddev/andengine/util/ActivityUtils$2$1;
.super Ljava/lang/Object;
.source "ActivityUtils.java"

# interfaces
.implements Lorg/anddev/andengine/util/progress/IProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/ActivityUtils$2;->doInBackground([Ljava/lang/Void;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/anddev/andengine/util/ActivityUtils$2;


# direct methods
.method constructor <init>(Lorg/anddev/andengine/util/ActivityUtils$2;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/ActivityUtils$2$1;->this$1:Lorg/anddev/andengine/util/ActivityUtils$2;

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(I)V
    .registers 6
    .param p1, "pProgress"    # I

    .prologue
    .line 183
    iget-object v0, p0, Lorg/anddev/andengine/util/ActivityUtils$2$1;->this$1:Lorg/anddev/andengine/util/ActivityUtils$2;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Integer;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lorg/anddev/andengine/util/ActivityUtils$2;->onProgressUpdate([Ljava/lang/Integer;)V

    .line 184
    return-void
.end method

###### Class org.anddev.andengine.util.ActivityUtils.AnonymousClass3 (org.anddev.andengine.util.ActivityUtils$3)
.class Lorg/anddev/andengine/util/ActivityUtils$3;
.super Ljava/lang/Object;
.source "ActivityUtils.java"

# interfaces
.implements Lorg/anddev/andengine/util/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/ActivityUtils;->doAsync(Landroid/content/Context;IILorg/anddev/andengine/util/AsyncCallable;Lorg/anddev/andengine/util/Callback;Lorg/anddev/andengine/util/Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/anddev/andengine/util/Callback",
        "<TT;>;"
    }
.end annotation


# instance fields
.field private final synthetic val$pCallback:Lorg/anddev/andengine/util/Callback;

.field private final synthetic val$pd:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Landroid/app/ProgressDialog;Lorg/anddev/andengine/util/Callback;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/ActivityUtils$3;->val$pd:Landroid/app/ProgressDialog;

    iput-object p2, p0, Lorg/anddev/andengine/util/ActivityUtils$3;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallback(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 231
    .local p1, "result":Ljava/lang/Object;, "TT;"
    :try_start_0
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$3;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_b

    .line 237
    :goto_5
    iget-object v1, p0, Lorg/anddev/andengine/util/ActivityUtils$3;->val$pCallback:Lorg/anddev/andengine/util/Callback;

    invoke-interface {v1, p1}, Lorg/anddev/andengine/util/Callback;->onCallback(Ljava/lang/Object;)V

    .line 238
    return-void

    .line 232
    :catch_b
    move-exception v0

    .line 233
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "Error"

    invoke-static {v1, v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method
