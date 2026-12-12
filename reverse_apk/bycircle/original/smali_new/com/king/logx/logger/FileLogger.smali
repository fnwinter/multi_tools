.class public Lcom/king/logx/logger/FileLogger;
.super Lcom/king/logx/logger/DefaultLogger;
.source "FileLogger.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/king/logx/logger/FileLogger$Companion;,
    Lcom/king/logx/logger/FileLogger$LogWriter;
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nFileLogger.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FileLogger.kt\ncom/king/logx/logger/FileLogger\n+ 2 CoroutineExceptionHandler.kt\nkotlinx/coroutines/CoroutineExceptionHandlerKt\n+ 3 FileLoggerConfig.kt\ncom/king/logx/logger/config/FileLoggerConfig$Companion\n+ 4 FileLoggerConfig.kt\ncom/king/logx/logger/config/FileLoggerConfig$Companion$build$1\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 6 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 7 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,281:1\n48#2,4:282\n311#3,2:286\n311#4:288\n1#5:289\n6442#6:290\n1855#7,2:291\n*S KotlinDebug\n*F\n+ 1 FileLogger.kt\ncom/king/logx/logger/FileLogger\n*L\n93#1:282,4\n44#1:286,2\n44#1:288\n216#1:290\n220#1:291,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0003\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0002\u000e\u0016\u0008\u0016\u0018\u0000 /2\u00020\u0001:\u0002/0B\u0019\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\"\u0010\u0018\u001a\u00020\u00142\u0006\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u001c\u001a\u00020\u0014H\u0014J\u0008\u0010\u001d\u001a\u00020\u001eH\u0002J\u0010\u0010\u001f\u001a\u00020\u000c2\u0006\u0010 \u001a\u00020!H\u0002J\u0010\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020#H\u0002J\u0012\u0010%\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020#H\u0002J.\u0010&\u001a\u00020\u001e2\u0006\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u00142\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u00142\u0008\u0010'\u001a\u0004\u0018\u00010(H\u0014J\"\u0010)\u001a\u00020\u001e2\u0006\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u00142\u0006\u0010\u001c\u001a\u00020\u0014H\u0014J\u0010\u0010*\u001a\u00020\u001e2\u0006\u0010\u001c\u001a\u00020\u0014H\u0002J\u0008\u0010+\u001a\u00020\u001eH\u0002J\u0006\u0010,\u001a\u00020\u001eJ\u0008\u0010-\u001a\u00020.H\u0002R\u0016\u0010\u0007\u001a\n \u0008*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0017\u00a8\u00061"
  }
  d2 = {
    "Lcom/king/logx/logger/FileLogger;",
    "Lcom/king/logx/logger/DefaultLogger;",
    "context",
    "Landroid/content/Context;",
    "config",
    "Lcom/king/logx/logger/config/FileLoggerConfig;",
    "(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;)V",
    "appContext",
    "kotlin.jvm.PlatformType",
    "coroutineScope",
    "Lkotlinx/coroutines/CoroutineScope;",
    "currentWriter",
    "Lcom/king/logx/logger/FileLogger$LogWriter;",
    "fileNameFormat",
    "com/king/logx/logger/FileLogger$fileNameFormat$1",
    "Lcom/king/logx/logger/FileLogger$fileNameFormat$1;",
    "isLogInProgress",
    "Ljava/util/concurrent/atomic/AtomicBoolean;",
    "logChannel",
    "Lkotlinx/coroutines/channels/Channel;",
    "",
    "logDateFormat",
    "com/king/logx/logger/FileLogger$logDateFormat$1",
    "Lcom/king/logx/logger/FileLogger$logDateFormat$1;",
    "buildMessage",
    "priority",
    "",
    "tag",
    "message",
    "cleanupOldLogs",
    "",
    "createLogWriter",
    "reuseRecentFile",
    "",
    "createNewLogFile",
    "Ljava/io/File;",
    "logDir",
    "findLatestUsableLogFile",
    "log",
    "t",
    "",
    "println",
    "processLogMessage",
    "rotateLogFile",
    "shutdown",
    "startLogProcessor",
    "Lkotlinx/coroutines/Job;",
    "Companion",
    "LogWriter",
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

.field public final static Companion:Lcom/king/logx/logger/FileLogger$Companion;

.field private final static TAG:Ljava/lang/String; = "FileLogger"

.field private final appContext:Landroid/content/Context;

.field private final config:Lcom/king/logx/logger/config/FileLoggerConfig;

.field private final coroutineScope:Lkotlinx/coroutines/CoroutineScope;

.field private volatile currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;

.field private final fileNameFormat:Lcom/king/logx/logger/FileLogger$fileNameFormat$1;

.field private isLogInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final logChannel:Lkotlinx/coroutines/channels/Channel;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlinx/coroutines/channels/Channel<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final logDateFormat:Lcom/king/logx/logger/FileLogger$logDateFormat$1;

.method public static synthetic $r8$lambda$SlqMffzJJGX2QCMVSpLn4a8p7UQ(Lcom/king/logx/logger/FileLogger;Ljava/io/File;)Z
  .registers 2
    invoke-static { p0, p1 }, Lcom/king/logx/logger/FileLogger;->cleanupOldLogs$lambda$8(Lcom/king/logx/logger/FileLogger;Ljava/io/File;)Z
    move-result p0
    return p0
.end method

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/king/logx/logger/FileLogger$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/king/logx/logger/FileLogger$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/king/logx/logger/FileLogger;->Companion:Lcom/king/logx/logger/FileLogger$Companion;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 2
    invoke-direct { p0, p1, v0, v1, v0 }, Lcom/king/logx/logger/FileLogger;-><init>(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;)V
  .registers 5
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "config"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 45
    move-object v0, p2
    check-cast v0, Lcom/king/logx/logger/config/DefaultLoggerConfig;
    invoke-direct { p0, v0 }, Lcom/king/logx/logger/DefaultLogger;-><init>(Lcom/king/logx/logger/config/DefaultLoggerConfig;)V
  .line 44
    iput-object p2, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
  .line 47
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->appContext:Landroid/content/Context;
  .line 49
    new-instance p1, Lcom/king/logx/logger/FileLogger$fileNameFormat$1;
    invoke-direct { p1, p0 }, Lcom/king/logx/logger/FileLogger$fileNameFormat$1;-><init>(Lcom/king/logx/logger/FileLogger;)V
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->fileNameFormat:Lcom/king/logx/logger/FileLogger$fileNameFormat$1;
  .line 55
    new-instance p1, Lcom/king/logx/logger/FileLogger$logDateFormat$1;
    invoke-direct { p1, p0 }, Lcom/king/logx/logger/FileLogger$logDateFormat$1;-><init>(Lcom/king/logx/logger/FileLogger;)V
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->logDateFormat:Lcom/king/logx/logger/FileLogger$logDateFormat$1;
  .line 93
    invoke-static { }, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;
    move-result-object p1
    const/4 p2, 1
    const/4 v0, 0
    invoke-static { v0, p2, v0 }, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;
    move-result-object p2
    check-cast p2, Lkotlin/coroutines/CoroutineContext;
    invoke-virtual { p1, p2 }, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;
    move-result-object p1
  .line 282
    sget-object p2, Lkotlinx/coroutines/CoroutineExceptionHandler;->Key:Lkotlinx/coroutines/CoroutineExceptionHandler$Key;
    new-instance v1, Lcom/king/logx/logger/FileLogger$special$$inlined$CoroutineExceptionHandler$1;
    invoke-direct { v1, p2 }, Lcom/king/logx/logger/FileLogger$special$$inlined$CoroutineExceptionHandler$1;-><init>(Lkotlinx/coroutines/CoroutineExceptionHandler$Key;)V
    check-cast v1, Lkotlinx/coroutines/CoroutineExceptionHandler;
  .line 285
    check-cast v1, Lkotlin/coroutines/CoroutineContext;
  .line 93
    invoke-interface { p1, v1 }, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;
    move-result-object p1
  .line 92
    invoke-static { p1 }, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;
    move-result-object p1
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->coroutineScope:Lkotlinx/coroutines/CoroutineScope;
    const p1, 2147483647
    const/4 p2, 6
  .line 98
    invoke-static { p1, v0, v0, p2, v0 }, Lkotlinx/coroutines/channels/ChannelKt;->Channel$default(ILkotlinx/coroutines/channels/BufferOverflow;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlinx/coroutines/channels/Channel;
    move-result-object p1
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->logChannel:Lkotlinx/coroutines/channels/Channel;
  .line 100
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 p2, 0
    invoke-direct { p1, p2 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->isLogInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;
  .line 106
    invoke-direct { p0 }, Lcom/king/logx/logger/FileLogger;->startLogProcessor()Lkotlinx/coroutines/Job;
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
  .line 44
    sget-object p2, Lcom/king/logx/logger/config/FileLoggerConfig;->Companion:Lcom/king/logx/logger/config/FileLoggerConfig$Companion;
  .line 287
    new-instance p2, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;
    invoke-direct { p2 }, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;-><init>()V
    invoke-virtual { p2 }, Lcom/king/logx/logger/config/FileLoggerConfig$Builder;->build()Lcom/king/logx/logger/config/FileLoggerConfig;
    move-result-object p2
  :L0
  .line 42
    invoke-direct { p0, p1, p2 }, Lcom/king/logx/logger/FileLogger;-><init>(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;)V
    return-void
.end method

.method public final static synthetic access$getConfig$p(Lcom/king/logx/logger/FileLogger;)Lcom/king/logx/logger/config/FileLoggerConfig;
  .registers 1
  .line 42
    iget-object p0, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    return-object p0
.end method

.method public final static synthetic access$getLogChannel$p(Lcom/king/logx/logger/FileLogger;)Lkotlinx/coroutines/channels/Channel;
  .registers 1
  .line 42
    iget-object p0, p0, Lcom/king/logx/logger/FileLogger;->logChannel:Lkotlinx/coroutines/channels/Channel;
    return-object p0
.end method

.method public final static synthetic access$processLogMessage(Lcom/king/logx/logger/FileLogger;Ljava/lang/String;)V
  .registers 2
  .line 42
    invoke-direct { p0, p1 }, Lcom/king/logx/logger/FileLogger;->processLogMessage(Ljava/lang/String;)V
    return-void
.end method

.method private final cleanupOldLogs()V
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 4
  :L0
  .line 214
    sget-object v0, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    iget-object v1, p0, Lcom/king/logx/logger/FileLogger;->appContext:Landroid/content/Context;
    const-string v2, "appContext"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v2 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getLogDir()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/king/logx/util/Utils$Companion;->getCacheFileDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    new-instance v1, Lcom/king/logx/logger/FileLogger$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/king/logx/logger/FileLogger$$ExternalSyntheticLambda0;-><init>(Lcom/king/logx/logger/FileLogger;)V
    invoke-virtual { v0, v1 }, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L4
  .line 290
    new-instance v1, Lcom/king/logx/logger/FileLogger$cleanupOldLogs$$inlined$sortedBy$1;
    invoke-direct { v1 }, Lcom/king/logx/logger/FileLogger$cleanupOldLogs$$inlined$sortedBy$1;-><init>()V
    check-cast v1, Ljava/util/Comparator;
    invoke-static { v0, v1 }, Lkotlin/collections/ArraysKt;->sortedWith([Ljava/lang/Object;Ljava/util/Comparator;)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L4
  .line 217
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v2 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getMaxFileCount()I
    move-result v2
    if-le v1, v2, :L4
  .line 219
    move-object v1, v0
    check-cast v1, Ljava/lang/Iterable;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v2 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getMaxFileCount()I
    move-result v2
    sub-int/2addr v0, v2
    invoke-static { v1, v0 }, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/lang/Iterable;
  .line 291
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/io/File;
  .line 220
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
  :L2
    goto :L1
  :L3
    move-exception v0
  .line 224
    sget-object v1, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    check-cast v0, Ljava/lang/Throwable;
    invoke-virtual { v1, v0 }, Lcom/king/logx/util/Utils$Companion;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "FileLogger"
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    return-void
.end method

.method private final static cleanupOldLogs$lambda$8(Lcom/king/logx/logger/FileLogger;Ljava/io/File;)Z
  .registers 8
    const-string/jumbo v0, "this$0"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 215
    invoke-virtual { p1 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "file.name"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v2 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getFilePrefix()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    const/4 v4, 2
    const/4 v5, 0
    invoke-static { v0, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p1 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object p0, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { p0 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getFileExtension()Ljava/lang/String;
    move-result-object p0
    invoke-static { p1, p0, v3, v4, v5 }, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    return v3
.end method

.method private final createLogWriter(Z)Lcom/king/logx/logger/FileLogger$LogWriter;
  .registers 7
  .line 149
    sget-object v0, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    iget-object v1, p0, Lcom/king/logx/logger/FileLogger;->appContext:Landroid/content/Context;
    const-string v2, "appContext"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v2 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getLogDir()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/king/logx/util/Utils$Companion;->getCacheFileDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
  .line 150
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v1
    if-nez v1, :L0
    invoke-virtual { v0 }, Ljava/io/File;->mkdirs()Z
  :L0
    if-eqz p1, :L1
  .line 153
    iget-object p1, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { p1 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getReuseThresholdMillis()J
    move-result-wide v1
    const-wide/16 v3, 0
    cmp-long p1, v1, v3
    if-lez p1, :L1
  .line 155
    invoke-direct { p0, v0 }, Lcom/king/logx/logger/FileLogger;->findLatestUsableLogFile(Ljava/io/File;)Ljava/io/File;
    move-result-object p1
    if-nez p1, :L2
    invoke-direct { p0, v0 }, Lcom/king/logx/logger/FileLogger;->createNewLogFile(Ljava/io/File;)Ljava/io/File;
    move-result-object p1
    goto :L2
  :L1
  .line 157
    invoke-direct { p0, v0 }, Lcom/king/logx/logger/FileLogger;->createNewLogFile(Ljava/io/File;)Ljava/io/File;
    move-result-object p1
  :L2
  .line 160
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0 }, Lcom/king/logx/LogX$Companion;->isDebug$logx_release()Z
    move-result v0
    if-eqz v0, :L3
  .line 161
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Log file: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "FileLogger"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
  .line 163
    new-instance v0, Lcom/king/logx/logger/FileLogger$LogWriter;
    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { p1 }, Ljava/io/File;->length()J
    move-result-wide v2
    invoke-direct { v1, v2, v3 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V
    invoke-direct { v0, p1, v1 }, Lcom/king/logx/logger/FileLogger$LogWriter;-><init>(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicLong;)V
    return-object v0
.end method

.method private final createNewLogFile(Ljava/io/File;)Ljava/io/File;
  .registers 7
  .line 167
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
  .line 168
    new-instance v1, Ljava/io/File;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getFilePrefix()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lcom/king/logx/logger/FileLogger;->fileNameFormat:Lcom/king/logx/logger/FileLogger$fileNameFormat$1;
    invoke-virtual { v3 }, Lcom/king/logx/logger/FileLogger$fileNameFormat$1;->get()Ljava/lang/Object;
    move-result-object v3
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v3, Ljava/text/SimpleDateFormat;
    new-instance v4, Ljava/util/Date;
    invoke-direct { v4 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v3, v4 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v0 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getFileExtension()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, p1, v0 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    return-object v1
.end method

.method private final findLatestUsableLogFile(Ljava/io/File;)Ljava/io/File;
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 16
  .line 173
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v2 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getReuseThresholdMillis()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 177
    invoke-virtual { p1 }, Ljava/io/File;->list()[Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    if-eqz v2, :L5
  .line 178
    array-length v4, v2
    const/4 v5, 0
    const-wide/16 v6, 0
    move-object v9, v3
    move v8, v5
  :L0
    if-ge v8, v4, :L6
    aget-object v10, v2, v8
  .line 179
    const-string v11, "filename"
    invoke-static { v10, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iget-object v11, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v11 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getFilePrefix()Ljava/lang/String;
    move-result-object v11
    const/4 v12, 2
    invoke-static { v10, v11, v5, v12, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v11
    if-eqz v11, :L4
    iget-object v11, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v11 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getFileExtension()Ljava/lang/String;
    move-result-object v11
    invoke-static { v10, v11, v5, v12, v3 }, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v11
    if-nez v11, :L1
    goto :L4
  :L1
  .line 183
    new-instance v11, Ljava/io/File;
    invoke-direct { v11, p1, v10 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 185
    invoke-virtual { v11 }, Ljava/io/File;->lastModified()J
    move-result-wide v12
  :L2
    cmp-long v10, v12, v0
    if-ltz v10, :L4
    cmp-long v10, v12, v6
    if-lez v10, :L4
    move-object v9, v11
    move-wide v6, v12
    goto :L4
  :L3
    move-exception v10
  .line 195
    sget-object v11, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v11 }, Lcom/king/logx/LogX$Companion;->isDebug$logx_release()Z
    move-result v11
    if-eqz v11, :L4
  .line 196
    sget-object v11, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    check-cast v10, Ljava/lang/Throwable;
    invoke-virtual { v11, v10 }, Lcom/king/logx/util/Utils$Companion;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v10
    const-string v11, "FileLogger"
    invoke-static { v11, v10 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    add-int/lit8 v8, v8, 1
    goto :L0
  :L5
    move-object v9, v3
  :L6
    if-eqz v9, :L7
  .line 203
    invoke-virtual { v9 }, Ljava/io/File;->length()J
    move-result-wide v0
    iget-object p1, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { p1 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getMaxFileSize()J
    move-result-wide v4
    cmp-long p1, v0, v4
    if-gez p1, :L7
    invoke-virtual { v9 }, Ljava/io/File;->canWrite()Z
    move-result p1
    if-eqz p1, :L7
    move-object v3, v9
  :L7
    return-object v3
.end method

.method private final declared-synchronized processLogMessage(Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L5
  .catchall { :L0 .. :L3 } :L4
  .catchall { :L6 .. :L7 } :L4
  .catchall { :L8 .. :L9 } :L11
  .catchall { :L9 .. :L10 } :L4
  .catchall { :L12 .. :L14 } :L4
  .registers 8
    monitor-enter p0
  :L0
  .line 119
    sget-object v0, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v0, p1 }, Lcom/king/logx/util/Utils$Companion;->utf8ByteSize(Ljava/lang/String;)J
    move-result-wide v0
  .line 121
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
    if-eqz v2, :L1
  .line 122
    invoke-virtual { v2 }, Lcom/king/logx/logger/FileLogger$LogWriter;->getSize()Ljava/util/concurrent/atomic/AtomicLong;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
    add-long/2addr v2, v0
    iget-object v4, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v4 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getMaxFileSize()J
    move-result-wide v4
    cmp-long v2, v2, v4
    if-lez v2, :L2
    invoke-direct { p0 }, Lcom/king/logx/logger/FileLogger;->rotateLogFile()V
    goto :L2
  :L1
  .line 123
    move-object v2, p0
    check-cast v2, Lcom/king/logx/logger/FileLogger;
    const/4 v2, 1
  .line 124
    invoke-direct { p0, v2 }, Lcom/king/logx/logger/FileLogger;->createLogWriter(Z)Lcom/king/logx/logger/FileLogger$LogWriter;
    move-result-object v2
    iput-object v2, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
  .line 125
    invoke-direct { p0 }, Lcom/king/logx/logger/FileLogger;->cleanupOldLogs()V
  :L2
  .line 129
    iget-object v2, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
    if-eqz v2, :L10
  .line 130
    invoke-virtual { v2, p1 }, Lcom/king/logx/logger/FileLogger$LogWriter;->write(Ljava/lang/String;)V
  .line 131
    invoke-virtual { v2 }, Lcom/king/logx/logger/FileLogger$LogWriter;->getSize()Ljava/util/concurrent/atomic/AtomicLong;
    move-result-object p1
    invoke-virtual { p1, v0, v1 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 132
    iget-object p1, p0, Lcom/king/logx/logger/FileLogger;->isLogInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { p1 }, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result p1
    if-nez p1, :L10
  .line 133
    invoke-virtual { v2 }, Lcom/king/logx/logger/FileLogger$LogWriter;->close()V
  :L3
    goto :L10
  :L4
    move-exception p1
    goto :L13
  :L5
    move-exception p1
  :L6
  .line 137
    sget-object v0, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { v0 }, Lcom/king/logx/LogX$Companion;->isDebug$logx_release()Z
    move-result v0
    if-eqz v0, :L7
  .line 138
    const-string v0, "FileLogger"
    sget-object v1, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    check-cast p1, Ljava/lang/Throwable;
    invoke-virtual { v1, p1 }, Lcom/king/logx/util/Utils$Companion;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L7
    const/4 p1, 0
  :L8
  .line 141
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
    if-eqz v0, :L9
    invoke-virtual { v0 }, Lcom/king/logx/logger/FileLogger$LogWriter;->close()V
  :L9
  .line 143
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
  :L10
  .line 146
    monitor-exit p0
    return-void
  :L11
    move-exception v0
  :L12
  .line 143
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
    throw v0
  :L13
    monitor-exit p0
  :L14
    throw p1
.end method

.method private final rotateLogFile()V
  .registers 2
  .line 207
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/king/logx/logger/FileLogger$LogWriter;->close()V
  :L0
    const/4 v0, 0
  .line 208
    invoke-direct { p0, v0 }, Lcom/king/logx/logger/FileLogger;->createLogWriter(Z)Lcom/king/logx/logger/FileLogger$LogWriter;
    move-result-object v0
    iput-object v0, p0, Lcom/king/logx/logger/FileLogger;->currentWriter:Lcom/king/logx/logger/FileLogger$LogWriter;
  .line 209
    invoke-direct { p0 }, Lcom/king/logx/logger/FileLogger;->cleanupOldLogs()V
    return-void
.end method

.method private final startLogProcessor()Lkotlinx/coroutines/Job;
  .registers 7
  .line 109
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->coroutineScope:Lkotlinx/coroutines/CoroutineScope;
    new-instance v1, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;
    const/4 v2, 0
    invoke-direct { v1, p0, v2 }, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;-><init>(Lcom/king/logx/logger/FileLogger;Lkotlin/coroutines/Continuation;)V
    move-object v3, v1
    check-cast v3, Lkotlin/jvm/functions/Function2;
    const/4 v4, 3
    const/4 v5, 0
    const/4 v1, 0
    invoke-static/range { v0 .. v5 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    move-result-object v0
    return-object v0
.end method

.method protected buildMessage(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 6
    const-string v0, "message"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 258
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->logDateFormat:Lcom/king/logx/logger/FileLogger$logDateFormat$1;
    invoke-virtual { v0 }, Lcom/king/logx/logger/FileLogger$logDateFormat$1;->get()Ljava/lang/Object;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Ljava/text/SimpleDateFormat;
    new-instance v1, Ljava/util/Date;
    invoke-direct { v1 }, Ljava/util/Date;-><init>()V
    invoke-virtual { v0, v1 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  .line 259
    sget-object v1, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { v1, p1 }, Lcom/king/logx/util/Utils$Companion;->getLogLevel(I)Ljava/lang/String;
    move-result-object p1
  .line 260
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 32
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const/16 v0, 47
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, ": "
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const/16 p2, 10
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method protected log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 7
  .line 229
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->isLogInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
  .line 230
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/king/logx/logger/DefaultLogger;->log(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
  .line 231
    iget-object p1, p0, Lcom/king/logx/logger/FileLogger;->isLogInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    return-void
.end method

.method protected println(ILjava/lang/String;Ljava/lang/String;)V
  .registers 5
    const-string v0, "message"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 235
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->config:Lcom/king/logx/logger/config/FileLoggerConfig;
    invoke-virtual { v0 }, Lcom/king/logx/logger/config/FileLoggerConfig;->getLogToLogcat()Z
    move-result v0
    if-eqz v0, :L0
    invoke-super { p0, p1, p2, p3 }, Lcom/king/logx/logger/DefaultLogger;->println(ILjava/lang/String;Ljava/lang/String;)V
  :L0
  .line 238
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->logChannel:Lkotlinx/coroutines/channels/Channel;
    invoke-interface { v0 }, Lkotlinx/coroutines/channels/Channel;->isClosedForSend()Z
    move-result v0
    if-nez v0, :L1
  .line 239
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->logChannel:Lkotlinx/coroutines/channels/Channel;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/king/logx/logger/FileLogger;->buildMessage(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-interface { v0, p1 }, Lkotlinx/coroutines/channels/Channel;->trySend\u002dJP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
  :L1
  .line 242
    sget-object p1, Lcom/king/logx/LogX;->Companion:Lcom/king/logx/LogX$Companion;
    invoke-virtual { p1 }, Lcom/king/logx/LogX$Companion;->isDebug$logx_release()Z
    move-result p1
    if-eqz p1, :L2
  .line 243
    const-string p1, "FileLogger"
    const-string p2, "Log channel is closed."
    invoke-static { p1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    return-void
.end method

.method public final shutdown()V
  .registers 5
  .line 269
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->coroutineScope:Lkotlinx/coroutines/CoroutineScope;
    invoke-static { v0 }, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z
    move-result v0
    const-string v1, "FileLogger"
    if-eqz v0, :L0
  .line 270
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger;->coroutineScope:Lkotlinx/coroutines/CoroutineScope;
    const/4 v2, 1
    const/4 v3, 0
    invoke-static { v0, v3, v2, v3 }, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V
  .line 271
    const-string v0, "CoroutineScope was cancelled."
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 273
    const-string v0, "CoroutineScope was already inactive."
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
