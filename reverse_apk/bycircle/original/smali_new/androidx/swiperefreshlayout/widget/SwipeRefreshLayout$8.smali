.class Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$8;
.super Landroid/view/animation/Animation;
.source "SwipeRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->startScaleDownReturnToStartAnimation(ILandroid/view/animation/Animation$AnimationListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.method constructor <init>(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;)V
  .registers 2
  .line 1152
    iput-object p1, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$8;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    invoke-direct { p0 }, Landroid/view/animation/Animation;-><init>()V
    return-void
.end method

.method public applyTransformation(FLandroid/view/animation/Transformation;)V
  .registers 4
  .line 1155
    iget-object p2, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$8;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    iget p2, p2, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->mStartingScale:F
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$8;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    iget v0, v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->mStartingScale:F
    neg-float v0, v0
    mul-float/2addr v0, p1
    add-float/2addr p2, v0
  .line 1156
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$8;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    invoke-virtual { v0, p2 }, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setAnimationProgress(F)V
  .line 1157
    iget-object p2, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$8;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    invoke-virtual { p2, p1 }, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->moveToStart(F)V
    return-void
.end method
