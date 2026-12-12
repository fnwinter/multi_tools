.class Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$3;
.super Landroid/view/animation/Animation;
.source "SwipeRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->startScaleDownAnimation(Landroid/view/animation/Animation$AnimationListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.method constructor <init>(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;)V
  .registers 2
  .line 478
    iput-object p1, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$3;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    invoke-direct { p0 }, Landroid/view/animation/Animation;-><init>()V
    return-void
.end method

.method public applyTransformation(FLandroid/view/animation/Transformation;)V
  .registers 4
  .line 481
    iget-object p2, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$3;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    const/high16 v0, 16256
    sub-float/2addr v0, p1
    invoke-virtual { p2, v0 }, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setAnimationProgress(F)V
    return-void
.end method
