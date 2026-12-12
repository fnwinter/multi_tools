.class final Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function4;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;->invoke(Lcom/angcyo/tablayout/DslSelectorConfig;)V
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
    "selectList",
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

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayout;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayout;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 4
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
  .line 188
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
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->invoke(ILjava/util/List;ZZ)V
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
  .registers 8
    const-string v0, "selectList"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 189
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabLayoutConfig()Lcom/angcyo/tablayout/DslTabLayoutConfig;
    move-result-object v0
    if-nez v0, :L0
  .line 190
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "\u9009\u62e9:["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]->"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " reselect:"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " fromUser:"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p4 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/angcyo/tablayout/LibExKt;->logi(Ljava/lang/Object;)V
  :L0
  .line 193
    invoke-static { p2 }, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    goto :L2
  :L1
    const/4 v0, -1
  :L2
  .line 194
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1, p1, v0 }, Lcom/angcyo/tablayout/DslTabLayout;->_animateToItem(II)V
  .line 196
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorAnim()Z
    move-result v2
    invoke-virtual { v1, v0, v2 }, Lcom/angcyo/tablayout/DslTabLayout;->_scrollToTarget(IZ)V
  .line 197
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->postInvalidate()V
  .line 200
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabLayoutConfig()Lcom/angcyo/tablayout/DslTabLayoutConfig;
    move-result-object v1
    if-eqz v1, :L3
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getOnSelectIndexChange()Lkotlin/jvm/functions/Function4;
    move-result-object v1
    if-eqz v1, :L3
  .line 201
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
  .line 203
    invoke-static { p3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p3
  .line 204
    invoke-static { p4 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p4
  .line 200
    invoke-interface { v1, p1, p2, p3, p4 }, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
  :L3
  .line 205
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->get_viewPagerDelegate()Lcom/angcyo/tablayout/ViewPagerDelegate;
    move-result-object p2
    if-eqz p2, :L4
    invoke-interface { p2, p1, v0, p3, p4 }, Lcom/angcyo/tablayout/ViewPagerDelegate;->onSetCurrentItem(IIZZ)V
  :L4
    return-void
.end method
