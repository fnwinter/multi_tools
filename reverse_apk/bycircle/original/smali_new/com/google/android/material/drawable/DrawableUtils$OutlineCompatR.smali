.class Lcom/google/android/material/drawable/DrawableUtils$OutlineCompatR;
.super Ljava/lang/Object;
.source "DrawableUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/drawable/DrawableUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "OutlineCompatR"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 408
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static setPath(Landroid/graphics/Outline;Landroid/graphics/Path;)V
  .registers 2
  .line 412
    invoke-virtual { p0, p1 }, Landroid/graphics/Outline;->setPath(Landroid/graphics/Path;)V
    return-void
.end method
