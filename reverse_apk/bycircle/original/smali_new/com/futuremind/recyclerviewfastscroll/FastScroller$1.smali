.class Lcom/futuremind/recyclerviewfastscroll/FastScroller$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;
.source "FastScroller.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;

.method constructor <init>(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 83
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$1;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "parent",
      "child"
    }
  .end annotation
  .registers 3
  .line 86
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$1;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$000(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "parent",
      "child"
    }
  .end annotation
  .registers 3
  .line 91
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$1;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$000(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
    return-void
.end method
