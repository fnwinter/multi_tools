.class Landroidx/transition/FragmentTransitionSupport$4;
.super Ljava/lang/Object;
.implements Landroidx/transition/Transition$TransitionListener;
.source "FragmentTransitionSupport.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/transition/FragmentTransitionSupport;->setListenerForTransitionEnd(Landroidx/fragment/app/Fragment;Ljava/lang/Object;Landroidx/core/os/CancellationSignal;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/transition/FragmentTransitionSupport;

.field final synthetic val$transitionCompleteRunnable:Ljava/lang/Runnable;

.method constructor <init>(Landroidx/transition/FragmentTransitionSupport;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 345
    iput-object p1, p0, Landroidx/transition/FragmentTransitionSupport$4;->this$0:Landroidx/transition/FragmentTransitionSupport;
    iput-object p2, p0, Landroidx/transition/FragmentTransitionSupport$4;->val$transitionCompleteRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTransitionCancel(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionEnd(Landroidx/transition/Transition;)V
  .registers 2
  .line 351
    iget-object p1, p0, Landroidx/transition/FragmentTransitionSupport$4;->val$transitionCompleteRunnable:Ljava/lang/Runnable;
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
    return-void
.end method

.method public onTransitionPause(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionResume(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionStart(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method
