.class public final Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;
.super Ljava/lang/Object;
.implements Landroidx/window/layout/WindowBackend;
.source "ExtensionWindowLayoutInfoBackend.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0000\u0018\u00002\u00020\u0001:\u0001\u0015B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J&\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\u0011\u001a\u00020\u00122\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cH\u0016J\u0016\u0010\u0014\u001a\u00020\u000f2\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cH\u0016R\u001c\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u00068\u0002X\u0083\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\u000b\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\r0\u000c\u0012\u0004\u0012\u00020\u00070\u00068\u0002X\u0083\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
  }
  d2 = {
    "Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;",
    "Landroidx/window/layout/WindowBackend;",
    "component",
    "Landroidx/window/extensions/layout/WindowLayoutComponent;",
    "(Landroidx/window/extensions/layout/WindowLayoutComponent;)V",
    "activityToListeners",
    "",
    "Landroid/app/Activity;",
    "Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;",
    "extensionWindowBackendLock",
    "Ljava/util/concurrent/locks/ReentrantLock;",
    "listenerToActivity",
    "Landroidx/core/util/Consumer;",
    "Landroidx/window/layout/WindowLayoutInfo;",
    "registerLayoutChangeCallback",
    "",
    "activity",
    "executor",
    "Ljava/util/concurrent/Executor;",
    "callback",
    "unregisterLayoutChangeCallback",
    "MulticastConsumer",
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

.field private final activityToListeners:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroid/app/Activity;",
      "Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;",
      ">;"
    }
  .end annotation
.end field

.field private final component:Landroidx/window/extensions/layout/WindowLayoutComponent;

.field private final extensionWindowBackendLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final listenerToActivity:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroidx/core/util/Consumer<",
      "Landroidx/window/layout/WindowLayoutInfo;",
      ">;",
      "Landroid/app/Activity;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroidx/window/extensions/layout/WindowLayoutComponent;)V
  .registers 3
    const-string v0, "component"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    iput-object p1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->component:Landroidx/window/extensions/layout/WindowLayoutComponent;
  .line 40
    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;
    invoke-direct { p1 }, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V
    iput-object p1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->extensionWindowBackendLock:Ljava/util/concurrent/locks/ReentrantLock;
  .line 42
    new-instance p1, Ljava/util/LinkedHashMap;
    invoke-direct { p1 }, Ljava/util/LinkedHashMap;-><init>()V
    check-cast p1, Ljava/util/Map;
    iput-object p1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->activityToListeners:Ljava/util/Map;
  .line 44
    new-instance p1, Ljava/util/LinkedHashMap;
    invoke-direct { p1 }, Ljava/util/LinkedHashMap;-><init>()V
    check-cast p1, Ljava/util/Map;
    iput-object p1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->listenerToActivity:Ljava/util/Map;
    return-void
.end method

.method public registerLayoutChangeCallback(Landroid/app/Activity;Ljava/util/concurrent/Executor;Landroidx/core/util/Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/app/Activity;",
      "Ljava/util/concurrent/Executor;",
      "Landroidx/core/util/Consumer<",
      "Landroidx/window/layout/WindowLayoutInfo;",
      ">;)V"
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L5
  .registers 6
    const-string v0, "activity"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "executor"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p2, "callback"
    invoke-static { p3, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 59
    iget-object p2, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->extensionWindowBackendLock:Ljava/util/concurrent/locks/ReentrantLock;
    check-cast p2, Ljava/util/concurrent/locks/Lock;
    invoke-interface { p2 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 60
    iget-object v0, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->activityToListeners:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;
    if-nez v0, :L1
    const/4 v0, 0
    goto :L2
  :L1
  .line 61
    invoke-virtual { v0, p3 }, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;->addListener(Landroidx/core/util/Consumer;)V
  .line 62
    iget-object v0, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->listenerToActivity:Ljava/util/Map;
    invoke-interface { v0, p3, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 60
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
  :L2
    if-nez v0, :L3
  .line 63
    move-object v0, p0
    check-cast v0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;
  .line 64
    new-instance v0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;
    invoke-direct { v0, p1 }, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;-><init>(Landroid/app/Activity;)V
  .line 65
    iget-object v1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->activityToListeners:Ljava/util/Map;
    invoke-interface { v1, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 66
    iget-object v1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->listenerToActivity:Ljava/util/Map;
    invoke-interface { v1, p3, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 67
    invoke-virtual { v0, p3 }, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;->addListener(Landroidx/core/util/Consumer;)V
  .line 68
    iget-object p3, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->component:Landroidx/window/extensions/layout/WindowLayoutComponent;
    check-cast v0, Ljava/util/function/Consumer;
    invoke-interface { p3, p1, v0 }, Landroidx/window/extensions/layout/WindowLayoutComponent;->addWindowLayoutInfoListener(Landroid/app/Activity;Ljava/util/function/Consumer;)V
  :L3
  .line 70
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
  :L4
  .line 59
    invoke-interface { p2 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L5
    move-exception p1
    invoke-interface { p2 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p1
.end method

.method public unregisterLayoutChangeCallback(Landroidx/core/util/Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/core/util/Consumer<",
      "Landroidx/window/layout/WindowLayoutInfo;",
      ">;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L2 .. :L3 } :L7
  .catchall { :L4 .. :L6 } :L7
  .registers 5
    const-string v0, "callback"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 79
    iget-object v0, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->extensionWindowBackendLock:Ljava/util/concurrent/locks/ReentrantLock;
    check-cast v0, Ljava/util/concurrent/locks/Lock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 80
    iget-object v1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->listenerToActivity:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/Activity;
  :L1
    if-nez v1, :L2
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L2
  .line 81
    iget-object v2, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->activityToListeners:Ljava/util/Map;
    invoke-interface { v2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;
  :L3
    if-nez v1, :L4
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L4
  .line 82
    invoke-virtual { v1, p1 }, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;->removeListener(Landroidx/core/util/Consumer;)V
  .line 83
    invoke-virtual { v1 }, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend$MulticastConsumer;->isEmpty()Z
    move-result p1
    if-eqz p1, :L5
  .line 84
    iget-object p1, p0, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;->component:Landroidx/window/extensions/layout/WindowLayoutComponent;
    check-cast v1, Ljava/util/function/Consumer;
    invoke-interface { p1, v1 }, Landroidx/window/extensions/layout/WindowLayoutComponent;->removeWindowLayoutInfoListener(Ljava/util/function/Consumer;)V
  :L5
  .line 86
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
  :L6
  .line 79
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L7
    move-exception p1
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p1
.end method
