.class Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$5;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Animation$AnimationListener;
.source "SwipeRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->finishSpinner(F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.method constructor <init>(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;)V
  .registers 2
  .line 976
    iput-object p1, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$5;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
  .registers 3
  .line 984
    iget-object p1, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$5;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    iget-boolean p1, p1, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->mScale:Z
    if-nez p1, :L0
  .line 985
    iget-object p1, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$5;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->startScaleDownAnimation(Landroid/view/animation/Animation$AnimationListener;)V
  :L0
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
  .registers 2
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
  .registers 2
    return-void
.end method
