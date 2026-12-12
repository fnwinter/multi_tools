.class public Lcom/wynsbin/vciv/VerificationCodeInputView;
.super Landroid/widget/RelativeLayout;
.source "VerificationCodeInputView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;,
    Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  }
.end annotation

.field private isBisect:Z

.field private isFocusBackgroud:Z

.field private mCodes:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mCursorViews:[Landroid/view/View;

.field private mEditText:Landroid/widget/EditText;

.field private mEtBackground:I

.field private mEtBisectSpacing:I

.field private mEtCursorColor:I

.field private mEtCursorHeight:I

.field private mEtCursorWidth:I

.field private mEtFocusBackground:I

.field private mEtHeight:I

.field private mEtInputType:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;

.field private mEtNumber:I

.field private mEtSpacing:I

.field private mEtTextColor:I

.field private mEtTextSize:F

.field private mEtUnderLineDefaultColor:I

.field private mEtUnderLineFocusColor:I

.field private mEtUnderLineHeight:I

.field private mEtUnderLineShow:Z

.field private mEtWidth:I

.field private mLinearLayout:Landroid/widget/LinearLayout;

.field private mPopupWindow:Landroid/widget/PopupWindow;

.field private mRelativeLayouts:[Landroid/widget/RelativeLayout;

.field private mTextViews:[Landroid/widget/TextView;

.field private mUnderLineViews:[Landroid/view/View;

.field private mViewWidth:I

.field private onInputListener:Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;

.field private valueAnimator:Landroid/animation/ValueAnimator;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .line 149
    invoke-direct { p0, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 56
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    const/4 v0, 0
  .line 150
    invoke-direct { p0, p1, v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 154
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 56
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
  .line 155
    invoke-direct { p0, p1, p2 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 159
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 56
    new-instance p3, Ljava/util/ArrayList;
    invoke-direct { p3 }, Ljava/util/ArrayList;-><init>()V
    iput-object p3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
  .line 160
    invoke-direct { p0, p1, p2 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/wynsbin/vciv/VerificationCodeInputView;)Landroid/widget/EditText;
  .registers 1
  .line 42
    iget-object p0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEditText:Landroid/widget/EditText;
    return-object p0
.end method

.method static synthetic access$100(Lcom/wynsbin/vciv/VerificationCodeInputView;Ljava/lang/String;)V
  .registers 2
  .line 42
    invoke-direct { p0, p1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setCode(Ljava/lang/String;)V
    return-void
.end method

.method private getClipboardString()Ljava/lang/String;
  .registers 4
  .line 338
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    const-string v1, "clipboard"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/ClipboardManager;
    if-eqz v0, :L0
  .line 340
    invoke-virtual { v0 }, Landroid/content/ClipboardManager;->hasPrimaryClip()Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { v0 }, Landroid/content/ClipboardManager;->getPrimaryClipDescription()Landroid/content/ClipDescription;
    move-result-object v1
    const-string v2, "text/plain"
    invoke-virtual { v1, v2 }, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
  .line 341
    invoke-virtual { v0 }, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;
    move-result-object v0
    if-eqz v0, :L0
  .line 342
    invoke-virtual { v0 }, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
  .line 343
    invoke-virtual { v0 }, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method private getCode()Ljava/lang/String;
  .registers 4
  .line 514
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 515
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 516
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L0
  :L1
  .line 518
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private getEtFocus(Landroid/widget/EditText;)V
  .registers 3
    const/4 v0, 1
  .line 545
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setFocusable(Z)V
  .line 546
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V
  .line 547
    invoke-virtual { p1 }, Landroid/widget/EditText;->requestFocus()Z
  .line 548
    invoke-virtual { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/wynsbin/vciv/SoftInputUtils;->showSoftInput(Landroid/content/Context;Landroid/view/View;)V
    return-void
.end method

.method private getEtLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;
  .registers 6
  .line 350
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtWidth:I
    iget v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtHeight:I
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 352
    iget-boolean v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->isBisect:Z
    if-nez v1, :L0
  .line 353
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtBisectSpacing:I
    div-int/lit8 v1, v1, 2
    goto :L2
  :L0
  .line 355
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtSpacing:I
    div-int/lit8 v2, v1, 2
  .line 357
    iget v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtBisectSpacing:I
    if-le v1, v3, :L1
  .line 358
    div-int/lit8 v1, v3, 2
    goto :L2
  :L1
    move v1, v2
  :L2
    const/4 v2, 0
    if-nez p1, :L3
  .line 362
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 363
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    goto :L5
  :L3
  .line 364
    iget v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    add-int/lit8 v3, v3, -1
    if-ne p1, v3, :L4
  .line 365
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 366
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    goto :L5
  :L4
  .line 368
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 369
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
  :L5
    return-object v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 7
  .line 164
    iput-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
  .line 165
    sget-object v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 166
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_number:I
    const/4 v1, 4
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
  .line 167
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_inputType:I
    sget-object v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->NUMBER:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    invoke-virtual { v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->ordinal()I
    move-result v1
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
  .line 168
    invoke-static { }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->values()[Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    move-result-object v1
    aget-object v0, v1, v0
    iput-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtInputType:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  .line 169
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_width:I
    const/high16 v1, 16928
    invoke-static { p1, v1 }, Lcom/wynsbin/vciv/DensityUtils;->dp2px(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { p2, v0, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtWidth:I
  .line 170
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_height:I
    invoke-static { p1, v1 }, Lcom/wynsbin/vciv/DensityUtils;->dp2px(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtHeight:I
  .line 171
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_text_color:I
    const/high16 v1, -256
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtTextColor:I
  .line 172
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_text_size:I
    const/high16 v1, 16736
    invoke-static { p1, v1 }, Lcom/wynsbin/vciv/DensityUtils;->sp2px(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtTextSize:F
  .line 173
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_background:I
    const/4 v1, -1
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtBackground:I
    if-gez v0, :L0
  .line 175
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_background:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtBackground:I
  :L0
  .line 177
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_foucs_background:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    iput-boolean v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->isFocusBackgroud:Z
  .line 178
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_foucs_background:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtFocusBackground:I
    if-gez v0, :L1
  .line 180
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_foucs_background:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtFocusBackground:I
  :L1
  .line 182
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_spacing:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    iput-boolean v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->isBisect:Z
    const/4 v1, 0
    if-eqz v0, :L2
  .line 184
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_spacing:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtSpacing:I
  :L2
  .line 186
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_cursor_width:I
    const/high16 v2, 16384
    invoke-static { p1, v2 }, Lcom/wynsbin/vciv/DensityUtils;->dp2px(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { p2, v0, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtCursorWidth:I
  .line 187
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_cursor_height:I
    const/high16 v2, 16880
    invoke-static { p1, v2 }, Lcom/wynsbin/vciv/DensityUtils;->dp2px(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { p2, v0, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtCursorHeight:I
  .line 188
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_cursor_color:I
    const-string v2, "#C3C3C3"
    invoke-static { v2 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { p2, v0, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtCursorColor:I
  .line 189
    sget v0, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_underline_height:I
    const/high16 v3, 16256
    invoke-static { p1, v3 }, Lcom/wynsbin/vciv/DensityUtils;->dp2px(Landroid/content/Context;F)I
    move-result p1
    invoke-virtual { p2, v0, p1 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    iput p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineHeight:I
  .line 190
    sget p1, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_underline_default_color:I
    const-string v0, "#F0F0F0"
    invoke-static { v0 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
    iput p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineDefaultColor:I
  .line 191
    sget p1, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_underline_focus_color:I
    invoke-static { v2 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
    iput p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineFocusColor:I
  .line 192
    sget p1, Lcom/wynsbin/vciv/R$styleable;->VerificationCodeInputView_vciv_et_underline_show:I
    invoke-virtual { p2, p1, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineShow:Z
  .line 193
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->initView()V
  .line 194
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method private initCursorView(Landroid/view/View;)V
  .registers 5
  .line 250
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtCursorWidth:I
    iget v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtCursorHeight:I
    invoke-direct { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    const/16 v1, 13
  .line 251
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 252
    invoke-virtual { p1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private initEdittext(Landroid/widget/EditText;)V
  .registers 5
  .line 263
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 264
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getId()I
    move-result v1
    const/4 v2, 6
    invoke-virtual { v0, v2, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 265
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getId()I
    move-result v1
    const/16 v2, 8
    invoke-virtual { v0, v2, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 266
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 267
    invoke-direct { p0, p1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setInputType(Landroid/widget/TextView;)V
    const/4 v0, 0
  .line 268
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setBackgroundColor(I)V
  .line 269
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setTextColor(I)V
  .line 270
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setCursorVisible(Z)V
  .line 271
    new-instance v0, Lcom/wynsbin/vciv/VerificationCodeInputView$1;
    invoke-direct { v0, p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView$1;-><init>(Lcom/wynsbin/vciv/VerificationCodeInputView;)V
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 291
    new-instance v0, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda1;
    invoke-direct { v0, p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda1;-><init>(Lcom/wynsbin/vciv/VerificationCodeInputView;)V
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V
  .line 299
    new-instance v0, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda2;
    invoke-direct { v0, p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda2;-><init>(Lcom/wynsbin/vciv/VerificationCodeInputView;)V
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 303
    invoke-direct { p0, p1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getEtFocus(Landroid/widget/EditText;)V
    return-void
.end method

.method private initPopupWindow()V
  .registers 5
  .line 307
    new-instance v0, Landroid/widget/PopupWindow;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Landroid/widget/PopupWindow;-><init>(II)V
    iput-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
  .line 308
    new-instance v0, Landroid/widget/TextView;
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 309
    const-string/jumbo v2, "\u7c98\u8d34"
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v2, 16736
  .line 310
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextSize(F)V
    const/high16 v2, -256
  .line 311
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 312
    sget v2, Lcom/wynsbin/vciv/R$drawable;->vciv_paste_bg:I
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setBackgroundResource(I)V
    const/16 v2, 30
    const/16 v3, 10
  .line 313
    invoke-virtual { v0, v2, v3, v2, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 314
    new-instance v2, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda3;
    invoke-direct { v2, p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda3;-><init>(Lcom/wynsbin/vciv/VerificationCodeInputView;)V
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 318
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    invoke-virtual { v2, v0 }, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V
  .line 319
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    invoke-virtual { v0, v1 }, Landroid/widget/PopupWindow;->setWidth(I)V
  .line 320
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    invoke-virtual { v0, v1 }, Landroid/widget/PopupWindow;->setHeight(I)V
  .line 321
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/PopupWindow;->setFocusable(Z)V
  .line 322
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    invoke-virtual { v0, v1 }, Landroid/widget/PopupWindow;->setTouchable(Z)V
  .line 323
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    invoke-virtual { v0, v1 }, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V
  .line 325
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
  .line 326
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    invoke-virtual { v1, v0 }, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private initTextView(Landroid/widget/TextView;)V
  .registers 4
  .line 239
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -1
    invoke-direct { v0, v1, v1 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 240
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 v0, 4
  .line 241
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextAlignment(I)V
    const/16 v0, 17
  .line 242
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 243
    iget v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtTextColor:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 244
    iget v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtTextSize:F
    const/4 v1, 0
    invoke-virtual { p1, v1, v0 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 245
    invoke-direct { p0, p1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setInputType(Landroid/widget/TextView;)V
  .line 246
    invoke-virtual { p1, v1, v1, v1, v1 }, Landroid/widget/TextView;->setPadding(IIII)V
    return-void
.end method

.method private initUnderLineView(Landroid/view/View;)V
  .registers 5
  .line 256
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -1
    iget v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineHeight:I
    invoke-direct { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    const/16 v1, 12
  .line 257
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 258
    invoke-virtual { p1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 259
    iget v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineDefaultColor:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method

.method private initView()V
  .registers 6
  .line 198
    iget v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    new-array v1, v0, [Landroid/widget/RelativeLayout;
    iput-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mRelativeLayouts:[Landroid/widget/RelativeLayout;
  .line 199
    new-array v1, v0, [Landroid/widget/TextView;
    iput-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mTextViews:[Landroid/widget/TextView;
  .line 200
    new-array v1, v0, [Landroid/view/View;
    iput-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mUnderLineViews:[Landroid/view/View;
  .line 201
    new-array v0, v0, [Landroid/view/View;
    iput-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCursorViews:[Landroid/view/View;
  .line 203
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    const/4 v1, 0
  .line 204
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 205
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 206
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v3, -1
    const/4 v4, -2
    invoke-direct { v2, v3, v4 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 207
    iget v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    if-ge v1, v0, :L2
  .line 208
    new-instance v0, Landroid/widget/RelativeLayout;
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 209
    invoke-direct { p0, v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getEtLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 210
    iget v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtBackground:I
    invoke-direct { p0, v0, v2 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setEtBackground(Landroid/widget/RelativeLayout;I)V
  .line 211
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mRelativeLayouts:[Landroid/widget/RelativeLayout;
    aput-object v0, v2, v1
  .line 213
    new-instance v2, Landroid/widget/TextView;
    iget-object v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    invoke-direct { v2, v3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 214
    invoke-direct { p0, v2 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->initTextView(Landroid/widget/TextView;)V
  .line 215
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V
  .line 216
    iget-object v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mTextViews:[Landroid/widget/TextView;
    aput-object v2, v3, v1
  .line 218
    new-instance v2, Landroid/view/View;
    iget-object v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    invoke-direct { v2, v3 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 219
    invoke-direct { p0, v2 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->initCursorView(Landroid/view/View;)V
  .line 220
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V
  .line 221
    iget-object v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCursorViews:[Landroid/view/View;
    aput-object v2, v3, v1
  .line 223
    iget-boolean v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineShow:Z
    if-eqz v2, :L1
  .line 224
    new-instance v2, Landroid/view/View;
    iget-object v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    invoke-direct { v2, v3 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 225
    invoke-direct { p0, v2 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->initUnderLineView(Landroid/view/View;)V
  .line 226
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V
  .line 227
    iget-object v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mUnderLineViews:[Landroid/view/View;
    aput-object v2, v3, v1
  :L1
  .line 229
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 231
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { p0, v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->addView(Landroid/view/View;)V
  .line 232
    new-instance v0, Landroid/widget/EditText;
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEditText:Landroid/widget/EditText;
  .line 233
    invoke-direct { p0, v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->initEdittext(Landroid/widget/EditText;)V
  .line 234
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEditText:Landroid/widget/EditText;
    invoke-virtual { p0, v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->addView(Landroid/view/View;)V
  .line 235
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setCursorColor()V
    return-void
.end method

.method private isNumeric(Ljava/lang/String;)Z
  .registers 4
  .line 417
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 420
    const-string v0, "[0-9]*"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
  .line 421
    invoke-virtual { v0, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
  .line 422
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p1
    if-nez p1, :L1
    return v1
  :L1
    const/4 p1, 1
    return p1
.end method

.method static synthetic lambda$setCursorView$3(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
    const/high16 v0, 16128
    cmpg-float p0, p0, v0
    if-gtz p0, :L0
    goto :L1
  :L0
    move-object p1, p2
  :L1
    return-object p1
.end method

.method private setCallBack()V
  .registers 3
  .line 498
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->onInputListener:Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    if-nez v0, :L0
    return-void
  :L0
  .line 501
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    if-ne v0, v1, :L1
  .line 502
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->onInputListener:Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getCode()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;->onComplete(Ljava/lang/String;)V
    goto :L2
  :L1
  .line 504
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->onInputListener:Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    invoke-interface { v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;->onInput()V
  :L2
    return-void
.end method

.method private setCode(Ljava/lang/String;)V
  .registers 5
  .line 429
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 0
  :L1
  .line 432
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    if-ge v0, v1, :L3
  .line 433
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    iget v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    if-ge v1, v2, :L2
  .line 434
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(C)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L3
  .line 437
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->showCode()V
    return-void
.end method

.method private setCursorColor()V
  .registers 5
  .line 457
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->valueAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 458
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    const/4 v0, 0
    move v1, v0
  :L1
  .line 460
    iget v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    if-ge v1, v2, :L4
  .line 461
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCursorViews:[Landroid/view/View;
    aget-object v2, v2, v1
  .line 462
    invoke-virtual { v2, v0 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 464
    iget-boolean v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineShow:Z
    if-eqz v2, :L2
  .line 465
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mUnderLineViews:[Landroid/view/View;
    aget-object v2, v2, v1
  .line 466
    iget v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineDefaultColor:I
    invoke-virtual { v2, v3 }, Landroid/view/View;->setBackgroundColor(I)V
  :L2
  .line 468
    iget-boolean v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->isFocusBackgroud:Z
    if-eqz v2, :L3
  .line 469
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mRelativeLayouts:[Landroid/widget/RelativeLayout;
    aget-object v2, v2, v1
    iget v3, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtBackground:I
    invoke-direct { p0, v2, v3 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setEtBackground(Landroid/widget/RelativeLayout;I)V
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 472
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    if-ge v0, v1, :L6
  .line 473
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCursorViews:[Landroid/view/View;
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    aget-object v0, v0, v1
    invoke-direct { p0, v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setCursorView(Landroid/view/View;)V
  .line 474
    iget-boolean v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineShow:Z
    if-eqz v0, :L5
  .line 475
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mUnderLineViews:[Landroid/view/View;
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    aget-object v0, v0, v1
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtUnderLineFocusColor:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  :L5
  .line 477
    iget-boolean v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->isFocusBackgroud:Z
    if-eqz v0, :L6
  .line 478
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mRelativeLayouts:[Landroid/widget/RelativeLayout;
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    aget-object v0, v0, v1
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtFocusBackground:I
    invoke-direct { p0, v0, v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setEtBackground(Landroid/widget/RelativeLayout;I)V
  :L6
    return-void
.end method

.method private setCursorView(Landroid/view/View;)V
  .registers 4
  .line 489
    iget v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtCursorColor:I
    const v1, 17170445
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    const-string v1, "backgroundColor"
    invoke-static { p1, v1, v0 }, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;
    move-result-object p1
    iput-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->valueAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v0, 1500
  .line 490
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 491
    iget-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->valueAnimator:Landroid/animation/ValueAnimator;
    const/4 v0, -1
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 492
    iget-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->valueAnimator:Landroid/animation/ValueAnimator;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setRepeatMode(I)V
  .line 493
    iget-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->valueAnimator:Landroid/animation/ValueAnimator;
    new-instance v0, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView$$ExternalSyntheticLambda0;-><init>()V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setEvaluator(Landroid/animation/TypeEvaluator;)V
  .line 494
    iget-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->valueAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method private setEtBackground(Landroid/widget/RelativeLayout;I)V
  .registers 3
    if-lez p2, :L0
  .line 331
    invoke-virtual { p1, p2 }, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V
    goto :L1
  :L0
  .line 333
    invoke-virtual { p1, p2 }, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V
  :L1
    return-void
.end method

.method private setInputType(Landroid/widget/TextView;)V
  .registers 5
  .line 375
    sget-object v0, Lcom/wynsbin/vciv/VerificationCodeInputView$2;->$SwitchMap$com$wynsbin$vciv$VerificationCodeInputView$VCInputType:[I
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtInputType:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    invoke-virtual { v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v2, 2
    if-eq v0, v2, :L1
    const/4 v1, 3
    if-eq v0, v1, :L0
  .line 388
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setInputType(I)V
    goto :L3
  :L0
    const/16 v0, 17
  .line 384
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setInputType(I)V
  .line 385
    new-instance v0, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;
    invoke-direct { v0 }, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;-><init>()V
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V
    goto :L3
  :L1
  .line 381
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setInputType(I)V
    goto :L3
  :L2
    const/16 v0, 18
  .line 377
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setInputType(I)V
  .line 378
    new-instance v0, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;
    invoke-direct { v0 }, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;-><init>()V
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V
  :L3
    return-void
.end method

.method private showCode()V
  .registers 4
    const/4 v0, 0
  :L0
  .line 441
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    if-ge v0, v1, :L3
  .line 442
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mTextViews:[Landroid/widget/TextView;
    aget-object v1, v1, v0
  .line 443
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    if-le v2, v0, :L1
  .line 444
    iget-object v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L2
  :L1
  .line 446
    const-string v2, ""
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 449
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setCursorColor()V
  .line 450
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setCallBack()V
    return-void
.end method

.method private showPaste()V
  .registers 5
  .line 398
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtInputType:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    sget-object v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->NUMBER:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtInputType:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    sget-object v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->NUMBERPASSWORD:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    if-ne v0, v1, :L1
  :L0
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getClipboardString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->isNumeric(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    return-void
  :L1
  .line 401
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getClipboardString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
  .line 402
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    if-nez v0, :L2
  .line 403
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->initPopupWindow()V
  :L2
  .line 405
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mTextViews:[Landroid/widget/TextView;
    const/4 v2, 0
    aget-object v1, v1, v2
    const/16 v3, 20
    invoke-virtual { v0, v1, v2, v3 }, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V
  .line 406
    invoke-virtual { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getContext()Landroid/content/Context;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/wynsbin/vciv/SoftInputUtils;->hideSoftInput(Landroid/app/Activity;)V
  :L3
    return-void
.end method

.method private updateETMargin()V
  .registers 4
  .line 538
    iget v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mViewWidth:I
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    iget v2, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtWidth:I
    mul-int/2addr v2, v1
    sub-int/2addr v0, v2
    add-int/lit8 v1, v1, -1
    div-int/2addr v0, v1
    iput v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtBisectSpacing:I
    const/4 v0, 0
  :L0
  .line 539
    iget v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mEtNumber:I
    if-ge v0, v1, :L1
  .line 540
    iget-object v1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mLinearLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-direct { p0, v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getEtLayoutParams(I)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method public clearCode()V
  .registers 2
  .line 525
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 526
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->showCode()V
    return-void
.end method

.method synthetic lambda$initEdittext$0$com\u002dwynsbin\u002dvciv\u002dVerificationCodeInputView(Landroid/view/View;ILandroid/view/KeyEvent;)Z
  .registers 4
  .line 0
    const/16 p1, 67
    if-ne p2, p1, :L0
  .line 292
    invoke-virtual { p3 }, Landroid/view/KeyEvent;->getAction()I
    move-result p1
    if-nez p1, :L0
    iget-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    if-lez p1, :L0
  .line 293
    iget-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mCodes:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p2
    const/4 p3, 1
    sub-int/2addr p2, p3
    invoke-interface { p1, p2 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 294
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->showCode()V
    return p3
  :L0
    const/4 p1, 0
    return p1
.end method

.method synthetic lambda$initEdittext$1$com\u002dwynsbin\u002dvciv\u002dVerificationCodeInputView(Landroid/view/View;)Z
  .registers 2
  .line 300
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->showPaste()V
    const/4 p1, 0
    return p1
.end method

.method synthetic lambda$initPopupWindow$2$com\u002dwynsbin\u002dvciv\u002dVerificationCodeInputView(Landroid/view/View;)V
  .registers 2
  .line 315
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getClipboardString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->setCode(Ljava/lang/String;)V
  .line 316
    iget-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mPopupWindow:Landroid/widget/PopupWindow;
    invoke-virtual { p1 }, Landroid/widget/PopupWindow;->dismiss()V
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 553
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V
  .line 554
    invoke-virtual { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getContext()Landroid/content/Context;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
    invoke-static { v0 }, Lcom/wynsbin/vciv/SoftInputUtils;->hideSoftInput(Landroid/app/Activity;)V
  .line 555
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->valueAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 556
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    return-void
.end method

.method protected onMeasure(II)V
  .registers 3
  .line 531
    invoke-super { p0, p1, p2 }, Landroid/widget/RelativeLayout;->onMeasure(II)V
  .line 532
    invoke-virtual { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->getMeasuredWidth()I
    move-result p1
    iput p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->mViewWidth:I
  .line 533
    invoke-direct { p0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->updateETMargin()V
    return-void
.end method

.method public setOnInputListener(Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;)V
  .registers 2
  .line 568
    iput-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView;->onInputListener:Lcom/wynsbin/vciv/VerificationCodeInputView$OnInputListener;
    return-void
.end method
