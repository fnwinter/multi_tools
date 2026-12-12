.class public final Landroidx/window/layout/SidecarCompat;
.super Ljava/lang/Object;
.implements Landroidx/window/layout/ExtensionInterfaceCompat;
.source "SidecarCompat.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/window/layout/SidecarCompat$FirstAttachAdapter;,
    Landroidx/window/layout/SidecarCompat$TranslatingCallback;,
    Landroidx/window/layout/SidecarCompat$DistinctElementCallback;,
    Landroidx/window/layout/SidecarCompat$DistinctSidecarElementCallback;,
    Landroidx/window/layout/SidecarCompat$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u0008\u0000\u0018\u0000 !2\u00020\u0001:\u0005!\"#$%B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u001b\u0008\u0007\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u000cH\u0007J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0016\u001a\u00020\u000cH\u0016J\u0010\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0016\u001a\u00020\u000cH\u0016J\u0016\u0010\u001a\u001a\u00020\u00182\u0006\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u000cJ\u0010\u0010\u001c\u001a\u00020\u00182\u0006\u0010\u0016\u001a\u00020\u000cH\u0002J\u0010\u0010\u001d\u001a\u00020\u00182\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0010\u0010\u001e\u001a\u00020\u00182\u0006\u0010\u0016\u001a\u00020\u000cH\u0002J\u0008\u0010\u001f\u001a\u00020 H\u0017R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006&"
  }
  d2 = {
    "Landroidx/window/layout/SidecarCompat;",
    "Landroidx/window/layout/ExtensionInterfaceCompat;",
    "context",
    "Landroid/content/Context;",
    "(Landroid/content/Context;)V",
    "sidecar",
    "Landroidx/window/sidecar/SidecarInterface;",
    "sidecarAdapter",
    "Landroidx/window/layout/SidecarAdapter;",
    "(Landroidx/window/sidecar/SidecarInterface;Landroidx/window/layout/SidecarAdapter;)V",
    "componentCallbackMap",
    "",
    "Landroid/app/Activity;",
    "Landroid/content/ComponentCallbacks;",
    "extensionCallback",
    "Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;",
    "getSidecar",
    "()Landroidx/window/sidecar/SidecarInterface;",
    "windowListenerRegisteredContexts",
    "Landroid/os/IBinder;",
    "getWindowLayoutInfo",
    "Landroidx/window/layout/WindowLayoutInfo;",
    "activity",
    "onWindowLayoutChangeListenerAdded",
    "",
    "onWindowLayoutChangeListenerRemoved",
    "register",
    "windowToken",
    "registerConfigurationChangeListener",
    "setExtensionCallback",
    "unregisterComponentCallback",
    "validateExtensionInterface",
    "",
    "Companion",
    "DistinctElementCallback",
    "DistinctSidecarElementCallback",
    "FirstAttachAdapter",
    "TranslatingCallback",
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

.field public final static Companion:Landroidx/window/layout/SidecarCompat$Companion;

.field private final static TAG:Ljava/lang/String; = "SidecarCompat"

.field private final componentCallbackMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroid/app/Activity;",
      "Landroid/content/ComponentCallbacks;",
      ">;"
    }
  .end annotation
.end field

.field private extensionCallback:Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;

.field private final sidecar:Landroidx/window/sidecar/SidecarInterface;

.field private final sidecarAdapter:Landroidx/window/layout/SidecarAdapter;

.field private final windowListenerRegisteredContexts:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroid/os/IBinder;",
      "Landroid/app/Activity;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Landroidx/window/layout/SidecarCompat$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Landroidx/window/layout/SidecarCompat$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Landroidx/window/layout/SidecarCompat;->Companion:Landroidx/window/layout/SidecarCompat$Companion;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 5
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 63
    sget-object v0, Landroidx/window/layout/SidecarCompat;->Companion:Landroidx/window/layout/SidecarCompat$Companion;
    invoke-virtual { v0, p1 }, Landroidx/window/layout/SidecarCompat$Companion;->getSidecarCompat$window_release(Landroid/content/Context;)Landroidx/window/sidecar/SidecarInterface;
    move-result-object p1
  .line 64
    new-instance v0, Landroidx/window/layout/SidecarAdapter;
    const/4 v1, 0
    const/4 v2, 1
    invoke-direct { v0, v1, v2, v1 }, Landroidx/window/layout/SidecarAdapter;-><init>(Landroidx/window/core/SpecificationComputer$VerificationMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 62
    invoke-direct { p0, p1, v0 }, Landroidx/window/layout/SidecarCompat;-><init>(Landroidx/window/sidecar/SidecarInterface;Landroidx/window/layout/SidecarAdapter;)V
    return-void
.end method

.method public constructor <init>(Landroidx/window/sidecar/SidecarInterface;Landroidx/window/layout/SidecarAdapter;)V
  .registers 4
    const-string v0, "sidecarAdapter"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 50
    iput-object p1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
  .line 52
    iput-object p2, p0, Landroidx/window/layout/SidecarCompat;->sidecarAdapter:Landroidx/window/layout/SidecarAdapter;
  .line 56
    new-instance p1, Ljava/util/LinkedHashMap;
    invoke-direct { p1 }, Ljava/util/LinkedHashMap;-><init>()V
    check-cast p1, Ljava/util/Map;
    iput-object p1, p0, Landroidx/window/layout/SidecarCompat;->windowListenerRegisteredContexts:Ljava/util/Map;
  .line 59
    new-instance p1, Ljava/util/LinkedHashMap;
    invoke-direct { p1 }, Ljava/util/LinkedHashMap;-><init>()V
    check-cast p1, Ljava/util/Map;
    iput-object p1, p0, Landroidx/window/layout/SidecarCompat;->componentCallbackMap:Ljava/util/Map;
    return-void
.end method

.method public final static synthetic access$getExtensionCallback$p(Landroidx/window/layout/SidecarCompat;)Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
  .registers 1
  .line 49
    iget-object p0, p0, Landroidx/window/layout/SidecarCompat;->extensionCallback:Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
    return-object p0
.end method

.method public final static synthetic access$getSidecarAdapter$p(Landroidx/window/layout/SidecarCompat;)Landroidx/window/layout/SidecarAdapter;
  .registers 1
  .line 49
    iget-object p0, p0, Landroidx/window/layout/SidecarCompat;->sidecarAdapter:Landroidx/window/layout/SidecarAdapter;
    return-object p0
.end method

.method public final static synthetic access$getWindowListenerRegisteredContexts$p(Landroidx/window/layout/SidecarCompat;)Ljava/util/Map;
  .registers 1
  .line 49
    iget-object p0, p0, Landroidx/window/layout/SidecarCompat;->windowListenerRegisteredContexts:Ljava/util/Map;
    return-object p0
.end method

.method private final registerConfigurationChangeListener(Landroid/app/Activity;)V
  .registers 4
  .line 118
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->componentCallbackMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
  .line 121
    new-instance v0, Landroidx/window/layout/SidecarCompat$registerConfigurationChangeListener$configChangeObserver$1;
    invoke-direct { v0, p0, p1 }, Landroidx/window/layout/SidecarCompat$registerConfigurationChangeListener$configChangeObserver$1;-><init>(Landroidx/window/layout/SidecarCompat;Landroid/app/Activity;)V
  .line 133
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->componentCallbackMap:Ljava/util/Map;
    invoke-interface { v1, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 134
    check-cast v0, Landroid/content/ComponentCallbacks;
    invoke-virtual { p1, v0 }, Landroid/app/Activity;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V
  :L0
    return-void
.end method

.method private final unregisterComponentCallback(Landroid/app/Activity;)V
  .registers 3
  .line 150
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->componentCallbackMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/ComponentCallbacks;
  .line 151
    invoke-virtual { p1, v0 }, Landroid/app/Activity;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V
  .line 152
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->componentCallbackMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public final getSidecar()Landroidx/window/sidecar/SidecarInterface;
  .registers 2
  .line 51
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    return-object v0
.end method

.method public final getWindowLayoutInfo(Landroid/app/Activity;)Landroidx/window/layout/WindowLayoutInfo;
  .registers 5
    const-string v0, "activity"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 79
    sget-object v0, Landroidx/window/layout/SidecarCompat;->Companion:Landroidx/window/layout/SidecarCompat$Companion;
    invoke-virtual { v0, p1 }, Landroidx/window/layout/SidecarCompat$Companion;->getActivityWindowToken$window_release(Landroid/app/Activity;)Landroid/os/IBinder;
    move-result-object p1
    if-nez p1, :L0
    new-instance p1, Landroidx/window/layout/WindowLayoutInfo;
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v0
    invoke-direct { p1, v0 }, Landroidx/window/layout/WindowLayoutInfo;-><init>(Ljava/util/List;)V
    return-object p1
  :L0
  .line 80
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    const/4 v1, 0
    if-nez v0, :L1
    move-object p1, v1
    goto :L2
  :L1
    invoke-interface { v0, p1 }, Landroidx/window/sidecar/SidecarInterface;->getWindowLayoutInfo(Landroid/os/IBinder;)Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    move-result-object p1
  :L2
  .line 81
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->sidecarAdapter:Landroidx/window/layout/SidecarAdapter;
  .line 83
    iget-object v2, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v2, :L3
    goto :L4
  :L3
    invoke-interface { v2 }, Landroidx/window/sidecar/SidecarInterface;->getDeviceState()Landroidx/window/sidecar/SidecarDeviceState;
    move-result-object v1
  :L4
    if-nez v1, :L5
    new-instance v1, Landroidx/window/sidecar/SidecarDeviceState;
    invoke-direct { v1 }, Landroidx/window/sidecar/SidecarDeviceState;-><init>()V
  :L5
  .line 81
    invoke-virtual { v0, p1, v1 }, Landroidx/window/layout/SidecarAdapter;->translate(Landroidx/window/sidecar/SidecarWindowLayoutInfo;Landroidx/window/sidecar/SidecarDeviceState;)Landroidx/window/layout/WindowLayoutInfo;
    move-result-object p1
    return-object p1
.end method

.method public onWindowLayoutChangeListenerAdded(Landroid/app/Activity;)V
  .registers 3
    const-string v0, "activity"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 88
    sget-object v0, Landroidx/window/layout/SidecarCompat;->Companion:Landroidx/window/layout/SidecarCompat$Companion;
    invoke-virtual { v0, p1 }, Landroidx/window/layout/SidecarCompat$Companion;->getActivityWindowToken$window_release(Landroid/app/Activity;)Landroid/os/IBinder;
    move-result-object v0
    if-eqz v0, :L0
  .line 90
    invoke-virtual { p0, v0, p1 }, Landroidx/window/layout/SidecarCompat;->register(Landroid/os/IBinder;Landroid/app/Activity;)V
    return-void
  :L0
  .line 92
    new-instance v0, Landroidx/window/layout/SidecarCompat$FirstAttachAdapter;
    invoke-direct { v0, p0, p1 }, Landroidx/window/layout/SidecarCompat$FirstAttachAdapter;-><init>(Landroidx/window/layout/SidecarCompat;Landroid/app/Activity;)V
  .line 93
    invoke-virtual { p1 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p1
    check-cast v0, Landroid/view/View$OnAttachStateChangeListener;
    invoke-virtual { p1, v0 }, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    return-void
.end method

.method public onWindowLayoutChangeListenerRemoved(Landroid/app/Activity;)V
  .registers 5
    const-string v0, "activity"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 139
    sget-object v0, Landroidx/window/layout/SidecarCompat;->Companion:Landroidx/window/layout/SidecarCompat$Companion;
    invoke-virtual { v0, p1 }, Landroidx/window/layout/SidecarCompat$Companion;->getActivityWindowToken$window_release(Landroid/app/Activity;)Landroid/os/IBinder;
    move-result-object v0
    if-nez v0, :L0
    goto :L6
  :L0
  .line 140
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v1, :L1
    goto :L2
  :L1
    invoke-interface { v1, v0 }, Landroidx/window/sidecar/SidecarInterface;->onWindowLayoutChangeListenerRemoved(Landroid/os/IBinder;)V
  :L2
  .line 141
    invoke-direct { p0, p1 }, Landroidx/window/layout/SidecarCompat;->unregisterComponentCallback(Landroid/app/Activity;)V
  .line 142
    iget-object p1, p0, Landroidx/window/layout/SidecarCompat;->windowListenerRegisteredContexts:Ljava/util/Map;
    invoke-interface { p1 }, Ljava/util/Map;->size()I
    move-result p1
    const/4 v1, 1
    if-ne p1, v1, :L3
    move p1, v1
    goto :L4
  :L3
    const/4 p1, 0
  :L4
  .line 143
    iget-object v2, p0, Landroidx/window/layout/SidecarCompat;->windowListenerRegisteredContexts:Ljava/util/Map;
    invoke-interface { v2, v0 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    if-eqz p1, :L6
  .line 145
    iget-object p1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez p1, :L5
    goto :L6
  :L5
    invoke-interface { p1, v1 }, Landroidx/window/sidecar/SidecarInterface;->onDeviceStateListenersChanged(Z)V
  :L6
    return-void
.end method

.method public final register(Landroid/os/IBinder;Landroid/app/Activity;)V
  .registers 4
    const-string/jumbo v0, "windowToken"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "activity"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 104
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->windowListenerRegisteredContexts:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 105
    iget-object v0, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v0, :L0
    goto :L1
  :L0
    invoke-interface { v0, p1 }, Landroidx/window/sidecar/SidecarInterface;->onWindowLayoutChangeListenerAdded(Landroid/os/IBinder;)V
  :L1
  .line 108
    iget-object p1, p0, Landroidx/window/layout/SidecarCompat;->windowListenerRegisteredContexts:Ljava/util/Map;
    invoke-interface { p1 }, Ljava/util/Map;->size()I
    move-result p1
    const/4 v0, 1
    if-ne p1, v0, :L3
  .line 109
    iget-object p1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez p1, :L2
    goto :L3
  :L2
    const/4 v0, 0
    invoke-interface { p1, v0 }, Landroidx/window/sidecar/SidecarInterface;->onDeviceStateListenersChanged(Z)V
  :L3
  .line 111
    iget-object p1, p0, Landroidx/window/layout/SidecarCompat;->extensionCallback:Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
    if-nez p1, :L4
    goto :L5
  :L4
    invoke-virtual { p0, p2 }, Landroidx/window/layout/SidecarCompat;->getWindowLayoutInfo(Landroid/app/Activity;)Landroidx/window/layout/WindowLayoutInfo;
    move-result-object v0
    invoke-interface { p1, p2, v0 }, Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;->onWindowLayoutChanged(Landroid/app/Activity;Landroidx/window/layout/WindowLayoutInfo;)V
  :L5
  .line 112
    invoke-direct { p0, p2 }, Landroidx/window/layout/SidecarCompat;->registerConfigurationChangeListener(Landroid/app/Activity;)V
    return-void
.end method

.method public setExtensionCallback(Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;)V
  .registers 5
    const-string v0, "extensionCallback"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 68
    new-instance v0, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;
    invoke-direct { v0, p1 }, Landroidx/window/layout/SidecarCompat$DistinctElementCallback;-><init>(Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;)V
    check-cast v0, Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
    iput-object v0, p0, Landroidx/window/layout/SidecarCompat;->extensionCallback:Landroidx/window/layout/ExtensionInterfaceCompat$ExtensionCallbackInterface;
  .line 69
    iget-object p1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez p1, :L0
    return-void
  :L0
  .line 70
    new-instance v0, Landroidx/window/layout/SidecarCompat$DistinctSidecarElementCallback;
  .line 71
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecarAdapter:Landroidx/window/layout/SidecarAdapter;
  .line 72
    new-instance v2, Landroidx/window/layout/SidecarCompat$TranslatingCallback;
    invoke-direct { v2, p0 }, Landroidx/window/layout/SidecarCompat$TranslatingCallback;-><init>(Landroidx/window/layout/SidecarCompat;)V
    check-cast v2, Landroidx/window/sidecar/SidecarInterface$SidecarCallback;
  .line 70
    invoke-direct { v0, v1, v2 }, Landroidx/window/layout/SidecarCompat$DistinctSidecarElementCallback;-><init>(Landroidx/window/layout/SidecarAdapter;Landroidx/window/sidecar/SidecarInterface$SidecarCallback;)V
    check-cast v0, Landroidx/window/sidecar/SidecarInterface$SidecarCallback;
  .line 69
    invoke-interface { p1, v0 }, Landroidx/window/sidecar/SidecarInterface;->setSidecarCallback(Landroidx/window/sidecar/SidecarInterface$SidecarCallback;)V
    return-void
.end method

.method public validateExtensionInterface()Z
  .catchall { :L0 .. :L29 } :L46
  .catch Ljava/lang/NoSuchFieldError; { :L30 .. :L31 } :L32
  .catchall { :L30 .. :L31 } :L46
  .catchall { :L32 .. :L34 } :L46
  .catch Ljava/lang/NoSuchFieldError; { :L34 .. :L35 } :L36
  .catchall { :L34 .. :L35 } :L46
  .catchall { :L36 .. :L46 } :L46
  .registers 9
    const/4 v0, 0
  :L0
  .line 159
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    const/4 v2, 1
    const/4 v3, 0
    if-nez v1, :L2
  :L1
    move-object v1, v3
    goto :L4
  :L2
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    if-nez v1, :L3
    goto :L1
  :L3
  .line 160
    const-string v4, "setSidecarCallback"
  .line 161
    new-array v5, v2, [Ljava/lang/Class;
    const-class v6, Landroidx/window/sidecar/SidecarInterface$SidecarCallback;
    aput-object v6, v5, v0
  .line 159
    invoke-virtual { v1, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  :L4
    if-nez v1, :L5
    move-object v1, v3
    goto :L6
  :L5
  .line 163
    invoke-virtual { v1 }, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;
    move-result-object v1
  :L6
  .line 164
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L45
  .line 173
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v1, :L7
    goto :L8
  :L7
    invoke-interface { v1 }, Landroidx/window/sidecar/SidecarInterface;->getDeviceState()Landroidx/window/sidecar/SidecarDeviceState;
  :L8
  .line 176
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v1, :L9
    goto :L10
  :L9
    invoke-interface { v1, v2 }, Landroidx/window/sidecar/SidecarInterface;->onDeviceStateListenersChanged(Z)V
  :L10
  .line 179
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v1, :L12
  :L11
    move-object v1, v3
    goto :L14
  :L12
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    if-nez v1, :L13
    goto :L11
  :L13
  .line 180
    const-string v4, "getWindowLayoutInfo"
    new-array v5, v2, [Ljava/lang/Class;
    const-class v6, Landroid/os/IBinder;
    aput-object v6, v5, v0
    invoke-virtual { v1, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  :L14
    if-nez v1, :L15
    move-object v1, v3
    goto :L16
  :L15
  .line 181
    invoke-virtual { v1 }, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;
    move-result-object v1
  :L16
  .line 182
    const-class v4, Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L44
  .line 189
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v1, :L18
  :L17
    move-object v1, v3
    goto :L20
  :L18
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    if-nez v1, :L19
    goto :L17
  :L19
  .line 190
    const-string v4, "onWindowLayoutChangeListenerAdded"
    new-array v5, v2, [Ljava/lang/Class;
    const-class v6, Landroid/os/IBinder;
    aput-object v6, v5, v0
    invoke-virtual { v1, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  :L20
    if-nez v1, :L21
    move-object v1, v3
    goto :L22
  :L21
  .line 192
    invoke-virtual { v1 }, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;
    move-result-object v1
  :L22
  .line 193
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L43
  .line 201
    iget-object v1, p0, Landroidx/window/layout/SidecarCompat;->sidecar:Landroidx/window/sidecar/SidecarInterface;
    if-nez v1, :L24
  :L23
    move-object v1, v3
    goto :L26
  :L24
    invoke-virtual { v1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    if-nez v1, :L25
    goto :L23
  :L25
  .line 202
    const-string v4, "onWindowLayoutChangeListenerRemoved"
    new-array v5, v2, [Ljava/lang/Class;
    const-class v6, Landroid/os/IBinder;
    aput-object v6, v5, v0
    invoke-virtual { v1, v4, v5 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  :L26
    if-nez v1, :L27
    goto :L28
  :L27
  .line 204
    invoke-virtual { v1 }, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;
    move-result-object v3
  :L28
  .line 205
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    invoke-static { v3, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L42
  .line 213
    new-instance v1, Landroidx/window/sidecar/SidecarDeviceState;
    invoke-direct { v1 }, Landroidx/window/sidecar/SidecarDeviceState;-><init>()V
  :L29
    const/4 v3, 3
  :L30
  .line 218
    iput v3, v1, Landroidx/window/sidecar/SidecarDeviceState;->posture:I
  :L31
    goto :L33
  :L32
  .line 220
    const-class v4, Landroidx/window/sidecar/SidecarDeviceState;
  .line 229
    const-string v5, "setPosture"
  .line 230
    new-array v6, v2, [Ljava/lang/Class;
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v7, v6, v0
  .line 228
    invoke-virtual { v4, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v4
  .line 232
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v4, v1, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    const-class v4, Landroidx/window/sidecar/SidecarDeviceState;
  .line 233
    const-string v5, "getPosture"
    new-array v6, v0, [Ljava/lang/Class;
    invoke-virtual { v4, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v4
  .line 234
    new-array v5, v0, [Ljava/lang/Object;
    invoke-virtual { v4, v1, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :L41
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    if-ne v1, v3, :L40
  :L33
  .line 241
    new-instance v1, Landroidx/window/sidecar/SidecarDisplayFeature;
    invoke-direct { v1 }, Landroidx/window/sidecar/SidecarDisplayFeature;-><init>()V
  .line 244
    invoke-virtual { v1 }, Landroidx/window/sidecar/SidecarDisplayFeature;->getRect()Landroid/graphics/Rect;
    move-result-object v3
    const-string v4, "displayFeature.rect"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 245
    invoke-virtual { v1, v3 }, Landroidx/window/sidecar/SidecarDisplayFeature;->setRect(Landroid/graphics/Rect;)V
  .line 249
    invoke-virtual { v1 }, Landroidx/window/sidecar/SidecarDisplayFeature;->getType()I
  .line 250
    invoke-virtual { v1, v2 }, Landroidx/window/sidecar/SidecarDisplayFeature;->setType(I)V
  .line 253
    new-instance v3, Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    invoke-direct { v3 }, Landroidx/window/sidecar/SidecarWindowLayoutInfo;-><init>()V
  :L34
  .line 258
    iget-object v0, v3, Landroidx/window/sidecar/SidecarWindowLayoutInfo;->displayFeatures:Ljava/util/List;
  :L35
    goto :L37
  :L36
  .line 269
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
    check-cast v4, Ljava/util/List;
  .line 270
    invoke-interface { v4, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-class v1, Landroidx/window/sidecar/SidecarWindowLayoutInfo;
  .line 272
    const-string v5, "setDisplayFeatures"
    new-array v6, v2, [Ljava/lang/Class;
    const-class v7, Ljava/util/List;
    aput-object v7, v6, v0
  .line 271
    invoke-virtual { v1, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 274
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v1, v3, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    const-class v1, Landroidx/window/sidecar/SidecarWindowLayoutInfo;
  .line 276
    const-string v5, "getDisplayFeatures"
    new-array v6, v0, [Ljava/lang/Class;
  .line 275
    invoke-virtual { v1, v5, v6 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 280
    new-array v5, v0, [Ljava/lang/Object;
    invoke-virtual { v1, v3, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :L39
    check-cast v1, Ljava/util/List;
  .line 281
    invoke-static { v4, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L38
  :L37
    move v0, v2
    goto :L46
  :L38
  .line 282
    new-instance v1, Ljava/lang/Exception;
    const-string v2, "Invalid display feature getter/setter"
    invoke-direct { v1, v2 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw v1
  :L39
  .line 280
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "null cannot be cast to non-null type kotlin.collections.List<androidx.window.sidecar.SidecarDisplayFeature>"
    invoke-direct { v1, v2 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
  :L40
  .line 236
    new-instance v1, Ljava/lang/Exception;
    const-string v2, "Invalid device posture getter/setter"
    invoke-direct { v1, v2 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw v1
  :L41
  .line 234
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "null cannot be cast to non-null type kotlin.Int"
    invoke-direct { v1, v2 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
  :L42
  .line 206
    new-instance v1, Ljava/lang/NoSuchMethodException;
  .line 207
    const-string v2, "Illegal return type for 'onWindowLayoutChangeListenerRemoved': "
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  .line 206
    invoke-direct { v1, v2 }, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V
    throw v1
  :L43
  .line 194
    new-instance v2, Ljava/lang/NoSuchMethodException;
  .line 195
    const-string v3, "Illegal return type for 'onWindowLayoutChangeListenerAdded': "
    invoke-static { v3, v1 }, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 194
    invoke-direct { v2, v1 }, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V
    throw v2
  :L44
  .line 183
    new-instance v2, Ljava/lang/NoSuchMethodException;
  .line 184
    const-string v3, "Illegal return type for 'getWindowLayoutInfo': "
    invoke-static { v3, v1 }, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 183
    invoke-direct { v2, v1 }, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V
    throw v2
  :L45
  .line 165
    new-instance v2, Ljava/lang/NoSuchMethodException;
  .line 166
    const-string v3, "Illegal return type for 'setSidecarCallback': "
    invoke-static { v3, v1 }, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 165
    invoke-direct { v2, v1 }, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V
    throw v2
  :L46
    return v0
.end method
