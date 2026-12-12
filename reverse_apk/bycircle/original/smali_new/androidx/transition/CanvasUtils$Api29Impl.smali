.class Landroidx/transition/CanvasUtils$Api29Impl;
.super Ljava/lang/Object;
.source "CanvasUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/CanvasUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Api29Impl"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 87
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static disableZ(Landroid/graphics/Canvas;)V
  .registers 1
  .line 98
    invoke-virtual { p0 }, Landroid/graphics/Canvas;->disableZ()V
    return-void
.end method

.method static enableZ(Landroid/graphics/Canvas;)V
  .registers 1
  .line 93
    invoke-virtual { p0 }, Landroid/graphics/Canvas;->enableZ()V
    return-void
.end method
