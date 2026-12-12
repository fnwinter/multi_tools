.class Landroidx/transition/TransitionManager$MultiListener;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/View$OnAttachStateChangeListener;
.source "TransitionManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/TransitionManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "MultiListener"
.end annotation

.field mSceneRoot:Landroid/view/ViewGroup;

.field mTransition:Landroidx/transition/Transition;

.method constructor <init>(Landroidx/transition/Transition;Landroid/view/ViewGroup;)V
  .registers 3
  .line 237
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 238
    iput-object p1, p0, Landroidx/transition/TransitionManager$MultiListener;->mTransition:Landroidx/transition/Transition;
  .line 239
    iput-object p2, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    return-void
.end method

.method private removeListeners()V
  .registers 2
  .line 243
    iget-object v0, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 244
    iget-object v0, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroup;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    return-void
.end method

.method public onPreDraw()Z
  .registers 6
  .line 267
    invoke-direct { p0 }, Landroidx/transition/TransitionManager$MultiListener;->removeListeners()V
  .line 270
    sget-object v0, Landroidx/transition/TransitionManager;->sPendingTransitions:Ljava/util/ArrayList;
    iget-object v1, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    move-result v0
    const/4 v1, 1
    if-nez v0, :L0
    return v1
  :L0
  .line 276
    invoke-static { }, Landroidx/transition/TransitionManager;->getRunningTransitions()Landroidx/collection/ArrayMap;
    move-result-object v0
  .line 277
    iget-object v2, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/ArrayList;
    const/4 v3, 0
    if-nez v2, :L1
  .line 280
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 281
    iget-object v4, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v0, v4, v2 }, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L1
  .line 282
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-lez v4, :L2
  .line 283
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3, v2 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  :L2
  .line 285
    iget-object v4, p0, Landroidx/transition/TransitionManager$MultiListener;->mTransition:Landroidx/transition/Transition;
    invoke-virtual { v2, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 286
    iget-object v2, p0, Landroidx/transition/TransitionManager$MultiListener;->mTransition:Landroidx/transition/Transition;
    new-instance v4, Landroidx/transition/TransitionManager$MultiListener$1;
    invoke-direct { v4, p0, v0 }, Landroidx/transition/TransitionManager$MultiListener$1;-><init>(Landroidx/transition/TransitionManager$MultiListener;Landroidx/collection/ArrayMap;)V
    invoke-virtual { v2, v4 }, Landroidx/transition/Transition;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
  .line 294
    iget-object v0, p0, Landroidx/transition/TransitionManager$MultiListener;->mTransition:Landroidx/transition/Transition;
    iget-object v2, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    const/4 v4, 0
    invoke-virtual { v0, v2, v4 }, Landroidx/transition/Transition;->captureValues(Landroid/view/ViewGroup;Z)V
    if-eqz v3, :L4
  .line 296
    invoke-virtual { v3 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/transition/Transition;
  .line 297
    iget-object v3, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v2, v3 }, Landroidx/transition/Transition;->resume(Landroid/view/View;)V
    goto :L3
  :L4
  .line 300
    iget-object v0, p0, Landroidx/transition/TransitionManager$MultiListener;->mTransition:Landroidx/transition/Transition;
    iget-object v2, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v0, v2 }, Landroidx/transition/Transition;->playTransition(Landroid/view/ViewGroup;)V
    return v1
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
  .registers 2
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
  .registers 4
  .line 253
    invoke-direct { p0 }, Landroidx/transition/TransitionManager$MultiListener;->removeListeners()V
  .line 255
    sget-object p1, Landroidx/transition/TransitionManager;->sPendingTransitions:Ljava/util/ArrayList;
    iget-object v0, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 256
    invoke-static { }, Landroidx/transition/TransitionManager;->getRunningTransitions()Landroidx/collection/ArrayMap;
    move-result-object p1
    iget-object v0, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { p1, v0 }, Landroidx/collection/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/ArrayList;
    if-eqz p1, :L1
  .line 257
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L1
  .line 258
    invoke-virtual { p1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/transition/Transition;
  .line 259
    iget-object v1, p0, Landroidx/transition/TransitionManager$MultiListener;->mSceneRoot:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroidx/transition/Transition;->resume(Landroid/view/View;)V
    goto :L0
  :L1
  .line 262
    iget-object p1, p0, Landroidx/transition/TransitionManager$MultiListener;->mTransition:Landroidx/transition/Transition;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroidx/transition/Transition;->clearValues(Z)V
    return-void
.end method
