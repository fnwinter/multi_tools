.class public Lcom/lxj/xpopup/core/BasePopupView_LifecycleAdapter;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/GeneratedAdapter;
.source "BasePopupView_LifecycleAdapter.java"

.field final mReceiver:Lcom/lxj/xpopup/core/BasePopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "receiver"
    }
  .end annotation
  .registers 2
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 13
    iput-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView_LifecycleAdapter;->mReceiver:Lcom/lxj/xpopup/core/BasePopupView;
    return-void
.end method

.method public callMethods(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;ZLandroidx/lifecycle/MethodCallsLogger;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "owner",
      "event",
      "onAny",
      "logger"
    }
  .end annotation
  .registers 6
    const/4 p1, 1
    if-eqz p4, :L0
    move v0, p1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz p3, :L2
    return-void
  :L2
  .line 23
    sget-object p3, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;
    if-ne p2, p3, :L4
    if-eqz v0, :L3
  .line 24
    const-string p2, "onDestroy"
    invoke-virtual { p4, p2, p1 }, Landroidx/lifecycle/MethodCallsLogger;->approveCall(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L4
  :L3
  .line 25
    iget-object p1, p0, Lcom/lxj/xpopup/core/BasePopupView_LifecycleAdapter;->mReceiver:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->onDestroy()V
  :L4
    return-void
.end method
