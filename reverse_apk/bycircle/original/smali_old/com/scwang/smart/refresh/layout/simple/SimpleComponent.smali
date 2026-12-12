.class public abstract Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;
.super Landroid/widget/RelativeLayout;
.implements Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
.source "SimpleComponent.java"

.field protected mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;

.field protected mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;

.field protected mWrappedView:Landroid/view/View;

.method protected constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 52
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method protected constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 37
    instance-of v0, p1, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    move-object v0, p1
    check-cast v0, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    invoke-direct { p0, p1, v0 }, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;-><init>(Landroid/view/View;Lcom/scwang/smart/refresh/layout/api/RefreshComponent;)V
    return-void
.end method

.method protected constructor <init>(Landroid/view/View;Lcom/scwang/smart/refresh/layout/api/RefreshComponent;)V
  .registers 6
  .line 41
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { p0, v0, v1, v2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 42
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedView:Landroid/view/View;
  .line 43
    iput-object p2, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
  .line 44
    instance-of p1, p0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    const/high16 v0, -16512
    if-eqz p1, :L0
    instance-of p1, p2, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz p1, :L0
    invoke-interface { p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne p1, v1, :L0
  .line 45
    invoke-interface { p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v0 }, Landroid/view/View;->setScaleY(F)V
    goto :L1
  :L0
  .line 46
    instance-of p1, p0, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v1, p1, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v1, :L1
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne p1, v1, :L1
  .line 47
    invoke-interface { p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v0 }, Landroid/view/View;->setScaleY(F)V
  :L1
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
  .line 57
    invoke-super { p0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    const/4 v1, 1
    if-nez v0, :L3
  .line 58
    instance-of v0, p1, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/4 v2, 0
    if-eqz v0, :L2
  .line 60
    invoke-interface { p0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
    check-cast p1, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    if-ne v0, p1, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
    return v2
  :L3
    return v1
.end method

.method public getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .registers 6
  .line 90
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 93
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L1
    if-eq v0, p0, :L1
  .line 94
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v0
    return-object v0
  :L1
  .line 96
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedView:Landroid/view/View;
    if-eqz v0, :L6
  .line 97
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 98
    instance-of v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    if-eqz v1, :L2
  .line 99
    move-object v1, v0
    check-cast v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->spinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eqz v1, :L2
    return-object v1
  :L2
    if-eqz v0, :L6
  .line 105
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-eqz v1, :L3
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v1, -1
    if-ne v0, v1, :L6
  :L3
  .line 106
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->values:[Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    array-length v1, v0
    const/4 v2, 0
  :L4
    if-ge v2, v1, :L6
    aget-object v3, v0, v2
  .line 107
    iget-boolean v4, v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v4, :L5
  .line 108
    iput-object v3, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    return-object v3
  :L5
    add-int/lit8 v2, v2, 1
    goto :L4
  :L6
  .line 114
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    return-object v0
.end method

.method public getView()Landroid/view/View;
  .registers 2
  .line 69
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedView:Landroid/view/View;
    if-nez v0, :L0
    move-object v0, p0
  :L0
    return-object v0
.end method

.method public isSupportHorizontalDrag()Z
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->isSupportHorizontalDrag()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public onFinish(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Z)I
  .registers 4
  .line 74
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
  .line 75
    invoke-interface { v0, p1, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onFinish(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Z)I
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public onHorizontalDrag(FII)V
  .registers 5
  .line 136
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
  .line 137
    invoke-interface { v0, p1, p2, p3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onHorizontalDrag(FII)V
  :L0
    return-void
.end method

.method public onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
  .registers 5
  .line 119
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
  .line 120
    invoke-interface { v0, p1, p2, p3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
    goto :L1
  :L0
  .line 121
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedView:Landroid/view/View;
    if-eqz p2, :L1
  .line 122
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
  .line 123
    instance-of p3, p2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    if-eqz p3, :L1
  .line 124
    check-cast p2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    iget p2, p2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->backgroundColor:I
    invoke-interface { p1, p0, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->requestDrawBackgroundFor(Lcom/scwang/smart/refresh/layout/api/RefreshComponent;I)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L1
    return-void
.end method

.method public onMoving(ZFIII)V
  .registers 12
  .line 143
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
  .line 144
    invoke-interface/range { v0 .. v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onMoving(ZFIII)V
  :L0
    return-void
.end method

.method public onReleased(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  .registers 5
  .line 150
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
  .line 151
    invoke-interface { v0, p1, p2, p3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onReleased(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  :L0
    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  .registers 5
  .line 157
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
  .line 158
    invoke-interface { v0, p1, p2, p3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onStartAnimator(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  :L0
    return-void
.end method

.method public onStateChanged(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Lcom/scwang/smart/refresh/layout/constant/RefreshState;Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .registers 6
  .line 164
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L4
    if-eq v0, p0, :L4
  .line 165
    instance-of v1, p0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v1, :L1
    instance-of v1, v0, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz v1, :L1
  .line 166
    iget-boolean v0, p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v0, :L0
  .line 167
    invoke-virtual { p2 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->toHeader()Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object p2
  :L0
  .line 169
    iget-boolean v0, p3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v0, :L3
  .line 170
    invoke-virtual { p3 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->toHeader()Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object p3
    goto :L3
  :L1
  .line 172
    instance-of v1, p0, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz v1, :L3
    instance-of v0, v0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v0, :L3
  .line 173
    iget-boolean v0, p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eqz v0, :L2
  .line 174
    invoke-virtual { p2 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->toFooter()Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object p2
  :L2
  .line 176
    iget-boolean v0, p3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eqz v0, :L3
  .line 177
    invoke-virtual { p3 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->toFooter()Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object p3
  :L3
  .line 180
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L4
  .line 182
    invoke-interface { v0, p1, p2, p3 }, Lcom/scwang/smart/refresh/layout/listener/OnStateChangedListener;->onStateChanged(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Lcom/scwang/smart/refresh/layout/constant/RefreshState;Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L4
    return-void
.end method

.method public setNoMoreData(Z)Z
  .registers 4
  .line 189
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v1, v0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v1, :L0
    check-cast v0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    invoke-interface { v0, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;->setNoMoreData(Z)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public varargs setPrimaryColors([I)V
  .registers 3
  .line 82
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/simple/SimpleComponent;->mWrappedInternal:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
    if-eq v0, p0, :L0
  .line 83
    invoke-interface { v0, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->setPrimaryColors([I)V
  :L0
    return-void
.end method
