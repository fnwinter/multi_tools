.class Landroidx/recyclerview/widget/ItemTouchHelper$Callback$1;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "ItemTouchHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/ItemTouchHelper$Callback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1412
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 3
    mul-float v0, p1, p1
    mul-float/2addr v0, p1
    mul-float/2addr v0, p1
    mul-float/2addr v0, p1
    return v0
.end method
