###### Class com.kestrel.BBVP.iap.IabHelper (com.kestrel.BBVP.iap.IabHelper)
.class public Lcom/kestrel/BBVP/iap/IabHelper;
.super Ljava/lang/Object;
.source "IabHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;,
        Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;,
        Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;,
        Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;,
        Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;
    }
.end annotation


# static fields
.field public static final BILLING_RESPONSE_RESULT_BILLING_UNAVAILABLE:I = 0x3

.field public static final BILLING_RESPONSE_RESULT_DEVELOPER_ERROR:I = 0x5

.field public static final BILLING_RESPONSE_RESULT_ERROR:I = 0x6

.field public static final BILLING_RESPONSE_RESULT_ITEM_ALREADY_OWNED:I = 0x7

.field public static final BILLING_RESPONSE_RESULT_ITEM_NOT_OWNED:I = 0x8

.field public static final BILLING_RESPONSE_RESULT_ITEM_UNAVAILABLE:I = 0x4

.field public static final BILLING_RESPONSE_RESULT_OK:I = 0x0

.field public static final BILLING_RESPONSE_RESULT_USER_CANCELED:I = 0x1

.field public static final GET_SKU_DETAILS_ITEM_LIST:Ljava/lang/String; = "ITEM_ID_LIST"

.field public static final GET_SKU_DETAILS_ITEM_TYPE_LIST:Ljava/lang/String; = "ITEM_TYPE_LIST"

.field public static final IABHELPER_BAD_RESPONSE:I = -0x3ea

.field public static final IABHELPER_ERROR_BASE:I = -0x3e8

.field public static final IABHELPER_INVALID_CONSUMPTION:I = -0x3f2

.field public static final IABHELPER_MISSING_TOKEN:I = -0x3ef

.field public static final IABHELPER_REMOTE_EXCEPTION:I = -0x3e9

.field public static final IABHELPER_SEND_INTENT_FAILED:I = -0x3ec

.field public static final IABHELPER_SUBSCRIPTIONS_NOT_AVAILABLE:I = -0x3f1

.field public static final IABHELPER_UNKNOWN_ERROR:I = -0x3f0

.field public static final IABHELPER_UNKNOWN_PURCHASE_RESPONSE:I = -0x3ee

.field public static final IABHELPER_USER_CANCELLED:I = -0x3ed

.field public static final IABHELPER_VERIFICATION_FAILED:I = -0x3eb

.field public static final INAPP_CONTINUATION_TOKEN:Ljava/lang/String; = "INAPP_CONTINUATION_TOKEN"

.field public static final ITEM_TYPE_INAPP:Ljava/lang/String; = "inapp"

.field public static final ITEM_TYPE_SUBS:Ljava/lang/String; = "subs"

.field public static final RESPONSE_BUY_INTENT:Ljava/lang/String; = "BUY_INTENT"

.field public static final RESPONSE_CODE:Ljava/lang/String; = "RESPONSE_CODE"

.field public static final RESPONSE_GET_SKU_DETAILS_LIST:Ljava/lang/String; = "DETAILS_LIST"

.field public static final RESPONSE_INAPP_ITEM_LIST:Ljava/lang/String; = "INAPP_PURCHASE_ITEM_LIST"

.field public static final RESPONSE_INAPP_PURCHASE_DATA:Ljava/lang/String; = "INAPP_PURCHASE_DATA"

.field public static final RESPONSE_INAPP_PURCHASE_DATA_LIST:Ljava/lang/String; = "INAPP_PURCHASE_DATA_LIST"

.field public static final RESPONSE_INAPP_SIGNATURE:Ljava/lang/String; = "INAPP_DATA_SIGNATURE"

.field public static final RESPONSE_INAPP_SIGNATURE_LIST:Ljava/lang/String; = "INAPP_DATA_SIGNATURE_LIST"


# instance fields
.field mAsyncInProgress:Z

.field mAsyncOperation:Ljava/lang/String;

.field mContext:Landroid/content/Context;

.field mDebugLog:Z

.field mDebugTag:Ljava/lang/String;

.field mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

.field mPurchasingItemType:Ljava/lang/String;

.field mRequestCode:I

.field mService:Lcom/android/vending/billing/IInAppBillingService;

.field mServiceConn:Landroid/content/ServiceConnection;

.field mSetupDone:Z

.field mSignatureBase64:Ljava/lang/String;

.field mSubscriptionsSupported:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "base64PublicKey"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-boolean v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugLog:Z

    .line 75
    const-string v0, "IabHelper"

    iput-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugTag:Ljava/lang/String;

    .line 78
    iput-boolean v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSetupDone:Z

    .line 81
    iput-boolean v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSubscriptionsSupported:Z

    .line 85
    iput-boolean v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncInProgress:Z

    .line 89
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncOperation:Ljava/lang/String;

    .line 105
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSignatureBase64:Ljava/lang/String;

    .line 161
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    .line 162
    iput-object p2, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSignatureBase64:Ljava/lang/String;

    .line 163
    const-string v0, "IAB helper created."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 164
    return-void
.end method

.method public static getResponseDesc(I)Ljava/lang/String;
    .registers 6
    .param p0, "code"    # I

    .prologue
    .line 724
    const-string v3, "0:OK/1:User Canceled/2:Unknown/3:Billing Unavailable/4:Item unavailable/5:Developer Error/6:Error/7:Item Already Owned/8:Item not owned"

    .line 727
    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 728
    .local v0, "iab_msgs":[Ljava/lang/String;
    const-string v3, "0:OK/-1001:Remote exception during initialization/-1002:Bad response received/-1003:Purchase signature verification failed/-1004:Send intent failed/-1005:User cancelled/-1006:Unknown purchase response/-1007:Missing token/-1008:Unknown error/-1009:Subscriptions not available/-1010:Invalid consumption attempt"

    .line 737
    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 739
    .local v1, "iabhelper_msgs":[Ljava/lang/String;
    const/16 v3, -0x3e8

    if-gt p0, v3, :cond_36

    .line 740
    rsub-int v2, p0, -0x3e8

    .line 741
    .local v2, "index":I
    if-ltz v2, :cond_1e

    array-length v3, v1

    if-ge v2, v3, :cond_1e

    aget-object v3, v1, v2

    .line 747
    .end local v2    # "index":I
    :goto_1d
    return-object v3

    .line 742
    .restart local v2    # "index":I
    :cond_1e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, ":Unknown IAB Helper Error"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1d

    .line 744
    .end local v2    # "index":I
    :cond_36
    if-ltz p0, :cond_3b

    array-length v3, v0

    if-lt p0, v3, :cond_53

    .line 745
    :cond_3b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, ":Unknown"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1d

    .line 747
    :cond_53
    aget-object v3, v0, p0

    goto :goto_1d
.end method


# virtual methods
.method checkSetupDone(Ljava/lang/String;)V
    .registers 5
    .param p1, "operation"    # Ljava/lang/String;

    .prologue
    .line 753
    iget-boolean v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSetupDone:Z

    if-nez v0, :cond_31

    .line 754
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal state for operation ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "): IAB helper is not set up."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 755
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IAB helper is not set up. Can\'t perform operation: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 757
    :cond_31
    return-void
.end method

.method consume(Lcom/kestrel/BBVP/iap/Purchase;)V
    .registers 10
    .param p1, "itemInfo"    # Lcom/kestrel/BBVP/iap/Purchase;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/kestrel/BBVP/iap/IabException;
        }
    .end annotation

    .prologue
    .line 633
    const-string v4, "consume"

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    .line 635
    iget-object v4, p1, Lcom/kestrel/BBVP/iap/Purchase;->mItemType:Ljava/lang/String;

    const-string v5, "inapp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2e

    .line 636
    new-instance v4, Lcom/kestrel/BBVP/iap/IabException;

    const/16 v5, -0x3f2

    .line 637
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Items of type \'"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p1, Lcom/kestrel/BBVP/iap/Purchase;->mItemType:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\' can\'t be consumed."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 636
    invoke-direct {v4, v5, v6}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;)V

    throw v4

    .line 641
    :cond_2e
    :try_start_2e
    invoke-virtual {p1}, Lcom/kestrel/BBVP/iap/Purchase;->getToken()Ljava/lang/String;

    move-result-object v3

    .line 642
    .local v3, "token":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/kestrel/BBVP/iap/Purchase;->getSku()Ljava/lang/String;

    move-result-object v2

    .line 643
    .local v2, "sku":Ljava/lang/String;
    if-eqz v3, :cond_40

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_91

    .line 644
    :cond_40
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Can\'t consume "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". No token."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 645
    new-instance v4, Lcom/kestrel/BBVP/iap/IabException;

    const/16 v5, -0x3ef

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "PurchaseInfo is missing token for sku: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 646
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 645
    invoke-direct {v4, v5, v6}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;)V

    throw v4
    :try_end_79
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_79} :catch_79

    .line 659
    .end local v2    # "sku":Ljava/lang/String;
    .end local v3    # "token":Ljava/lang/String;
    :catch_79
    move-exception v0

    .line 660
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v4, Lcom/kestrel/BBVP/iap/IabException;

    const/16 v5, -0x3e9

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Remote exception while consuming. PurchaseInfo: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6, v0}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;Ljava/lang/Exception;)V

    throw v4

    .line 649
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local v2    # "sku":Ljava/lang/String;
    .restart local v3    # "token":Ljava/lang/String;
    :cond_91
    :try_start_91
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Consuming sku: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", token: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 650
    iget-object v4, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v5, 0x3

    iget-object v6, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6, v3}, Lcom/android/vending/billing/IInAppBillingService;->consumePurchase(ILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 651
    .local v1, "response":I
    if-nez v1, :cond_cf

    .line 652
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Successfully consumed sku: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 662
    return-void

    .line 655
    :cond_cf
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error consuming consuming sku "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 656
    new-instance v4, Lcom/kestrel/BBVP/iap/IabException;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Error consuming sku "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;)V

    throw v4
    :try_end_104
    .catch Landroid/os/RemoteException; {:try_start_91 .. :try_end_104} :catch_79
.end method

.method public consumeAsync(Lcom/kestrel/BBVP/iap/Purchase;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;)V
    .registers 5
    .param p1, "purchase"    # Lcom/kestrel/BBVP/iap/Purchase;
    .param p2, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;

    .prologue
    .line 700
    const-string v1, "consume"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    .line 701
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 702
    .local v0, "purchases":Ljava/util/List;, "Ljava/util/List<Lcom/kestrel/BBVP/iap/Purchase;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 703
    const/4 v1, 0x0

    invoke-virtual {p0, v0, p2, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->consumeAsyncInternal(Ljava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;)V

    .line 704
    return-void
.end method

.method public consumeAsync(Ljava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;)V
    .registers 4
    .param p2, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/iap/Purchase;",
            ">;",
            "Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;",
            ")V"
        }
    .end annotation

    .prologue
    .line 712
    .local p1, "purchases":Ljava/util/List;, "Ljava/util/List<Lcom/kestrel/BBVP/iap/Purchase;>;"
    const-string v0, "consume"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    .line 713
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/kestrel/BBVP/iap/IabHelper;->consumeAsyncInternal(Ljava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;)V

    .line 714
    return-void
.end method

.method consumeAsyncInternal(Ljava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;)V
    .registers 11
    .param p2, "singleListener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;
    .param p3, "multiListener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/iap/Purchase;",
            ">;",
            "Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;",
            "Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;",
            ")V"
        }
    .end annotation

    .prologue
    .line 913
    .local p1, "purchases":Ljava/util/List;, "Ljava/util/List<Lcom/kestrel/BBVP/iap/Purchase;>;"
    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    .line 914
    .local v4, "handler":Landroid/os/Handler;
    const-string v0, "consume"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->flagStartAsync(Ljava/lang/String;)V

    .line 915
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/kestrel/BBVP/iap/IabHelper$3;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/kestrel/BBVP/iap/IabHelper$3;-><init>(Lcom/kestrel/BBVP/iap/IabHelper;Ljava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Landroid/os/Handler;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 944
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 945
    return-void
.end method

.method public dispose()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 280
    const-string v0, "Disposing."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 281
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSetupDone:Z

    .line 282
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_23

    .line 283
    const-string v0, "Unbinding from service."

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 285
    :cond_1d
    iput-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    .line 286
    iput-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    .line 287
    iput-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    .line 289
    :cond_23
    return-void
.end method

.method public enableDebugLogging(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .prologue
    .line 175
    iput-boolean p1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugLog:Z

    .line 176
    return-void
.end method

.method public enableDebugLogging(ZLjava/lang/String;)V
    .registers 3
    .param p1, "enable"    # Z
    .param p2, "tag"    # Ljava/lang/String;

    .prologue
    .line 170
    iput-boolean p1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugLog:Z

    .line 171
    iput-object p2, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugTag:Ljava/lang/String;

    .line 172
    return-void
.end method

.method public flagEndAsync()V
    .registers 3

    .prologue
    .line 800
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ending async operation: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncOperation:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 801
    const-string v0, ""

    iput-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncOperation:Ljava/lang/String;

    .line 802
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncInProgress:Z

    .line 803
    return-void
.end method

.method flagStartAsync(Ljava/lang/String;)V
    .registers 5
    .param p1, "operation"    # Ljava/lang/String;

    .prologue
    .line 792
    iget-boolean v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncInProgress:Z

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t start async operation ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 793
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") because another async operation("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncOperation:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") is in progress."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 794
    :cond_2b
    iput-object p1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncOperation:Ljava/lang/String;

    .line 795
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mAsyncInProgress:Z

    .line 796
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Starting async operation: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 797
    return-void
.end method

.method getResponseCodeFromBundle(Landroid/os/Bundle;)I
    .registers 6
    .param p1, "b"    # Landroid/os/Bundle;

    .prologue
    .line 761
    const-string v1, "RESPONSE_CODE"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 762
    .local v0, "o":Ljava/lang/Object;
    if-nez v0, :cond_f

    .line 763
    const-string v1, "Bundle with null response code, assuming OK (known issue)"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 764
    const/4 v1, 0x0

    .line 767
    .end local v0    # "o":Ljava/lang/Object;
    :goto_e
    return v1

    .line 766
    .restart local v0    # "o":Ljava/lang/Object;
    :cond_f
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1a

    check-cast v0, Ljava/lang/Integer;

    .end local v0    # "o":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_e

    .line 767
    .restart local v0    # "o":Ljava/lang/Object;
    :cond_1a
    instance-of v1, v0, Ljava/lang/Long;

    if-eqz v1, :cond_26

    check-cast v0, Ljava/lang/Long;

    .end local v0    # "o":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    long-to-int v1, v1

    goto :goto_e

    .line 769
    .restart local v0    # "o":Ljava/lang/Object;
    :cond_26
    const-string v1, "Unexpected type for bundle response code."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 770
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 771
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected type for bundle response code: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method getResponseCodeFromIntent(Landroid/content/Intent;)I
    .registers 6
    .param p1, "i"    # Landroid/content/Intent;

    .prologue
    .line 777
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "RESPONSE_CODE"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 778
    .local v0, "o":Ljava/lang/Object;
    if-nez v0, :cond_13

    .line 779
    const-string v1, "Intent with no response code, assuming OK (known issue)"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 780
    const/4 v1, 0x0

    .line 783
    .end local v0    # "o":Ljava/lang/Object;
    :goto_12
    return v1

    .line 782
    .restart local v0    # "o":Ljava/lang/Object;
    :cond_13
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1e

    check-cast v0, Ljava/lang/Integer;

    .end local v0    # "o":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_12

    .line 783
    .restart local v0    # "o":Ljava/lang/Object;
    :cond_1e
    instance-of v1, v0, Ljava/lang/Long;

    if-eqz v1, :cond_2a

    check-cast v0, Ljava/lang/Long;

    .end local v0    # "o":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    long-to-int v1, v1

    goto :goto_12

    .line 785
    .restart local v0    # "o":Ljava/lang/Object;
    :cond_2a
    const-string v1, "Unexpected type for intent response code."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 786
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 787
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected type for intent response code: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public handleActivityResult(IILandroid/content/Intent;)Z
    .registers 16
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 420
    iget v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mRequestCode:I

    if-eq p1, v8, :cond_6

    const/4 v8, 0x0

    .line 498
    :goto_5
    return v8

    .line 422
    :cond_6
    const-string v8, "handleActivityResult"

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    .line 425
    invoke-virtual {p0}, Lcom/kestrel/BBVP/iap/IabHelper;->flagEndAsync()V

    .line 427
    if-nez p3, :cond_2a

    .line 428
    const-string v8, "Null data in IAB activity result."

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 429
    new-instance v6, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v8, -0x3ea

    const-string v9, "Null data in IAB result"

    invoke-direct {v6, v8, v9}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 430
    .local v6, "result":Lcom/kestrel/BBVP/iap/IabResult;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_28

    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v9, 0x0

    invoke-interface {v8, v6, v9}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 431
    :cond_28
    const/4 v8, 0x1

    goto :goto_5

    .line 434
    .end local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    :cond_2a
    invoke-virtual {p0, p3}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseCodeFromIntent(Landroid/content/Intent;)I

    move-result v5

    .line 435
    .local v5, "responseCode":I
    const-string v8, "INAPP_PURCHASE_DATA"

    invoke-virtual {p3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 436
    .local v4, "purchaseData":Ljava/lang/String;
    const-string v8, "INAPP_DATA_SIGNATURE"

    invoke-virtual {p3, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 438
    .local v0, "dataSignature":Ljava/lang/String;
    const/4 v8, -0x1

    if-ne p2, v8, :cond_14b

    if-nez v5, :cond_14b

    .line 439
    const-string v8, "Successful resultcode from purchase activity."

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 440
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Purchase data: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 441
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Data signature: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 442
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Extras: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 443
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Expected item type: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchasingItemType:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 445
    if-eqz v4, :cond_96

    if-nez v0, :cond_cb

    .line 446
    :cond_96
    const-string v8, "BUG: either purchaseData or dataSignature is null."

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 447
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Extras: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    invoke-virtual {v9}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 448
    new-instance v6, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v8, -0x3f0

    const-string v9, "IAB returned null purchaseData or dataSignature"

    invoke-direct {v6, v8, v9}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 449
    .restart local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_c8

    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v9, 0x0

    invoke-interface {v8, v6, v9}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 450
    :cond_c8
    const/4 v8, 0x1

    goto/16 :goto_5

    .line 453
    .end local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    :cond_cb
    const/4 v2, 0x0

    .line 455
    .local v2, "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    :try_start_cc
    new-instance v3, Lcom/kestrel/BBVP/iap/Purchase;

    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchasingItemType:Ljava/lang/String;

    invoke-direct {v3, v8, v4, v0}, Lcom/kestrel/BBVP/iap/Purchase;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d3
    .catch Lorg/json/JSONException; {:try_start_cc .. :try_end_d3} :catch_12c

    .line 456
    .end local v2    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    .local v3, "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    :try_start_d3
    invoke-virtual {v3}, Lcom/kestrel/BBVP/iap/Purchase;->getSku()Ljava/lang/String;

    move-result-object v7

    .line 459
    .local v7, "sku":Ljava/lang/String;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSignatureBase64:Ljava/lang/String;

    invoke-static {v8, v4, v0}, Lcom/kestrel/BBVP/iap/Security;->verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_113

    .line 460
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Purchase signature verification FAILED for sku "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 461
    new-instance v6, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v8, -0x3eb

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Signature verification failed for sku "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v8, v9}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 462
    .restart local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_110

    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    invoke-interface {v8, v6, v3}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 463
    :cond_110
    const/4 v8, 0x1

    goto/16 :goto_5

    .line 465
    .end local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    :cond_113
    const-string v8, "Purchase signature successfully verified."

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V
    :try_end_118
    .catch Lorg/json/JSONException; {:try_start_d3 .. :try_end_118} :catch_1db

    .line 475
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_129

    .line 476
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    new-instance v9, Lcom/kestrel/BBVP/iap/IabResult;

    const/4 v10, 0x0

    const-string v11, "Success"

    invoke-direct {v9, v10, v11}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    invoke-interface {v8, v9, v3}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 498
    .end local v3    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    .end local v7    # "sku":Ljava/lang/String;
    :cond_129
    :goto_129
    const/4 v8, 0x1

    goto/16 :goto_5

    .line 467
    .restart local v2    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    :catch_12c
    move-exception v1

    .line 468
    .local v1, "e":Lorg/json/JSONException;
    :goto_12d
    const-string v8, "Failed to parse purchase data."

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 469
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 470
    new-instance v6, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v8, -0x3ea

    const-string v9, "Failed to parse purchase data."

    invoke-direct {v6, v8, v9}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 471
    .restart local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_148

    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v9, 0x0

    invoke-interface {v8, v6, v9}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 472
    :cond_148
    const/4 v8, 0x1

    goto/16 :goto_5

    .line 479
    .end local v1    # "e":Lorg/json/JSONException;
    .end local v2    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    .end local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    :cond_14b
    const/4 v8, -0x1

    if-ne p2, v8, :cond_176

    .line 481
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Result code was OK but in-app billing response was not OK: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 482
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_129

    .line 483
    new-instance v6, Lcom/kestrel/BBVP/iap/IabResult;

    const-string v8, "Problem purchashing item."

    invoke-direct {v6, v5, v8}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 484
    .restart local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v9, 0x0

    invoke-interface {v8, v6, v9}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    goto :goto_129

    .line 487
    .end local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    :cond_176
    if-nez p2, :cond_1a2

    .line 488
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Purchase canceled - Response: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 489
    new-instance v6, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v8, -0x3ed

    const-string v9, "User canceled."

    invoke-direct {v6, v8, v9}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 490
    .restart local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_129

    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v9, 0x0

    invoke-interface {v8, v6, v9}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    goto :goto_129

    .line 493
    .end local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    :cond_1a2
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Purchase failed. Result code: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 494
    const-string v9, ". Response: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v5}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 493
    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 495
    new-instance v6, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v8, -0x3ee

    const-string v9, "Unknown purchase response."

    invoke-direct {v6, v8, v9}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 496
    .restart local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz v8, :cond_129

    iget-object v8, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v9, 0x0

    invoke-interface {v8, v6, v9}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    goto/16 :goto_129

    .line 467
    .end local v6    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    .restart local v3    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    :catch_1db
    move-exception v1

    move-object v2, v3

    .end local v3    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    .restart local v2    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    goto/16 :goto_12d
.end method

.method public launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;)V
    .registers 11
    .param p1, "act"    # Landroid/app/Activity;
    .param p2, "sku"    # Ljava/lang/String;
    .param p3, "requestCode"    # I
    .param p4, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    .prologue
    .line 318
    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/kestrel/BBVP/iap/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    .line 319
    return-void
.end method

.method public launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V
    .registers 13
    .param p1, "act"    # Landroid/app/Activity;
    .param p2, "sku"    # Ljava/lang/String;
    .param p3, "requestCode"    # I
    .param p4, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;
    .param p5, "extraData"    # Ljava/lang/String;

    .prologue
    .line 323
    const-string v3, "inapp"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/kestrel/BBVP/iap/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    .line 324
    return-void
.end method

.method public launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V
    .registers 21
    .param p1, "act"    # Landroid/app/Activity;
    .param p2, "sku"    # Ljava/lang/String;
    .param p3, "itemType"    # Ljava/lang/String;
    .param p4, "requestCode"    # I
    .param p5, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;
    .param p6, "extraData"    # Ljava/lang/String;

    .prologue
    .line 356
    const-string v1, "launchPurchaseFlow"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    .line 357
    const-string v1, "launchPurchaseFlow"

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->flagStartAsync(Ljava/lang/String;)V

    .line 360
    const-string v1, "subs"

    move-object/from16 v0, p3

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    iget-boolean v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSubscriptionsSupported:Z

    if-nez v1, :cond_2a

    .line 361
    new-instance v11, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v1, -0x3f1

    .line 362
    const-string v2, "Subscriptions are not available."

    .line 361
    invoke-direct {v11, v1, v2}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 363
    .local v11, "r":Lcom/kestrel/BBVP/iap/IabResult;
    if-eqz p5, :cond_29

    const/4 v1, 0x0

    move-object/from16 v0, p5

    invoke-interface {v0, v11, v1}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 403
    .end local v11    # "r":Lcom/kestrel/BBVP/iap/IabResult;
    :cond_29
    :goto_29
    return-void

    .line 368
    :cond_2a
    :try_start_2a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Constructing buy intent for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", item type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v0, p3

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 369
    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p6

    invoke-interface/range {v1 .. v6}, Lcom/android/vending/billing/IInAppBillingService;->getBuyIntent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v8

    .line 370
    .local v8, "buyIntentBundle":Landroid/os/Bundle;
    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseCodeFromBundle(Landroid/os/Bundle;)I

    move-result v12

    .line 371
    .local v12, "response":I
    if-eqz v12, :cond_b4

    .line 372
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to buy item, Error response: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v12}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 374
    new-instance v13, Lcom/kestrel/BBVP/iap/IabResult;

    const-string v1, "Unable to buy item"

    invoke-direct {v13, v12, v1}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 375
    .local v13, "result":Lcom/kestrel/BBVP/iap/IabResult;
    if-eqz p5, :cond_29

    const/4 v1, 0x0

    move-object/from16 v0, p5

    invoke-interface {v0, v13, v1}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V
    :try_end_88
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_2a .. :try_end_88} :catch_89
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_88} :catch_114

    goto :goto_29

    .line 389
    .end local v8    # "buyIntentBundle":Landroid/os/Bundle;
    .end local v12    # "response":I
    .end local v13    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    :catch_89
    move-exception v9

    .line 390
    .local v9, "e":Landroid/content/IntentSender$SendIntentException;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SendIntentException while launching purchase flow for sku "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 391
    invoke-virtual {v9}, Landroid/content/IntentSender$SendIntentException;->printStackTrace()V

    .line 393
    new-instance v13, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v1, -0x3ec

    const-string v2, "Failed to send intent."

    invoke-direct {v13, v1, v2}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 394
    .restart local v13    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    if-eqz p5, :cond_29

    const/4 v1, 0x0

    move-object/from16 v0, p5

    invoke-interface {v0, v13, v1}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    goto/16 :goto_29

    .line 379
    .end local v9    # "e":Landroid/content/IntentSender$SendIntentException;
    .end local v13    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    .restart local v8    # "buyIntentBundle":Landroid/os/Bundle;
    .restart local v12    # "response":I
    :cond_b4
    :try_start_b4
    const-string v1, "BUY_INTENT"

    invoke-virtual {v8, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v10

    check-cast v10, Landroid/app/PendingIntent;

    .line 380
    .local v10, "pendingIntent":Landroid/app/PendingIntent;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Launching buy intent for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Request code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v0, p4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 381
    move/from16 v0, p4

    iput v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mRequestCode:I

    .line 382
    move-object/from16 v0, p5

    iput-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchaseListener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    .line 383
    move-object/from16 v0, p3

    iput-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mPurchasingItemType:Ljava/lang/String;

    .line 384
    invoke-virtual {v10}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v2

    .line 385
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 386
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 387
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    move-object v1, p1

    move/from16 v3, p4

    .line 384
    invoke-virtual/range {v1 .. v7}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;III)V
    :try_end_112
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_b4 .. :try_end_112} :catch_89
    .catch Landroid/os/RemoteException; {:try_start_b4 .. :try_end_112} :catch_114

    goto/16 :goto_29

    .line 396
    .end local v8    # "buyIntentBundle":Landroid/os/Bundle;
    .end local v10    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v12    # "response":I
    :catch_114
    move-exception v9

    .line 397
    .local v9, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RemoteException while launching purchase flow for sku "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 398
    invoke-virtual {v9}, Landroid/os/RemoteException;->printStackTrace()V

    .line 400
    new-instance v13, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v1, -0x3e9

    const-string v2, "Remote exception while starting purchase flow"

    invoke-direct {v13, v1, v2}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 401
    .restart local v13    # "result":Lcom/kestrel/BBVP/iap/IabResult;
    if-eqz p5, :cond_29

    const/4 v1, 0x0

    move-object/from16 v0, p5

    invoke-interface {v0, v13, v1}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V

    goto/16 :goto_29
.end method

.method public launchSubscriptionPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;)V
    .registers 11
    .param p1, "act"    # Landroid/app/Activity;
    .param p2, "sku"    # Ljava/lang/String;
    .param p3, "requestCode"    # I
    .param p4, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;

    .prologue
    .line 328
    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/kestrel/BBVP/iap/IabHelper;->launchSubscriptionPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    .line 329
    return-void
.end method

.method public launchSubscriptionPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V
    .registers 13
    .param p1, "act"    # Landroid/app/Activity;
    .param p2, "sku"    # Ljava/lang/String;
    .param p3, "requestCode"    # I
    .param p4, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;
    .param p5, "extraData"    # Ljava/lang/String;

    .prologue
    .line 333
    const-string v3, "subs"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/kestrel/BBVP/iap/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    .line 334
    return-void
.end method

.method logDebug(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 948
    iget-boolean v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugLog:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugTag:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    :cond_9
    return-void
.end method

.method logError(Ljava/lang/String;)V
    .registers 5
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 952
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "In-app billing error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 953
    return-void
.end method

.method logWarn(Ljava/lang/String;)V
    .registers 5
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 956
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "In-app billing warning: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    return-void
.end method

.method public queryInventory(ZLjava/util/List;)Lcom/kestrel/BBVP/iap/Inventory;
    .registers 4
    .param p1, "querySkuDetails"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/kestrel/BBVP/iap/Inventory;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/kestrel/BBVP/iap/IabException;
        }
    .end annotation

    .prologue
    .line 502
    .local p2, "moreSkus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->queryInventory(ZLjava/util/List;Ljava/util/List;)Lcom/kestrel/BBVP/iap/Inventory;

    move-result-object v0

    return-object v0
.end method

.method public queryInventory(ZLjava/util/List;Ljava/util/List;)Lcom/kestrel/BBVP/iap/Inventory;
    .registers 10
    .param p1, "querySkuDetails"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/kestrel/BBVP/iap/Inventory;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/kestrel/BBVP/iap/IabException;
        }
    .end annotation

    .prologue
    .line 520
    .local p2, "moreItemSkus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p3, "moreSubsSkus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v3, "queryInventory"

    invoke-virtual {p0, v3}, Lcom/kestrel/BBVP/iap/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    .line 522
    :try_start_5
    new-instance v1, Lcom/kestrel/BBVP/iap/Inventory;

    invoke-direct {v1}, Lcom/kestrel/BBVP/iap/Inventory;-><init>()V

    .line 523
    .local v1, "inv":Lcom/kestrel/BBVP/iap/Inventory;
    const-string v3, "inapp"

    invoke-virtual {p0, v1, v3}, Lcom/kestrel/BBVP/iap/IabHelper;->queryPurchases(Lcom/kestrel/BBVP/iap/Inventory;Ljava/lang/String;)I

    move-result v2

    .line 524
    .local v2, "r":I
    if-eqz v2, :cond_25

    .line 525
    new-instance v3, Lcom/kestrel/BBVP/iap/IabException;

    const-string v4, "Error refreshing inventory (querying owned items)."

    invoke-direct {v3, v2, v4}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;)V

    throw v3
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_1a} :catch_1a
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_1a} :catch_37

    .line 552
    .end local v1    # "inv":Lcom/kestrel/BBVP/iap/Inventory;
    .end local v2    # "r":I
    :catch_1a
    move-exception v0

    .line 553
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Lcom/kestrel/BBVP/iap/IabException;

    const/16 v4, -0x3e9

    const-string v5, "Remote exception while refreshing inventory."

    invoke-direct {v3, v4, v5, v0}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;Ljava/lang/Exception;)V

    throw v3

    .line 528
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local v1    # "inv":Lcom/kestrel/BBVP/iap/Inventory;
    .restart local v2    # "r":I
    :cond_25
    if-eqz p1, :cond_42

    .line 529
    :try_start_27
    const-string v3, "inapp"

    invoke-virtual {p0, v3, v1, p2}, Lcom/kestrel/BBVP/iap/IabHelper;->querySkuDetails(Ljava/lang/String;Lcom/kestrel/BBVP/iap/Inventory;Ljava/util/List;)I

    move-result v2

    .line 530
    if-eqz v2, :cond_42

    .line 531
    new-instance v3, Lcom/kestrel/BBVP/iap/IabException;

    const-string v4, "Error refreshing inventory (querying prices of items)."

    invoke-direct {v3, v2, v4}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;)V

    throw v3
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_37} :catch_1a
    .catch Lorg/json/JSONException; {:try_start_27 .. :try_end_37} :catch_37

    .line 555
    .end local v1    # "inv":Lcom/kestrel/BBVP/iap/Inventory;
    .end local v2    # "r":I
    :catch_37
    move-exception v0

    .line 556
    .local v0, "e":Lorg/json/JSONException;
    new-instance v3, Lcom/kestrel/BBVP/iap/IabException;

    const/16 v4, -0x3ea

    const-string v5, "Error parsing JSON response while refreshing inventory."

    invoke-direct {v3, v4, v5, v0}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;Ljava/lang/Exception;)V

    throw v3

    .line 536
    .end local v0    # "e":Lorg/json/JSONException;
    .restart local v1    # "inv":Lcom/kestrel/BBVP/iap/Inventory;
    .restart local v2    # "r":I
    :cond_42
    :try_start_42
    iget-boolean v3, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSubscriptionsSupported:Z

    if-eqz v3, :cond_68

    .line 537
    const-string v3, "subs"

    invoke-virtual {p0, v1, v3}, Lcom/kestrel/BBVP/iap/IabHelper;->queryPurchases(Lcom/kestrel/BBVP/iap/Inventory;Ljava/lang/String;)I

    move-result v2

    .line 538
    if-eqz v2, :cond_56

    .line 539
    new-instance v3, Lcom/kestrel/BBVP/iap/IabException;

    const-string v4, "Error refreshing inventory (querying owned subscriptions)."

    invoke-direct {v3, v2, v4}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;)V

    throw v3

    .line 542
    :cond_56
    if-eqz p1, :cond_68

    .line 543
    const-string v3, "subs"

    invoke-virtual {p0, v3, v1, p2}, Lcom/kestrel/BBVP/iap/IabHelper;->querySkuDetails(Ljava/lang/String;Lcom/kestrel/BBVP/iap/Inventory;Ljava/util/List;)I

    move-result v2

    .line 544
    if-eqz v2, :cond_68

    .line 545
    new-instance v3, Lcom/kestrel/BBVP/iap/IabException;

    const-string v4, "Error refreshing inventory (querying prices of subscriptions)."

    invoke-direct {v3, v2, v4}, Lcom/kestrel/BBVP/iap/IabException;-><init>(ILjava/lang/String;)V

    throw v3
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_68} :catch_1a
    .catch Lorg/json/JSONException; {:try_start_42 .. :try_end_68} :catch_37

    .line 550
    :cond_68
    return-object v1
.end method

.method public queryInventoryAsync(Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V
    .registers 4
    .param p1, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

    .prologue
    .line 615
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lcom/kestrel/BBVP/iap/IabHelper;->queryInventoryAsync(ZLjava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V

    .line 616
    return-void
.end method

.method public queryInventoryAsync(ZLcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V
    .registers 4
    .param p1, "querySkuDetails"    # Z
    .param p2, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

    .prologue
    .line 619
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/kestrel/BBVP/iap/IabHelper;->queryInventoryAsync(ZLjava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V

    .line 620
    return-void
.end method

.method public queryInventoryAsync(ZLjava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V
    .registers 11
    .param p1, "querySkuDetails"    # Z
    .param p3, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;",
            ")V"
        }
    .end annotation

    .prologue
    .line 587
    .local p2, "moreSkus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    .line 588
    .local v4, "handler":Landroid/os/Handler;
    const-string v0, "queryInventory"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    .line 589
    const-string v0, "refresh inventory"

    invoke-virtual {p0, v0}, Lcom/kestrel/BBVP/iap/IabHelper;->flagStartAsync(Ljava/lang/String;)V

    .line 590
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/kestrel/BBVP/iap/IabHelper$2;

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/kestrel/BBVP/iap/IabHelper$2;-><init>(Lcom/kestrel/BBVP/iap/IabHelper;ZLjava/util/List;Landroid/os/Handler;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 611
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 612
    return-void
.end method

.method queryPurchases(Lcom/kestrel/BBVP/iap/Inventory;Ljava/lang/String;)I
    .registers 19
    .param p1, "inv"    # Lcom/kestrel/BBVP/iap/Inventory;
    .param p2, "itemType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .prologue
    .line 808
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Querying owned items, item type: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 809
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Package name: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 810
    const/4 v12, 0x0

    .line 811
    .local v12, "verificationFailed":Z
    const/4 v1, 0x0

    .line 814
    .local v1, "continueToken":Ljava/lang/String;
    :cond_34
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Calling getPurchases with continuation token: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 815
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v14, 0x3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v15}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p2

    invoke-interface {v13, v14, v15, v0, v1}, Lcom/android/vending/billing/IInAppBillingService;->getPurchases(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    .line 818
    .local v3, "ownedItems":Landroid/os/Bundle;
    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseCodeFromBundle(Landroid/os/Bundle;)I

    move-result v8

    .line 819
    .local v8, "response":I
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Owned items response: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 820
    if-eqz v8, :cond_94

    .line 821
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "getPurchases() failed: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 866
    .end local v8    # "response":I
    :goto_93
    return v8

    .line 824
    .restart local v8    # "response":I
    :cond_94
    const-string v13, "INAPP_PURCHASE_ITEM_LIST"

    invoke-virtual {v3, v13}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_ac

    .line 825
    const-string v13, "INAPP_PURCHASE_DATA_LIST"

    invoke-virtual {v3, v13}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_ac

    .line 826
    const-string v13, "INAPP_DATA_SIGNATURE_LIST"

    invoke-virtual {v3, v13}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_b6

    .line 827
    :cond_ac
    const-string v13, "Bundle returned from getPurchases() doesn\'t contain required fields."

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 828
    const/16 v8, -0x3ea

    goto :goto_93

    .line 832
    :cond_b6
    const-string v13, "INAPP_PURCHASE_ITEM_LIST"

    .line 831
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    .line 834
    .local v4, "ownedSkus":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v13, "INAPP_PURCHASE_DATA_LIST"

    .line 833
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    .line 836
    .local v7, "purchaseDataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v13, "INAPP_DATA_SIGNATURE_LIST"

    .line 835
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v10

    .line 838
    .local v10, "signatureList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c9
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-lt v2, v13, :cond_f5

    .line 862
    const-string v13, "INAPP_CONTINUATION_TOKEN"

    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 863
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Continuation token: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 864
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_34

    .line 866
    if-eqz v12, :cond_18b

    const/16 v13, -0x3eb

    :goto_f3
    move v8, v13

    goto :goto_93

    .line 839
    :cond_f5
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 840
    .local v6, "purchaseData":Ljava/lang/String;
    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 841
    .local v9, "signature":Ljava/lang/String;
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 842
    .local v11, "sku":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/kestrel/BBVP/iap/IabHelper;->mSignatureBase64:Ljava/lang/String;

    invoke-static {v13, v6, v9}, Lcom/kestrel/BBVP/iap/Security;->verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_15a

    .line 843
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Sku is owned: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 844
    new-instance v5, Lcom/kestrel/BBVP/iap/Purchase;

    move-object/from16 v0, p2

    invoke-direct {v5, v0, v6, v9}, Lcom/kestrel/BBVP/iap/Purchase;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    .local v5, "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    invoke-virtual {v5}, Lcom/kestrel/BBVP/iap/Purchase;->getToken()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_151

    .line 847
    const-string v13, "BUG: empty/null token!"

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logWarn(Ljava/lang/String;)V

    .line 848
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Purchase data: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 852
    :cond_151
    move-object/from16 v0, p1

    invoke-virtual {v0, v5}, Lcom/kestrel/BBVP/iap/Inventory;->addPurchase(Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 838
    .end local v5    # "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    :goto_156
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_c9

    .line 855
    :cond_15a
    const-string v13, "Purchase signature verification **FAILED**. Not adding item."

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logWarn(Ljava/lang/String;)V

    .line 856
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "   Purchase data: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 857
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "   Signature: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 858
    const/4 v12, 0x1

    goto :goto_156

    .line 866
    .end local v6    # "purchaseData":Ljava/lang/String;
    .end local v9    # "signature":Ljava/lang/String;
    .end local v11    # "sku":Ljava/lang/String;
    :cond_18b
    const/4 v13, 0x0

    goto/16 :goto_f3
.end method

.method querySkuDetails(Ljava/lang/String;Lcom/kestrel/BBVP/iap/Inventory;Ljava/util/List;)I
    .registers 14
    .param p1, "itemType"    # Ljava/lang/String;
    .param p2, "inv"    # Lcom/kestrel/BBVP/iap/Inventory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/kestrel/BBVP/iap/Inventory;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .local p3, "moreSkus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .line 871
    const-string v7, "Querying SKU details."

    invoke-virtual {p0, v7}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 872
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 873
    .local v5, "skuList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {p2, p1}, Lcom/kestrel/BBVP/iap/Inventory;->getAllOwnedSkus(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 874
    if-eqz p3, :cond_17

    invoke-virtual {v5, p3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 876
    :cond_17
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-nez v7, :cond_23

    .line 877
    const-string v7, "queryPrices: nothing to do because there are no SKUs."

    invoke-virtual {p0, v7}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 906
    :cond_22
    :goto_22
    return v2

    .line 881
    :cond_23
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 882
    .local v1, "querySkus":Landroid/os/Bundle;
    const-string v7, "ITEM_ID_LIST"

    invoke-virtual {v1, v7, v5}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 883
    iget-object v7, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v8, 0x3

    iget-object v9, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v8, v9, p1, v1}, Lcom/android/vending/billing/IInAppBillingService;->getSkuDetails(ILjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v4

    .line 886
    .local v4, "skuDetails":Landroid/os/Bundle;
    const-string v7, "DETAILS_LIST"

    invoke-virtual {v4, v7}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_67

    .line 887
    invoke-virtual {p0, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseCodeFromBundle(Landroid/os/Bundle;)I

    move-result v2

    .line 888
    .local v2, "response":I
    if-eqz v2, :cond_5f

    .line 889
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "getSkuDetails() failed: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/kestrel/BBVP/iap/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    goto :goto_22

    .line 893
    :cond_5f
    const-string v7, "getSkuDetails() returned a bundle with neither an error nor a detail list."

    invoke-virtual {p0, v7}, Lcom/kestrel/BBVP/iap/IabHelper;->logError(Ljava/lang/String;)V

    .line 894
    const/16 v2, -0x3ea

    goto :goto_22

    .line 899
    .end local v2    # "response":I
    :cond_67
    const-string v7, "DETAILS_LIST"

    .line 898
    invoke-virtual {v4, v7}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    .line 901
    .local v3, "responseList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_71
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_22

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 902
    .local v6, "thisResponse":Ljava/lang/String;
    new-instance v0, Lcom/kestrel/BBVP/iap/SkuDetails;

    invoke-direct {v0, p1, v6}, Lcom/kestrel/BBVP/iap/SkuDetails;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 903
    .local v0, "d":Lcom/kestrel/BBVP/iap/SkuDetails;
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Got sku details: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 904
    invoke-virtual {p2, v0}, Lcom/kestrel/BBVP/iap/Inventory;->addSkuDetails(Lcom/kestrel/BBVP/iap/SkuDetails;)V

    goto :goto_71
.end method

.method public startSetup(Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;)V
    .registers 6
    .param p1, "listener"    # Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    .prologue
    .line 200
    iget-boolean v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSetupDone:Z

    if-eqz v1, :cond_c

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "IAB helper is already set up."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 203
    :cond_c
    const-string v1, "Starting in-app billing setup."

    invoke-virtual {p0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 204
    new-instance v1, Lcom/kestrel/BBVP/iap/IabHelper$1;

    invoke-direct {v1, p0, p1}, Lcom/kestrel/BBVP/iap/IabHelper$1;-><init>(Lcom/kestrel/BBVP/iap/IabHelper;Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;)V

    iput-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    .line 258
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.vending.billing.InAppBillingService.BIND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 259
    .local v0, "serviceIntent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_39

    .line 261
    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 271
    :cond_38
    :goto_38
    return-void

    .line 265
    :cond_39
    if-eqz p1, :cond_38

    .line 267
    new-instance v1, Lcom/kestrel/BBVP/iap/IabResult;

    const/4 v2, 0x3

    .line 268
    const-string v3, "Billing service unavailable on device."

    .line 267
    invoke-direct {v1, v2, v3}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 266
    invoke-interface {p1, v1}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/kestrel/BBVP/iap/IabResult;)V

    goto :goto_38
.end method

.method public subscriptionsSupported()Z
    .registers 2

    .prologue
    .line 293
    iget-boolean v0, p0, Lcom/kestrel/BBVP/iap/IabHelper;->mSubscriptionsSupported:Z

    return v0
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.AnonymousClass1 (com.kestrel.BBVP.iap.IabHelper$1)
.class Lcom/kestrel/BBVP/iap/IabHelper$1;
.super Ljava/lang/Object;
.source "IabHelper.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/iap/IabHelper;->startSetup(Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/iap/IabHelper;

.field private final synthetic val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/iap/IabHelper;Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;)V
    .registers 3

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    iput-object p2, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 10
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .prologue
    const/4 v6, 0x0

    .line 213
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const-string v4, "Billing service connected."

    invoke-virtual {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 214
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    invoke-static {p2}, Lcom/android/vending/billing/IInAppBillingService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/vending/billing/IInAppBillingService;

    move-result-object v4

    iput-object v4, v3, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    .line 215
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    iget-object v3, v3, Lcom/kestrel/BBVP/iap/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 217
    .local v1, "packageName":Ljava/lang/String;
    :try_start_18
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const-string v4, "Checking for in-app billing 3 support."

    invoke-virtual {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 220
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    iget-object v3, v3, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v4, 0x3

    const-string v5, "inapp"

    invoke-interface {v3, v4, v1, v5}, Lcom/android/vending/billing/IInAppBillingService;->isBillingSupported(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 221
    .local v2, "response":I
    if-eqz v2, :cond_42

    .line 222
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    if-eqz v3, :cond_3c

    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    new-instance v4, Lcom/kestrel/BBVP/iap/IabResult;

    .line 223
    const-string v5, "Error checking for billing v3 support."

    invoke-direct {v4, v2, v5}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 222
    invoke-interface {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/kestrel/BBVP/iap/IabResult;)V

    .line 226
    :cond_3c
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/kestrel/BBVP/iap/IabHelper;->mSubscriptionsSupported:Z

    .line 255
    .end local v2    # "response":I
    :cond_41
    :goto_41
    return-void

    .line 229
    .restart local v2    # "response":I
    :cond_42
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "In-app billing version 3 supported for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 232
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    iget-object v3, v3, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v4, 0x3

    const-string v5, "subs"

    invoke-interface {v3, v4, v1, v5}, Lcom/android/vending/billing/IInAppBillingService;->isBillingSupported(ILjava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 233
    if-nez v2, :cond_85

    .line 234
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const-string v4, "Subscriptions AVAILABLE."

    invoke-virtual {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 235
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/kestrel/BBVP/iap/IabHelper;->mSubscriptionsSupported:Z

    .line 241
    :goto_6f
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/kestrel/BBVP/iap/IabHelper;->mSetupDone:Z
    :try_end_74
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_74} :catch_9a

    .line 252
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    if-eqz v3, :cond_41

    .line 253
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    new-instance v4, Lcom/kestrel/BBVP/iap/IabResult;

    const-string v5, "Setup successful."

    invoke-direct {v4, v6, v5}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    invoke-interface {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/kestrel/BBVP/iap/IabResult;)V

    goto :goto_41

    .line 238
    :cond_85
    :try_start_85
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Subscriptions NOT AVAILABLE. Response: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V
    :try_end_99
    .catch Landroid/os/RemoteException; {:try_start_85 .. :try_end_99} :catch_9a

    goto :goto_6f

    .line 243
    .end local v2    # "response":I
    :catch_9a
    move-exception v0

    .line 244
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    if-eqz v3, :cond_ad

    .line 245
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;

    new-instance v4, Lcom/kestrel/BBVP/iap/IabResult;

    const/16 v5, -0x3e9

    .line 246
    const-string v6, "RemoteException while setting up in-app billing."

    invoke-direct {v4, v5, v6}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 245
    invoke-interface {v3, v4}, Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/kestrel/BBVP/iap/IabResult;)V

    .line 248
    :cond_ad
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_41
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4
    .param p1, "name"    # Landroid/content/ComponentName;

    .prologue
    .line 207
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const-string v1, "Billing service disconnected."

    invoke-virtual {v0, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->logDebug(Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper$1;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/kestrel/BBVP/iap/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    .line 209
    return-void
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.AnonymousClass2 (com.kestrel.BBVP.iap.IabHelper$2)
.class Lcom/kestrel/BBVP/iap/IabHelper$2;
.super Ljava/lang/Object;
.source "IabHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/iap/IabHelper;->queryInventoryAsync(ZLjava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/iap/IabHelper;

.field private final synthetic val$handler:Landroid/os/Handler;

.field private final synthetic val$listener:Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

.field private final synthetic val$moreSkus:Ljava/util/List;

.field private final synthetic val$querySkuDetails:Z


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/iap/IabHelper;ZLjava/util/List;Landroid/os/Handler;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;)V
    .registers 6

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    iput-boolean p2, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$querySkuDetails:Z

    iput-object p3, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$moreSkus:Ljava/util/List;

    iput-object p4, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$handler:Landroid/os/Handler;

    iput-object p5, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

    .line 590
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    .line 592
    new-instance v3, Lcom/kestrel/BBVP/iap/IabResult;

    const/4 v5, 0x0

    const-string v6, "Inventory refresh successful."

    invoke-direct {v3, v5, v6}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    .line 593
    .local v3, "result":Lcom/kestrel/BBVP/iap/IabResult;
    const/4 v1, 0x0

    .line 595
    .local v1, "inv":Lcom/kestrel/BBVP/iap/Inventory;
    :try_start_9
    iget-object v5, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    iget-boolean v6, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$querySkuDetails:Z

    iget-object v7, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$moreSkus:Ljava/util/List;

    invoke-virtual {v5, v6, v7}, Lcom/kestrel/BBVP/iap/IabHelper;->queryInventory(ZLjava/util/List;)Lcom/kestrel/BBVP/iap/Inventory;
    :try_end_12
    .catch Lcom/kestrel/BBVP/iap/IabException; {:try_start_9 .. :try_end_12} :catch_27

    move-result-object v1

    .line 601
    :goto_13
    iget-object v5, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    invoke-virtual {v5}, Lcom/kestrel/BBVP/iap/IabHelper;->flagEndAsync()V

    .line 603
    move-object v4, v3

    .line 604
    .local v4, "result_f":Lcom/kestrel/BBVP/iap/IabResult;
    move-object v2, v1

    .line 605
    .local v2, "inv_f":Lcom/kestrel/BBVP/iap/Inventory;
    iget-object v5, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$handler:Landroid/os/Handler;

    new-instance v6, Lcom/kestrel/BBVP/iap/IabHelper$2$1;

    iget-object v7, p0, Lcom/kestrel/BBVP/iap/IabHelper$2;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

    invoke-direct {v6, p0, v7, v4, v2}, Lcom/kestrel/BBVP/iap/IabHelper$2$1;-><init>(Lcom/kestrel/BBVP/iap/IabHelper$2;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Inventory;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 610
    return-void

    .line 597
    .end local v2    # "inv_f":Lcom/kestrel/BBVP/iap/Inventory;
    .end local v4    # "result_f":Lcom/kestrel/BBVP/iap/IabResult;
    :catch_27
    move-exception v0

    .line 598
    .local v0, "ex":Lcom/kestrel/BBVP/iap/IabException;
    invoke-virtual {v0}, Lcom/kestrel/BBVP/iap/IabException;->getResult()Lcom/kestrel/BBVP/iap/IabResult;

    move-result-object v3

    goto :goto_13
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.AnonymousClass2.AnonymousClass1 (com.kestrel.BBVP.iap.IabHelper$2$1)
.class Lcom/kestrel/BBVP/iap/IabHelper$2$1;
.super Ljava/lang/Object;
.source "IabHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/iap/IabHelper$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/iap/IabHelper$2;

.field private final synthetic val$inv_f:Lcom/kestrel/BBVP/iap/Inventory;

.field private final synthetic val$listener:Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

.field private final synthetic val$result_f:Lcom/kestrel/BBVP/iap/IabResult;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/iap/IabHelper$2;Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Inventory;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/iap/IabHelper$2$1;->this$1:Lcom/kestrel/BBVP/iap/IabHelper$2;

    iput-object p2, p0, Lcom/kestrel/BBVP/iap/IabHelper$2$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

    iput-object p3, p0, Lcom/kestrel/BBVP/iap/IabHelper$2$1;->val$result_f:Lcom/kestrel/BBVP/iap/IabResult;

    iput-object p4, p0, Lcom/kestrel/BBVP/iap/IabHelper$2$1;->val$inv_f:Lcom/kestrel/BBVP/iap/Inventory;

    .line 605
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 607
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper$2$1;->val$listener:Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;

    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper$2$1;->val$result_f:Lcom/kestrel/BBVP/iap/IabResult;

    iget-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper$2$1;->val$inv_f:Lcom/kestrel/BBVP/iap/Inventory;

    invoke-interface {v0, v1, v2}, Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;->onQueryInventoryFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Inventory;)V

    .line 608
    return-void
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.AnonymousClass3 (com.kestrel.BBVP.iap.IabHelper$3)
.class Lcom/kestrel/BBVP/iap/IabHelper$3;
.super Ljava/lang/Object;
.source "IabHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/iap/IabHelper;->consumeAsyncInternal(Ljava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kestrel/BBVP/iap/IabHelper;

.field private final synthetic val$handler:Landroid/os/Handler;

.field private final synthetic val$multiListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;

.field private final synthetic val$purchases:Ljava/util/List;

.field private final synthetic val$singleListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/iap/IabHelper;Ljava/util/List;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Landroid/os/Handler;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;)V
    .registers 6

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    iput-object p2, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$purchases:Ljava/util/List;

    iput-object p3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$singleListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;

    iput-object p4, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$handler:Landroid/os/Handler;

    iput-object p5, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$multiListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;

    .line 915
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    .line 917
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 918
    .local v2, "results":Ljava/util/List;, "Ljava/util/List<Lcom/kestrel/BBVP/iap/IabResult;>;"
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$purchases:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3b

    .line 928
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    invoke-virtual {v3}, Lcom/kestrel/BBVP/iap/IabHelper;->flagEndAsync()V

    .line 929
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$singleListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;

    if-eqz v3, :cond_28

    .line 930
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$handler:Landroid/os/Handler;

    new-instance v4, Lcom/kestrel/BBVP/iap/IabHelper$3$1;

    iget-object v5, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$singleListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;

    iget-object v6, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$purchases:Ljava/util/List;

    invoke-direct {v4, p0, v5, v6, v2}, Lcom/kestrel/BBVP/iap/IabHelper$3$1;-><init>(Lcom/kestrel/BBVP/iap/IabHelper$3;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 936
    :cond_28
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$multiListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;

    if-eqz v3, :cond_3a

    .line 937
    iget-object v3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$handler:Landroid/os/Handler;

    new-instance v4, Lcom/kestrel/BBVP/iap/IabHelper$3$2;

    iget-object v5, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$multiListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;

    iget-object v6, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->val$purchases:Ljava/util/List;

    invoke-direct {v4, p0, v5, v6, v2}, Lcom/kestrel/BBVP/iap/IabHelper$3$2;-><init>(Lcom/kestrel/BBVP/iap/IabHelper$3;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 943
    :cond_3a
    return-void

    .line 918
    :cond_3b
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/iap/Purchase;

    .line 920
    .local v1, "purchase":Lcom/kestrel/BBVP/iap/Purchase;
    :try_start_41
    iget-object v4, p0, Lcom/kestrel/BBVP/iap/IabHelper$3;->this$0:Lcom/kestrel/BBVP/iap/IabHelper;

    invoke-virtual {v4, v1}, Lcom/kestrel/BBVP/iap/IabHelper;->consume(Lcom/kestrel/BBVP/iap/Purchase;)V

    .line 921
    new-instance v4, Lcom/kestrel/BBVP/iap/IabResult;

    const/4 v5, 0x0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Successful consume of sku "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/kestrel/BBVP/iap/Purchase;->getSku()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/kestrel/BBVP/iap/IabResult;-><init>(ILjava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_62
    .catch Lcom/kestrel/BBVP/iap/IabException; {:try_start_41 .. :try_end_62} :catch_63

    goto :goto_b

    .line 923
    :catch_63
    move-exception v0

    .line 924
    .local v0, "ex":Lcom/kestrel/BBVP/iap/IabException;
    invoke-virtual {v0}, Lcom/kestrel/BBVP/iap/IabException;->getResult()Lcom/kestrel/BBVP/iap/IabResult;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.AnonymousClass3.AnonymousClass1 (com.kestrel.BBVP.iap.IabHelper$3$1)
.class Lcom/kestrel/BBVP/iap/IabHelper$3$1;
.super Ljava/lang/Object;
.source "IabHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/iap/IabHelper$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/iap/IabHelper$3;

.field private final synthetic val$purchases:Ljava/util/List;

.field private final synthetic val$results:Ljava/util/List;

.field private final synthetic val$singleListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/iap/IabHelper$3;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;Ljava/util/List;Ljava/util/List;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$1;->this$1:Lcom/kestrel/BBVP/iap/IabHelper$3;

    iput-object p2, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$1;->val$singleListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;

    iput-object p3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$1;->val$purchases:Ljava/util/List;

    iput-object p4, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$1;->val$results:Ljava/util/List;

    .line 930
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 932
    iget-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$1;->val$singleListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;

    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$1;->val$purchases:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/kestrel/BBVP/iap/Purchase;

    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$1;->val$results:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kestrel/BBVP/iap/IabResult;

    invoke-interface {v2, v0, v1}, Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;->onConsumeFinished(Lcom/kestrel/BBVP/iap/Purchase;Lcom/kestrel/BBVP/iap/IabResult;)V

    .line 933
    return-void
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.AnonymousClass3.AnonymousClass2 (com.kestrel.BBVP.iap.IabHelper$3$2)
.class Lcom/kestrel/BBVP/iap/IabHelper$3$2;
.super Ljava/lang/Object;
.source "IabHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kestrel/BBVP/iap/IabHelper$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/kestrel/BBVP/iap/IabHelper$3;

.field private final synthetic val$multiListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;

.field private final synthetic val$purchases:Ljava/util/List;

.field private final synthetic val$results:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/kestrel/BBVP/iap/IabHelper$3;Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;Ljava/util/List;Ljava/util/List;)V
    .registers 5

    .prologue
    .line 1
    iput-object p1, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$2;->this$1:Lcom/kestrel/BBVP/iap/IabHelper$3;

    iput-object p2, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$2;->val$multiListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;

    iput-object p3, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$2;->val$purchases:Ljava/util/List;

    iput-object p4, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$2;->val$results:Ljava/util/List;

    .line 937
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 939
    iget-object v0, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$2;->val$multiListener:Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;

    iget-object v1, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$2;->val$purchases:Ljava/util/List;

    iget-object v2, p0, Lcom/kestrel/BBVP/iap/IabHelper$3$2;->val$results:Ljava/util/List;

    invoke-interface {v0, v1, v2}, Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;->onConsumeMultiFinished(Ljava/util/List;Ljava/util/List;)V

    .line 940
    return-void
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.OnConsumeFinishedListener (com.kestrel.BBVP.iap.IabHelper$OnConsumeFinishedListener)
.class public interface abstract Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeFinishedListener;
.super Ljava/lang/Object;
.source "IabHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/iap/IabHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnConsumeFinishedListener"
.end annotation


# virtual methods
.method public abstract onConsumeFinished(Lcom/kestrel/BBVP/iap/Purchase;Lcom/kestrel/BBVP/iap/IabResult;)V
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.OnConsumeMultiFinishedListener (com.kestrel.BBVP.iap.IabHelper$OnConsumeMultiFinishedListener)
.class public interface abstract Lcom/kestrel/BBVP/iap/IabHelper$OnConsumeMultiFinishedListener;
.super Ljava/lang/Object;
.source "IabHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/iap/IabHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnConsumeMultiFinishedListener"
.end annotation


# virtual methods
.method public abstract onConsumeMultiFinished(Ljava/util/List;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/iap/Purchase;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/kestrel/BBVP/iap/IabResult;",
            ">;)V"
        }
    .end annotation
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.OnIabPurchaseFinishedListener (com.kestrel.BBVP.iap.IabHelper$OnIabPurchaseFinishedListener)
.class public interface abstract Lcom/kestrel/BBVP/iap/IabHelper$OnIabPurchaseFinishedListener;
.super Ljava/lang/Object;
.source "IabHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/iap/IabHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnIabPurchaseFinishedListener"
.end annotation


# virtual methods
.method public abstract onIabPurchaseFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Purchase;)V
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.OnIabSetupFinishedListener (com.kestrel.BBVP.iap.IabHelper$OnIabSetupFinishedListener)
.class public interface abstract Lcom/kestrel/BBVP/iap/IabHelper$OnIabSetupFinishedListener;
.super Ljava/lang/Object;
.source "IabHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/iap/IabHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnIabSetupFinishedListener"
.end annotation


# virtual methods
.method public abstract onIabSetupFinished(Lcom/kestrel/BBVP/iap/IabResult;)V
.end method

###### Class com.kestrel.BBVP.iap.IabHelper.QueryInventoryFinishedListener (com.kestrel.BBVP.iap.IabHelper$QueryInventoryFinishedListener)
.class public interface abstract Lcom/kestrel/BBVP/iap/IabHelper$QueryInventoryFinishedListener;
.super Ljava/lang/Object;
.source "IabHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kestrel/BBVP/iap/IabHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "QueryInventoryFinishedListener"
.end annotation


# virtual methods
.method public abstract onQueryInventoryFinished(Lcom/kestrel/BBVP/iap/IabResult;Lcom/kestrel/BBVP/iap/Inventory;)V
.end method
