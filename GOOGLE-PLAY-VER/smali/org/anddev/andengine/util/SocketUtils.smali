###### Class org.anddev.andengine.util.SocketUtils (org.anddev.andengine.util.SocketUtils)
.class public Lorg/anddev/andengine/util/SocketUtils;
.super Ljava/lang/Object;
.source "SocketUtils.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static closeSocket(Ljava/net/DatagramSocket;)V
    .registers 2
    .param p0, "pDatagramSocket"    # Ljava/net/DatagramSocket;

    .prologue
    .line 41
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_b

    .line 42
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->close()V

    .line 44
    :cond_b
    return-void
.end method

.method public static closeSocket(Ljava/net/ServerSocket;)V
    .registers 3
    .param p0, "pServerSocket"    # Ljava/net/ServerSocket;

    .prologue
    .line 57
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_b

    .line 59
    :try_start_8
    invoke-virtual {p0}, Ljava/net/ServerSocket;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_c

    .line 64
    :cond_b
    :goto_b
    return-void

    .line 60
    :catch_c
    move-exception v0

    .line 61
    .local v0, "e":Ljava/io/IOException;
    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/Throwable;)V

    goto :goto_b
.end method

.method public static closeSocket(Ljava/net/Socket;)V
    .registers 3
    .param p0, "pSocket"    # Ljava/net/Socket;

    .prologue
    .line 47
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/net/Socket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_b

    .line 49
    :try_start_8
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_c

    .line 54
    :cond_b
    :goto_b
    return-void

    .line 50
    :catch_c
    move-exception v0

    .line 51
    .local v0, "e":Ljava/io/IOException;
    invoke-static {v0}, Lorg/anddev/andengine/util/Debug;->e(Ljava/lang/Throwable;)V

    goto :goto_b
.end method
