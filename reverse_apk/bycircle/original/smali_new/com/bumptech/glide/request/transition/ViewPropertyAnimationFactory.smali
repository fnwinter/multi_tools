.class public Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/transition/TransitionFactory;
.source "ViewPropertyAnimationFactory.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<R:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/transition/TransitionFactory<",
    "TR;>;"
  }
.end annotation

.field private animation:Lcom/bumptech/glide/request/transition/ViewPropertyTransition;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/transition/ViewPropertyTransition<",
      "TR;>;"
    }
  .end annotation
.end field

.field private final animator:Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;

.method public constructor <init>(Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;)V
  .registers 2
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 15
    iput-object p1, p0, Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;->animator:Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;
    return-void
.end method

.method public build(Lcom/bumptech/glide/load/DataSource;Z)Lcom/bumptech/glide/request/transition/Transition;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/DataSource;",
      "Z)",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "TR;>;"
    }
  .end annotation
  .registers 4
  .line 26
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->MEMORY_CACHE:Lcom/bumptech/glide/load/DataSource;
    if-eq p1, v0, :L2
    if-nez p2, :L0
    goto :L2
  :L0
  .line 29
    iget-object p1, p0, Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;->animation:Lcom/bumptech/glide/request/transition/ViewPropertyTransition;
    if-nez p1, :L1
  .line 30
    new-instance p1, Lcom/bumptech/glide/request/transition/ViewPropertyTransition;
    iget-object p2, p0, Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;->animator:Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;
    invoke-direct { p1, p2 }, Lcom/bumptech/glide/request/transition/ViewPropertyTransition;-><init>(Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;)V
    iput-object p1, p0, Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;->animation:Lcom/bumptech/glide/request/transition/ViewPropertyTransition;
  :L1
  .line 33
    iget-object p1, p0, Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;->animation:Lcom/bumptech/glide/request/transition/ViewPropertyTransition;
    return-object p1
  :L2
  .line 27
    invoke-static { }, Lcom/bumptech/glide/request/transition/NoTransition;->get()Lcom/bumptech/glide/request/transition/Transition;
    move-result-object p1
    return-object p1
.end method
