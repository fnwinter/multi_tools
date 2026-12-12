.class Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;
.super Landroid/widget/FrameLayout;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "TouchBlocker"
.end annotation

.method constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 1818
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 1819
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;->addView(Landroid/view/View;)V
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 2
    const/4 p1, 1
    return p1
.end method
