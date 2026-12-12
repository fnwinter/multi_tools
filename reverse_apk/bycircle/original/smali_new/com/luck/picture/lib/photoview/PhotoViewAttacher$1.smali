.class Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/photoview/OnGestureListener;
.source "PhotoViewAttacher.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;

.method constructor <init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
  .registers 2
  .line 84
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDrag(FF)V
  .registers 8
  .line 87
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$000(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;->isScaling()Z
    move-result v0
    if-eqz v0, :L0
    goto/16 :L7
  :L0
  .line 90
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$100(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnViewDragListener;
    move-result-object v0
    if-eqz v0, :L1
  .line 91
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$100(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnViewDragListener;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Lcom/luck/picture/lib/photoview/OnViewDragListener;->onDrag(FF)V
  :L1
  .line 93
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 94
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$300(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
  .line 105
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 106
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$500(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L6
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$000(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;->isScaling()Z
    move-result v1
    if-nez v1, :L6
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$600(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Z
    move-result v1
    if-nez v1, :L6
  .line 107
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$700(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
    move-result v1
    const/4 v3, 2
    if-eq v1, v3, :L5
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
  .line 108
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$700(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
    move-result v1
    const/high16 v3, 16256
    if-nez v1, :L2
    cmpl-float v1, p1, v3
    if-gez v1, :L5
  :L2
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
  .line 109
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$700(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
    move-result v1
    const/high16 v4, -16512
    if-ne v1, v2, :L3
    cmpg-float p1, p1, v4
    if-lez p1, :L5
  :L3
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
  .line 110
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$800(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
    move-result p1
    if-nez p1, :L4
    cmpl-float p1, p2, v3
    if-gez p1, :L5
  :L4
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
  .line 111
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$800(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
    move-result p1
    if-ne p1, v2, :L7
    cmpg-float p1, p2, v4
    if-gtz p1, :L7
  :L5
    if-eqz v0, :L7
    const/4 p1, 0
  .line 113
    invoke-interface { v0, p1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    return-void
  :L6
    if-eqz v0, :L7
  .line 118
    invoke-interface { v0, v2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L7
    return-void
.end method

.method public onFling(FFFF)V
  .registers 7
  .line 125
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    new-instance p2, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { p2, v0, v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;-><init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Landroid/content/Context;)V
    invoke-static { p1, p2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$902(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;)Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
  .line 126
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$900(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
    move-result-object p1
    iget-object p2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-static { p2, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1000(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    move-result p2
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
  .line 127
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1100(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    move-result v0
    float-to-int p3, p3
    float-to-int p4, p4
  .line 126
    invoke-virtual { p1, p2, v0, p3, p4 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->fling(IIII)V
  .line 128
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object p1
    iget-object p2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$900(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public onScale(FFF)V
  .registers 10
    const/4 v4, 0
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
  .line 133
    invoke-virtual/range { v0 .. v5 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->onScale(FFFFF)V
    return-void
.end method

.method public onScale(FFFFF)V
  .registers 8
  .line 138
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v0
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)F
    move-result v1
    cmpg-float v0, v0, v1
    if-ltz v0, :L1
    const/high16 v0, 16256
    cmpg-float v0, p1, v0
    if-gez v0, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 139
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1300(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnScaleChangedListener;
    move-result-object v0
    if-eqz v0, :L2
  .line 140
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1300(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnScaleChangedListener;
    move-result-object v0
    invoke-interface { v0, p1, p2, p3 }, Lcom/luck/picture/lib/photoview/OnScaleChangedListener;->onScaleChange(FFF)V
  :L2
  .line 142
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    move-result-object v0
    invoke-virtual { v0, p1, p1, p2, p3 }, Landroid/graphics/Matrix;->postScale(FFFF)Z
  .line 143
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    move-result-object p1
    invoke-virtual { p1, p4, p5 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 144
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$300(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
    return-void
.end method
