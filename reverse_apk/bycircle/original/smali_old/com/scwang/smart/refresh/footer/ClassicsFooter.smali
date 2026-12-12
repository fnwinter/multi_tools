.class public Lcom/scwang/smart/refresh/footer/ClassicsFooter;
.super Lcom/scwang/smart/refresh/classics/ClassicsAbstract;
.implements Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
.source "ClassicsFooter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/scwang/smart/refresh/classics/ClassicsAbstract<",
    "Lcom/scwang/smart/refresh/footer/ClassicsFooter;",
    ">;",
    "Lcom/scwang/smart/refresh/layout/api/RefreshFooter;"
  }
.end annotation

.field public static REFRESH_FOOTER_FAILED:Ljava/lang/String;

.field public static REFRESH_FOOTER_FINISH:Ljava/lang/String;

.field public static REFRESH_FOOTER_LOADING:Ljava/lang/String;

.field public static REFRESH_FOOTER_NOTHING:Ljava/lang/String;

.field public static REFRESH_FOOTER_PULLING:Ljava/lang/String;

.field public static REFRESH_FOOTER_REFRESHING:Ljava/lang/String;

.field public static REFRESH_FOOTER_RELEASE:Ljava/lang/String;

.field protected mNoMoreData:Z

.field protected mTextFailed:Ljava/lang/String;

.field protected mTextFinish:Ljava/lang/String;

.field protected mTextLoading:Ljava/lang/String;

.field protected mTextNothing:Ljava/lang/String;

.field protected mTextPulling:Ljava/lang/String;

.field protected mTextRefreshing:Ljava/lang/String;

.field protected mTextRelease:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 48
    invoke-direct { p0, p1, v0 }, Lcom/scwang/smart/refresh/footer/ClassicsFooter;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 10
    const/4 v0, 0
  .line 52
    invoke-direct { p0, p1, p2, v0 }, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 44
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mNoMoreData:Z
  .line 54
    sget v1, Lcom/scwang/smart/refresh/footer/classics/R$layout;->srl_classics_footer:I
    invoke-static { p1, v1, p0 }, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
  .line 57
    sget v1, Lcom/scwang/smart/refresh/footer/classics/R$id;->srl_classics_arrow:I
    invoke-virtual { p0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    iput-object v1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowView:Landroid/widget/ImageView;
  .line 58
    sget v2, Lcom/scwang/smart/refresh/footer/classics/R$id;->srl_classics_progress:I
    invoke-virtual { p0, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
    iput-object v2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mProgressView:Landroid/widget/ImageView;
  .line 60
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$id;->srl_classics_title:I
    invoke-virtual { p0, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
    iput-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
  .line 62
    sget-object v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter:[I
    invoke-virtual { p1, p2, v3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 64
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;
  .line 65
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroid/widget/RelativeLayout$LayoutParams;
  .line 66
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableMarginRight:I
    const/high16 v6, 16800
    invoke-static { v6 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result v6
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v5
    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 67
    iget v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
    iput v5, v3, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 69
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableArrowSize:I
    iget v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v5
    iput v5, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 70
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableArrowSize:I
    iget v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v5
    iput v5, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 71
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableProgressSize:I
    iget v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v5
    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 72
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableProgressSize:I
    iget v6, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v5
    iput v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 74
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableSize:I
    iget v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v5
    iput v5, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 75
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableSize:I
    iget v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I
    invoke-virtual { p2, v5, v6 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v5
    iput v5, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 76
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableSize:I
    iget v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I
    invoke-virtual { p2, v3, v5 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v3
    iput v3, v4, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 77
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableSize:I
    iget v5, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I
    invoke-virtual { p2, v3, v5 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result v3
    iput v3, v4, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 79
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlFinishDuration:I
    iget v4, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mFinishDuration:I
    invoke-virtual { p2, v3, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v3
    iput v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mFinishDuration:I
  .line 80
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->values:[Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    sget v4, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlClassicsSpinnerStyle:I
    iget-object v5, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    iget v5, v5, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->ordinal:I
    invoke-virtual { p2, v4, v5 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v4
    aget-object v3, v3, v4
    iput-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .line 82
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableArrow:I
    invoke-virtual { p2, v3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v3
    const v4, -10066330
    if-eqz v3, :L0
  .line 83
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowView:Landroid/widget/ImageView;
    sget v5, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableArrow:I
    invoke-virtual { p2, v5 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v5
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L1
  :L0
  .line 84
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowView:Landroid/widget/ImageView;
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    if-nez v3, :L1
  .line 85
    new-instance v3, Lcom/scwang/smart/refresh/classics/ArrowDrawable;
    invoke-direct { v3 }, Lcom/scwang/smart/refresh/classics/ArrowDrawable;-><init>()V
    iput-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowDrawable:Lcom/scwang/smart/drawable/PaintDrawable;
  .line 86
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowDrawable:Lcom/scwang/smart/drawable/PaintDrawable;
    invoke-virtual { v3, v4 }, Lcom/scwang/smart/drawable/PaintDrawable;->setColor(I)V
  .line 87
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowView:Landroid/widget/ImageView;
    iget-object v5, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowDrawable:Lcom/scwang/smart/drawable/PaintDrawable;
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 90
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableProgress:I
    invoke-virtual { p2, v3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L2
  .line 91
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mProgressView:Landroid/widget/ImageView;
    sget v4, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlDrawableProgress:I
    invoke-virtual { p2, v4 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L3
  :L2
  .line 92
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mProgressView:Landroid/widget/ImageView;
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    if-nez v3, :L3
  .line 93
    new-instance v3, Lcom/scwang/smart/drawable/ProgressDrawable;
    invoke-direct { v3 }, Lcom/scwang/smart/drawable/ProgressDrawable;-><init>()V
    iput-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mProgressDrawable:Lcom/scwang/smart/drawable/PaintDrawable;
  .line 94
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mProgressDrawable:Lcom/scwang/smart/drawable/PaintDrawable;
    invoke-virtual { v3, v4 }, Lcom/scwang/smart/drawable/PaintDrawable;->setColor(I)V
  .line 95
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mProgressView:Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mProgressDrawable:Lcom/scwang/smart/drawable/PaintDrawable;
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L3
  .line 98
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextSizeTitle:I
    invoke-virtual { p2, v3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L4
  .line 99
    iget-object v3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    sget v4, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextSizeTitle:I
    const/high16 v5, 16768
    invoke-static { v5 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result v5
    invoke-virtual { p2, v4, v5 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { v3, v0, v4 }, Landroid/widget/TextView;->setTextSize(IF)V
  :L4
  .line 102
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlPrimaryColor:I
    invoke-virtual { p2, v3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L5
  .line 103
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlPrimaryColor:I
    invoke-virtual { p2, v3, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v3
    invoke-super { p0, v3 }, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;->setPrimaryColor(I)Lcom/scwang/smart/refresh/classics/ClassicsAbstract;
  :L5
  .line 105
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlAccentColor:I
    invoke-virtual { p2, v3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L6
  .line 106
    sget v3, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlAccentColor:I
    invoke-virtual { p2, v3, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    invoke-super { p0, v0 }, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;->setAccentColor(I)Lcom/scwang/smart/refresh/classics/ClassicsAbstract;
  :L6
  .line 109
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextPulling:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L7
  .line 110
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextPulling:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextPulling:Ljava/lang/String;
    goto :L9
  :L7
  .line 111
    sget-object v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->REFRESH_FOOTER_PULLING:Ljava/lang/String;
    if-eqz v0, :L8
  .line 112
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextPulling:Ljava/lang/String;
    goto :L9
  :L8
  .line 114
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$string;->srl_footer_pulling:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextPulling:Ljava/lang/String;
  :L9
  .line 116
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextRelease:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L10
  .line 117
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextRelease:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRelease:Ljava/lang/String;
    goto :L12
  :L10
  .line 118
    sget-object v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->REFRESH_FOOTER_RELEASE:Ljava/lang/String;
    if-eqz v0, :L11
  .line 119
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRelease:Ljava/lang/String;
    goto :L12
  :L11
  .line 121
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$string;->srl_footer_release:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRelease:Ljava/lang/String;
  :L12
  .line 123
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextLoading:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L13
  .line 124
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextLoading:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextLoading:Ljava/lang/String;
    goto :L15
  :L13
  .line 125
    sget-object v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->REFRESH_FOOTER_LOADING:Ljava/lang/String;
    if-eqz v0, :L14
  .line 126
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextLoading:Ljava/lang/String;
    goto :L15
  :L14
  .line 128
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$string;->srl_footer_loading:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextLoading:Ljava/lang/String;
  :L15
  .line 130
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextRefreshing:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L16
  .line 131
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextRefreshing:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRefreshing:Ljava/lang/String;
    goto :L18
  :L16
  .line 132
    sget-object v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->REFRESH_FOOTER_REFRESHING:Ljava/lang/String;
    if-eqz v0, :L17
  .line 133
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRefreshing:Ljava/lang/String;
    goto :L18
  :L17
  .line 135
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$string;->srl_footer_refreshing:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRefreshing:Ljava/lang/String;
  :L18
  .line 137
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextFinish:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L19
  .line 138
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextFinish:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFinish:Ljava/lang/String;
    goto :L21
  :L19
  .line 139
    sget-object v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->REFRESH_FOOTER_FINISH:Ljava/lang/String;
    if-eqz v0, :L20
  .line 140
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFinish:Ljava/lang/String;
    goto :L21
  :L20
  .line 142
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$string;->srl_footer_finish:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFinish:Ljava/lang/String;
  :L21
  .line 144
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextFailed:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L22
  .line 145
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextFailed:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFailed:Ljava/lang/String;
    goto :L24
  :L22
  .line 146
    sget-object v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->REFRESH_FOOTER_FAILED:Ljava/lang/String;
    if-eqz v0, :L23
  .line 147
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFailed:Ljava/lang/String;
    goto :L24
  :L23
  .line 149
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$string;->srl_footer_failed:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFailed:Ljava/lang/String;
  :L24
  .line 151
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextNothing:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L25
  .line 152
    sget p1, Lcom/scwang/smart/refresh/footer/classics/R$styleable;->ClassicsFooter_srlTextNothing:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextNothing:Ljava/lang/String;
    goto :L27
  :L25
  .line 153
    sget-object v0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->REFRESH_FOOTER_NOTHING:Ljava/lang/String;
    if-eqz v0, :L26
  .line 154
    iput-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextNothing:Ljava/lang/String;
    goto :L27
  :L26
  .line 156
    sget v0, Lcom/scwang/smart/refresh/footer/classics/R$string;->srl_footer_nothing:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextNothing:Ljava/lang/String;
  :L27
  .line 159
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 161
    invoke-virtual { v2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 162
    iget-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result p2
    if-eqz p2, :L28
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextLoading:Ljava/lang/String;
    goto :L29
  :L28
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextPulling:Ljava/lang/String;
  :L29
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 164
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result p1
    const/16 p2, 8
    if-eqz p1, :L30
  .line 165
    invoke-virtual { v1, p2 }, Landroid/view/View;->setVisibility(I)V
    goto :L31
  :L30
  .line 167
    invoke-virtual { v2, p2 }, Landroid/view/View;->setVisibility(I)V
  :L31
    return-void
.end method

.method public onFinish(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Z)I
  .registers 3
  .line 187
    invoke-super { p0, p1, p2 }, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;->onFinish(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Z)I
  .line 188
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mNoMoreData:Z
    if-nez p1, :L2
  .line 189
    iget-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    if-eqz p2, :L0
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFinish:Ljava/lang/String;
    goto :L1
  :L0
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextFailed:Ljava/lang/String;
  :L1
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 190
    iget p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mFinishDuration:I
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public onStateChanged(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Lcom/scwang/smart/refresh/layout/constant/RefreshState;Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .registers 5
  .line 229
    iget-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowView:Landroid/widget/ImageView;
  .line 230
    iget-boolean p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mNoMoreData:Z
    if-nez p2, :L5
  .line 231
    sget-object p2, Lcom/scwang/smart/refresh/footer/ClassicsFooter$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
    invoke-virtual { p3 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result p3
    aget p2, p2, p3
    const/16 p3, 8
    packed-switch p2, :L6
    goto :L5
  :L0
  .line 248
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRefreshing:Ljava/lang/String;
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 249
    invoke-virtual { p1, p3 }, Landroid/view/View;->setVisibility(I)V
    goto :L5
  :L1
  .line 244
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    iget-object p3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextRelease:Ljava/lang/String;
    invoke-virtual { p2, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 245
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;
    goto :L5
  :L2
  .line 240
    invoke-virtual { p1, p3 }, Landroid/view/View;->setVisibility(I)V
  .line 241
    iget-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextLoading:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L5
  :L3
    const/4 p2, 0
  .line 233
    invoke-virtual { p1, p2 }, Landroid/view/View;->setVisibility(I)V
  :L4
  .line 235
    iget-object p2, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    iget-object p3, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextPulling:Ljava/lang/String;
    invoke-virtual { p2, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 236
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/high16 p2, 17204
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;
  :L5
    return-void
  :L6
  .packed-switch 1
    :L3
    :L4
    :L2
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public setNoMoreData(Z)Z
  .registers 4
  .line 213
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mNoMoreData:Z
    if-eq v0, p1, :L1
  .line 214
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mNoMoreData:Z
  .line 215
    iget-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mArrowView:Landroid/widget/ImageView;
    if-eqz p1, :L0
  .line 217
    iget-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextNothing:Ljava/lang/String;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 p1, 8
  .line 218
    invoke-virtual { v0, p1 }, Landroid/view/View;->setVisibility(I)V
    goto :L1
  :L0
  .line 220
    iget-object p1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTitleText:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mTextPulling:Ljava/lang/String;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 p1, 0
  .line 221
    invoke-virtual { v0, p1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    const/4 p1, 1
    return p1
.end method

.method public varargs setPrimaryColors([I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 203
    iget-object v0, p0, Lcom/scwang/smart/refresh/footer/ClassicsFooter;->mSpinnerStyle:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedBehind:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v0, v1, :L0
  .line 204
    invoke-super { p0, p1 }, Lcom/scwang/smart/refresh/classics/ClassicsAbstract;->setPrimaryColors([I)V
  :L0
    return-void
.end method
