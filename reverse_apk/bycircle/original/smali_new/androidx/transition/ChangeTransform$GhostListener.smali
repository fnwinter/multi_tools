.class Landroidx/transition/ChangeTransform$GhostListener;
.super Landroidx/transition/TransitionListenerAdapter;
.source "ChangeTransform.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/ChangeTransform;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "GhostListener"
.end annotation

.field private mGhostView:Landroidx/transition/GhostView;

.field private mView:Landroid/view/View;

.method constructor <init>(Landroid/view/View;Landroidx/transition/GhostView;)V
  .registers 3
  .line 482
    invoke-direct { p0 }, Landroidx/transition/TransitionListenerAdapter;-><init>()V
  .line 483
    iput-object p1, p0, Landroidx/transition/ChangeTransform$GhostListener;->mView:Landroid/view/View;
  .line 484
    iput-object p2, p0, Landroidx/transition/ChangeTransform$GhostListener;->mGhostView:Landroidx/transition/GhostView;
    return-void
.end method

.method public onTransitionEnd(Landroidx/transition/Transition;)V
  .registers 4
  .line 489
    invoke-virtual { p1, p0 }, Landroidx/transition/Transition;->removeListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
  .line 490
    iget-object p1, p0, Landroidx/transition/ChangeTransform$GhostListener;->mView:Landroid/view/View;
    invoke-static { p1 }, Landroidx/transition/GhostViewUtils;->removeGhost(Landroid/view/View;)V
  .line 491
    iget-object p1, p0, Landroidx/transition/ChangeTransform$GhostListener;->mView:Landroid/view/View;
    sget v0, Landroidx/transition/R$id;->transition_transform:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  .line 492
    iget-object p1, p0, Landroidx/transition/ChangeTransform$GhostListener;->mView:Landroid/view/View;
    sget v0, Landroidx/transition/R$id;->parent_matrix:I
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    return-void
.end method

.method public onTransitionPause(Landroidx/transition/Transition;)V
  .registers 3
  .line 497
    iget-object p1, p0, Landroidx/transition/ChangeTransform$GhostListener;->mGhostView:Landroidx/transition/GhostView;
    const/4 v0, 4
    invoke-interface { p1, v0 }, Landroidx/transition/GhostView;->setVisibility(I)V
    return-void
.end method

.method public onTransitionResume(Landroidx/transition/Transition;)V
  .registers 3
  .line 502
    iget-object p1, p0, Landroidx/transition/ChangeTransform$GhostListener;->mGhostView:Landroidx/transition/GhostView;
    const/4 v0, 0
    invoke-interface { p1, v0 }, Landroidx/transition/GhostView;->setVisibility(I)V
    return-void
.end method
