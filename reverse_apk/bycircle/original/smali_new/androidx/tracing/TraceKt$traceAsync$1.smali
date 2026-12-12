.class final Landroidx/tracing/TraceKt$traceAsync$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "Trace.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/tracing/TraceKt;->traceAsync(Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Lkotlin/coroutines/jvm/internal/ContinuationImpl;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nTrace.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Trace.kt\nandroidx/tracing/TraceKt$traceAsync$1\n*L\n1#1,111:1\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    1,
    8,
    0
  }
  xi = 176
.end annotation
.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
  c = "androidx.tracing.TraceKt"
  f = "Trace.kt"
  i = {
    0,
    0
  }
  l = {
    76
  }
  m = "traceAsync"
  n = {
    "methodName",
    "cookie"
  }
  s = {
    "L$0",
    "I$0"
  }
.end annotation

.field I$0:I

.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.method constructor <init>(Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Landroidx/tracing/TraceKt$traceAsync$1;",
      ">;)V"
    }
  .end annotation
  .registers 2
    invoke-direct { p0, p1 }, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V
    return-void
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
    iput-object p1, p0, Landroidx/tracing/TraceKt$traceAsync$1;->result:Ljava/lang/Object;
    iget p1, p0, Landroidx/tracing/TraceKt$traceAsync$1;->label:I
    const/high16 v0, -32768
    or-int/2addr p1, v0
    iput p1, p0, Landroidx/tracing/TraceKt$traceAsync$1;->label:I
    const/4 p1, 0
    move-object v0, p0
    check-cast v0, Lkotlin/coroutines/Continuation;
    const/4 v1, 0
    invoke-static { v1, p1, v1, v0 }, Landroidx/tracing/TraceKt;->traceAsync(Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method
