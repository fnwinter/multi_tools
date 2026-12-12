.class Lcom/flyco/tablayout/SegmentTabLayout$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "SegmentTabLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/flyco/tablayout/SegmentTabLayout;->addTab(ILandroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/flyco/tablayout/SegmentTabLayout;

.method constructor <init>(Lcom/flyco/tablayout/SegmentTabLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 199
    iput-object p1, p0, Lcom/flyco/tablayout/SegmentTabLayout$1;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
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
  .registers 3
  .line 202
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  .line 203
    iget-object v0, p0, Lcom/flyco/tablayout/SegmentTabLayout$1;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SegmentTabLayout;->access$000(Lcom/flyco/tablayout/SegmentTabLayout;)I
    move-result v0
    if-eq v0, p1, :L0
  .line 204
    iget-object v0, p0, Lcom/flyco/tablayout/SegmentTabLayout$1;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
    invoke-virtual { v0, p1 }, Lcom/flyco/tablayout/SegmentTabLayout;->setCurrentTab(I)V
  .line 205
    iget-object v0, p0, Lcom/flyco/tablayout/SegmentTabLayout$1;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SegmentTabLayout;->access$100(Lcom/flyco/tablayout/SegmentTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    if-eqz v0, :L1
  .line 206
    iget-object v0, p0, Lcom/flyco/tablayout/SegmentTabLayout$1;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SegmentTabLayout;->access$100(Lcom/flyco/tablayout/SegmentTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/flyco/tablayout/listener/OnTabSelectListener;->onTabSelect(I)V
    return-void
  :L0
  .line 209
    iget-object v0, p0, Lcom/flyco/tablayout/SegmentTabLayout$1;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SegmentTabLayout;->access$100(Lcom/flyco/tablayout/SegmentTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    if-eqz v0, :L1
  .line 210
    iget-object v0, p0, Lcom/flyco/tablayout/SegmentTabLayout$1;->this$0:Lcom/flyco/tablayout/SegmentTabLayout;
    invoke-static { v0 }, Lcom/flyco/tablayout/SegmentTabLayout;->access$100(Lcom/flyco/tablayout/SegmentTabLayout;)Lcom/flyco/tablayout/listener/OnTabSelectListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/flyco/tablayout/listener/OnTabSelectListener;->onTabReselect(I)V
  :L1
    return-void
.end method
