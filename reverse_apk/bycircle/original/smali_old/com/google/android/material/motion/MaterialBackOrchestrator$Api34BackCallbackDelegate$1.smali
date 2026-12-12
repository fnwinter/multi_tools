.class Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;
.super Ljava/lang/Object;
.implements Landroid/window/OnBackAnimationCallback;
.source "MaterialBackOrchestrator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;->createOnBackInvokedCallback(Lcom/google/android/material/motion/MaterialBackHandler;)Landroid/window/OnBackInvokedCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;

.field final synthetic val$backHandler:Lcom/google/android/material/motion/MaterialBackHandler;

.method constructor <init>(Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;Lcom/google/android/material/motion/MaterialBackHandler;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      null,
      null
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 122
    iput-object p1, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->this$0:Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;
    iput-object p2, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->val$backHandler:Lcom/google/android/material/motion/MaterialBackHandler;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onBackCancelled()V
  .registers 2
  .line 147
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->this$0:Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;->isListeningForBackCallbacks()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 150
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->val$backHandler:Lcom/google/android/material/motion/MaterialBackHandler;
    invoke-interface { v0 }, Lcom/google/android/material/motion/MaterialBackHandler;->cancelBackProgress()V
    return-void
.end method

.method public onBackInvoked()V
  .registers 2
  .line 142
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->val$backHandler:Lcom/google/android/material/motion/MaterialBackHandler;
    invoke-interface { v0 }, Lcom/google/android/material/motion/MaterialBackHandler;->handleBackInvoked()V
    return-void
.end method

.method public onBackProgressed(Landroid/window/BackEvent;)V
  .registers 4
  .line 134
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->this$0:Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;->isListeningForBackCallbacks()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 137
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->val$backHandler:Lcom/google/android/material/motion/MaterialBackHandler;
    new-instance v1, Landroidx/activity/BackEventCompat;
    invoke-direct { v1, p1 }, Landroidx/activity/BackEventCompat;-><init>(Landroid/window/BackEvent;)V
    invoke-interface { v0, v1 }, Lcom/google/android/material/motion/MaterialBackHandler;->updateBackProgress(Landroidx/activity/BackEventCompat;)V
    return-void
.end method

.method public onBackStarted(Landroid/window/BackEvent;)V
  .registers 4
  .line 126
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->this$0:Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate;->isListeningForBackCallbacks()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 129
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialBackOrchestrator$Api34BackCallbackDelegate$1;->val$backHandler:Lcom/google/android/material/motion/MaterialBackHandler;
    new-instance v1, Landroidx/activity/BackEventCompat;
    invoke-direct { v1, p1 }, Landroidx/activity/BackEventCompat;-><init>(Landroid/window/BackEvent;)V
    invoke-interface { v0, v1 }, Lcom/google/android/material/motion/MaterialBackHandler;->startBackProgress(Landroidx/activity/BackEventCompat;)V
    return-void
.end method
