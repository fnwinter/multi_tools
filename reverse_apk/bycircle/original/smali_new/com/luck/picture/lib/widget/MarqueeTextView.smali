.class public Lcom/luck/picture/lib/widget/MarqueeTextView;
.super Lcom/luck/picture/lib/widget/MediumBoldTextView;
.source "MarqueeTextView.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 17
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/widget/MediumBoldTextView;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 21
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/widget/MediumBoldTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public isFocused()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public isSelected()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
  .registers 4
    if-eqz p1, :L0
    const/4 p1, 1
  .line 38
    invoke-super { p0, p1, p2, p3 }, Lcom/luck/picture/lib/widget/MediumBoldTextView;->onFocusChanged(ZILandroid/graphics/Rect;)V
  :L0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .registers 2
    if-eqz p1, :L0
    const/4 p1, 1
  .line 45
    invoke-super { p0, p1 }, Lcom/luck/picture/lib/widget/MediumBoldTextView;->onWindowFocusChanged(Z)V
  :L0
    return-void
.end method
