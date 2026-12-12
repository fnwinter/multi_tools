.class final Landroidx/window/layout/SidecarCompat$DistinctElementCallback;
.super Ljava/lang/Object;
.implements Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
.source "SidecarCompat.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/layout/SidecarCompat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "DistinctElementCallback"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u00a2\u0006\u0002\u0010\u0003J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0007H\u0016R\u001c\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u00058\u0002X\u0083\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
  }
  d2 = {
    "Landroidx/window/layout/SidecarCompat$DistinctElementCallback;",
    "Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;",
    "callbackInterface",
    "(Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;)V",
    "activityWindowLayoutInfo",
    "Ljava/util/WeakHashMap;",
    "Landroid/app/Activity;",
    "Landroidx/window/layout/WindowLayoutInfo;",
    "lock",
    "Ljava/util/concurrent/locks/ReentrantLock;",
    "onWindowLayoutChanged",
    "",
    "activity",
    "newLayout",
    "window_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field private final activityWindowLayoutInfo:Ljava/util/WeakHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/WeakHashMap<",
      "Landroid/app/Activity;",
      "Landroidx/window/layout/WindowLayoutInfo;",
      ">;"
    }
  .end annotation
.end field

.field private final callbackInterface:Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;

.field private final lock:Ljava/util/concurrent/locks/ReentrantLock;

.method public constructor <init>(Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;)V
  .registers 3
    const-string v0, "callbackInterface"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 375
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 376
    iput-object p1, p0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;->callbackInterface:Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
  .line 378
    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;
    invoke-direct { p1 }, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V
    iput-object p1, p0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;->lock:Ljava/util/concurrent/locks/ReentrantLock;
  .line 385
    new-instance p1, Ljava/util/WeakHashMap;
    invoke-direct { p1 }, Ljava/util/WeakHashMap;-><init>()V
    iput-object p1, p0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;->activityWindowLayoutInfo:Ljava/util/WeakHashMap;
    return-void
.end method

.method public onWindowLayoutChanged(Landroid/app/Activity;Landroidx/window/layout/WindowLayoutInfo;)V
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 5
    const-string v0, "activity"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "newLayout"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 390
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;->lock:Ljava/util/concurrent/locks/ReentrantLock;
    check-cast v0, Ljava/util/concurrent/locks/Lock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 391
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;->activityWindowLayoutInfo:Ljava/util/WeakHashMap;
    invoke-virtual { v1, p1 }, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/window/layout/WindowLayoutInfo;
  .line 392
    invoke-static { p2, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
  :L1
    if-eqz v1, :L2
  .line 393
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L2
  .line 395
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;->activityWindowLayoutInfo:Ljava/util/WeakHashMap;
    invoke-virtual { v1, p1, p2 }, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/window/layout/WindowLayoutInfo;
  :L3
  .line 390
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 397
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;->callbackInterface:Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
    invoke-interface { v0, p1, p2 }, Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;->onWindowLayoutChanged(Landroid/app/Activity;Landroidx/window/layout/WindowLayoutInfo;)V
    return-void
  :L4
    move-exception p1
  .line 390
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p1
.end method
