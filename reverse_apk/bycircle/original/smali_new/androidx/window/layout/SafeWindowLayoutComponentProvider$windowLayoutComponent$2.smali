.class final Landroidx/window/layout/SafeWindowLayoutComponentProvider$windowLayoutComponent$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function0;
.source "SafeWindowLayoutComponentProvider.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/layout/SafeWindowLayoutComponentProvider;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function0<",
    "Landroidx/window/extensions/layout/WindowLayoutComponent;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
  }
  d2 = {
    "<anonymous>",
    "Landroidx/window/extensions/layout/WindowLayoutComponent;",
    "invoke"
  }
  k = 3
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Landroidx/window/layout/SafeWindowLayoutComponentProvider$windowLayoutComponent$2;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Landroidx/window/layout/SafeWindowLayoutComponentProvider$windowLayoutComponent$2;
    invoke-direct { v0 }, Landroidx/window/layout/SafeWindowLayoutComponentProvider$windowLayoutComponent$2;-><init>()V
    sput-object v0, Landroidx/window/layout/SafeWindowLayoutComponentProvider$windowLayoutComponent$2;->INSTANCE:Landroidx/window/layout/SafeWindowLayoutComponentProvider$windowLayoutComponent$2;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke()Landroidx/window/extensions/layout/WindowLayoutComponent;
  .catch Ljava/lang/UnsupportedOperationException; { :L0 .. :L1 } :L2
  .registers 4
    const-class v0, Landroidx/window/layout/SafeWindowLayoutComponentProvider;
  .line 33
    invoke-virtual { v0 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L4
  .line 34
    sget-object v2, Landroidx/window/layout/SafeWindowLayoutComponentProvider;->INSTANCE:Landroidx/window/layout/SafeWindowLayoutComponentProvider;
    invoke-static { v2, v0 }, Landroidx/window/layout/SafeWindowLayoutComponentProvider;->access$canUseWindowLayoutComponent(Landroidx/window/layout/SafeWindowLayoutComponentProvider;Ljava/lang/ClassLoader;)Z
    move-result v0
    if-eqz v0, :L4
  :L0
  .line 36
    invoke-static { }, Landroidx/window/extensions/WindowExtensionsProvider;->getWindowExtensions()Landroidx/window/extensions/WindowExtensions;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/window/extensions/WindowExtensions;->getWindowLayoutComponent()Landroidx/window/extensions/layout/WindowLayoutComponent;
    move-result-object v1
  :L1
    goto :L3
  :L2
  .line 38
    move-object v0, v1
    check-cast v0, Landroidx/window/extensions/layout/WindowLayoutComponent;
  :L3
    return-object v1
  :L4
  .line 41
    move-object v0, v1
    check-cast v0, Landroidx/window/extensions/layout/WindowLayoutComponent;
    return-object v1
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 32
    invoke-virtual { p0 }, Landroidx/window/layout/SafeWindowLayoutComponentProvider$windowLayoutComponent$2;->invoke()Landroidx/window/extensions/layout/WindowLayoutComponent;
    move-result-object v0
    return-object v0
.end method
