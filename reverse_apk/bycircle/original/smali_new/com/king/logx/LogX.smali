.class public final Lcom/king/logx/LogX;
.super Ljava/lang/Object;
.source "LogX.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/logx/LogX$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
  }
  d2 = {
    "Lcom/king/logx/LogX;",
    "",
    "()V",
    "Companion",
    "logx_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field public final static ASSERT:I = 7

.field public final static Companion:Lcom/king/logx/LogX$Companion;

.field public final static DEBUG:I = 3

.field public final static ERROR:I = 6

.field public final static INFO:I = 4

.field public final static VERBOSE:I = 2

.field public final static WARN:I = 5

.field private final static internalIgnore:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private static isDebug:Z

.field private static logger:Lcom/king/logx/logger/Logger;

.method static constructor <clinit>()V
  .registers 5
    new-instance v0, Lcom/king/logx/LogX$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/king/logx/LogX$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    const/4 v0, 1
  .line 94
    sput-boolean v0, Lcom/king/logx/LogX;->isDebug:Z
    const/4 v2, 6
  .line 98
    new-array v2, v2, [Ljava/lang/String;
    const-class v3, Lcom/king/logx/LogX;
    invoke-virtual { v3 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "LogX::class.java.name"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v4, 0
    aput-object v3, v2, v4
    const-class v3, Lcom/king/logx/LogX$Companion;
  .line 99
    invoke-virtual { v3 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "Companion::class.java.name"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    aput-object v3, v2, v0
  .line 98
    const-class v3, Lcom/king/logx/logger/DefaultLogger;
  .line 100
    invoke-virtual { v3 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "DefaultLogger::class.java.name"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v4, 2
    aput-object v3, v2, v4
  .line 98
    const-class v3, Lcom/king/logx/logger/CompositeLogger;
  .line 101
    invoke-virtual { v3 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "CompositeLogger::class.java.name"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v4, 3
    aput-object v3, v2, v4
  .line 98
    const-class v3, Lcom/king/logx/logger/Logger;
  .line 102
    invoke-virtual { v3 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "Logger::class.java.name"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v4, 4
    aput-object v3, v2, v4
  .line 98
    const-class v3, Lcom/king/logx/logger/ILogger;
  .line 103
    invoke-virtual { v3 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "ILogger::class.java.name"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v4, 5
    aput-object v3, v2, v4
  .line 97
    invoke-static { v2 }, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v2
    sput-object v2, Lcom/king/logx/LogX;->internalIgnore:Ljava/util/Set;
  .line 112
    new-instance v2, Lcom/king/logx/logger/DefaultLogger;
    invoke-direct { v2, v1, v0, v1 }, Lcom/king/logx/logger/DefaultLogger;-><init>(Lcom/king/logx/logger/config/DefaultLoggerConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    check-cast v2, Lcom/king/logx/logger/Logger;
    sput-object v2, Lcom/king/logx/LogX;->logger:Lcom/king/logx/logger/Logger;
    return-void
.end method

.method private constructor <init>()V
  .registers 2
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
.end method

.method public final static synthetic access$getInternalIgnore$cp()Ljava/util/Set;
  .registers 1
  .line 38
    sget-object v0, Lcom/king/logx/LogX;->internalIgnore:Ljava/util/Set;
    return-object v0
.end method

.method public final static synthetic access$getLogger$cp()Lcom/king/logx/logger/Logger;
  .registers 1
  .line 38
    sget-object v0, Lcom/king/logx/LogX;->logger:Lcom/king/logx/logger/Logger;
    return-object v0
.end method

.method public final static synthetic access$isDebug$cp()Z
  .registers 1
  .line 38
    sget-boolean v0, Lcom/king/logx/LogX;->isDebug:Z
    return v0
.end method

.method public final static synthetic access$setDebug$cp(Z)V
  .registers 1
  .line 38
    sput-boolean p0, Lcom/king/logx/LogX;->isDebug:Z
    return-void
.end method

.method public final static synthetic access$setLogger$cp(Lcom/king/logx/logger/Logger;)V
  .registers 1
  .line 38
    sput-object p0, Lcom/king/logx/LogX;->logger:Lcom/king/logx/logger/Logger;
    return-void
.end method

.method public static varargs d(Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static d(Ljava/lang/Throwable;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->d(Ljava/lang/Throwable;)V
    return-void
.end method

.method public static varargs d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1, p2 }, Lcom/king/logx/LogX$Companion;->d(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs e(Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static e(Ljava/lang/Throwable;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->e(Ljava/lang/Throwable;)V
    return-void
.end method

.method public static varargs e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1, p2 }, Lcom/king/logx/LogX$Companion;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static format(Lcom/king/logx/logger/LogFormat;)Lcom/king/logx/logger/ILogger;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->format(Lcom/king/logx/logger/LogFormat;)Lcom/king/logx/logger/ILogger;
    move-result-object p0
    return-object p0
.end method

.method public static varargs i(Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static i(Ljava/lang/Throwable;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->i(Ljava/lang/Throwable;)V
    return-void
.end method

.method public static varargs i(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1, p2 }, Lcom/king/logx/LogX$Companion;->i(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static log(ILjava/lang/String;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->log(ILjava/lang/String;)V
    return-void
.end method

.method public static log(ILjava/lang/Throwable;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->log(ILjava/lang/Throwable;)V
    return-void
.end method

.method public static log(ILjava/lang/Throwable;Ljava/lang/String;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1, p2 }, Lcom/king/logx/LogX$Companion;->log(ILjava/lang/Throwable;Ljava/lang/String;)V
    return-void
.end method

.method public static offset(I)Lcom/king/logx/logger/ILogger;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->offset(I)Lcom/king/logx/logger/ILogger;
    move-result-object p0
    return-object p0
.end method

.method public final static setLogger(Lcom/king/logx/logger/Logger;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->setLogger(Lcom/king/logx/logger/Logger;)V
    return-void
.end method

.method public static tag(Ljava/lang/String;)Lcom/king/logx/logger/ILogger;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->tag(Ljava/lang/String;)Lcom/king/logx/logger/ILogger;
    move-result-object p0
    return-object p0
.end method

.method public static varargs v(Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->v(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static v(Ljava/lang/Throwable;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->v(Ljava/lang/Throwable;)V
    return-void
.end method

.method public static varargs v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1, p2 }, Lcom/king/logx/LogX$Companion;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs w(Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->w(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static w(Ljava/lang/Throwable;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->w(Ljava/lang/Throwable;)V
    return-void
.end method

.method public static varargs w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1, p2 }, Lcom/king/logx/LogX$Companion;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static varargs wtf(Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1 }, Lcom/king/logx/LogX$Companion;->wtf(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public static wtf(Ljava/lang/Throwable;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0 }, Lcom/king/logx/LogX$Companion;->wtf(Ljava/lang/Throwable;)V
    return-void
.end method

.method public static varargs wtf(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0, p0, p1, p2 }, Lcom/king/logx/LogX$Companion;->wtf(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method
