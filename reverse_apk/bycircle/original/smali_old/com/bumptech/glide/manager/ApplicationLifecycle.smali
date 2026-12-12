.class Lcom/bumptech/glide/manager/ApplicationLifecycle;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/manager/Lifecycle;
.source "ApplicationLifecycle.java"

.method constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public addListener(Lcom/bumptech/glide/manager/LifecycleListener;)V
  .registers 2
  .line 15
    invoke-interface { p1 }, Lcom/bumptech/glide/manager/LifecycleListener;->onStart()V
    return-void
.end method

.method public removeListener(Lcom/bumptech/glide/manager/LifecycleListener;)V
  .registers 2
    return-void
.end method
