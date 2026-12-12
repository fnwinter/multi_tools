.class final Lcom/king/logx/logger/FileLogger$startLogProcessor$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "FileLogger.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/logx/logger/FileLogger;->startLogProcessor()Lkotlinx/coroutines/Job;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
    "Lkotlin/jvm/functions/Function2<",
    "Lkotlinx/coroutines/CoroutineScope;",
    "Lkotlin/coroutines/Continuation<",
    "-",
    "Lkotlin/Unit;",
    ">;",
    "Ljava/lang/Object;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nFileLogger.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FileLogger.kt\ncom/king/logx/logger/FileLogger$startLogProcessor$1\n+ 2 Channels.common.kt\nkotlinx/coroutines/channels/ChannelsKt__Channels_commonKt\n*L\n1#1,281:1\n105#2:282\n82#2,6:283\n106#2,2:289\n92#2:291\n88#2,3:292\n*S KotlinDebug\n*F\n+ 1 FileLogger.kt\ncom/king/logx/logger/FileLogger$startLogProcessor$1\n*L\n111#1:282\n111#1:283,6\n111#1:289,2\n111#1:291\n111#1:292,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
  }
  d2 = {
    "<anonymous>",
    "",
    "Lkotlinx/coroutines/CoroutineScope;"
  }
  k = 3
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation
.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
  c = "com.king.logx.logger.FileLogger$startLogProcessor$1"
  f = "FileLogger.kt"
  i = {
    0
  }
  l = {
    289
  }
  m = "invokeSuspend"
  n = {
    "$this$consume$iv$iv"
  }
  s = {
    "L$1"
  }
.end annotation

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/king/logx/logger/FileLogger;

.method constructor <init>(Lcom/king/logx/logger/FileLogger;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/logx/logger/FileLogger;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/king/logx/logger/FileLogger$startLogProcessor$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->this$0:Lcom/king/logx/logger/FileLogger;
    const/4 p1, 2
    invoke-direct { p0, p1, p2 }, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V
    return-void
.end method

.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      "Lkotlin/coroutines/Continuation<",
      "*>;)",
      "Lkotlin/coroutines/Continuation<",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
  .registers 4
    new-instance p1, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;
    iget-object v0, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->this$0:Lcom/king/logx/logger/FileLogger;
    invoke-direct { p1, v0, p2 }, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;-><init>(Lcom/king/logx/logger/FileLogger;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlinx/coroutines/CoroutineScope;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lkotlin/Unit;",
      ">;)",
      "Ljava/lang/Object;"
    }
  .end annotation
  .registers 3
    invoke-virtual { p0, p1, p2 }, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .catchall { :L0 .. :L1 } :L9
  .catchall { :L4 .. :L8 } :L9
  .catchall { :L10 .. :L11 } :L11
  .registers 8
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 109
    iget v1, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->label:I
    const/4 v2, 0
    const/4 v3, 1
    if-eqz v1, :L3
    if-ne v1, v3, :L2
    iget-object v1, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->L$2:Ljava/lang/Object;
    check-cast v1, Lkotlinx/coroutines/channels/ChannelIterator;
    iget-object v4, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->L$1:Ljava/lang/Object;
    check-cast v4, Lkotlinx/coroutines/channels/ReceiveChannel;
    iget-object v5, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->L$0:Ljava/lang/Object;
    check-cast v5, Lcom/king/logx/logger/FileLogger;
  :L0
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  :L1
    goto :L6
  :L2
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 111
    iget-object p1, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->this$0:Lcom/king/logx/logger/FileLogger;
    invoke-static { p1 }, Lcom/king/logx/logger/FileLogger;->access$getLogChannel$p(Lcom/king/logx/logger/FileLogger;)Lkotlinx/coroutines/channels/Channel;
    move-result-object p1
    move-object v4, p1
    check-cast v4, Lkotlinx/coroutines/channels/ReceiveChannel;
    iget-object p1, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->this$0:Lcom/king/logx/logger/FileLogger;
  :L4
  .line 289
    invoke-interface { v4 }, Lkotlinx/coroutines/channels/ReceiveChannel;->iterator()Lkotlinx/coroutines/channels/ChannelIterator;
    move-result-object v1
    move-object v5, p1
  :L5
    iput-object v5, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->L$0:Ljava/lang/Object;
    iput-object v4, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->L$1:Ljava/lang/Object;
    iput-object v1, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->L$2:Ljava/lang/Object;
    iput v3, p0, Lcom/king/logx/logger/FileLogger$startLogProcessor$1;->label:I
    invoke-interface { v1, p0 }, Lkotlinx/coroutines/channels/ChannelIterator;->hasNext(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L6
    return-object v0
  :L6
    check-cast p1, Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L7
    invoke-interface { v1 }, Lkotlinx/coroutines/channels/ChannelIterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
  .line 112
    invoke-static { v5, p1 }, Lcom/king/logx/logger/FileLogger;->access$processLogMessage(Lcom/king/logx/logger/FileLogger;Ljava/lang/String;)V
    goto :L5
  :L7
  .line 290
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
  :L8
  .line 291
    invoke-static { v4, v2 }, Lkotlinx/coroutines/channels/ChannelsKt;->cancelConsumed(Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/lang/Throwable;)V
  .line 114
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
  :L9
    move-exception p1
  :L10
  .line 294
    throw p1
  :L11
    move-exception v0
  .line 291
    invoke-static { v4, p1 }, Lkotlinx/coroutines/channels/ChannelsKt;->cancelConsumed(Lkotlinx/coroutines/channels/ReceiveChannel;Ljava/lang/Throwable;)V
    throw v0
.end method
