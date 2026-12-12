.class Lcom/bumptech/glide/request/transition/ViewAnimationFactory$ConcreteViewTransitionAnimationFactory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/transition/ViewTransition$ViewTransitionAnimationFactory;
.source "ViewAnimationFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/request/transition/ViewAnimationFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ConcreteViewTransitionAnimationFactory"
.end annotation

.field private final animation:Landroid/view/animation/Animation;

.method constructor <init>(Landroid/view/animation/Animation;)V
  .registers 2
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 58
    iput-object p1, p0, Lcom/bumptech/glide/request/transition/ViewAnimationFactory$ConcreteViewTransitionAnimationFactory;->animation:Landroid/view/animation/Animation;
    return-void
.end method

.method public build(Landroid/content/Context;)Landroid/view/animation/Animation;
  .registers 2
  .line 63
    iget-object p1, p0, Lcom/bumptech/glide/request/transition/ViewAnimationFactory$ConcreteViewTransitionAnimationFactory;->animation:Landroid/view/animation/Animation;
    return-object p1
.end method
