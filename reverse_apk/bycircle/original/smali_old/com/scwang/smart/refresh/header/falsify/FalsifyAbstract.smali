.class public abstract Lcom/scwang/smart/refresh/header/falsify/FalsifyAbstract;
.super Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;
.implements Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
.source "FalsifyAbstract.java"

.field protected mRefreshKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;

.method protected constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 29
    invoke-direct { p0, p1, p2, p3 }, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
  .registers 12
  .line 34
    invoke-super { p0, p1 }, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->dispatchDraw(Landroid/graphics/Canvas;)V
  .line 36
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v0
    if-eqz v0, :L0
    const/high16 v0, 16544
  .line 37
    invoke-static { v0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result v0
  .line 38
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 40
    new-instance v7, Landroid/graphics/Paint;
    invoke-direct { v7 }, Landroid/graphics/Paint;-><init>()V
  .line 41
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v7, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v8, -858993460
  .line 42
    invoke-virtual { v7, v8 }, Landroid/graphics/Paint;->setColor(I)V
    const/high16 v2, 16256
  .line 43
    invoke-static { v2 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { v7, v3 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 44
    new-instance v3, Landroid/graphics/DashPathEffect;
    int-to-float v4, v0
    const/4 v5, 4
    new-array v5, v5, [F
    const/4 v9, 0
    aput v4, v5, v9
    const/4 v6, 1
    aput v4, v5, v6
    const/4 v6, 2
    aput v4, v5, v6
    const/4 v6, 3
    aput v4, v5, v6
    invoke-direct { v3, v5, v2 }, Landroid/graphics/DashPathEffect;-><init>([FF)V
    invoke-virtual { v7, v3 }, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;
  .line 45
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result v2
    sub-int/2addr v2, v0
    int-to-float v5, v2
    invoke-virtual { p0 }, Landroid/view/View;->getBottom()I
    move-result v2
    sub-int/2addr v2, v0
    int-to-float v6, v2
    move-object v2, p1
    move v3, v4
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 47
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 48
    sget v2, Lcom/scwang/smart/refresh/header/falsify/R$string;->srl_component_falsify:I
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v4
    invoke-static { v4 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->px2dp(I)F
    move-result v4
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    filled-new-array { v3, v4 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 49
    invoke-virtual { v0, v8 }, Landroid/widget/TextView;->setTextColor(I)V
    const/16 v1, 17
  .line 50
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 53
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result v1
    const/high16 v2, 16384
    invoke-static { v1, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v1
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v3
    invoke-static { v3, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/view/View;->measure(II)V
  .line 54
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v2
    invoke-virtual { v0, v9, v9, v1, v2 }, Landroid/view/View;->layout(IIII)V
  .line 55
    invoke-virtual { v0, p1 }, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
  :L0
    return-void
.end method

.method public onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
  .registers 4
  .line 63
    iput-object p1, p0, Lcom/scwang/smart/refresh/header/falsify/FalsifyAbstract;->mRefreshKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    return-void
.end method

.method public onReleased(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  .registers 4
  .line 68
    iget-object p1, p0, Lcom/scwang/smart/refresh/header/falsify/FalsifyAbstract;->mRefreshKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    if-eqz p1, :L0
  .line 69
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  .line 73
    iget-object p1, p0, Lcom/scwang/smart/refresh/header/falsify/FalsifyAbstract;->mRefreshKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->RefreshFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L0
    return-void
.end method
