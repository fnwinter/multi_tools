.class Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "LocateCenterHorizontalView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;

.method constructor <init>(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 78
    iput-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 4
  .line 81
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetisInit(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Z
    move-result v0
    if-eqz v0, :L2
  .line 82
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetinitPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)I
    move-result v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetadapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v1
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    if-lt v0, v1, :L0
  .line 83
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetadapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v1
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fputinitPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;I)V
  :L0
  .line 85
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetisFirstPosChanged(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetlistener(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    move-result-object v0
    if-eqz v0, :L1
  .line 86
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetlistener(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetinitPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$OnSelectedPositionChangedListener;->selectedPositionChanged(I)V
  :L1
  .line 88
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetlinearLayoutManager(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Landroidx/recyclerview/widget/LinearLayoutManager;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetinitPos(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)I
    move-result v1
    neg-int v1, v1
    iget-object v2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetwrapAdapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->getItemWidth()I
    move-result v2
    mul-int/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { v0, v2, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V
  .line 89
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$1;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0, v2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fputisInit(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;Z)V
  :L2
    return-void
.end method
