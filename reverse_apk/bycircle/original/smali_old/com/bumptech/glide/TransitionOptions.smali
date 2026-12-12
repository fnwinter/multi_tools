.class public abstract Lcom/bumptech/glide/TransitionOptions;
.super Ljava/lang/Object;
.implements Ljava/lang/Cloneable;
.source "TransitionOptions.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<CHI",
    "LD:Lcom/bumptech/glide/TransitionOptions<",
    "TCHI",
    "LD;",
    "TTranscodeType;>;TranscodeType:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Ljava/lang/Cloneable;"
  }
.end annotation

.field private transitionFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "-TTranscodeType;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    invoke-static { }, Lcom/bumptech/glide/request/transition/NoTransition;->getFactory()Lcom/bumptech/glide/request/transition/TransitionFactory;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/TransitionOptions;->transitionFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
    return-void
.end method

.method private self()Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TCHI",
      "LD;"
    }
  .end annotation
  .registers 1
    return-object p0
.end method

.method public final clone()Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TCHI",
      "LD;"
    }
  .end annotation
  .catch Ljava/lang/CloneNotSupportedException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 86
    invoke-super { p0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/TransitionOptions;
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 88
    new-instance v1, Ljava/lang/RuntimeException;
    invoke-direct { v1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/CloneNotSupportedException;
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0 }, Lcom/bumptech/glide/TransitionOptions;->clone()Lcom/bumptech/glide/TransitionOptions;
    move-result-object v0
    return-object v0
.end method

.method public final dontTransition()Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TCHI",
      "LD;"
    }
  .end annotation
  .registers 2
  .line 30
    invoke-static { }, Lcom/bumptech/glide/request/transition/NoTransition;->getFactory()Lcom/bumptech/glide/request/transition/TransitionFactory;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/TransitionOptions;->transition(Lcom/bumptech/glide/request/transition/TransitionFactory;)Lcom/bumptech/glide/TransitionOptions;
    move-result-object v0
    return-object v0
.end method

.method final getTransitionFactory()Lcom/bumptech/glide/request/transition/TransitionFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "-TTranscodeType;>;"
    }
  .end annotation
  .registers 2
  .line 93
    iget-object v0, p0, Lcom/bumptech/glide/TransitionOptions;->transitionFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
    return-object v0
.end method

.method public final transition(I)Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TCHI",
      "LD;"
    }
  .end annotation
  .registers 3
  .line 44
    new-instance v0, Lcom/bumptech/glide/request/transition/ViewAnimationFactory;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/request/transition/ViewAnimationFactory;-><init>(I)V
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/TransitionOptions;->transition(Lcom/bumptech/glide/request/transition/TransitionFactory;)Lcom/bumptech/glide/TransitionOptions;
    move-result-object p1
    return-object p1
.end method

.method public final transition(Lcom/bumptech/glide/request/transition/TransitionFactory;)Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/request/transition/TransitionFactory<",
      "-TTranscodeType;>;)TCHI",
      "LD;"
    }
  .end annotation
  .registers 2
  .line 71
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/request/transition/TransitionFactory;
    iput-object p1, p0, Lcom/bumptech/glide/TransitionOptions;->transitionFactory:Lcom/bumptech/glide/request/transition/TransitionFactory;
  .line 72
    invoke-direct { p0 }, Lcom/bumptech/glide/TransitionOptions;->self()Lcom/bumptech/glide/TransitionOptions;
    move-result-object p1
    return-object p1
.end method

.method public final transition(Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;)Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;",
      ")TCHI",
      "LD;"
    }
  .end annotation
  .registers 3
  .line 58
    new-instance v0, Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/request/transition/ViewPropertyAnimationFactory;-><init>(Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;)V
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/TransitionOptions;->transition(Lcom/bumptech/glide/request/transition/TransitionFactory;)Lcom/bumptech/glide/TransitionOptions;
    move-result-object p1
    return-object p1
.end method
