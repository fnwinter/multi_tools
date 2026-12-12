.class Landroidx/slidingpanelayout/widget/SlidingPaneLayout$1;
.super Ljava/lang/Object;
.implements Landroidx/slidingpanelayout/widget/FoldingFeatureObserver$OnFoldingFeatureChangeListener;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;

.method constructor <init>(Landroidx/slidingpanelayout/widget/SlidingPaneLayout;)V
  .registers 2
  .line 299
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$1;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onFoldingFeatureChange(Landroidx/window/layout/FoldingFeature;)V
  .registers 5
  .line 302
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$1;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    iput-object p1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
  .line 304
    new-instance p1, Landroidx/transition/ChangeBounds;
    invoke-direct { p1 }, Landroidx/transition/ChangeBounds;-><init>()V
    const-wide/16 v0, 300
  .line 305
    invoke-virtual { p1, v0, v1 }, Landroidx/transition/Transition;->setDuration(J)Landroidx/transition/Transition;
    const/4 v0, 0
    const/high16 v1, 16256
    const v2, 1045220557
  .line 306
    invoke-static { v2, v0, v0, v1 }, Landroidx/core/view/animation/PathInterpolatorCompat;->create(FFFF)Landroid/view/animation/Interpolator;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/transition/Transition;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroidx/transition/Transition;
  .line 307
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$1;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-static { v0, p1 }, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V
  .line 308
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$1;->this$0:Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
    invoke-virtual { p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->requestLayout()V
    return-void
.end method
