.class Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;
.super Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
.source "LocateCenterHorizontalView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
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
  .line 175
    iput-object p1, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;-><init>()V
    return-void
.end method

.method public onChanged()V
  .registers 2
  .line 179
    invoke-super { p0 }, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;->onChanged()V
  .line 180
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetwrapAdapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->notifyDataSetChanged()V
  .line 181
    iget-object v0, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$mreCallListenerWhenChanged(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)V
    return-void
.end method

.method public onItemRangeInserted(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "positionStart",
      "itemCount"
    }
  .end annotation
  .registers 3
  .line 186
    iget-object p2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetwrapAdapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->notifyDataSetChanged()V
  .line 187
    iget-object p2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { p2, p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$mreCallListenerWhenAdd(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;I)V
    return-void
.end method

.method public onItemRangeRemoved(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "positionStart",
      "itemCount"
    }
  .end annotation
  .registers 3
  .line 192
    iget-object p2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { p2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$fgetwrapAdapter(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;)Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$WrapperAdapter;->notifyDataSetChanged()V
  .line 193
    iget-object p2, p0, Lcom/ltwoo/estep/view/LocateCenterHorizontalView$2;->this$0:Lcom/ltwoo/estep/view/LocateCenterHorizontalView;
    invoke-static { p2, p1 }, Lcom/ltwoo/estep/view/LocateCenterHorizontalView;->\u002d$$Nest$mreCallListenerWhenRemove(Lcom/ltwoo/estep/view/LocateCenterHorizontalView;I)V
    return-void
.end method
