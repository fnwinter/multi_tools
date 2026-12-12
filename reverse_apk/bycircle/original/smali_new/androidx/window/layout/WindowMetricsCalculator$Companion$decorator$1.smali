.class final Landroidx/window/layout/WindowMetricsCalculator$Companion$decorator$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "WindowMetricsCalculator.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/layout/WindowMetricsCalculator$Companion;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Landroidx/window/layout/WindowMetricsCalculator;",
    "Landroidx/window/layout/WindowMetricsCalculator;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
  }
  d2 = {
    "<anonymous>",
    "Landroidx/window/layout/WindowMetricsCalculator;",
    "it",
    "invoke"
  }
  k = 3
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Landroidx/window/layout/WindowMetricsCalculator$Companion$decorator$1;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Landroidx/window/layout/WindowMetricsCalculator$Companion$decorator$1;
    invoke-direct { v0 }, Landroidx/window/layout/WindowMetricsCalculator$Companion$decorator$1;-><init>()V
    sput-object v0, Landroidx/window/layout/WindowMetricsCalculator$Companion$decorator$1;->INSTANCE:Landroidx/window/layout/WindowMetricsCalculator$Companion$decorator$1;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(Landroidx/window/layout/WindowMetricsCalculator;)Landroidx/window/layout/WindowMetricsCalculator;
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 82
    check-cast p1, Landroidx/window/layout/WindowMetricsCalculator;
    invoke-virtual { p0, p1 }, Landroidx/window/layout/WindowMetricsCalculator$Companion$decorator$1;->invoke(Landroidx/window/layout/WindowMetricsCalculator;)Landroidx/window/layout/WindowMetricsCalculator;
    move-result-object p1
    return-object p1
.end method
