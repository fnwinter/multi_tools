.class Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PhotoViewAttacher.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "FlingRunnable"
.end annotation

.field private mCurrentX:I

.field private mCurrentY:I

.field private final mScroller:Landroid/widget/OverScroller;

.field final synthetic this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;

.method public constructor <init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Landroid/content/Context;)V
  .registers 3
  .line 754
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 755
    new-instance p1, Landroid/widget/OverScroller;
    invoke-direct { p1, p2 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;
    return-void
.end method

.method public cancelFling()V
  .registers 3
  .line 759
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/OverScroller;->forceFinished(Z)V
    return-void
.end method

.method public fling(IIII)V
  .registers 19
    move-object v0, p0
  .line 764
    iget-object v1, v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;
    move-result-object v1
    if-nez v1, :L0
    return-void
  :L0
  .line 768
    iget v2, v1, Landroid/graphics/RectF;->left:F
    neg-float v2, v2
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v4
    move v2, p1
    int-to-float v2, v2
  .line 770
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v3
    cmpg-float v3, v2, v3
    const/4 v5, 0
    if-gez v3, :L1
  .line 772
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v3
    sub-float/2addr v3, v2
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v2
    move v9, v2
    move v8, v5
    goto :L2
  :L1
    move v8, v4
    move v9, v8
  :L2
  .line 776
    iget v2, v1, Landroid/graphics/RectF;->top:F
    neg-float v2, v2
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    move/from16 v3, p2
    int-to-float v3, v3
  .line 777
    invoke-virtual { v1 }, Landroid/graphics/RectF;->height()F
    move-result v6
    cmpg-float v6, v3, v6
    if-gez v6, :L3
  .line 779
    invoke-virtual { v1 }, Landroid/graphics/RectF;->height()F
    move-result v1
    sub-float/2addr v1, v3
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    move v11, v1
    move v10, v5
    goto :L4
  :L3
    move v10, v2
    move v11, v10
  :L4
  .line 783
    iput v4, v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentX:I
  .line 784
    iput v2, v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentY:I
    if-ne v4, v9, :L5
    if-eq v2, v11, :L6
  :L5
  .line 787
    iget-object v3, v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;
    const/4 v12, 0
    const/4 v13, 0
    move v5, v2
    move/from16 v6, p3
    move/from16 v7, p4
    invoke-virtual/range { v3 .. v13 }, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V
  :L6
    return-void
.end method

.method public run()V
  .registers 6
  .line 794
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 797
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result v0
    if-eqz v0, :L1
  .line 798
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v0
  .line 799
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mScroller:Landroid/widget/OverScroller;
    invoke-virtual { v1 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v1
  .line 800
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    move-result-object v2
    iget v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentX:I
    sub-int/2addr v3, v0
    int-to-float v3, v3
    iget v4, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentY:I
    sub-int/2addr v4, v1
    int-to-float v4, v4
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 801
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$300(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
  .line 802
    iput v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentX:I
  .line 803
    iput v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->mCurrentY:I
  .line 805
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/photoview/Compat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V
  :L1
    return-void
.end method
