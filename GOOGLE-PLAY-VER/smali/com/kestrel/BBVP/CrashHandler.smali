###### Class com.kestrel.BBVP.CrashHandler (com.kestrel.BBVP.CrashHandler)
.class public Lcom/kestrel/BBVP/CrashHandler;
.super Ljava/lang/Object;
.source "CrashHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static INSTANCE:Lcom/kestrel/BBVP/CrashHandler; = null

.field public static final TAG:Ljava/lang/String; = "CrashHandler"


# instance fields
.field private formatter:Ljava/text/DateFormat;

.field private infos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mDefaultHandler:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 39
    new-instance v0, Lcom/kestrel/BBVP/CrashHandler;

    invoke-direct {v0}, Lcom/kestrel/BBVP/CrashHandler;-><init>()V

    sput-object v0, Lcom/kestrel/BBVP/CrashHandler;->INSTANCE:Lcom/kestrel/BBVP/CrashHandler;

    .line 32
    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/kestrel/BBVP/CrashHandler;->infos:Ljava/util/Map;

    .line 46
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd-HH-mm-ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/kestrel/BBVP/CrashHandler;->formatter:Ljava/text/DateFormat;

    .line 50
    return-void
.end method

.method static synthetic access$0(Lcom/kestrel/BBVP/CrashHandler;)Landroid/content/Context;
    .registers 2

    .prologue
    .line 41
    iget-object v0, p0, Lcom/kestrel/BBVP/CrashHandler;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public static getInstance()Lcom/kestrel/BBVP/CrashHandler;
    .registers 1

    .prologue
    .line 54
    sget-object v0, Lcom/kestrel/BBVP/CrashHandler;->INSTANCE:Lcom/kestrel/BBVP/CrashHandler;

    return-object v0
.end method

.method private handleException(Ljava/lang/Throwable;)Z
    .registers 3
    .param p1, "ex"    # Ljava/lang/Throwable;

    .prologue
    .line 97
    if-nez p1, :cond_4

    .line 98
    const/4 v0, 0x0

    .line 109
    :goto_3
    return v0

    .line 101
    :cond_4
    new-instance v0, Lcom/kestrel/BBVP/CrashHandler$1;

    invoke-direct {v0, p0}, Lcom/kestrel/BBVP/CrashHandler$1;-><init>(Lcom/kestrel/BBVP/CrashHandler;)V

    .line 108
    invoke-virtual {v0}, Lcom/kestrel/BBVP/CrashHandler$1;->start()V

    .line 109
    const/4 v0, 0x1

    goto :goto_3
.end method


# virtual methods
.method public init(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 63
    iput-object p1, p0, Lcom/kestrel/BBVP/CrashHandler;->mContext:Landroid/content/Context;

    .line 65
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/CrashHandler;->mDefaultHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 67
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 68
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 6
    .param p1, "thread"    # Ljava/lang/Thread;
    .param p2, "ex"    # Ljava/lang/Throwable;

    .prologue
    .line 75
    invoke-direct {p0, p2}, Lcom/kestrel/BBVP/CrashHandler;->handleException(Ljava/lang/Throwable;)Z

    move-result v1

    if-nez v1, :cond_10

    iget-object v1, p0, Lcom/kestrel/BBVP/CrashHandler;->mDefaultHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v1, :cond_10

    .line 77
    iget-object v1, p0, Lcom/kestrel/BBVP/CrashHandler;->mDefaultHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v1, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 88
    :goto_f
    return-void

    .line 80
    :cond_10
    const-wide/16 v1, 0xbb8

    :try_start_12
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_15
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_15} :catch_21

    .line 85
    :goto_15
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V

    .line 86
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    goto :goto_f

    .line 81
    :catch_21
    move-exception v0

    .line 82
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v1, "CrashHandler"

    const-string v2, "error : "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_15
.end method

###### Class com.kestrel.BBVP.CrashHandler.AnonymousClass1 (com.kestrel.BBVP.CrashHandler$1)
.class Lcom/kestrel/BBVP/CrashHandler$1;
.super Ljava/lang/Thread;
.source "CrashHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/CrashHandler;->handleException(Ljava/lang/Throwable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/CrashHandler;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/CrashHandler;)V
    .registers 2

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/CrashHandler$1;->this$0:Lcom/kestrel/BBVP/CrashHandler;

    .line 101
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 104
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 105
    iget-object v0, p0, Lcom/kestrel/BBVP/CrashHandler$1;->this$0:Lcom/kestrel/BBVP/CrashHandler;

    invoke-static {v0}, Lcom/kestrel/BBVP/CrashHandler;->access$0(Lcom/kestrel/BBVP/CrashHandler;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "Data error,Please re-check and re-download the data."

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 106
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 107
    return-void
.end method
