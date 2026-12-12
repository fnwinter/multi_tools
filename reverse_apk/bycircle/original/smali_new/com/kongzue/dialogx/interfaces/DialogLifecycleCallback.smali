.class public abstract Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/LifecycleOwner;
.source "DialogLifecycleCallback.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
    ">",
    "Ljava/lang/Object;",
    "Landroidx/lifecycle/LifecycleOwner;"
  }
.end annotation

.field private final registry:Landroidx/lifecycle/LifecycleRegistry;

.method public constructor <init>()V
  .registers 2
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 17
    new-instance v0, Landroidx/lifecycle/LifecycleRegistry;
    invoke-direct { v0, p0 }, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->registry:Landroidx/lifecycle/LifecycleRegistry;
    return-void
.end method

.method public getLifecycle()Landroidx/lifecycle/Lifecycle;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->registry:Landroidx/lifecycle/LifecycleRegistry;
    return-object v0
.end method

.method public onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialog"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 3
  :L0
  .line 31
    iget-object p1, p0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->registry:Landroidx/lifecycle/LifecycleRegistry;
    invoke-virtual { p1 }, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;
    move-result-object p1
    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;
    if-eq p1, v0, :L1
  .line 33
    iget-object p1, p0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->registry:Landroidx/lifecycle/LifecycleRegistry;
    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { p1, v0 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  :L1
    return-void
.end method

.method public onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialog"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 3
  :L0
  .line 22
    iget-object p1, p0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->registry:Landroidx/lifecycle/LifecycleRegistry;
    invoke-virtual { p1 }, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;
    move-result-object p1
    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;
    if-eq p1, v0, :L1
  .line 23
    iget-object p1, p0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->registry:Landroidx/lifecycle/LifecycleRegistry;
    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { p1, v0 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  :L1
    return-void
.end method
