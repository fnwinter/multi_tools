.class Landroidx/transition/CanvasUtils;
.super Ljava/lang/Object;
.source "CanvasUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/CanvasUtils$Api29Impl;
  }
.end annotation

.field private static sInorderBarrierMethod:Ljava/lang/reflect/Method;

.field private static sOrderMethodsFetched:Z

.field private static sReorderBarrierMethod:Ljava/lang/reflect/Method;

.method private constructor <init>()V
  .registers 1
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static enableZ(Landroid/graphics/Canvas;Z)V
  .catch Ljava/lang/NoSuchMethodException; { :L2 .. :L3 } :L3
  .catch Ljava/lang/IllegalAccessException; { :L5 .. :L7 } :L9
  .catch Ljava/lang/reflect/InvocationTargetException; { :L5 .. :L7 } :L8
  .registers 7
  .line 45
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L1
    if-eqz p1, :L0
  .line 47
    invoke-static { p0 }, Landroidx/transition/CanvasUtils$Api29Impl;->enableZ(Landroid/graphics/Canvas;)V
    return-void
  :L0
  .line 49
    invoke-static { p0 }, Landroidx/transition/CanvasUtils$Api29Impl;->disableZ(Landroid/graphics/Canvas;)V
    return-void
  :L1
  .line 51
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 28
    if-eq v0, v1, :L10
  .line 55
    sget-boolean v0, Landroidx/transition/CanvasUtils;->sOrderMethodsFetched:Z
    const/4 v1, 0
    if-nez v0, :L4
    const/4 v0, 1
  :L2
  .line 57
    const-class v2, Landroid/graphics/Canvas;
    const-string v3, "insertReorderBarrier"
    new-array v4, v1, [Ljava/lang/Class;
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    sput-object v2, Landroidx/transition/CanvasUtils;->sReorderBarrierMethod:Ljava/lang/reflect/Method;
  .line 59
    invoke-virtual { v2, v0 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  .line 60
    const-class v2, Landroid/graphics/Canvas;
    const-string v3, "insertInorderBarrier"
    new-array v4, v1, [Ljava/lang/Class;
    invoke-virtual { v2, v3, v4 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    sput-object v2, Landroidx/transition/CanvasUtils;->sInorderBarrierMethod:Ljava/lang/reflect/Method;
  .line 62
    invoke-virtual { v2, v0 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  :L3
  .line 66
    sput-boolean v0, Landroidx/transition/CanvasUtils;->sOrderMethodsFetched:Z
  :L4
    if-eqz p1, :L6
  :L5
  .line 69
    sget-object v0, Landroidx/transition/CanvasUtils;->sReorderBarrierMethod:Ljava/lang/reflect/Method;
    if-eqz v0, :L6
  .line 70
    new-array v2, v1, [Ljava/lang/Object;
    invoke-virtual { v0, p0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    if-nez p1, :L9
  .line 72
    sget-object p1, Landroidx/transition/CanvasUtils;->sInorderBarrierMethod:Ljava/lang/reflect/Method;
    if-eqz p1, :L9
  .line 73
    new-array v0, v1, [Ljava/lang/Object;
    invoke-virtual { p1, p0, v0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    goto :L9
  :L8
    move-exception p0
  .line 78
    new-instance p1, Ljava/lang/RuntimeException;
    invoke-virtual { p0 }, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw p1
  :L9
    return-void
  :L10
  .line 53
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string p1, "This method doesn't work on Pie!"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
