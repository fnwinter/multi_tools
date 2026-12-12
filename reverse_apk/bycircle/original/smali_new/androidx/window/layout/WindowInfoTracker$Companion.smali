.class public final Landroidx/window/layout/WindowInfoTracker$Companion;
.super Ljava/lang/Object;
.source "WindowInfoTracker.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/layout/WindowInfoTracker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nWindowInfoTracker.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WindowInfoTracker.kt\nandroidx/window/layout/WindowInfoTracker$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,116:1\n1#2:117\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0007J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0008H\u0007J\u0008\u0010\u0010\u001a\u00020\u000eH\u0007J\u0015\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000b\u001a\u00020\u000cH\u0000\u00a2\u0006\u0002\u0008\u0013R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
  }
  d2 = {
    "Landroidx/window/layout/WindowInfoTracker$Companion;",
    "",
    "()V",
    "DEBUG",
    "",
    "TAG",
    "",
    "decorator",
    "Landroidx/window/layout/WindowInfoTrackerDecorator;",
    "getOrCreate",
    "Landroidx/window/layout/WindowInfoTracker;",
    "context",
    "Landroid/content/Context;",
    "overrideDecorator",
    "",
    "overridingDecorator",
    "reset",
    "windowBackend",
    "Landroidx/window/layout/WindowBackend;",
    "windowBackend$window_release",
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

.field final static synthetic $$INSTANCE:Landroidx/window/layout/WindowInfoTracker$Companion;

.field private final static DEBUG:Z

.field private final static TAG:Ljava/lang/String;

.field private static decorator:Landroidx/window/layout/WindowInfoTrackerDecorator;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Landroidx/window/layout/WindowInfoTracker$Companion;
    invoke-direct { v0 }, Landroidx/window/layout/WindowInfoTracker$Companion;-><init>()V
    sput-object v0, Landroidx/window/layout/WindowInfoTracker$Companion;->$$INSTANCE:Landroidx/window/layout/WindowInfoTracker$Companion;
  .line 53
    const-class v0, Landroidx/window/layout/WindowInfoTracker;
    invoke-static { v0 }, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;
    move-result-object v0
    invoke-interface { v0 }, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Landroidx/window/layout/WindowInfoTracker$Companion;->TAG:Ljava/lang/String;
  .line 55
    sget-object v0, Landroidx/window/layout/EmptyDecorator;->INSTANCE:Landroidx/window/layout/EmptyDecorator;
    check-cast v0, Landroidx/window/layout/WindowInfoTrackerDecorator;
    sput-object v0, Landroidx/window/layout/WindowInfoTracker$Companion;->decorator:Landroidx/window/layout/WindowInfoTrackerDecorator;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 50
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getOrCreate(Landroid/content/Context;)Landroidx/window/layout/WindowInfoTracker;
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 67
    new-instance v0, Landroidx/window/layout/WindowInfoTrackerImpl;
  .line 68
    sget-object v1, Landroidx/window/layout/WindowMetricsCalculatorCompat;->INSTANCE:Landroidx/window/layout/WindowMetricsCalculatorCompat;
    check-cast v1, Landroidx/window/layout/WindowMetricsCalculator;
  .line 69
    invoke-virtual { p0, p1 }, Landroidx/window/layout/WindowInfoTracker$Companion;->windowBackend$window_release(Landroid/content/Context;)Landroidx/window/layout/WindowBackend;
    move-result-object p1
  .line 67
    invoke-direct { v0, v1, p1 }, Landroidx/window/layout/WindowInfoTrackerImpl;-><init>(Landroidx/window/layout/WindowMetricsCalculator;Landroidx/window/layout/WindowBackend;)V
  .line 71
    sget-object p1, Landroidx/window/layout/WindowInfoTracker$Companion;->decorator:Landroidx/window/layout/WindowInfoTrackerDecorator;
    check-cast v0, Landroidx/window/layout/WindowInfoTracker;
    invoke-interface { p1, v0 }, Landroidx/window/layout/WindowInfoTrackerDecorator;->decorate(Landroidx/window/layout/WindowInfoTracker;)Landroidx/window/layout/WindowInfoTracker;
    move-result-object p1
    return-object p1
.end method

.method public final overrideDecorator(Landroidx/window/layout/WindowInfoTrackerDecorator;)V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 3
    const-string v0, "overridingDecorator"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 91
    sput-object p1, Landroidx/window/layout/WindowInfoTracker$Companion;->decorator:Landroidx/window/layout/WindowInfoTrackerDecorator;
    return-void
.end method

.method public final reset()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 2
  .line 97
    sget-object v0, Landroidx/window/layout/EmptyDecorator;->INSTANCE:Landroidx/window/layout/EmptyDecorator;
    check-cast v0, Landroidx/window/layout/WindowInfoTrackerDecorator;
    sput-object v0, Landroidx/window/layout/WindowInfoTracker$Companion;->decorator:Landroidx/window/layout/WindowInfoTrackerDecorator;
    return-void
.end method

.method public final windowBackend$window_release(Landroid/content/Context;)Landroidx/window/layout/WindowBackend;
  .catchall { :L0 .. :L2 } :L3
  .registers 5
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  :L0
  .line 77
    sget-object v1, Landroidx/window/layout/SafeWindowLayoutComponentProvider;->INSTANCE:Landroidx/window/layout/SafeWindowLayoutComponentProvider;
    invoke-virtual { v1 }, Landroidx/window/layout/SafeWindowLayoutComponentProvider;->getWindowLayoutComponent()Landroidx/window/extensions/layout/WindowLayoutComponent;
    move-result-object v1
    if-nez v1, :L1
    goto :L5
  :L1
  .line 78
    new-instance v2, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;
    invoke-direct { v2, v1 }, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponent;)V
  :L2
    move-object v0, v2
    goto :L5
  :L3
  .line 80
    sget-boolean v1, Landroidx/window/layout/WindowInfoTracker$Companion;->DEBUG:Z
    if-eqz v1, :L4
  .line 81
    sget-object v1, Landroidx/window/layout/WindowInfoTracker$Companion;->TAG:Ljava/lang/String;
    const-string v2, "Failed to load WindowExtensions"
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L4
  .line 83
    move-object v1, v0
    check-cast v1, Landroidx/window/layout/ExtensionWindowLayoutInfoBackend;
  :L5
    if-nez v0, :L6
  .line 85
    sget-object v0, Landroidx/window/layout/SidecarWindowBackend;->Companion:Landroidx/window/layout/SidecarWindowBackend$Companion;
    invoke-virtual { v0, p1 }, Landroidx/window/layout/SidecarWindowBackend$Companion;->getInstance(Landroid/content/Context;)Landroidx/window/layout/SidecarWindowBackend;
    move-result-object p1
    check-cast p1, Landroidx/window/layout/WindowBackend;
    goto :L7
  :L6
    move-object p1, v0
    check-cast p1, Landroidx/window/layout/WindowBackend;
  :L7
    return-object p1
.end method
