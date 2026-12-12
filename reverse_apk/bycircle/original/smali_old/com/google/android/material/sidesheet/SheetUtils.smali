.class final Lcom/google/android/material/sidesheet/SheetUtils;
.super Ljava/lang/Object;
.source "SheetUtils.java"

.method private constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static isSwipeMostlyHorizontal(FF)Z
  .registers 2
  .line 33
    invoke-static { p0 }, Ljava/lang/Math;->abs(F)F
    move-result p0
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    cmpl-float p0, p0, p1
    if-lez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method
