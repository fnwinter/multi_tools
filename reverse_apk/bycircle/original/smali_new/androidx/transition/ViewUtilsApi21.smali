.class Landroidx/transition/ViewUtilsApi21;
.super Landroidx/transition/ViewUtilsApi19;
.source "ViewUtilsApi21.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ViewUtilsApi21$Api29Impl;
  }
.end annotation

.field private static sTryHiddenSetAnimationMatrix:Z = true

.field private static sTryHiddenTransformMatrixToGlobal:Z = true

.field private static sTryHiddenTransformMatrixToLocal:Z = true

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Landroidx/transition/ViewUtilsApi19;-><init>()V
    return-void
.end method

.method public setAnimationMatrix(Landroid/view/View;Landroid/graphics/Matrix;)V
  .catch Ljava/lang/NoSuchMethodError; { :L0 .. :L1 } :L2
  .registers 4
  .line 75
    sget-boolean v0, Landroidx/transition/ViewUtilsApi21;->sTryHiddenSetAnimationMatrix:Z
    if-eqz v0, :L3
  :L0
  .line 79
    invoke-static { p1, p2 }, Landroidx/transition/ViewUtilsApi21$Api29Impl;->setAnimationMatrix(Landroid/view/View;Landroid/graphics/Matrix;)V
  :L1
    return-void
  :L2
    const/4 p1, 0
  .line 81
    sput-boolean p1, Landroidx/transition/ViewUtilsApi21;->sTryHiddenSetAnimationMatrix:Z
  :L3
    return-void
.end method

.method public transformMatrixToGlobal(Landroid/view/View;Landroid/graphics/Matrix;)V
  .catch Ljava/lang/NoSuchMethodError; { :L0 .. :L1 } :L2
  .registers 4
  .line 47
    sget-boolean v0, Landroidx/transition/ViewUtilsApi21;->sTryHiddenTransformMatrixToGlobal:Z
    if-eqz v0, :L3
  :L0
  .line 51
    invoke-static { p1, p2 }, Landroidx/transition/ViewUtilsApi21$Api29Impl;->transformMatrixToGlobal(Landroid/view/View;Landroid/graphics/Matrix;)V
  :L1
    return-void
  :L2
    const/4 p1, 0
  .line 53
    sput-boolean p1, Landroidx/transition/ViewUtilsApi21;->sTryHiddenTransformMatrixToGlobal:Z
  :L3
    return-void
.end method

.method public transformMatrixToLocal(Landroid/view/View;Landroid/graphics/Matrix;)V
  .catch Ljava/lang/NoSuchMethodError; { :L0 .. :L1 } :L2
  .registers 4
  .line 61
    sget-boolean v0, Landroidx/transition/ViewUtilsApi21;->sTryHiddenTransformMatrixToLocal:Z
    if-eqz v0, :L3
  :L0
  .line 65
    invoke-static { p1, p2 }, Landroidx/transition/ViewUtilsApi21$Api29Impl;->transformMatrixToLocal(Landroid/view/View;Landroid/graphics/Matrix;)V
  :L1
    return-void
  :L2
    const/4 p1, 0
  .line 67
    sput-boolean p1, Landroidx/transition/ViewUtilsApi21;->sTryHiddenTransformMatrixToLocal:Z
  :L3
    return-void
.end method
