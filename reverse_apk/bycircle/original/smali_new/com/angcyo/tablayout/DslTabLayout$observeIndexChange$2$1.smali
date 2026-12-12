.class final Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function4;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2;->invoke(Lcom/angcyo/tablayout/DslTabLayoutConfig;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function4<",
    "Ljava/lang/Integer;",
    "Ljava/util/List<",
    "+",
    "Ljava/lang/Integer;",
    ">;",
    "Ljava/lang/Boolean;",
    "Ljava/lang/Boolean;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\t"
  }
  d2 = {
    "<anonymous>",
    "",
    "fromIndex",
    "",
    "selectIndexList",
    "",
    "reselect",
    "",
    "fromUser",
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

.method constructor <init>(Lkotlin/jvm/functions/Function4;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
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
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2$1;->$action:Lkotlin/jvm/functions/Function4;
    const/4 p1, 4
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
  .line 368
    check-cast p1, Ljava/lang/Number;
    invoke-virtual { p1 }, Ljava/lang/Number;->intValue()I
    move-result p1
    check-cast p2, Ljava/util/List;
    check-cast p3, Ljava/lang/Boolean;
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p3
    check-cast p4, Ljava/lang/Boolean;
    invoke-virtual { p4 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p4
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2$1;->invoke(ILjava/util/List;ZZ)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(ILjava/util/List;ZZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;ZZ)V"
    }
  .end annotation
  .registers 6
    const-string v0, "selectIndexList"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 369
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$observeIndexChange$2$1;->$action:Lkotlin/jvm/functions/Function4;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { p2 }, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/Integer;
    if-eqz p2, :L0
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    goto :L1
  :L0
    const/4 p2, -1
  :L1
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-static { p3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p3
    invoke-static { p4 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p4
    invoke-interface { v0, p1, p2, p3, p4 }, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
