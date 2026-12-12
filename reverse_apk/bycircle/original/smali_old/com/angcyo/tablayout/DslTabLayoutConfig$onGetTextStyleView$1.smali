.class final Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;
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
    "Landroid/widget/TextView;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
  }
  d2 = {
    "<anonymous>",
    "Landroid/widget/TextView;",
    "itemView",
    "Landroid/view/View;",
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
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    const/4 p1, 2
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(Landroid/view/View;I)Landroid/widget/TextView;
  .registers 7
    const-string p2, "itemView"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 110
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabTextViewId()I
    move-result p2
    const/4 v0, -1
    if-ne p2, v0, :L8
  .line 111
    instance-of p2, p1, Landroid/widget/TextView;
    if-eqz p2, :L0
    move-object p2, p1
    check-cast p2, Landroid/widget/TextView;
    goto :L1
  :L0
    const/4 p2, 0
  :L1
  .line 113
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentIndex()I
    move-result v1
    if-eq v1, v0, :L2
  .line 114
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentIndex()I
    move-result v1
    invoke-static { p1, v1 }, Lcom/angcyo/tablayout/LibExKt;->getChildOrNull(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L2
  .line 115
    instance-of v2, v1, Landroid/widget/TextView;
    if-eqz v2, :L2
    move-object p2, v1
  :L2
  .line 121
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentId()I
    move-result v1
    if-eq v1, v0, :L3
  .line 122
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorContentId()I
    move-result v1
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L3
  .line 123
    instance-of v2, v1, Landroid/widget/TextView;
    if-eqz v2, :L3
    move-object p2, v1
  :L3
  .line 129
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 130
    instance-of v2, v1, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;
    if-eqz v2, :L7
  .line 131
    check-cast v1, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentIndex()I
    move-result v2
    if-eq v2, v0, :L4
    instance-of v2, p1, Landroid/view/ViewGroup;
    if-eqz v2, :L4
  .line 132
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentIndex()I
    move-result v2
    invoke-static { p1, v2 }, Lcom/angcyo/tablayout/LibExKt;->getChildOrNull(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L4
  .line 133
    instance-of v3, v2, Landroid/widget/TextView;
    if-eqz v3, :L4
    move-object p2, v2
  :L4
  .line 139
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentId()I
    move-result v2
    if-eq v2, v0, :L5
  .line 140
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getIndicatorContentId()I
    move-result v2
    invoke-virtual { p1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L5
  .line 141
    instance-of v3, v2, Landroid/widget/TextView;
    if-eqz v3, :L5
    move-object p2, v2
  :L5
  .line 147
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentTextViewIndex()I
    move-result v2
    if-eq v2, v0, :L6
    instance-of v2, p1, Landroid/view/ViewGroup;
    if-eqz v2, :L6
  .line 148
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentTextViewIndex()I
    move-result v2
    invoke-static { p1, v2 }, Lcom/angcyo/tablayout/LibExKt;->getChildOrNull(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L6
  .line 149
    instance-of v3, v2, Landroid/widget/TextView;
    if-eqz v3, :L6
    move-object p2, v2
  :L6
  .line 155
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentTextViewId()I
    move-result v2
    if-eq v2, v0, :L7
  .line 156
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getContentTextViewId()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L7
  .line 157
    instance-of v0, p1, Landroid/widget/TextView;
    if-eqz v0, :L7
    move-object p2, p1
  :L7
  .line 163
    check-cast p2, Landroid/widget/TextView;
    goto :L9
  :L8
  .line 165
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabTextViewId()I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    move-object p2, p1
    check-cast p2, Landroid/widget/TextView;
  :L9
    return-object p2
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 109
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleView$1;->invoke(Landroid/view/View;I)Landroid/widget/TextView;
    move-result-object p1
    return-object p1
.end method
