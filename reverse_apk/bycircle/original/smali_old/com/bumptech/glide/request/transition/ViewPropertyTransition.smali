.class public Lcom/bumptech/glide/request/transition/ViewPropertyTransition;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/transition/Transition;
.source "ViewPropertyTransition.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;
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

.field private final animator:Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;

.method public constructor <init>(Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;)V
  .registers 2
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 25
    iput-object p1, p0, Lcom/bumptech/glide/request/transition/ViewPropertyTransition;->animator:Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;
    return-void
.end method

.method public transition(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TR;",
      "Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;",
      ")Z"
    }
  .end annotation
  .registers 3
  .line 39
    invoke-interface { p2 }, Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;->getView()Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L0
  .line 41
    iget-object p1, p0, Lcom/bumptech/glide/request/transition/ViewPropertyTransition;->animator:Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;
    invoke-interface { p2 }, Lcom/bumptech/glide/request/transition/Transition$ViewAdapter;->getView()Landroid/view/View;
    move-result-object p2
    invoke-interface { p1, p2 }, Lcom/bumptech/glide/request/transition/ViewPropertyTransition$Animator;->animate(Landroid/view/View;)V
  :L0
    const/4 p1, 0
    return p1
.end method
