.class public Lcom/bumptech/glide/request/transition/NoTransition;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/transition/Transition;
.source "NoTransition.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/request/transition/NoTransition$NoAnimationFactory;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<R:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/transition/Transition<",
    "TR;>;"
  }
.end annotation

.field final static NO_ANIMATION:Lcom/bumptech/glide/request/transition/NoTransition;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/transition/NoTransition<",
      "*>;"
    }
  .end annotation
.end field

.field private final static NO_ANIMATION_FACTORY:Lcom/bumptech/glide/request/transition/TransitionFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "*>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 13
    new-instance v0, Lcom/bumptech/glide/request/transition/NoTransition;
    invoke-direct { v0 }, Lcom/bumptech/glide/request/transition/NoTransition;-><init>()V
    sput-object v0, Lcom/bumptech/glide/request/transition/NoTransition;->NO_ANIMATION:Lcom/bumptech/glide/request/transition/NoTransition;
  .line 16
    new-instance v0, Lcom/bumptech/glide/request/transition/NoTransition$NoAnimationFactory;
    invoke-direct { v0 }, Lcom/bumptech/glide/request/transition/NoTransition$NoAnimationFactory;-><init>()V
    sput-object v0, Lcom/bumptech/glide/request/transition/NoTransition;->NO_ANIMATION_FACTORY:Lcom/bumptech/glide/request/transition/TransitionFactory;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static get()Lcom/bumptech/glide/request/transition/Transition;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">()",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "TR;>;"
    }
  .end annotation
  .registers 1
  .line 41
    sget-object v0, Lcom/bumptech/glide/request/transition/NoTransition;->NO_ANIMATION:Lcom/bumptech/glide/request/transition/NoTransition;
    return-object v0
.end method

.method public static getFactory()Lcom/bumptech/glide/request/transition/TransitionFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">()",
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "TR;>;"
    }
  .end annotation
  .registers 1
  .line 35
    sget-object v0, Lcom/bumptech/glide/request/transition/NoTransition;->NO_ANIMATION_FACTORY:Lcom/bumptech/glide/request/transition/TransitionFactory;
    return-object v0
.end method

.method public transition(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;)Z
  .registers 3
    const/4 p1, 0
    return p1
.end method
