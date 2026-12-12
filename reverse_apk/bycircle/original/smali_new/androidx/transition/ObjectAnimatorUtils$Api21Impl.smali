.class Landroidx/transition/ObjectAnimatorUtils$Api21Impl;
.super Ljava/lang/Object;
.source "ObjectAnimatorUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/ObjectAnimatorUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Api21Impl"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static ofObject(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(TT;",
      "Landroid/util/Property<",
      "TT;TV;>;",
      "Landroid/graphics/Path;",
      ")",
      "Landroid/animation/ObjectAnimator;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 47
    invoke-static { p0, p1, v0, p2 }, Landroid/animation/ObjectAnimator;->ofObject(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeConverter;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
    move-result-object p0
    return-object p0
.end method
