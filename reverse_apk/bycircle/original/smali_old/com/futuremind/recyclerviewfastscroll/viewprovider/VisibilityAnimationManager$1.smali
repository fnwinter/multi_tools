.class Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "VisibilityAnimationManager.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;-><init>(Landroid/view/View;IIFFI)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;

.field final synthetic val$view:Landroid/view/View;

.field wasCanceled:Z

.method constructor <init>(Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$view"
    }
  .end annotation
  .registers 3
  .line 37
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;->this$0:Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;
    iput-object p2, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;->val$view:Landroid/view/View;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 2
  .line 51
    invoke-super { p0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V
    const/4 p1, 1
  .line 52
    iput-boolean p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;->wasCanceled:Z
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 3
  .line 44
    invoke-super { p0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V
  .line 45
    iget-boolean p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;->wasCanceled:Z
    if-nez p1, :L0
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;->val$view:Landroid/view/View;
    const/4 v0, 4
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L0
    const/4 p1, 0
  .line 46
    iput-boolean p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;->wasCanceled:Z
    return-void
.end method
