.class public Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "LayoutParams"
.end annotation

.field public backgroundColor:I

.field public spinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;

.method public constructor <init>(II)V
  .registers 3
  .line 1795
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V
    const/4 p1, 0
  .line 1806
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->backgroundColor:I
    const/4 p1, 0
  .line 1807
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->spinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .line 1785
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0
  .line 1806
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->backgroundColor:I
    const/4 v0, 0
  .line 1807
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->spinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .line 1786
    sget-object v0, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_Layout:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 1787
    sget p2, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_Layout_layout_srlBackgroundColor:I
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->backgroundColor:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->backgroundColor:I
  .line 1788
    sget p2, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_Layout_layout_srlSpinnerStyle:I
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p2
    if-eqz p2, :L0
  .line 1789
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->values:[Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    sget v0, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_Layout_layout_srlSpinnerStyle:I
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    iget v1, v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->ordinal:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    aget-object p2, p2, v0
    iput-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;->spinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  :L0
  .line 1791
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method
