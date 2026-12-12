.class public final Landroidx/window/layout/SidecarCompat$Companion;
.super Ljava/lang/Object;
.source "SidecarCompat.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/layout/SidecarCompat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0019\u0010\t\u001a\u0004\u0018\u00010\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0000\u00a2\u0006\u0002\u0008\rJ\u0017\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0000\u00a2\u0006\u0002\u0008\u0012R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u0013"
  }
  d2 = {
    "Landroidx/window/layout/SidecarCompat$Companion;",
    "",
    "()V",
    "TAG",
    "",
    "sidecarVersion",
    "Landroidx/window/core/Version;",
    "getSidecarVersion",
    "()Landroidx/window/core/Version;",
    "getActivityWindowToken",
    "Landroid/os/IBinder;",
    "activity",
    "Landroid/app/Activity;",
    "getActivityWindowToken$window_release",
    "getSidecarCompat",
    "Landroidx/window/sidecar/SidecarInterface;",
    "context",
    "Landroid/content/Context;",
    "getSidecarCompat$window_release",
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

.method private constructor <init>()V
  .registers 1
  .line 448
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Landroidx/window/layout/SidecarCompat$Companion;-><init>()V
    return-void
.end method

.method public final getActivityWindowToken$window_release(Landroid/app/Activity;)Landroid/os/IBinder;
  .registers 3
    const/4 v0, 0
    if-nez p1, :L0
    return-object v0
  :L0
  .line 475
    invoke-virtual { p1 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object p1
    if-nez p1, :L1
    return-object v0
  :L1
    invoke-virtual { p1 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object p1
    if-nez p1, :L2
    return-object v0
  :L2
    iget-object p1, p1, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;
    return-object p1
.end method

.method public final getSidecarCompat$window_release(Landroid/content/Context;)Landroidx/window/sidecar/SidecarInterface;
  .registers 3
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 467
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-static { p1 }, Landroidx/window/sidecar/SidecarProvider;->getSidecarImpl(Landroid/content/Context;)Landroidx/window/sidecar/SidecarInterface;
    move-result-object p1
    return-object p1
.end method

.method public final getSidecarVersion()Landroidx/window/core/Version;
  .catch Ljava/lang/NoClassDefFoundError; { :L0 .. :L1 } :L3
  .catch Ljava/lang/UnsupportedOperationException; { :L0 .. :L1 } :L2
  .registers 4
    const/4 v0, 0
  :L0
  .line 452
    invoke-static { }, Landroidx/window/sidecar/SidecarProvider;->getApiVersion()Ljava/lang/String;
    move-result-object v1
  .line 453
    move-object v2, v1
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L1
    sget-object v2, Landroidx/window/core/Version;->Companion:Landroidx/window/core/Version$Companion;
    invoke-virtual { v2, v1 }, Landroidx/window/core/Version$Companion;->parse(Ljava/lang/String;)Landroidx/window/core/Version;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 463
    move-object v1, v0
    check-cast v1, Landroidx/window/core/Version;
    goto :L4
  :L3
  .line 458
    move-object v1, v0
    check-cast v1, Landroidx/window/core/Version;
  :L4
    return-object v0
.end method
