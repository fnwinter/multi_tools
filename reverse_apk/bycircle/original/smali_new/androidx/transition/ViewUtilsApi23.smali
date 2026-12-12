.class Landroidx/transition/ViewUtilsApi23;
.super Landroidx/transition/ViewUtilsApi22;
.source "ViewUtilsApi23.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ViewUtilsApi23$Api29Impl;
  }
.end annotation

.field private static sTryHiddenSetTransitionVisibility:Z = true

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 28
    invoke-direct { p0 }, Landroidx/transition/ViewUtilsApi22;-><init>()V
    return-void
.end method

.method public setTransitionVisibility(Landroid/view/View;I)V
  .catch Ljava/lang/NoSuchMethodError; { :L1 .. :L2 } :L3
  .registers 5
  .line 39
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 28
    if-ne v0, v1, :L0
  .line 40
    invoke-super { p0, p1, p2 }, Landroidx/transition/ViewUtilsApi22;->setTransitionVisibility(Landroid/view/View;I)V
    return-void
  :L0
  .line 42
    sget-boolean v0, Landroidx/transition/ViewUtilsApi23;->sTryHiddenSetTransitionVisibility:Z
    if-eqz v0, :L4
  :L1
  .line 46
    invoke-static { p1, p2 }, Landroidx/transition/ViewUtilsApi23$Api29Impl;->setTransitionVisibility(Landroid/view/View;I)V
  :L2
    return-void
  :L3
    const/4 p1, 0
  .line 48
    sput-boolean p1, Landroidx/transition/ViewUtilsApi23;->sTryHiddenSetTransitionVisibility:Z
  :L4
    return-void
.end method
