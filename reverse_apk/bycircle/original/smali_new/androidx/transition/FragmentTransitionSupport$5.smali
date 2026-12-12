.class Landroidx/transition/FragmentTransitionSupport$5;
.super Landroidx/transition/Transition$EpicenterCallback;
.source "FragmentTransitionSupport.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/transition/FragmentTransitionSupport;->setEpicenter(Ljava/lang/Object;Landroid/graphics/Rect;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/transition/FragmentTransitionSupport;

.field final synthetic val$epicenter:Landroid/graphics/Rect;

.method constructor <init>(Landroidx/transition/FragmentTransitionSupport;Landroid/graphics/Rect;)V
  .registers 3
  .line 425
    iput-object p1, p0, Landroidx/transition/FragmentTransitionSupport$5;->this$0:Landroidx/transition/FragmentTransitionSupport;
    iput-object p2, p0, Landroidx/transition/FragmentTransitionSupport$5;->val$epicenter:Landroid/graphics/Rect;
    invoke-direct { p0 }, Landroidx/transition/Transition$EpicenterCallback;-><init>()V
    return-void
.end method

.method public onGetEpicenter(Landroidx/transition/Transition;)Landroid/graphics/Rect;
  .registers 2
  .line 428
    iget-object p1, p0, Landroidx/transition/FragmentTransitionSupport$5;->val$epicenter:Landroid/graphics/Rect;
    if-eqz p1, :L1
    invoke-virtual { p1 }, Landroid/graphics/Rect;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
  .line 431
    iget-object p1, p0, Landroidx/transition/FragmentTransitionSupport$5;->val$epicenter:Landroid/graphics/Rect;
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method
