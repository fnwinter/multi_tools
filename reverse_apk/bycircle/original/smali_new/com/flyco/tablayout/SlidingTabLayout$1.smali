.class Lcom/flyco/tablayout/SlidingTabLayout$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "SlidingTabLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/flyco/tablayout/SlidingTabLayout;->addTab(ILjava/lang/String;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/flyco/tablayout/SlidingTabLayout;

.method constructor <init>(Lcom/flyco/tablayout/SlidingTabLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 260
    iput-object p1, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 4
  .line 263
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$000(Lcom/flyco/tablayout/SlidingTabLayout;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I
    move-result p1
    const/4 v0, -1
    if-eq p1, v0, :L3
  .line 265
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$100(Lcom/flyco/tablayout/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I
    move-result v0
    if-eq v0, p1, :L2
  .line 266
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$200(Lcom/flyco/tablayout/SlidingTabLayout;)Z
    move-result v0
    if-eqz v0, :L0
  .line 267
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$100(Lcom/flyco/tablayout/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V
    goto :L1
  :L0
  .line 269
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$100(Lcom/flyco/tablayout/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
  :L1
  .line 272
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$300(Lcom/flyco/tablayout/SlidingTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    if-eqz v0, :L3
  .line 273
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$300(Lcom/flyco/tablayout/SlidingTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/flyco/tablayout/listener/OnTabSelectListener;->onTabSelect(I)V
    return-void
  :L2
  .line 276
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$300(Lcom/flyco/tablayout/SlidingTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    if-eqz v0, :L3
  .line 277
    iget-object v0, p0, Lcom/flyco/tablayout/SlidingTabLayout$1;->this$0:Lcom/flyco/tablayout/SlidingTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SlidingTabLayout;->access$300(Lcom/flyco/tablayout/SlidingTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/flyco/tablayout/listener/OnTabSelectListener;->onTabReselect(I)V
  :L3
    return-void
.end method
