###### Class com.kestrel.BBVP.CrashApplication (com.kestrel.BBVP.CrashApplication)
.class public Lcom/kestrel/BBVP/CrashApplication;
.super Landroid/app/Application;
.source "CrashApplication.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 5
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 3

    .prologue
    .line 8
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 9
    invoke-static {}, Lcom/kestrel/BBVP/CrashHandler;->getInstance()Lcom/kestrel/BBVP/CrashHandler;

    move-result-object v0

    .line 10
    .local v0, "crashHandler":Lcom/kestrel/BBVP/CrashHandler;
    invoke-virtual {p0}, Lcom/kestrel/BBVP/CrashApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/CrashHandler;->init(Landroid/content/Context;)V

    .line 11
    return-void
.end method
