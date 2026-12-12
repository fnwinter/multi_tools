.class final Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DslTabLayoutConfig.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayoutConfig;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function2<",
    "Landroid/view/View;",
    "Ljava/lang/Integer;",
    "Landroid/view/View;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0004H\n\u00a2\u0006\u0002\u0008\u0005"
  }
  d2 = {
    "<anonymous>",
    "Landroid/view/View;",
    "itemView",
    "<anonymous parameter 1>",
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

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayoutConfig;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    const/4 p1, 2
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(Landroid/view/View;I)Landroid/view/View;
  .registers 6
    const-string p2, "itemView"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 175
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabIconViewId()I
    move-result p2
    const/4 v0, -1
    if-ne p2, v0, :L7
  .line 178
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentIndex()I
    move-result p2
    if-eq p2, v0, :L0
  .line 179
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentIndex()I
    move-result p2
    invoke-static { p1, p2 }, Lcom/angcyo/tablayout/LibExKt;->getChildOrNull(Landroid/view/View;I)Landroid/view/View;
    move-result-object p2
    if-eqz p2, :L0
    goto :L1
  :L0
    move-object p2, p1
  :L1
  .line 184
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentId()I
    move-result v1
    if-eq v1, v0, :L2
  .line 185
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentId()I
    move-result v1
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L2
    move-object p2, v1
  :L2
  .line 190
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 191
    instance-of v2, v1, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;
    if-eqz v2, :L6
  .line 192
    check-cast v1, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentIndex()I
    move-result v2
    if-eq v2, v0, :L3
    instance-of v2, p1, Landroid/view/ViewGroup;
    if-eqz v2, :L3
  .line 193
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentIndex()I
    move-result p2
    invoke-static { p1, p2 }, Lcom/angcyo/tablayout/LibExKt;->getChildOrNull(Landroid/view/View;I)Landroid/view/View;
    move-result-object p2
  :L3
  .line 196
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentId()I
    move-result v2
    if-eq v2, v0, :L4
  .line 197
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentId()I
    move-result v2
    invoke-virtual { p1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L4
    move-object p2, v2
  :L4
  .line 202
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentIconViewIndex()I
    move-result v2
    if-eq v2, v0, :L5
    instance-of v2, p1, Landroid/view/ViewGroup;
    if-eqz v2, :L5
  .line 203
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentIconViewIndex()I
    move-result p2
    invoke-static { p1, p2 }, Lcom/angcyo/tablayout/LibExKt;->getChildOrNull(Landroid/view/View;I)Landroid/view/View;
    move-result-object p2
  :L5
  .line 206
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentIconViewId()I
    move-result v2
    if-eq v2, v0, :L6
  .line 207
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentIconViewId()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L6
    return-object p1
  :L6
    return-object p2
  :L7
  .line 214
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabIconViewId()I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 174
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetIcoStyleView$1;->invoke(Landroid/view/View;I)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method
