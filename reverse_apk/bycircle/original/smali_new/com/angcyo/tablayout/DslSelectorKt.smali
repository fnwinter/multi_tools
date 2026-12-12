.class public final Lcom/angcyo/tablayout/DslSelectorKt;
.super Ljava/lang/Object;
.source "DslSelector.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u001a)\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0019\u0008\u0002\u0010\u0004\u001a\u0013\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u00a2\u0006\u0002\u0008\u0008\u00a8\u0006\t"
  }
  d2 = {
    "dslSelector",
    "Lcom/angcyo/tablayout/DslSelector;",
    "viewGroup",
    "Landroid/view/ViewGroup;",
    "config",
    "Lkotlin/Function1;",
    "Lcom/angcyo/tablayout/DslSelectorConfig;",
    "",
    "Lkotlin/ExtensionFunctionType;",
    "TabLayout_release"
  }
  k = 2
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.method public final static dslSelector(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function1;)Lcom/angcyo/tablayout/DslSelector;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/ViewGroup;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/angcyo/tablayout/DslSelectorConfig;",
      "Lkotlin/Unit;",
      ">;)",
      "Lcom/angcyo/tablayout/DslSelector;"
    }
  .end annotation
  .registers 3
    const-string/jumbo v0, "viewGroup"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "config"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 435
    new-instance v0, Lcom/angcyo/tablayout/DslSelector;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/DslSelector;-><init>()V
  .line 436
    invoke-virtual { v0, p0, p1 }, Lcom/angcyo/tablayout/DslSelector;->install(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function1;)Lcom/angcyo/tablayout/DslSelector;
    return-object v0
.end method

.method public static synthetic dslSelector$default(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/angcyo/tablayout/DslSelector;
  .registers 4
    and-int/lit8 p2, p2, 2
    if-eqz p2, :L0
  .line 434
    sget-object p1, Lcom/angcyo/tablayout/DslSelectorKt$dslSelector$1;->INSTANCE:Lcom/angcyo/tablayout/DslSelectorKt$dslSelector$1;
    check-cast p1, Lkotlin/jvm/functions/Function1;
  :L0
    invoke-static { p0, p1 }, Lcom/angcyo/tablayout/DslSelectorKt;->dslSelector(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function1;)Lcom/angcyo/tablayout/DslSelector;
    move-result-object p0
    return-object p0
.end method
