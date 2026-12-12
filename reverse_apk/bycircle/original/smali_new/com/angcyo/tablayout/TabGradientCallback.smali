.class public Lcom/angcyo/tablayout/TabGradientCallback;
.super Ljava/lang/Object;
.source "DslTabLayoutConfig.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J*\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0016J*\u0010\u000c\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0016J*\u0010\r\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\n\u001a\u00020\u000bH\u0016J*\u0010\u0010\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u001a\u0010\u0014\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0015\u001a\u00020\u0008H\u0016\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/angcyo/tablayout/TabGradientCallback;",
    "",
    "()V",
    "onGradientColor",
    "",
    "view",
    "Landroid/view/View;",
    "startColor",
    "",
    "endColor",
    "percent",
    "",
    "onGradientIcoColor",
    "onGradientScale",
    "startScale",
    "endScale",
    "onGradientTextSize",
    "Landroid/widget/TextView;",
    "startTextSize",
    "endTextSize",
    "onUpdateIcoColor",
    "color",
    "TabLayout_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 495
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGradientColor(Landroid/view/View;IIF)V
  .registers 6
  .line 498
    instance-of v0, p1, Landroid/widget/TextView;
    if-eqz v0, :L0
    check-cast p1, Landroid/widget/TextView;
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    if-eqz p1, :L2
  .line 499
    invoke-static { p4, p2, p3 }, Lcom/angcyo/tablayout/LibExKt;->evaluateColor(FII)I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L2
    return-void
.end method

.method public onGradientIcoColor(Landroid/view/View;IIF)V
  .registers 5
  .line 504
    invoke-static { p4, p2, p3 }, Lcom/angcyo/tablayout/LibExKt;->evaluateColor(FII)I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/angcyo/tablayout/TabGradientCallback;->onUpdateIcoColor(Landroid/view/View;I)V
    return-void
.end method

.method public onGradientScale(Landroid/view/View;FFF)V
  .registers 5
    if-eqz p1, :L0
    sub-float/2addr p3, p2
    mul-float/2addr p3, p4
    add-float/2addr p2, p3
  .line 514
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleX(F)V
  .line 515
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleY(F)V
  :L0
    return-void
.end method

.method public onGradientTextSize(Landroid/widget/TextView;FFF)V
  .registers 5
    if-eqz p1, :L0
    sub-float/2addr p3, p2
    mul-float/2addr p3, p4
    add-float/2addr p2, p3
    const/4 p3, 0
  .line 524
    invoke-virtual { p1, p3, p2 }, Landroid/widget/TextView;->setTextSize(IF)V
  :L0
    return-void
.end method

.method public onUpdateIcoColor(Landroid/view/View;I)V
  .registers 3
    if-eqz p1, :L0
  .line 508
    invoke-static { p1, p2 }, Lcom/angcyo/tablayout/LibExKt;->tintDrawableColor(Landroid/view/View;I)V
  :L0
    return-void
.end method
