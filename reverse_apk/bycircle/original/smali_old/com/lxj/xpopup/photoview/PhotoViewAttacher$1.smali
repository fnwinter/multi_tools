.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/photoview/OnGestureListener;
.source "PhotoViewAttacher.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

.method constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 101
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDrag(FF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dx",
      "dy"
    }
  .end annotation
  .registers 9
  .line 104
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 107
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewDragListener;
    move-result-object v0
    if-eqz v0, :L1
  .line 108
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewDragListener;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Lcom/lxj/xpopup/photoview/OnViewDragListener;->onDrag(FF)V
  :L1
  .line 110
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 111
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
  .line 112
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v1
    const/high16 v2, 16256
    const/4 v3, 0
    const/4 v4, 1
    if-nez v1, :L2
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v1
    cmpl-float v1, v1, v2
    if-eqz v1, :L2
    move v1, v4
    goto :L3
  :L2
    move v1, v3
  :L3
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isTopEnd:Z
  .line 113
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v1
    if-ne v1, v4, :L4
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v1
    cmpl-float v1, v1, v2
    if-eqz v1, :L4
    move v1, v4
    goto :L5
  :L4
    move v1, v3
  :L5
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isBottomEnd:Z
  .line 114
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v1
    if-nez v1, :L6
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v1
    cmpl-float v1, v1, v2
    if-eqz v1, :L6
    move v1, v4
    goto :L7
  :L6
    move v1, v3
  :L7
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLeftEnd:Z
  .line 115
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v1
    if-ne v1, v4, :L8
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v1
    cmpl-float v1, v1, v2
    if-eqz v1, :L8
    move v1, v4
    goto :L9
  :L8
    move v1, v3
  :L9
    iput-boolean v1, v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isRightEnd:Z
  .line 117
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-nez v0, :L10
    return-void
  :L10
  .line 119
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$700(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    move-result v1
    const/4 v2, 2
    if-eqz v1, :L21
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z
    move-result v1
    if-nez v1, :L21
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$800(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    move-result v1
    if-nez v1, :L21
  .line 120
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v1
    if-ne v1, v2, :L11
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    move-result v1
    if-eqz v1, :L13
  :L11
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
  .line 121
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v1
    const/4 v5, 0
    if-nez v1, :L12
    cmpl-float v1, p1, v5
    if-ltz v1, :L12
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean v1, v1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z
    if-nez v1, :L13
  :L12
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
  .line 122
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v1
    if-ne v1, v4, :L14
    const/high16 v1, -32768
    cmpg-float p1, p1, v1
    if-gtz p1, :L14
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z
    if-eqz p1, :L14
  :L13
  .line 126
    invoke-interface { v0, v3 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    goto/16 :L25
  :L14
  .line 127
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result p1
    if-ne p1, v2, :L15
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z
    if-nez p1, :L17
  :L15
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isTopEnd:Z
    if-eqz p1, :L16
    cmpl-float p1, p2, v5
    if-lez p1, :L16
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z
    if-nez p1, :L17
  :L16
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isBottomEnd:Z
    if-eqz p1, :L18
    cmpg-float p1, p2, v5
    if-gez p1, :L18
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z
    if-eqz p1, :L18
  :L17
  .line 130
    invoke-interface { v0, v3 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    goto/16 :L25
  :L18
  .line 131
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    move-result p1
    if-eqz p1, :L25
  .line 133
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result p1
    if-nez p1, :L19
    cmpl-float p1, p2, v5
    if-lez p1, :L19
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z
    if-nez p1, :L20
  :L19
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
  .line 134
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result p1
    if-ne p1, v4, :L25
    cmpg-float p1, p2, v5
    if-gez p1, :L25
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z
    if-eqz p1, :L25
  :L20
  .line 135
    invoke-interface { v0, v3 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    goto :L25
  :L21
  .line 140
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result p1
    if-ne p1, v2, :L22
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    move-result p1
    if-eqz p1, :L22
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z
    if-eqz p1, :L22
  .line 142
    invoke-interface { v0, v3 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    goto :L25
  :L22
  .line 143
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result p1
    if-eq p1, v4, :L23
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
  .line 144
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result p1
    if-nez p1, :L24
  :L23
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    move-result p1
    if-nez p1, :L24
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    iget-boolean p1, p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z
    if-nez p1, :L24
  .line 145
    invoke-interface { v0, v3 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    goto :L25
  :L24
  .line 147
    invoke-interface { v0, v4 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L25
    return-void
.end method

.method public onFling(FFFF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "startX",
      "startY",
      "velocityX",
      "velocityY"
    }
  .end annotation
  .registers 7
  .line 154
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    new-instance p2, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { p2, v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/content/Context;)V
    invoke-static { p1, p2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1002(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
  .line 155
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
    move-result-object p1
    iget-object p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-static { p2, v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    move-result p2
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
  .line 156
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    move-result v0
    float-to-int p3, p3
    float-to-int p4, p4
  .line 155
    invoke-virtual { p1, p2, v0, p3, p4 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->fling(IIII)V
  .line 157
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object p1
    iget-object p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public onScale(FFF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "scaleFactor",
      "focusX",
      "focusY"
    }
  .end annotation
  .registers 6
  .line 162
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v0
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)F
    move-result v1
    cmpg-float v0, v0, v1
    if-ltz v0, :L0
    const/high16 v0, 16256
    cmpg-float v0, p1, v0
    if-gez v0, :L2
  :L0
  .line 163
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnScaleChangedListener;
    move-result-object v0
    if-eqz v0, :L1
  .line 164
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnScaleChangedListener;
    move-result-object v0
    invoke-interface { v0, p1, p2, p3 }, Lcom/lxj/xpopup/photoview/OnScaleChangedListener;->onScaleChange(FFF)V
  :L1
  .line 166
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    move-result-object v0
    invoke-virtual { v0, p1, p1, p2, p3 }, Landroid/graphics/Matrix;->postScale(FFFF)Z
  .line 167
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
  :L2
    return-void
.end method
