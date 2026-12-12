.class public final Landroidx/window/layout/SidecarAdapter$Companion;
.super Ljava/lang/Object;
.source "SidecarAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/layout/SidecarAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0007J\u0015\u0010\n\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0000\u00a2\u0006\u0002\u0008\u000bJ\u0016\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u000f\u001a\u00020\u0010H\u0007J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0013\u001a\u00020\u0007H\u0007J \u0010\u0014\u001a\u00020\u00122\u0006\u0010\u000f\u001a\u00020\u00102\u000e\u0010\u0015\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u000e0\rH\u0007R\u0016\u0010\u0003\u001a\n \u0005*\u0004\u0018\u00010\u00040\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
  }
  d2 = {
    "Landroidx/window/layout/SidecarAdapter$Companion;",
    "",
    "()V",
    "TAG",
    "",
    "kotlin.jvm.PlatformType",
    "getRawSidecarDevicePosture",
    "",
    "sidecarDeviceState",
    "Landroidx/window/sidecar/SidecarDeviceState;",
    "getSidecarDevicePosture",
    "getSidecarDevicePosture$window_release",
    "getSidecarDisplayFeatures",
    "",
    "Landroidx/window/sidecar/SidecarDisplayFeature;",
    "info",
    "Landroidx/window/sidecar/SidecarWindowLayoutInfo;",
    "setSidecarDevicePosture",
    "",
    "posture",
    "setSidecarDisplayFeatures",
    "displayFeatures",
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
  .line 193
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Landroidx/window/layout/SidecarAdapter$Companion;-><init>()V
    return-void
.end method

.method public final getRawSidecarDevicePosture(Landroidx/window/sidecar/SidecarDeviceState;)I
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L3 .. :L5 } :L5
  .catch Ljava/lang/IllegalAccessException; { :L3 .. :L5 } :L5
  .catch Ljava/lang/reflect/InvocationTargetException; { :L3 .. :L5 } :L5
  .registers 6
    const-string v0, "sidecarDeviceState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
  .line 273
    iget p1, p1, Landroidx/window/sidecar/SidecarDeviceState;->posture:I
  :L1
    return p1
  :L2
    const/4 v0, 0
  :L3
  .line 275
    const-class v1, Landroidx/window/sidecar/SidecarDeviceState;
  .line 276
    const-string v2, "getPosture"
    new-array v3, v0, [Ljava/lang/Class;
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 277
    new-array v2, v0, [Ljava/lang/Object;
    invoke-virtual { v1, p1, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    if-eqz p1, :L4
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    return p1
  :L4
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v1, "null cannot be cast to non-null type kotlin.Int"
    invoke-direct { p1, v1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
    return v0
.end method

.method public final getSidecarDevicePosture$window_release(Landroidx/window/sidecar/SidecarDeviceState;)I
  .registers 3
    const-string v0, "sidecarDeviceState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 258
    invoke-virtual { p0, p1 }, Landroidx/window/layout/SidecarAdapter$Companion;->getRawSidecarDevicePosture(Landroidx/window/sidecar/SidecarDeviceState;)I
    move-result p1
    if-ltz p1, :L1
    const/4 v0, 4
    if-le p1, v0, :L0
    goto :L1
  :L0
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method public final getSidecarDisplayFeatures(Landroidx/window/sidecar/SidecarWindowLayoutInfo;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/window/sidecar/SidecarWindowLayoutInfo;",
      ")",
      "Ljava/util/List<",
      "Landroidx/window/sidecar/SidecarDisplayFeature;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L3
  .catch Ljava/lang/NoSuchMethodException; { :L3 .. :L5 } :L5
  .catch Ljava/lang/IllegalAccessException; { :L3 .. :L5 } :L5
  .catch Ljava/lang/reflect/InvocationTargetException; { :L3 .. :L5 } :L5
  .registers 6
    const-string v0, "info"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
  .line 201
    iget-object v0, p1, Landroidx/window/sidecar/SidecarWindowLayoutInfo;->displayFeatures:Ljava/util/List;
    if-nez v0, :L2
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object p1
  :L1
    return-object p1
  :L2
    return-object v0
  :L3
  .line 203
    const-class v0, Landroidx/window/sidecar/SidecarWindowLayoutInfo;
  .line 205
    const-string v1, "getDisplayFeatures"
    const/4 v2, 0
    new-array v3, v2, [Ljava/lang/Class;
  .line 204
    invoke-virtual { v0, v1, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 208
    new-array v1, v2, [Ljava/lang/Object;
    invoke-virtual { v0, p1, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    if-eqz p1, :L4
    check-cast p1, Ljava/util/List;
    return-object p1
  :L4
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<androidx.window.sidecar.SidecarDisplayFeature>"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 223
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method public final setSidecarDevicePosture(Landroidx/window/sidecar/SidecarDeviceState;I)V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L2 .. :L3 } :L3
  .catch Ljava/lang/IllegalAccessException; { :L2 .. :L3 } :L3
  .catch Ljava/lang/reflect/InvocationTargetException; { :L2 .. :L3 } :L3
  .registers 8
    const-string v0, "sidecarDeviceState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
  .line 300
    iput p2, p1, Landroidx/window/sidecar/SidecarDeviceState;->posture:I
  :L1
    return-void
  :L2
  .line 302
    const-class v0, Landroidx/window/sidecar/SidecarDeviceState;
  .line 304
    const-string v1, "setPosture"
    const/4 v2, 1
  .line 305
    new-array v2, v2, [Ljava/lang/Class;
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v4, 0
    aput-object v3, v2, v4
  .line 303
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 307
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    return-void
.end method

.method public final setSidecarDisplayFeatures(Landroidx/window/sidecar/SidecarWindowLayoutInfo;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/window/sidecar/SidecarWindowLayoutInfo;",
      "Ljava/util/List<",
      "Landroidx/window/sidecar/SidecarDisplayFeature;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L2 .. :L3 } :L3
  .catch Ljava/lang/IllegalAccessException; { :L2 .. :L3 } :L3
  .catch Ljava/lang/reflect/InvocationTargetException; { :L2 .. :L3 } :L3
  .registers 8
    const-string v0, "info"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "displayFeatures"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
  .line 234
    iput-object p2, p1, Landroidx/window/sidecar/SidecarWindowLayoutInfo;->displayFeatures:Ljava/util/List;
  :L1
    return-void
  :L2
  .line 236
    const-class v0, Landroidx/window/sidecar/SidecarWindowLayoutInfo;
  .line 238
    const-string v1, "setDisplayFeatures"
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Class;
    const-class v3, Ljava/util/List;
    const/4 v4, 0
    aput-object v3, v2, v4
  .line 237
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 240
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    return-void
.end method
