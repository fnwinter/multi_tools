.class Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/motion/MaterialBackOrchestrator$BackCallbackDelegate;
.source "MaterialBackOrchestrator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/motion/MaterialBackOrchestrator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Api33BackCallbackDelegate"
.end annotation

.field private onBackInvokedCallback:Landroid/window/OnBackInvokedCallback;

.method private constructor <init>()V
  .registers 1
  .line 157
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/material/motion/MaterialBackOrchestrator$1;)V
  .registers 2
  .line 157
    invoke-direct { p0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;-><init>()V
    return-void
.end method

.method createOnBackInvokedCallback(Lcom/google/android/material/motion/MaterialBackHandler;)Landroid/window/OnBackInvokedCallback;
  .registers 3
  .line 201
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    new-instance v0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate$$ExternalSyntheticLambda0;
    invoke-direct { v0, p1 }, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/motion/MaterialBackHandler;)V
    return-object v0
.end method

.method isListeningForBackCallbacks()Z
  .registers 2
  .line 162
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;->onBackInvokedCallback:Landroid/window/OnBackInvokedCallback;
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public startListeningForBackCallbacks(Lcom/google/android/material/motion/MaterialBackHandler;Landroid/view/View;Z)V
  .registers 5
  .line 169
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;->onBackInvokedCallback:Landroid/window/OnBackInvokedCallback;
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 173
    invoke-virtual { p2 }, Landroid/view/View;->findOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;
    move-result-object p2
    if-nez p2, :L2
  :L1
    return-void
  :L2
  .line 178
    invoke-virtual { p0, p1 }, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;->createOnBackInvokedCallback(Lcom/google/android/material/motion/MaterialBackHandler;)Landroid/window/OnBackInvokedCallback;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;->onBackInvokedCallback:Landroid/window/OnBackInvokedCallback;
    if-eqz p3, :L3
    const p3, 1000000
    goto :L4
  :L3
    const/4 p3, 0
  :L4
  .line 183
    invoke-interface { p2, p3, p1 }, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V
    return-void
.end method

.method public stopListeningForBackCallbacks(Landroid/view/View;)V
  .registers 3
  .line 189
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;->onBackInvokedCallback:Landroid/window/OnBackInvokedCallback;
    if-nez v0, :L0
    goto :L1
  :L0
  .line 192
    invoke-virtual { p1 }, Landroid/view/View;->findOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;
    move-result-object p1
    if-nez p1, :L2
  :L1
    return-void
  :L2
  .line 196
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;->onBackInvokedCallback:Landroid/window/OnBackInvokedCallback;
    invoke-interface { p1, v0 }, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    const/4 p1, 0
  .line 197
    iput-object p1, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api33BackCallbackDelegate;->onBackInvokedCallback:Landroid/window/OnBackInvokedCallback;
    return-void
.end method
