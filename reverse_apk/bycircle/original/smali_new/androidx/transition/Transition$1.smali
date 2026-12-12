.class Landroidx/transition/Transition$1;
.super Landroidx/transition/PathMotion;
.source "Transition.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/Transition;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 181
    invoke-direct { p0 }, Landroidx/transition/PathMotion;-><init>()V
    return-void
.end method

.method public getPath(FFFF)Landroid/graphics/Path;
  .registers 6
  .line 185
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
  .line 186
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 187
    invoke-virtual { v0, p3, p4 }, Landroid/graphics/Path;->lineTo(FF)V
    return-object v0
.end method
