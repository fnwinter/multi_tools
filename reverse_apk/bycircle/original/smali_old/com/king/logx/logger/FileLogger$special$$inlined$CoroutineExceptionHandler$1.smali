.class public final Lcom/king/logx/logger/FileLogger$special$$inlined$CoroutineExceptionHandler$1;
.super Lkotlin/coroutines/AbstractCoroutineContextElement;
.implements Lkotlinx/coroutines/CoroutineExceptionHandler;
.source "CoroutineExceptionHandler.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/logx/logger/FileLogger;-><init>(Landroid/content/Context;Lcom/king/logx/logger/config/FileLoggerConfig;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nCoroutineExceptionHandler.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CoroutineExceptionHandler.kt\nkotlinx/coroutines/CoroutineExceptionHandlerKt$CoroutineExceptionHandler$1\n+ 2 FileLogger.kt\ncom/king/logx/logger/FileLogger\n*L\n1#1,110:1\n94#2,2:111\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u00012\u00020\u0002J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t\u00b8\u0006\u0000"
  }
  d2 = {
    "kotlinx/coroutines/CoroutineExceptionHandlerKt$CoroutineExceptionHandler$1",
    "Lkotlin/coroutines/AbstractCoroutineContextElement;",
    "Lkotlinx/coroutines/CoroutineExceptionHandler;",
    "handleException",
    "",
    "context",
    "Lkotlin/coroutines/CoroutineContext;",
    "exception",
    "",
    "kotlinx-coroutines-core"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>(Lkotlinx/coroutines/CoroutineExceptionHandler$Key;)V
  .registers 2
  .line 48
    check-cast p1, Lkotlin/coroutines/CoroutineContext$Key;
    invoke-direct { p0, p1 }, Lkotlin/coroutines/AbstractCoroutineContextElement;-><init>(Lkotlin/coroutines/CoroutineContext$Key;)V
    return-void
.end method

.method public handleException(Lkotlin/coroutines/CoroutineContext;Ljava/lang/Throwable;)V
  .registers 3
  .line 111
    sget-object p1, Lcom/king/logx/util/Utils;->Companion:Lcom/king/logx/util/Utils$Companion;
    invoke-virtual { p1, p2 }, Lcom/king/logx/util/Utils$Companion;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object p1
    const-string p2, "FileLogger"
    invoke-static { p2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
