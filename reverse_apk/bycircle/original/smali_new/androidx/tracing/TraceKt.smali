.class public final Landroidx/tracing/TraceKt;
.super Ljava/lang/Object;
.source "Trace.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000(\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\u001a3\u0010\u0000\u001a\u0002H\u0001\"\u0004\u0008\u0000\u0010\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00010\u0003H\u0086\u0008\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\u0006\u001a/\u0010\u0000\u001a\u0002H\u0001\"\u0004\u0008\u0000\u0010\u00012\u0006\u0010\u0007\u001a\u00020\u00042\u000e\u0008\u0004\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00010\u0003H\u0086\u0008\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\u0008\u001aA\u0010\t\u001a\u0002H\u0001\"\u0004\u0008\u0000\u0010\u00012\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u00032\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00010\u0003H\u0086\u0008\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010\r\u001aG\u0010\t\u001a\u0002H\u0001\"\u0004\u0008\u0000\u0010\u00012\u0006\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u000c2\u001e\u0008\u0004\u0010\u0005\u001a\u0018\u0008\u0001\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H\u00010\u0011\u0012\u0006\u0012\u0004\u0018\u00010\u00120\u0010H\u0086H\u00f8\u0001\u0001\u00a2\u0006\u0002\u0010\u0013\u0082\u0002\u000b\n\u0005\u0008\u009920\u0001\n\u0002\u0008\u0019\u00a8\u0006\u0014"
  }
  d2 = {
    "trace",
    "T",
    "lazyLabel",
    "Lkotlin/Function0;",
    "",
    "block",
    "(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
    "label",
    "(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
    "traceAsync",
    "lazyMethodName",
    "lazyCookie",
    "",
    "(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;",
    "methodName",
    "cookie",
    "Lkotlin/Function1;",
    "Lkotlin/coroutines/Continuation;",
    "",
    "(Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
    "tracing-ktx_release"
  }
  k = 2
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.method public final static trace(Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/String;",
      "Lkotlin/jvm/functions/Function0<",
      "+TT;>;)TT;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 3
    const-string v0, "label"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "block"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 27
    invoke-static { p0 }, Landroidx/tracing/Trace;->beginSection(Ljava/lang/String;)V
  :L0
  .line 29
    invoke-interface { p1 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    move-result-object p0
  :L1
  .line 31
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
    return-object p0
  :L2
    move-exception p0
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
    throw p0
.end method

.method public final static trace(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lkotlin/jvm/functions/Function0<",
      "Ljava/lang/String;",
      ">;",
      "Lkotlin/jvm/functions/Function0<",
      "+TT;>;)TT;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L3
  .registers 3
    const-string v0, "lazyLabel"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "block"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 49
    invoke-static { }, Landroidx/tracing/Trace;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 51
    invoke-interface { p0 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
    invoke-static { p0 }, Landroidx/tracing/Trace;->beginSection(Ljava/lang/String;)V
  :L0
  .line 54
    invoke-interface { p1 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    move-result-object p0
  :L1
    if-eqz v0, :L2
  .line 57
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
  :L2
    return-object p0
  :L3
    move-exception p0
    if-eqz v0, :L4
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
  :L4
    throw p0
.end method

.method public final static traceAsync(Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/String;",
      "I",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lkotlin/coroutines/Continuation<",
      "-TT;>;+",
      "Ljava/lang/Object;",
      ">;",
      "Lkotlin/coroutines/Continuation<",
      "-TT;>;)",
      "Ljava/lang/Object;"
    }
  .end annotation
  .catchall { :L2 .. :L3 } :L9
  .catchall { :L6 .. :L7 } :L9
  .registers 8
    instance-of v0, p3, Landroidx/tracing/TraceKt$traceAsync$1;
    if-eqz v0, :L0
    move-object v0, p3
    check-cast v0, Landroidx/tracing/TraceKt$traceAsync$1;
    iget v1, v0, Landroidx/tracing/TraceKt$traceAsync$1;->label:I
    const/high16 v2, -32768
    and-int/2addr v1, v2
    if-eqz v1, :L0
    iget p3, v0, Landroidx/tracing/TraceKt$traceAsync$1;->label:I
    sub-int/2addr p3, v2
    iput p3, v0, Landroidx/tracing/TraceKt$traceAsync$1;->label:I
    goto :L1
  :L0
    new-instance v0, Landroidx/tracing/TraceKt$traceAsync$1;
    invoke-direct { v0, p3 }, Landroidx/tracing/TraceKt$traceAsync$1;-><init>(Lkotlin/coroutines/Continuation;)V
  :L1
    iget-object p3, v0, Landroidx/tracing/TraceKt$traceAsync$1;->result:Ljava/lang/Object;
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v1
  .line 69
    iget v2, v0, Landroidx/tracing/TraceKt$traceAsync$1;->label:I
    const/4 v3, 1
    if-eqz v2, :L5
    if-ne v2, v3, :L4
    iget p1, v0, Landroidx/tracing/TraceKt$traceAsync$1;->I$0:I
    iget-object p0, v0, Landroidx/tracing/TraceKt$traceAsync$1;->L$0:Ljava/lang/Object;
    check-cast p0, Ljava/lang/String;
  :L2
    invoke-static { p3 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  :L3
    goto :L8
  :L4
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
  :L5
    invoke-static { p3 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 74
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->beginAsyncSection(Ljava/lang/String;I)V
  :L6
  .line 76
    iput-object p0, v0, Landroidx/tracing/TraceKt$traceAsync$1;->L$0:Ljava/lang/Object;
    iput p1, v0, Landroidx/tracing/TraceKt$traceAsync$1;->I$0:I
    iput v3, v0, Landroidx/tracing/TraceKt$traceAsync$1;->label:I
    invoke-interface { p2, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
  :L7
    if-ne p3, v1, :L8
    return-object v1
  :L8
  .line 78
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->endAsyncSection(Ljava/lang/String;I)V
    return-object p3
  :L9
    move-exception p2
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->endAsyncSection(Ljava/lang/String;I)V
    throw p2
.end method

.method public final static traceAsync(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lkotlin/jvm/functions/Function0<",
      "Ljava/lang/String;",
      ">;",
      "Lkotlin/jvm/functions/Function0<",
      "Ljava/lang/Integer;",
      ">;",
      "Lkotlin/jvm/functions/Function0<",
      "+TT;>;)TT;"
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L4
  .registers 4
    const-string v0, "lazyMethodName"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "lazyCookie"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "block"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 98
    invoke-static { }, Landroidx/tracing/Trace;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 99
    invoke-interface { p0 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
  .line 100
    invoke-interface { p1 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Number;
    invoke-virtual { p1 }, Ljava/lang/Number;->intValue()I
    move-result p1
  .line 101
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->beginAsyncSection(Ljava/lang/String;I)V
    goto :L1
  :L0
    const/4 p0, 0
    const/4 p1, 0
  :L1
  .line 104
    invoke-interface { p2 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    move-result-object p2
  :L2
    if-eqz p0, :L3
  .line 107
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->endAsyncSection(Ljava/lang/String;I)V
  :L3
    return-object p2
  :L4
    move-exception p2
    if-eqz p0, :L5
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->endAsyncSection(Ljava/lang/String;I)V
  :L5
    throw p2
.end method

.method private final static traceAsync$$forInline(Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/String;",
      "I",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lkotlin/coroutines/Continuation<",
      "-TT;>;+",
      "Ljava/lang/Object;",
      ">;",
      "Lkotlin/coroutines/Continuation<",
      "-TT;>;)",
      "Ljava/lang/Object;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .line 74
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->beginAsyncSection(Ljava/lang/String;I)V
  :L0
  .line 76
    invoke-interface { p2, p3 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
  :L1
  .line 78
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->endAsyncSection(Ljava/lang/String;I)V
    return-object p2
  :L2
    move-exception p2
    invoke-static { p0, p1 }, Landroidx/tracing/Trace;->endAsyncSection(Ljava/lang/String;I)V
    throw p2
.end method
