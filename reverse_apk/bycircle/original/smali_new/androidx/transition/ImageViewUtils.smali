.class Landroidx/transition/ImageViewUtils;
.super Ljava/lang/Object;
.source "ImageViewUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ImageViewUtils$Api29Impl;
  }
.end annotation

.field private static sDrawMatrixField:Ljava/lang/reflect/Field;

.field private static sDrawMatrixFieldFetched:Z = false

.field private static sTryHiddenAnimateTransform:Z = true

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 113
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static animateTransform(Landroid/widget/ImageView;Landroid/graphics/Matrix;)V
  .registers 5
  .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
  .line 47
    invoke-static { p0, p1 }, Landroidx/transition/ImageViewUtils$Api29Impl;->animateTransform(Landroid/widget/ImageView;Landroid/graphics/Matrix;)V
    return-void
  :L0
    if-nez p1, :L2
  .line 51
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eqz p1, :L1
  .line 53
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 54
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    const/4 v2, 0
  .line 55
    invoke-virtual { p1, v2, v2, v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 56
    invoke-virtual { p0 }, Landroid/widget/ImageView;->invalidate()V
  :L1
    return-void
  :L2
  .line 59
    invoke-static { p0, p1 }, Landroidx/transition/ImageViewUtils;->hiddenAnimateTransform(Landroid/widget/ImageView;Landroid/graphics/Matrix;)V
    return-void
.end method

.method private static fetchDrawMatrixField()V
  .catch Ljava/lang/NoSuchFieldException; { :L0 .. :L1 } :L1
  .registers 3
  .line 102
    sget-boolean v0, Landroidx/transition/ImageViewUtils;->sDrawMatrixFieldFetched:Z
    if-nez v0, :L2
    const/4 v0, 1
  :L0
  .line 104
    const-class v1, Landroid/widget/ImageView;
    const-string v2, "mDrawMatrix"
    invoke-virtual { v1, v2 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
    sput-object v1, Landroidx/transition/ImageViewUtils;->sDrawMatrixField:Ljava/lang/reflect/Field;
  .line 105
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  :L1
  .line 109
    sput-boolean v0, Landroidx/transition/ImageViewUtils;->sDrawMatrixFieldFetched:Z
  :L2
    return-void
.end method

.method private static hiddenAnimateTransform(Landroid/widget/ImageView;Landroid/graphics/Matrix;)V
  .catch Ljava/lang/NoSuchMethodError; { :L0 .. :L1 } :L2
  .registers 3
  .line 89
    sget-boolean v0, Landroidx/transition/ImageViewUtils;->sTryHiddenAnimateTransform:Z
    if-eqz v0, :L3
  :L0
  .line 93
    invoke-static { p0, p1 }, Landroidx/transition/ImageViewUtils$Api29Impl;->animateTransform(Landroid/widget/ImageView;Landroid/graphics/Matrix;)V
  :L1
    return-void
  :L2
    const/4 p0, 0
  .line 95
    sput-boolean p0, Landroidx/transition/ImageViewUtils;->sTryHiddenAnimateTransform:Z
  :L3
    return-void
.end method
