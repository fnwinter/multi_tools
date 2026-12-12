.class final Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$3;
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
    "Landroid/view/View;",
    "Ljava/util/List<",
    "+",
    "Landroid/view/View;",
    ">;",
    "Ljava/lang/Boolean;",
    "Ljava/lang/Boolean;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\t"
  }
  d2 = {
    "<anonymous>",
    "",
    "fromView",
    "Landroid/view/View;",
    "selectViewList",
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
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$3;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 4
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
  .line 180
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/util/List;
    check-cast p3, Ljava/lang/Boolean;
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p3
    check-cast p4, Ljava/lang/Boolean;
    invoke-virtual { p4 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p4
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$3;->invoke(Landroid/view/View;Ljava/util/List;ZZ)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ljava/util/List;ZZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Ljava/util/List<",
      "+",
      "Landroid/view/View;",
      ">;ZZ)V"
    }
  .end annotation
  .registers 6
    const-string v0, "selectViewList"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 181
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$3;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabLayoutConfig()Lcom/angcyo/tablayout/DslTabLayoutConfig;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getOnSelectViewChange()Lkotlin/jvm/functions/Function4;
    move-result-object v0
    if-eqz v0, :L0
  .line 184
    invoke-static { p3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p3
  .line 185
    invoke-static { p4 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p4
  .line 181
    invoke-interface { v0, p1, p2, p3, p4 }, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-void
.end method
