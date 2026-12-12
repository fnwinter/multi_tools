.class final Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$2;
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
    "Ljava/lang/Integer;",
    "Ljava/lang/Boolean;",
    "Ljava/lang/Boolean;",
    "Ljava/lang/Boolean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0007\u001a\u00020\u0001H\n\u00a2\u0006\u0004\u0008\u0008\u0010\t"
  }
  d2 = {
    "<anonymous>",
    "",
    "itemView",
    "Landroid/view/View;",
    "index",
    "",
    "select",
    "fromUser",
    "invoke",
    "(Landroid/view/View;IZZ)Ljava/lang/Boolean;"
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
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 4
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(Landroid/view/View;IZZ)Ljava/lang/Boolean;
  .registers 6
    const-string v0, "itemView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 177
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabLayoutConfig()Lcom/angcyo/tablayout/DslTabLayoutConfig;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getOnSelectItemView()Lkotlin/jvm/functions/Function4;
    move-result-object v0
    if-eqz v0, :L0
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-static { p3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p3
    invoke-static { p4 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p4
    invoke-interface { v0, p1, p2, p3, p4 }, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 178
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
  .line 176
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    check-cast p3, Ljava/lang/Boolean;
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p3
    check-cast p4, Ljava/lang/Boolean;
    invoke-virtual { p4 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p4
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$2;->invoke(Landroid/view/View;IZZ)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
.end method
