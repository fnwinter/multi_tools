.class Lcom/bumptech/glide/request/transition/ViewAnimationFactory$ResourceViewTransitionAnimationFactory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/transition/ViewTransition$ViewTransitionAnimationFactory;
.source "ViewAnimationFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/request/transition/ViewAnimationFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ResourceViewTransitionAnimationFactory"
.end annotation

.field private final animationId:I

.method constructor <init>(I)V
  .registers 2
  .line 71
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 72
    iput p1, p0, Lcom/bumptech/glide/request/transition/ViewAnimationFactory$ResourceViewTransitionAnimationFactory;->animationId:I
    return-void
.end method

.method public build(Landroid/content/Context;)Landroid/view/animation/Animation;
  .registers 3
  .line 77
    iget v0, p0, Lcom/bumptech/glide/request/transition/ViewAnimationFactory$ResourceViewTransitionAnimationFactory;->animationId:I
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
    return-object p1
.end method
