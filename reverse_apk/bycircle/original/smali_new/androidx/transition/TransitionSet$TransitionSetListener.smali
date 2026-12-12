.class Landroidx/transition/TransitionSet$TransitionSetListener;
.super Landroidx/transition/TransitionListenerAdapter;
.source "TransitionSet.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/TransitionSet;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "TransitionSetListener"
.end annotation

.field mTransitionSet:Landroidx/transition/TransitionSet;

.method constructor <init>(Landroidx/transition/TransitionSet;)V
  .registers 2
  .line 432
    invoke-direct { p0 }, Landroidx/transition/TransitionListenerAdapter;-><init>()V
  .line 433
    iput-object p1, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    return-void
.end method

.method public onTransitionEnd(Landroidx/transition/Transition;)V
  .registers 4
  .line 446
    iget-object v0, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    iget v1, v0, Landroidx/transition/TransitionSet;->mCurrentListeners:I
    add-int/lit8 v1, v1, -1
    iput v1, v0, Landroidx/transition/TransitionSet;->mCurrentListeners:I
  .line 447
    iget-object v0, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    iget v0, v0, Landroidx/transition/TransitionSet;->mCurrentListeners:I
    if-nez v0, :L0
  .line 449
    iget-object v0, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    const/4 v1, 0
    iput-boolean v1, v0, Landroidx/transition/TransitionSet;->mStarted:Z
  .line 450
    iget-object v0, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    invoke-virtual { v0 }, Landroidx/transition/TransitionSet;->end()V
  :L0
  .line 452
    invoke-virtual { p1, p0 }, Landroidx/transition/Transition;->removeListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
    return-void
.end method

.method public onTransitionStart(Landroidx/transition/Transition;)V
  .registers 3
  .line 438
    iget-object p1, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    iget-boolean p1, p1, Landroidx/transition/TransitionSet;->mStarted:Z
    if-nez p1, :L0
  .line 439
    iget-object p1, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    invoke-virtual { p1 }, Landroidx/transition/TransitionSet;->start()V
  .line 440
    iget-object p1, p0, Landroidx/transition/TransitionSet$TransitionSetListener;->mTransitionSet:Landroidx/transition/TransitionSet;
    const/4 v0, 1
    iput-boolean v0, p1, Landroidx/transition/TransitionSet;->mStarted:Z
  :L0
    return-void
.end method
