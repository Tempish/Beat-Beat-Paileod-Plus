###### Class com.google.android.gms.common.GooglePlayServicesClient (com.google.android.gms.common.GooglePlayServicesClient)
.class public interface abstract Lcom/google/android/gms/common/GooglePlayServicesClient;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;,
        Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
    }
.end annotation


# virtual methods
.method public abstract connect()V
.end method

.method public abstract disconnect()V
.end method

.method public abstract isConnected()Z
.end method

.method public abstract isConnecting()Z
.end method

.method public abstract isConnectionCallbacksRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)Z
.end method

.method public abstract isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z
.end method

.method public abstract registerConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
.end method

.method public abstract registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
.end method

.method public abstract unregisterConnectionCallbacks(Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;)V
.end method

.method public abstract unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V
.end method

###### Class com.google.android.gms.common.GooglePlayServicesClient.ConnectionCallbacks (com.google.android.gms.common.GooglePlayServicesClient$ConnectionCallbacks)
.class public interface abstract Lcom/google/android/gms/common/GooglePlayServicesClient$ConnectionCallbacks;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/common/GooglePlayServicesClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ConnectionCallbacks"
.end annotation


# virtual methods
.method public abstract onConnected(Landroid/os/Bundle;)V
.end method

.method public abstract onDisconnected()V
.end method

###### Class com.google.android.gms.common.GooglePlayServicesClient.OnConnectionFailedListener (com.google.android.gms.common.GooglePlayServicesClient$OnConnectionFailedListener)
.class public interface abstract Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/common/GooglePlayServicesClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnConnectionFailedListener"
.end annotation


# virtual methods
.method public abstract onConnectionFailed(Lcom/google/android/gms/common/ConnectionResult;)V
.end method
