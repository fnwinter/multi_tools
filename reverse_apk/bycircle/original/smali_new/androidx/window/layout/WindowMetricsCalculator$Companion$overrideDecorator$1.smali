.class final synthetic Landroidx/window/layout/WindowMetricsCalculator$Companion$overrideDecorator$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.implements Lkotlin/jvm/functions/Function1;
.source "WindowMetricsCalculator.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/window/layout/WindowMetricsCalculator$Companion;->overrideDecorator(Landroidx/window/layout/WindowMetricsCalculatorDecorator;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4096
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/FunctionReferenceImpl;",
    "Lkotlin/jvm/functions/Function1<",
    "Landroidx/window/layout/WindowMetricsCalculator;",
    "Landroidx/window/layout/WindowMetricsCalculator;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.method constructor <init>(Ljava/lang/Object;)V
  .registers 9
    const-class v3, Landroidx/window/layout/WindowMetricsCalculatorDecorator;
    const-string v5, "decorate(Landroidx/window/layout/WindowMetricsCalculator;)Landroidx/window/layout/WindowMetricsCalculator;"
    const/4 v6, 0
    const/4 v1, 1
    const-string v4, "decorate"
    move-object v0, p0
    move-object v2, p1
    invoke-direct/range { v0 .. v6 }, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V
    return-void
.end method

.method public final invoke(Landroidx/window/layout/WindowMetricsCalculator;)Landroidx/window/layout/WindowMetricsCalculator;
  .registers 3
    const-string v0, "p0"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 93
    iget-object v0, p0, Landroidx/window/layout/WindowMetricsCalculator$Companion$overrideDecorator$1;->receiver:Ljava/lang/Object;
    check-cast v0, Landroidx/window/layout/WindowMetricsCalculatorDecorator;
    invoke-interface { v0, p1 }, Landroidx/window/layout/WindowMetricsCalculatorDecorator;->decorate(Landroidx/window/layout/WindowMetricsCalculator;)Landroidx/window/layout/WindowMetricsCalculator;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 93
    check-cast p1, Landroidx/window/layout/WindowMetricsCalculator;
    invoke-virtual { p0, p1 }, Landroidx/window/layout/WindowMetricsCalculator$Companion$overrideDecorator$1;->invoke(Landroidx/window/layout/WindowMetricsCalculator;)Landroidx/window/layout/WindowMetricsCalculator;
    move-result-object p1
    return-object p1
.end method
