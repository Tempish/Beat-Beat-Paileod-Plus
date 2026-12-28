###### Class com.google.android.gms.internal.ho (com.google.android.gms.internal.ho)
.class public Lcom/google/android/gms/internal/ho;
.super Lcom/google/android/gms/internal/dk;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/internal/ho$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/dk",
        "<",
        "Lcom/google/android/gms/internal/hm;",
        ">;"
    }
.end annotation


# instance fields
.field private final CE:I

.field private final gr:Landroid/app/Activity;

.field private final jD:Ljava/lang/String;

.field private final mTheme:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;ILjava/lang/String;I)V
    .registers 8

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/google/android/gms/internal/dk;-><init>(Landroid/content/Context;Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;[Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ho;->gr:Landroid/app/Activity;

    iput p4, p0, Lcom/google/android/gms/internal/ho;->CE:I

    iput-object p5, p0, Lcom/google/android/gms/internal/ho;->jD:Ljava/lang/String;

    iput p6, p0, Lcom/google/android/gms/internal/ho;->mTheme:I

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/ho;)Landroid/app/Activity;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ho;->gr:Landroid/app/Activity;

    return-object v0
.end method

.method private fy()Landroid/os/Bundle;
    .registers 6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "com.google.android.gms.wallet.EXTRA_ENVIRONMENT"

    iget v2, p0, Lcom/google/android/gms/internal/ho;->CE:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "androidPackageName"

    iget-object v2, p0, Lcom/google/android/gms/internal/ho;->gr:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/ho;->jD:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2d

    const-string v1, "com.google.android.gms.wallet.EXTRA_BUYER_ACCOUNT"

    new-instance v2, Landroid/accounts/Account;

    iget-object v3, p0, Lcom/google/android/gms/internal/ho;->jD:Ljava/lang/String;

    const-string v4, "com.google"

    invoke-direct {v2, v3, v4}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_2d
    const-string v1, "com.google.android.gms.wallet.EXTRA_THEME"

    iget v2, p0, Lcom/google/android/gms/internal/ho;->mTheme:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method


# virtual methods
.method protected a(Lcom/google/android/gms/internal/dq;Lcom/google/android/gms/internal/dk$d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const v0, 0x3f0e94

    invoke-interface {p1, p2, v0}, Lcom/google/android/gms/internal/dq;->a(Lcom/google/android/gms/internal/dp;I)V

    return-void
.end method

.method protected am()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.wallet.service.BIND"

    return-object v0
.end method

.method protected an()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.wallet.internal.IOwService"

    return-object v0
.end method

.method protected ay(Landroid/os/IBinder;)Lcom/google/android/gms/internal/hm;
    .registers 3

    invoke-static {p1}, Lcom/google/android/gms/internal/hm$a;->aw(Landroid/os/IBinder;)Lcom/google/android/gms/internal/hm;

    move-result-object v0

    return-object v0
.end method

.method public changeMaskedWallet(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9
    .param p1, "googleTransactionId"    # Ljava/lang/String;
    .param p2, "merchantTransactionId"    # Ljava/lang/String;
    .param p3, "requestCode"    # I

    .prologue
    const/4 v4, 0x0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ho;->fy()Landroid/os/Bundle;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/internal/ho$a;

    invoke-direct {v2, p0, p3}, Lcom/google/android/gms/internal/ho$a;-><init>(Lcom/google/android/gms/internal/ho;I)V

    :try_start_a
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ho;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/hm;

    invoke-interface {v0, p1, p2, v1, v2}, Lcom/google/android/gms/internal/hm;->a(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/google/android/gms/internal/hn;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_13} :catch_14

    :goto_13
    return-void

    :catch_14
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v3, "RemoteException changing masked wallet"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, 0x8

    invoke-virtual {v2, v0, v4, v4}, Lcom/google/android/gms/internal/ho$a;->a(ILcom/google/android/gms/wallet/MaskedWallet;Landroid/os/Bundle;)V

    goto :goto_13
.end method

.method public checkForPreAuthorization(I)V
    .registers 6
    .param p1, "requestCode"    # I

    .prologue
    invoke-direct {p0}, Lcom/google/android/gms/internal/ho;->fy()Landroid/os/Bundle;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/internal/ho$a;

    invoke-direct {v2, p0, p1}, Lcom/google/android/gms/internal/ho$a;-><init>(Lcom/google/android/gms/internal/ho;I)V

    :try_start_9
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ho;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/hm;

    invoke-interface {v0, v1, v2}, Lcom/google/android/gms/internal/hm;->a(Landroid/os/Bundle;Lcom/google/android/gms/internal/hn;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_12} :catch_13

    :goto_12
    return-void

    :catch_13
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v3, "RemoteException during checkForPreAuthorization"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, 0x8

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3}, Lcom/google/android/gms/internal/ho$a;->a(IZLandroid/os/Bundle;)V

    goto :goto_12
.end method

.method public loadFullWallet(Lcom/google/android/gms/wallet/FullWalletRequest;I)V
    .registers 8
    .param p1, "request"    # Lcom/google/android/gms/wallet/FullWalletRequest;
    .param p2, "requestCode"    # I

    .prologue
    const/4 v4, 0x0

    new-instance v1, Lcom/google/android/gms/internal/ho$a;

    invoke-direct {v1, p0, p2}, Lcom/google/android/gms/internal/ho$a;-><init>(Lcom/google/android/gms/internal/ho;I)V

    invoke-direct {p0}, Lcom/google/android/gms/internal/ho;->fy()Landroid/os/Bundle;

    move-result-object v2

    :try_start_a
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ho;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/hm;

    invoke-interface {v0, p1, v2, v1}, Lcom/google/android/gms/internal/hm;->a(Lcom/google/android/gms/wallet/FullWalletRequest;Landroid/os/Bundle;Lcom/google/android/gms/internal/hn;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_13} :catch_14

    :goto_13
    return-void

    :catch_14
    move-exception v0

    const-string v2, "WalletClientImpl"

    const-string v3, "RemoteException getting full wallet"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, 0x8

    invoke-virtual {v1, v0, v4, v4}, Lcom/google/android/gms/internal/ho$a;->a(ILcom/google/android/gms/wallet/FullWallet;Landroid/os/Bundle;)V

    goto :goto_13
.end method

.method public loadMaskedWallet(Lcom/google/android/gms/wallet/MaskedWalletRequest;I)V
    .registers 8
    .param p1, "request"    # Lcom/google/android/gms/wallet/MaskedWalletRequest;
    .param p2, "requestCode"    # I

    .prologue
    const/4 v4, 0x0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ho;->fy()Landroid/os/Bundle;

    move-result-object v1

    new-instance v2, Lcom/google/android/gms/internal/ho$a;

    invoke-direct {v2, p0, p2}, Lcom/google/android/gms/internal/ho$a;-><init>(Lcom/google/android/gms/internal/ho;I)V

    :try_start_a
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ho;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/hm;

    invoke-interface {v0, p1, v1, v2}, Lcom/google/android/gms/internal/hm;->a(Lcom/google/android/gms/wallet/MaskedWalletRequest;Landroid/os/Bundle;Lcom/google/android/gms/internal/hn;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_13} :catch_14

    :goto_13
    return-void

    :catch_14
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v3, "RemoteException getting masked wallet"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, 0x8

    invoke-virtual {v2, v0, v4, v4}, Lcom/google/android/gms/internal/ho$a;->a(ILcom/google/android/gms/wallet/MaskedWallet;Landroid/os/Bundle;)V

    goto :goto_13
.end method

.method public notifyTransactionStatus(Lcom/google/android/gms/wallet/NotifyTransactionStatusRequest;)V
    .registers 4
    .param p1, "request"    # Lcom/google/android/gms/wallet/NotifyTransactionStatusRequest;

    .prologue
    invoke-direct {p0}, Lcom/google/android/gms/internal/ho;->fy()Landroid/os/Bundle;

    move-result-object v1

    :try_start_4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ho;->bC()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/hm;

    invoke-interface {v0, p1, v1}, Lcom/google/android/gms/internal/hm;->a(Lcom/google/android/gms/wallet/NotifyTransactionStatusRequest;Landroid/os/Bundle;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_e

    :goto_d
    return-void

    :catch_e
    move-exception v0

    goto :goto_d
.end method

.method protected synthetic p(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 3

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ho;->ay(Landroid/os/IBinder;)Lcom/google/android/gms/internal/hm;

    move-result-object v0

    return-object v0
.end method

###### Class com.google.android.gms.internal.ho.a (com.google.android.gms.internal.ho$a)
.class final Lcom/google/android/gms/internal/ho$a;
.super Lcom/google/android/gms/internal/hn$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/ho;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation


# instance fields
.field final synthetic CF:Lcom/google/android/gms/internal/ho;

.field private final mv:I


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/ho;I)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/gms/internal/ho$a;->CF:Lcom/google/android/gms/internal/ho;

    invoke-direct {p0}, Lcom/google/android/gms/internal/hn$a;-><init>()V

    iput p2, p0, Lcom/google/android/gms/internal/ho$a;->mv:I

    return-void
.end method


# virtual methods
.method public a(ILcom/google/android/gms/wallet/FullWallet;Landroid/os/Bundle;)V
    .registers 9

    const/4 v0, 0x0

    if-eqz p3, :cond_b

    const-string v0, "com.google.android.gms.wallet.EXTRA_PENDING_INTENT"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    :cond_b
    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result v0

    if-eqz v0, :cond_2b

    :try_start_16
    iget-object v0, p0, Lcom/google/android/gms/internal/ho$a;->CF:Lcom/google/android/gms/internal/ho;

    invoke-static {v0}, Lcom/google/android/gms/internal/ho;->a(Lcom/google/android/gms/internal/ho;)Landroid/app/Activity;

    move-result-object v0

    iget v2, p0, Lcom/google/android/gms/internal/ho$a;->mv:I

    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/common/ConnectionResult;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_21
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_16 .. :try_end_21} :catch_22

    :goto_21
    return-void

    :catch_22
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v2, "Exception starting pending intent"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_21

    :cond_2b
    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_57

    const/4 v0, -0x1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.google.android.gms.wallet.EXTRA_FULL_WALLET"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :goto_3c
    :try_start_3c
    iget-object v2, p0, Lcom/google/android/gms/internal/ho$a;->CF:Lcom/google/android/gms/internal/ho;

    invoke-static {v2}, Lcom/google/android/gms/internal/ho;->a(Lcom/google/android/gms/internal/ho;)Landroid/app/Activity;

    move-result-object v2

    iget v3, p0, Lcom/google/android/gms/internal/ho$a;->mv:I

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v3, v1, v4}, Landroid/app/Activity;->createPendingResult(ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/PendingIntent;->send(I)V
    :try_end_4d
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_3c .. :try_end_4d} :catch_4e

    goto :goto_21

    :catch_4e
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v2, "Exception setting pending result"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_21

    :cond_57
    const/16 v0, 0x198

    if-ne p1, v0, :cond_67

    const/4 v0, 0x0

    :goto_5c
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.google.android.gms.wallet.EXTRA_ERROR_CODE"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_3c

    :cond_67
    const/4 v0, 0x1

    goto :goto_5c
.end method

.method public a(ILcom/google/android/gms/wallet/MaskedWallet;Landroid/os/Bundle;)V
    .registers 9

    const/4 v0, 0x0

    if-eqz p3, :cond_b

    const-string v0, "com.google.android.gms.wallet.EXTRA_PENDING_INTENT"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    :cond_b
    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->hasResolution()Z

    move-result v0

    if-eqz v0, :cond_2b

    :try_start_16
    iget-object v0, p0, Lcom/google/android/gms/internal/ho$a;->CF:Lcom/google/android/gms/internal/ho;

    invoke-static {v0}, Lcom/google/android/gms/internal/ho;->a(Lcom/google/android/gms/internal/ho;)Landroid/app/Activity;

    move-result-object v0

    iget v2, p0, Lcom/google/android/gms/internal/ho$a;->mv:I

    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/common/ConnectionResult;->startResolutionForResult(Landroid/app/Activity;I)V
    :try_end_21
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_16 .. :try_end_21} :catch_22

    :goto_21
    return-void

    :catch_22
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v2, "Exception starting pending intent"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_21

    :cond_2b
    invoke-virtual {v1}, Lcom/google/android/gms/common/ConnectionResult;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_57

    const/4 v0, -0x1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.google.android.gms.wallet.EXTRA_MASKED_WALLET"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :goto_3c
    :try_start_3c
    iget-object v2, p0, Lcom/google/android/gms/internal/ho$a;->CF:Lcom/google/android/gms/internal/ho;

    invoke-static {v2}, Lcom/google/android/gms/internal/ho;->a(Lcom/google/android/gms/internal/ho;)Landroid/app/Activity;

    move-result-object v2

    iget v3, p0, Lcom/google/android/gms/internal/ho$a;->mv:I

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v2, v3, v1, v4}, Landroid/app/Activity;->createPendingResult(ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/PendingIntent;->send(I)V
    :try_end_4d
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_3c .. :try_end_4d} :catch_4e

    goto :goto_21

    :catch_4e
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v2, "Exception setting pending result"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_21

    :cond_57
    const/16 v0, 0x198

    if-ne p1, v0, :cond_67

    const/4 v0, 0x0

    :goto_5c
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.google.android.gms.wallet.EXTRA_ERROR_CODE"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_3c

    :cond_67
    const/4 v0, 0x1

    goto :goto_5c
.end method

.method public a(IZLandroid/os/Bundle;)V
    .registers 8

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.google.android.gm.wallet.EXTRA_IS_USER_PREAUTHORIZED"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :try_start_a
    iget-object v1, p0, Lcom/google/android/gms/internal/ho$a;->CF:Lcom/google/android/gms/internal/ho;

    invoke-static {v1}, Lcom/google/android/gms/internal/ho;->a(Lcom/google/android/gms/internal/ho;)Landroid/app/Activity;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/internal/ho$a;->mv:I

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v1, v2, v0, v3}, Landroid/app/Activity;->createPendingResult(ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/PendingIntent;->send(I)V
    :try_end_1c
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_a .. :try_end_1c} :catch_1d

    :goto_1c
    return-void

    :catch_1d
    move-exception v0

    const-string v1, "WalletClientImpl"

    const-string v2, "Exception setting pending result"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1c
.end method
