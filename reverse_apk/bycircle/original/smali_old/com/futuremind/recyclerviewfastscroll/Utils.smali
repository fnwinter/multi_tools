.class public Lcom/futuremind/recyclerviewfastscroll/Utils;
.super Ljava/lang/Object;
.source "Utils.java"

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getValueInRange(FFF)F
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "min",
      "max",
      "value"
    }
  .end annotation
  .registers 3
  .line 29
    invoke-static { p0, p2 }, Ljava/lang/Math;->max(FF)F
    move-result p0
  .line 30
    invoke-static { p0, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p0
    return p0
.end method

.method public static getViewRawX(Landroid/view/View;)F
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 3
  .line 22
    invoke-virtual { p0 }, Landroid/view/View;->getX()F
    move-result v0
    float-to-int v0, v0
    const/4 v1, 0
  .line 23
    filled-new-array { v0, v1 }, [I
    move-result-object v0
  .line 24
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p0
    check-cast p0, Landroid/view/View;
    invoke-virtual { p0, v0 }, Landroid/view/View;->getLocationInWindow([I)V
  .line 25
    aget p0, v0, v1
    int-to-float p0, p0
    return p0
.end method

.method public static getViewRawY(Landroid/view/View;)F
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 3
  .line 15
    invoke-virtual { p0 }, Landroid/view/View;->getY()F
    move-result v0
    float-to-int v0, v0
    const/4 v1, 0
    filled-new-array { v1, v0 }, [I
    move-result-object v0
  .line 16
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p0
    check-cast p0, Landroid/view/View;
    invoke-virtual { p0, v0 }, Landroid/view/View;->getLocationInWindow([I)V
    const/4 p0, 1
  .line 17
    aget p0, v0, p0
    int-to-float p0, p0
    return p0
.end method

.method public static setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "drawable"
    }
  .end annotation
  .registers 2
  .line 35
    invoke-virtual { p0, p1 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method
