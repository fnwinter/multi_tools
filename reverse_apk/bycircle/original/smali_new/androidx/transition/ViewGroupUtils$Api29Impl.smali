.class Landroidx/transition/ViewGroupUtils$Api29Impl;
.super Ljava/lang/Object;
.source "ViewGroupUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/ViewGroupUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Api29Impl"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 102
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static getChildDrawingOrder(Landroid/view/ViewGroup;I)I
  .registers 2
  .line 113
    invoke-virtual { p0, p1 }, Landroid/view/ViewGroup;->getChildDrawingOrder(I)I
    move-result p0
    return p0
.end method

.method static suppressLayout(Landroid/view/ViewGroup;Z)V
  .registers 2
  .line 108
    invoke-virtual { p0, p1 }, Landroid/view/ViewGroup;->suppressLayout(Z)V
    return-void
.end method
