.class public final Lcom/ltwoo/estep/app/MyApplication$onCreate$1;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/DefaultLifecycleObserver;
.source "MyApplication.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/app/MyApplication;->onCreate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/ltwoo/estep/app/MyApplication$onCreate$1",
    "Landroidx/lifecycle/DefaultLifecycleObserver;",
    "onStart",
    "",
    "owner",
    "Landroidx/lifecycle/LifecycleOwner;",
    "onStop",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/app/MyApplication;

.method constructor <init>(Lcom/ltwoo/estep/app/MyApplication;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/app/MyApplication$onCreate$1;->this$0:Lcom/ltwoo/estep/app/MyApplication;
  .line 100
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge onCreate(Landroidx/lifecycle/LifecycleOwner;)V
  .registers 2
  .line 100
    invoke-super { p0, p1 }, Landroidx/lifecycle/DefaultLifecycleObserver;->onCreate(Landroidx/lifecycle/LifecycleOwner;)V
    return-void
.end method

.method public bridge onDestroy(Landroidx/lifecycle/LifecycleOwner;)V
  .registers 2
  .line 100
    invoke-super { p0, p1 }, Landroidx/lifecycle/DefaultLifecycleObserver;->onDestroy(Landroidx/lifecycle/LifecycleOwner;)V
    return-void
.end method

.method public bridge onPause(Landroidx/lifecycle/LifecycleOwner;)V
  .registers 2
  .line 100
    invoke-super { p0, p1 }, Landroidx/lifecycle/DefaultLifecycleObserver;->onPause(Landroidx/lifecycle/LifecycleOwner;)V
    return-void
.end method

.method public bridge onResume(Landroidx/lifecycle/LifecycleOwner;)V
  .registers 2
  .line 100
    invoke-super { p0, p1 }, Landroidx/lifecycle/DefaultLifecycleObserver;->onResume(Landroidx/lifecycle/LifecycleOwner;)V
    return-void
.end method

.method public onStart(Landroidx/lifecycle/LifecycleOwner;)V
  .registers 3
    const-string v0, "owner"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 102
    invoke-super { p0, p1 }, Landroidx/lifecycle/DefaultLifecycleObserver;->onStart(Landroidx/lifecycle/LifecycleOwner;)V
  .line 103
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->access$getTAG$cp()Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "\u8fdb\u5165\u524d\u53f0"
    invoke-static { p1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 104
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result p1
    if-eqz p1, :L0
  .line 105
    iget-object p1, p0, Lcom/ltwoo/estep/app/MyApplication$onCreate$1;->this$0:Lcom/ltwoo/estep/app/MyApplication;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getSysTime()V
  :L0
    return-void
.end method

.method public onStop(Landroidx/lifecycle/LifecycleOwner;)V
  .registers 3
    const-string v0, "owner"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 110
    invoke-super { p0, p1 }, Landroidx/lifecycle/DefaultLifecycleObserver;->onStop(Landroidx/lifecycle/LifecycleOwner;)V
  .line 111
    iget-object p1, p0, Lcom/ltwoo/estep/app/MyApplication$onCreate$1;->this$0:Lcom/ltwoo/estep/app/MyApplication;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->cancelCountTime()V
  .line 112
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->access$getTAG$cp()Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "\u8fdb\u5165\u540e\u53f0"
    invoke-static { p1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
