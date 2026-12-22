###### Class org.godotengine.godot.variant.Callable (org.godotengine.godot.variant.Callable)
.class public final Lorg/godotengine/godot/variant/Callable;
.super Ljava/lang/Object;
.source "Callable.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/godotengine/godot/variant/Callable$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u0011\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J!\u0010\u0006\u001a\u0004\u0018\u00010\u00012\u0012\u0010\u0007\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\u0008\"\u00020\u0001\u00a2\u0006\u0002\u0010\tJ\u0008\u0010\n\u001a\u00020\u0003H\u0002J\u0008\u0010\u000b\u001a\u00020\u000cH\u0004R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lorg/godotengine/godot/variant/Callable;",
        "",
        "nativeCallablePointer",
        "",
        "<init>",
        "(J)V",
        "call",
        "params",
        "",
        "([Ljava/lang/Object;)Ljava/lang/Object;",
        "getNativePointer",
        "finalize",
        "",
        "Companion",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lorg/godotengine/godot/variant/Callable$Companion;


# instance fields
.field private final nativeCallablePointer:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/godotengine/godot/variant/Callable$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/godotengine/godot/variant/Callable$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/godotengine/godot/variant/Callable;->Companion:Lorg/godotengine/godot/variant/Callable$Companion;

    return-void
.end method

.method private constructor <init>(J)V
    .registers 3
    .param p1, "nativeCallablePointer"    # J

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lorg/godotengine/godot/variant/Callable;->nativeCallablePointer:J

    return-void
.end method

.method public static final synthetic access$nativeCall(J[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .param p0, "pointer"    # J
    .param p2, "params"    # [Ljava/lang/Object;

    .line 38
    invoke-static {p0, p1, p2}, Lorg/godotengine/godot/variant/Callable;->nativeCall(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$nativeCallObject(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p0, "godotObjectId"    # J
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "params"    # [Ljava/lang/Object;

    .line 38
    invoke-static {p0, p1, p2, p3}, Lorg/godotengine/godot/variant/Callable;->nativeCallObject(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$nativeCallObjectDeferred(JLjava/lang/String;[Ljava/lang/Object;)V
    .registers 4
    .param p0, "godotObjectId"    # J
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "params"    # [Ljava/lang/Object;

    .line 38
    invoke-static {p0, p1, p2, p3}, Lorg/godotengine/godot/variant/Callable;->nativeCallObjectDeferred(JLjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static final synthetic access$releaseNativePointer(J)V
    .registers 2
    .param p0, "nativePointer"    # J

    .line 38
    invoke-static {p0, p1}, Lorg/godotengine/godot/variant/Callable;->releaseNativePointer(J)V

    return-void
.end method

.method public static final varargs call(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p0, "godotObjectId"    # J
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "methodParameters"    # [Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lorg/godotengine/godot/variant/Callable;->Companion:Lorg/godotengine/godot/variant/Callable$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/godotengine/godot/variant/Callable$Companion;->call(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 48
    return-object v0
.end method

.method public static final varargs callDeferred(JLjava/lang/String;[Ljava/lang/Object;)V
    .registers 5
    .param p0, "godotObjectId"    # J
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "methodParameters"    # [Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lorg/godotengine/godot/variant/Callable;->Companion:Lorg/godotengine/godot/variant/Callable$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lorg/godotengine/godot/variant/Callable$Companion;->callDeferred(JLjava/lang/String;[Ljava/lang/Object;)V

    .line 56
    return-void
.end method

.method private final getNativePointer()J
    .registers 3

    .line 85
    iget-wide v0, p0, Lorg/godotengine/godot/variant/Callable;->nativeCallablePointer:J

    return-wide v0
.end method

.method private static final native nativeCall(J[Ljava/lang/Object;)Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method private static final native nativeCallObject(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method private static final native nativeCallObjectDeferred(JLjava/lang/String;[Ljava/lang/Object;)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method

.method private static final native releaseNativePointer(J)V
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation
.end method


# virtual methods
.method public final varargs call([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .param p1, "params"    # [Ljava/lang/Object;

    const-string v0, "params"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    iget-wide v0, p0, Lorg/godotengine/godot/variant/Callable;->nativeCallablePointer:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    .line 76
    const/4 v0, 0x0

    return-object v0

    .line 79
    :cond_f
    sget-object v0, Lorg/godotengine/godot/variant/Callable;->Companion:Lorg/godotengine/godot/variant/Callable$Companion;

    iget-wide v1, p0, Lorg/godotengine/godot/variant/Callable;->nativeCallablePointer:J

    invoke-static {v0, v1, v2, p1}, Lorg/godotengine/godot/variant/Callable$Companion;->access$nativeCall(Lorg/godotengine/godot/variant/Callable$Companion;J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected final finalize()V
    .registers 4

    .line 92
    sget-object v0, Lorg/godotengine/godot/variant/Callable;->Companion:Lorg/godotengine/godot/variant/Callable$Companion;

    iget-wide v1, p0, Lorg/godotengine/godot/variant/Callable;->nativeCallablePointer:J

    invoke-static {v0, v1, v2}, Lorg/godotengine/godot/variant/Callable$Companion;->access$releaseNativePointer(Lorg/godotengine/godot/variant/Callable$Companion;J)V

    .line 93
    return-void
.end method

###### Class org.godotengine.godot.variant.Callable.Companion (org.godotengine.godot.variant.Callable$Companion)
.class public final Lorg/godotengine/godot/variant/Callable$Companion;
.super Ljava/lang/Object;
.source "Callable.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/godotengine/godot/variant/Callable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\t\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J3\u0010\u0004\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0012\u0010\t\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\n\"\u00020\u0001H\u0007\u00a2\u0006\u0002\u0010\u000bJ1\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0012\u0010\t\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\n\"\u00020\u0001H\u0007\u00a2\u0006\u0002\u0010\u000eJ#\u0010\u000f\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0010\u001a\u00020\u00062\u000e\u0010\u0011\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\nH\u0083 J+\u0010\u0012\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u000e\u0010\u0011\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\nH\u0083 J)\u0010\u0013\u001a\u00020\r2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u000e\u0010\u0011\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00010\nH\u0083 J\u0011\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u0006H\u0083 \u00a8\u0006\u0016"
    }
    d2 = {
        "Lorg/godotengine/godot/variant/Callable$Companion;",
        "",
        "<init>",
        "()V",
        "call",
        "godotObjectId",
        "",
        "methodName",
        "",
        "methodParameters",
        "",
        "(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;",
        "callDeferred",
        "",
        "(JLjava/lang/String;[Ljava/lang/Object;)V",
        "nativeCall",
        "pointer",
        "params",
        "nativeCallObject",
        "nativeCallObjectDeferred",
        "releaseNativePointer",
        "nativePointer",
        "lib_templateDebug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/godotengine/godot/variant/Callable$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$nativeCall(Lorg/godotengine/godot/variant/Callable$Companion;J[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p0, "$this"    # Lorg/godotengine/godot/variant/Callable$Companion;
    .param p1, "pointer"    # J
    .param p3, "params"    # [Ljava/lang/Object;

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lorg/godotengine/godot/variant/Callable$Companion;->nativeCall(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$releaseNativePointer(Lorg/godotengine/godot/variant/Callable$Companion;J)V
    .registers 3
    .param p0, "$this"    # Lorg/godotengine/godot/variant/Callable$Companion;
    .param p1, "nativePointer"    # J

    .line 41
    invoke-direct {p0, p1, p2}, Lorg/godotengine/godot/variant/Callable$Companion;->releaseNativePointer(J)V

    return-void
.end method

.method private final nativeCall(J[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .param p1, "pointer"    # J
    .param p3, "params"    # [Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    invoke-static {p1, p2, p3}, Lorg/godotengine/godot/variant/Callable;->access$nativeCall(J[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 59
    return-object v0
.end method

.method private final nativeCallObject(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .param p1, "godotObjectId"    # J
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "params"    # [Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    invoke-static {p1, p2, p3, p4}, Lorg/godotengine/godot/variant/Callable;->access$nativeCallObject(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 62
    return-object v0
.end method

.method private final nativeCallObjectDeferred(JLjava/lang/String;[Ljava/lang/Object;)V
    .registers 5
    .param p1, "godotObjectId"    # J
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "params"    # [Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    invoke-static {p1, p2, p3, p4}, Lorg/godotengine/godot/variant/Callable;->access$nativeCallObjectDeferred(JLjava/lang/String;[Ljava/lang/Object;)V

    .line 65
    return-void
.end method

.method private final releaseNativePointer(J)V
    .registers 3
    .param p1, "nativePointer"    # J
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    invoke-static {p1, p2}, Lorg/godotengine/godot/variant/Callable;->access$releaseNativePointer(J)V

    .line 68
    return-void
.end method


# virtual methods
.method public final varargs call(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .param p1, "godotObjectId"    # J
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "methodParameters"    # [Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "methodName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "methodParameters"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/godotengine/godot/variant/Callable$Companion;->nativeCallObject(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final varargs callDeferred(JLjava/lang/String;[Ljava/lang/Object;)V
    .registers 6
    .param p1, "godotObjectId"    # J
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "methodParameters"    # [Ljava/lang/Object;
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "methodName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "methodParameters"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/godotengine/godot/variant/Callable$Companion;->nativeCallObjectDeferred(JLjava/lang/String;[Ljava/lang/Object;)V

    .line 56
    return-void
.end method
