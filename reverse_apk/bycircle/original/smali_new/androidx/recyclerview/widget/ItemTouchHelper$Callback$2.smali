.class Landroidx/recyclerview/widget/ItemTouchHelper$Callback$2;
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
  .line 1419
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInterpolation(F)F
  .registers 4
    const/high16 v0, 16256
    sub-float/2addr p1, v0
    mul-float v1, p1, p1
    mul-float/2addr v1, p1
    mul-float/2addr v1, p1
    mul-float/2addr v1, p1
    add-float/2addr v1, v0
    return v1
.end method
