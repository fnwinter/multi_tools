.class Landroidx/transition/ViewUtilsApi22;
.super Landroidx/transition/ViewUtilsApi21;
.source "ViewUtilsApi22.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ViewUtilsApi22$Api29Impl;
  }
.end annotation

.field private static sTryHiddenSetLeftTopRightBottom:Z = true

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Landroidx/transition/ViewUtilsApi21;-><init>()V
    return-void
.end method

.method public setLeftTopRightBottom(Landroid/view/View;IIII)V
  .catch Ljava/lang/NoSuchMethodError; { :L0 .. :L1 } :L2
  .registers 7
  .line 37
    sget-boolean v0, Landroidx/transition/ViewUtilsApi22;->sTryHiddenSetLeftTopRightBottom:Z
    if-eqz v0, :L3
  :L0
  .line 41
    invoke-static { p1, p2, p3, p4, p5 }, Landroidx/transition/ViewUtilsApi22$Api29Impl;->setLeftTopRightBottom(Landroid/view/View;IIII)V
  :L1
    return-void
  :L2
    const/4 p1, 0
  .line 43
    sput-boolean p1, Landroidx/transition/ViewUtilsApi22;->sTryHiddenSetLeftTopRightBottom:Z
  :L3
    return-void
.end method
