.class Lcom/google/android/material/drawable/DrawableUtils$OutlineCompatL;
.super Ljava/lang/Object;
.source "DrawableUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/drawable/DrawableUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "OutlineCompatL"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 416
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static setConvexPath(Landroid/graphics/Outline;Landroid/graphics/Path;)V
  .registers 2
  .line 420
    invoke-virtual { p0, p1 }, Landroid/graphics/Outline;->setConvexPath(Landroid/graphics/Path;)V
    return-void
.end method
