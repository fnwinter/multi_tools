.class abstract Landroidx/transition/Slide$CalculateSlideVertical;
.super Ljava/lang/Object;
.implements Landroidx/transition/Slide$CalculateSlide;
.source "Slide.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/Slide;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1034
  name = "CalculateSlideVertical"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Landroidx/transition/Slide$1;)V
  .registers 2
  .line 83
    invoke-direct { p0 }, Landroidx/transition/Slide$CalculateSlideVertical;-><init>()V
    return-void
.end method

.method public getGoneX(Landroid/view/ViewGroup;Landroid/view/View;)F
  .registers 3
  .line 87
    invoke-virtual { p2 }, Landroid/view/View;->getTranslationX()F
    move-result p1
    return p1
.end method
