.class final Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout;->observeIndexChange(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Lcom/angcyo/tablayout/DslTabLayoutConfig;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
  }
  d2 = {
    "<anonymous>",
    "",
    "Lcom/angcyo/tablayout/DslTabLayoutConfig;",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic $action:Lkotlin/jvm/functions/Function4;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function4<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      "Ljava/lang/Boolean;",
      "Ljava/lang/Boolean;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $config:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Lcom/angcyo/tablayout/DslTabLayoutConfig;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/angcyo/tablayout/DslTabLayoutConfig;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function4<",
      "-",
      "Ljava/lang/Integer;",
      "-",
      "Ljava/lang/Integer;",
      "-",
      "Ljava/lang/Boolean;",
      "-",
      "Ljava/lang/Boolean;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2;->$config:Lkotlin/jvm/functions/Function1;
    iput-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2;->$action:Lkotlin/jvm/functions/Function4;
    const/4 p1, 1
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 366
    check-cast p1, Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p0, p1 }, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2;->invoke(Lcom/angcyo/tablayout/DslTabLayoutConfig;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Lcom/angcyo/tablayout/DslTabLayoutConfig;)V
  .registers 4
    const-string v0, "$this$configTabLayoutConfig"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 367
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2;->$config:Lkotlin/jvm/functions/Function1;
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .line 368
    new-instance v0, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2$1;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2;->$action:Lkotlin/jvm/functions/Function4;
    invoke-direct { v0, v1 }, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2$1;-><init>(Lkotlin/jvm/functions/Function4;)V
    check-cast v0, Lkotlin/jvm/functions/Function4;
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->setOnSelectIndexChange(Lkotlin/jvm/functions/Function4;)V
    return-void
.end method
