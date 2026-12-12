.class Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "FastScroller.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/futuremind/recyclerviewfastscroll/FastScroller;->initHandleMovement()V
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
  .line 183
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "v",
      "event"
    }
  .end annotation
  .registers 5
  .line 186
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->requestDisallowInterceptTouchEvent(Z)V
  .line 187
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-eqz p1, :L3
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    const/4 v1, 2
    if-ne p1, v1, :L0
    goto :L3
  :L0
  .line 195
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    const/4 p2, 0
    if-ne p1, v0, :L2
  .line 196
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1, p2 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$302(Lcom/futuremind/recyclerviewfastscroll/FastScroller;Z)Z
  .line 197
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$100(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
    move-result-object p1
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$200(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->onHandleReleased()V
  :L1
    return v0
  :L2
    return p2
  :L3
  .line 188
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$100(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)Lcom/futuremind/recyclerviewfastscroll/SectionTitleProvider;
    move-result-object p1
    if-eqz p1, :L4
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-nez p1, :L4
  .line 189
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$200(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->onHandleGrabbed()V
  :L4
  .line 190
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1, v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$302(Lcom/futuremind/recyclerviewfastscroll/FastScroller;Z)Z
  .line 191
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p1, p2 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$400(Lcom/futuremind/recyclerviewfastscroll/FastScroller;Landroid/view/MotionEvent;)F
    move-result p1
  .line 192
    iget-object p2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-virtual { p2, p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setScrollerPosition(F)V
  .line 193
    iget-object p2, p0, Lcom/futuremind/recyclerviewfastscroll/FastScroller$2;->this$0:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-static { p2, p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->access$500(Lcom/futuremind/recyclerviewfastscroll/FastScroller;F)V
    return v0
.end method
