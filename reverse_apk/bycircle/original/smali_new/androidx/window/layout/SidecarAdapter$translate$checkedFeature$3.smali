.class final Landroidx/window/layout/SidecarAdapter$translate$checkedFeature$3;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "SidecarAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/window/layout/SidecarAdapter;->translate$window_release(Landroidx/window/sidecar/SidecarDisplayFeature;Landroidx/window/sidecar/SidecarDeviceState;)Landroidx/window/layout/DisplayFeature;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Landroidx/window/sidecar/SidecarDisplayFeature;",
    "Ljava/lang/Boolean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
  }
  d2 = {
    "<anonymous>",
    "",
    "Landroidx/window/sidecar/SidecarDisplayFeature;",
    "invoke",
    "(Landroidx/window/sidecar/SidecarDisplayFeature;)Ljava/lang/Boolean;"
  }
  k = 3
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Landroidx/window/layout/SidecarAdapter$translate$checkedFeature$3;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Landroidx/window/layout/SidecarAdapter$translate$checkedFeature$3;
    invoke-direct { v0 }, Landroidx/window/layout/SidecarAdapter$translate$checkedFeature$3;-><init>()V
    sput-object v0, Landroidx/window/layout/SidecarAdapter$translate$checkedFeature$3;->INSTANCE:Landroidx/window/layout/SidecarAdapter$translate$checkedFeature$3;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 1
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(Landroidx/window/sidecar/SidecarDisplayFeature;)Ljava/lang/Boolean;
  .registers 4
    const-string v0, "$this$require"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 165
    invoke-virtual { p1 }, Landroidx/window/sidecar/SidecarDisplayFeature;->getType()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 166
    invoke-virtual { p1 }, Landroidx/window/sidecar/SidecarDisplayFeature;->getRect()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p1 }, Landroidx/window/sidecar/SidecarDisplayFeature;->getRect()Landroid/graphics/Rect;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result p1
    if-nez p1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
  .line 168
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 164
    check-cast p1, Landroidx/window/sidecar/SidecarDisplayFeature;
    invoke-virtual { p0, p1 }, Landroidx/window/layout/SidecarAdapter$translate$checkedFeature$3;->invoke(Landroidx/window/sidecar/SidecarDisplayFeature;)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
.end method
