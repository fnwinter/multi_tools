.class final Lcom/angcyo/tablayout/DslTabLayout$onTabBadgeConfig$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function3;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function3<",
    "Landroid/view/View;",
    "Lcom/angcyo/tablayout/DslTabBadge;",
    "Ljava/lang/Integer;",
    "Lcom/angcyo/tablayout/TabBadgeConfig;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001a\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\u0008"
  }
  d2 = {
    "<anonymous>",
    "Lcom/angcyo/tablayout/TabBadgeConfig;",
    "<anonymous parameter 0>",
    "Landroid/view/View;",
    "tabBadge",
    "Lcom/angcyo/tablayout/DslTabBadge;",
    "index",
    "",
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
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$onTabBadgeConfig$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 3
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(Landroid/view/View;Lcom/angcyo/tablayout/DslTabBadge;I)Lcom/angcyo/tablayout/TabBadgeConfig;
  .registers 5
    const-string v0, "<anonymous parameter 0>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "tabBadge"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 118
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$onTabBadgeConfig$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1, p3 }, Lcom/angcyo/tablayout/DslTabLayout;->getBadgeConfig(I)Lcom/angcyo/tablayout/TabBadgeConfig;
    move-result-object p1
  .line 119
    iget-object p3, p0, Lcom/angcyo/tablayout/DslTabLayout$onTabBadgeConfig$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p3 }, Lcom/angcyo/tablayout/DslTabLayout;->isInEditMode()Z
    move-result p3
    if-nez p3, :L0
  .line 120
    invoke-virtual { p2, p1 }, Lcom/angcyo/tablayout/DslTabBadge;->updateBadgeConfig(Lcom/angcyo/tablayout/TabBadgeConfig;)V
  :L0
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
  .line 117
    check-cast p1, Landroid/view/View;
    check-cast p2, Lcom/angcyo/tablayout/DslTabBadge;
    check-cast p3, Ljava/lang/Number;
    invoke-virtual { p3 }, Ljava/lang/Number;->intValue()I
    move-result p3
    invoke-virtual { p0, p1, p2, p3 }, Lcom/angcyo/tablayout/DslTabLayout$onTabBadgeConfig$1;->invoke(Landroid/view/View;Lcom/angcyo/tablayout/DslTabBadge;I)Lcom/angcyo/tablayout/TabBadgeConfig;
    move-result-object p1
    return-object p1
.end method
