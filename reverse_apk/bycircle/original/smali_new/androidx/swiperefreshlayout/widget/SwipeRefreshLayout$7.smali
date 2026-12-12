.class Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$7;
.super Landroid/view/animation/Animation;
.source "SwipeRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.method constructor <init>(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;)V
  .registers 2
  .line 1141
    iput-object p1, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$7;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    invoke-direct { p0 }, Landroid/view/animation/Animation;-><init>()V
    return-void
.end method

.method public applyTransformation(FLandroid/view/animation/Transformation;)V
  .registers 3
  .line 1144
    iget-object p2, p0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$7;->this$0:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    invoke-virtual { p2, p1 }, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->moveToStart(F)V
    return-void
.end method
