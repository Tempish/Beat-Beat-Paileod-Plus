###### Class org.anddev.andengine.util.BetaUtils (org.anddev.andengine.util.BetaUtils)
.class public Lorg/anddev/andengine/util/BetaUtils;
.super Ljava/lang/Object;
.source "BetaUtils.java"

# interfaces
.implements Lorg/anddev/andengine/util/constants/Constants;


# static fields
.field private static final PREFERENCES_BETAUTILS_ID:Ljava/lang/String; = "preferences.betautils.lastuse"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static finishWhenExpired(Landroid/app/Activity;Ljava/util/GregorianCalendar;II)Z
    .registers 10
    .param p0, "pActivity"    # Landroid/app/Activity;
    .param p1, "pExpirationDate"    # Ljava/util/GregorianCalendar;
    .param p2, "pTitleResourceID"    # I
    .param p3, "pMessageResourceID"    # I

    .prologue
    const/4 v4, 0x0

    .line 52
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, v4

    invoke-static/range {v0 .. v5}, Lorg/anddev/andengine/util/BetaUtils;->finishWhenExpired(Landroid/app/Activity;Ljava/util/GregorianCalendar;IILandroid/content/Intent;Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method public static finishWhenExpired(Landroid/app/Activity;Ljava/util/GregorianCalendar;IILandroid/content/Intent;Landroid/content/Intent;)Z
    .registers 16
    .param p0, "pActivity"    # Landroid/app/Activity;
    .param p1, "pExpirationDate"    # Ljava/util/GregorianCalendar;
    .param p2, "pTitleResourceID"    # I
    .param p3, "pMessageResourceID"    # I
    .param p4, "pOkIntent"    # Landroid/content/Intent;
    .param p5, "pCancelIntent"    # Landroid/content/Intent;

    .prologue
    .line 56
    invoke-static {p0}, Lorg/anddev/andengine/util/SimplePreferences;->getInstance(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 58
    .local v6, "spref":Landroid/content/SharedPreferences;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 59
    .local v4, "now":J
    const-string v7, "preferences.betautils.lastuse"

    const-wide/16 v8, -0x1

    invoke-interface {v6, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 60
    .local v1, "lastuse":J
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v8, "preferences.betautils.lastuse"

    invoke-interface {v7, v8, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 62
    new-instance v3, Ljava/util/GregorianCalendar;

    invoke-direct {v3}, Ljava/util/GregorianCalendar;-><init>()V

    .line 63
    .local v3, "lastuseDate":Ljava/util/GregorianCalendar;
    invoke-virtual {v3, v1, v2}, Ljava/util/GregorianCalendar;->setTimeInMillis(J)V

    .line 65
    invoke-virtual {v3, p1}, Ljava/util/GregorianCalendar;->after(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_62

    .line 66
    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-direct {v7, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 67
    invoke-virtual {v7, p2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 68
    const v8, 0x1080027

    invoke-virtual {v7, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 69
    invoke-virtual {v7, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 71
    .local v0, "alertDialogBuilder":Landroid/app/AlertDialog$Builder;
    const v7, 0x104000a

    new-instance v8, Lorg/anddev/andengine/util/BetaUtils$1;

    invoke-direct {v8, p4, p0}, Lorg/anddev/andengine/util/BetaUtils$1;-><init>(Landroid/content/Intent;Landroid/app/Activity;)V

    invoke-virtual {v0, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 80
    const/high16 v7, 0x1040000

    new-instance v8, Lorg/anddev/andengine/util/BetaUtils$2;

    invoke-direct {v8, p5, p0}, Lorg/anddev/andengine/util/BetaUtils$2;-><init>(Landroid/content/Intent;Landroid/app/Activity;)V

    invoke-virtual {v0, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 89
    invoke-virtual {v7}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/AlertDialog;->show()V

    .line 90
    const/4 v7, 0x1

    .line 92
    .end local v0    # "alertDialogBuilder":Landroid/app/AlertDialog$Builder;
    :goto_61
    return v7

    :cond_62
    const/4 v7, 0x0

    goto :goto_61
.end method

###### Class org.anddev.andengine.util.BetaUtils.AnonymousClass1 (org.anddev.andengine.util.BetaUtils$1)
.class Lorg/anddev/andengine/util/BetaUtils$1;
.super Ljava/lang/Object;
.source "BetaUtils.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/BetaUtils;->finishWhenExpired(Landroid/app/Activity;Ljava/util/GregorianCalendar;IILandroid/content/Intent;Landroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$pActivity:Landroid/app/Activity;

.field private final synthetic val$pOkIntent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/content/Intent;Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/BetaUtils$1;->val$pOkIntent:Landroid/content/Intent;

    iput-object p2, p0, Lorg/anddev/andengine/util/BetaUtils$1;->val$pActivity:Landroid/app/Activity;

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5
    .param p1, "pDialog"    # Landroid/content/DialogInterface;
    .param p2, "pWhich"    # I

    .prologue
    .line 74
    iget-object v0, p0, Lorg/anddev/andengine/util/BetaUtils$1;->val$pOkIntent:Landroid/content/Intent;

    if-eqz v0, :cond_b

    .line 75
    iget-object v0, p0, Lorg/anddev/andengine/util/BetaUtils$1;->val$pActivity:Landroid/app/Activity;

    iget-object v1, p0, Lorg/anddev/andengine/util/BetaUtils$1;->val$pOkIntent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 77
    :cond_b
    iget-object v0, p0, Lorg/anddev/andengine/util/BetaUtils$1;->val$pActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 78
    return-void
.end method

###### Class org.anddev.andengine.util.BetaUtils.AnonymousClass2 (org.anddev.andengine.util.BetaUtils$2)
.class Lorg/anddev/andengine/util/BetaUtils$2;
.super Ljava/lang/Object;
.source "BetaUtils.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/anddev/andengine/util/BetaUtils;->finishWhenExpired(Landroid/app/Activity;Ljava/util/GregorianCalendar;IILandroid/content/Intent;Landroid/content/Intent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$pActivity:Landroid/app/Activity;

.field private final synthetic val$pCancelIntent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/content/Intent;Landroid/app/Activity;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lorg/anddev/andengine/util/BetaUtils$2;->val$pCancelIntent:Landroid/content/Intent;

    iput-object p2, p0, Lorg/anddev/andengine/util/BetaUtils$2;->val$pActivity:Landroid/app/Activity;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5
    .param p1, "pDialog"    # Landroid/content/DialogInterface;
    .param p2, "pWhich"    # I

    .prologue
    .line 83
    iget-object v0, p0, Lorg/anddev/andengine/util/BetaUtils$2;->val$pCancelIntent:Landroid/content/Intent;

    if-eqz v0, :cond_b

    .line 84
    iget-object v0, p0, Lorg/anddev/andengine/util/BetaUtils$2;->val$pActivity:Landroid/app/Activity;

    iget-object v1, p0, Lorg/anddev/andengine/util/BetaUtils$2;->val$pCancelIntent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 86
    :cond_b
    iget-object v0, p0, Lorg/anddev/andengine/util/BetaUtils$2;->val$pActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 87
    return-void
.end method
