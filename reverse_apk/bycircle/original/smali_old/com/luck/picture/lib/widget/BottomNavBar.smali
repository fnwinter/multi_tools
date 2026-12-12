.class public Lcom/luck/picture/lib/widget/BottomNavBar;
.super Landroid/widget/RelativeLayout;
.implements Landroid/view/View$OnClickListener;
.source "BottomNavBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;
  }
.end annotation

.field protected bottomNavBarListener:Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;

.field protected config:Lcom/luck/picture/lib/config/SelectorConfig;

.field private originalCheckbox:Landroid/widget/CheckBox;

.field protected tvImageEditor:Landroid/widget/TextView;

.field protected tvPreview:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 36
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 40
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 41
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 45
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 46
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->init()V
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/widget/BottomNavBar;)Landroid/widget/CheckBox;
  .registers 1
  .line 28
    iget-object p0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    return-object p0
.end method

.method private calculateFileTotalSize()V
  .registers 8
  .line 233
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isOriginalControl:Z
    if-eqz v0, :L3
    const-wide/16 v0, 0
    const/4 v2, 0
    move-wide v3, v0
  :L0
  .line 235
    iget-object v5, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v5 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v5
    if-ge v2, v5, :L1
  .line 236
    iget-object v5, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v5 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v5
    invoke-virtual { v5, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 237
    invoke-virtual { v5 }, Lcom/luck/picture/lib/entity/LocalMedia;->getSize()J
    move-result-wide v5
    add-long/2addr v3, v5
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    cmp-long v0, v3, v0
    if-lez v0, :L2
  .line 240
    invoke-static { v3, v4 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->formatAccurateUnitFileSize(J)Ljava/lang/String;
    move-result-object v0
  .line 241
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/luck/picture/lib/R$string;->ps_original_image:I
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v2, v3, v0 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V
    goto :L4
  :L2
  .line 243
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/luck/picture/lib/R$string;->ps_default_original_image:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V
    goto :L4
  :L3
  .line 246
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/luck/picture/lib/R$string;->ps_default_original_image:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V
  :L4
    return-void
.end method

.method protected handleLayoutUI()V
  .registers 1
    return-void
.end method

.method protected inflateLayout()V
  .registers 3
  .line 78
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/luck/picture/lib/R$layout;->ps_bottom_nav_bar:I
    invoke-static { v0, v1, p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    return-void
.end method

.method protected init()V
  .registers 3
  .line 50
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->inflateLayout()V
    const/4 v0, 1
  .line 51
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setClickable(Z)V
  .line 52
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setFocusable(Z)V
  .line 53
    invoke-static { }, Lcom/luck/picture/lib/config/SelectorProviders;->getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 54
    sget v0, Lcom/luck/picture/lib/R$id;->ps_tv_preview:I
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
  .line 55
    sget v0, Lcom/luck/picture/lib/R$id;->ps_tv_editor:I
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvImageEditor:Landroid/widget/TextView;
  .line 56
    sget v0, Lcom/luck/picture/lib/R$id;->cb_original:I
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/CheckBox;
    iput-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
  .line 57
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { v0, p0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 58
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvImageEditor:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 59
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/luck/picture/lib/R$color;->ps_color_grey:I
    invoke-static { v0, v1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setBackgroundColor(I)V
  .line 60
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isCheckOriginalImage:Z
    invoke-virtual { v0, v1 }, Landroid/widget/CheckBox;->setChecked(Z)V
  .line 61
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    new-instance v1, Lcom/luck/picture/lib/widget/BottomNavBar$1;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/widget/BottomNavBar$1;-><init>(Lcom/luck/picture/lib/widget/BottomNavBar;)V
    invoke-virtual { v0, v1 }, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 74
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->handleLayoutUI()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .line 252
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->bottomNavBarListener:Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;
    if-nez v0, :L0
    return-void
  :L0
  .line 255
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result p1
  .line 256
    sget v0, Lcom/luck/picture/lib/R$id;->ps_tv_preview:I
    if-ne p1, v0, :L1
  .line 257
    iget-object p1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->bottomNavBarListener:Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;->onPreview()V
  :L1
    return-void
.end method

.method public setBottomNavBarStyle()V
  .registers 5
  .line 86
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDirectReturnSingle:Z
    if-eqz v0, :L0
    const/16 v0, 8
  .line 87
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setVisibility(I)V
    return-void
  :L0
  .line 90
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
  .line 91
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getBottomBarStyle()Lcom/luck/picture/lib/style/BottomNavBarStyle;
    move-result-object v0
  .line 92
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isOriginalControl:Z
    if-eqz v1, :L6
  .line 93
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/widget/CheckBox;->setVisibility(I)V
  .line 94
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalDrawableLeft()I
    move-result v1
  .line 95
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L1
  .line 96
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { v2, v1 }, Landroid/widget/CheckBox;->setButtonDrawable(I)V
  :L1
  .line 98
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextResId()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L2
  .line 99
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextResId()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    goto :L3
  :L2
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalText()Ljava/lang/String;
    move-result-object v1
  :L3
  .line 100
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L4
  .line 101
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { v2, v1 }, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V
  :L4
  .line 103
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextSize()I
    move-result v1
  .line 104
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L5
  .line 105
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    int-to-float v1, v1
    invoke-virtual { v2, v1 }, Landroid/widget/CheckBox;->setTextSize(F)V
  :L5
  .line 107
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextColor()I
    move-result v1
  .line 108
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L6
  .line 109
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { v2, v1 }, Landroid/widget/CheckBox;->setTextColor(I)V
  :L6
  .line 113
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomNarBarHeight()I
    move-result v1
  .line 114
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L7
  .line 115
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I
    goto :L8
  :L7
  .line 117
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v2
    const/high16 v3, 16952
    invoke-static { v2, v3 }, Lcom/luck/picture/lib/utils/DensityUtil;->dip2px(Landroid/content/Context;F)I
    move-result v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L8
  .line 120
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomNarBarBackgroundColor()I
    move-result v1
  .line 121
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L9
  .line 122
    invoke-virtual { p0, v1 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setBackgroundColor(I)V
  :L9
  .line 125
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalTextColor()I
    move-result v1
  .line 126
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L10
  .line 127
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L10
  .line 129
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalTextSize()I
    move-result v1
  .line 130
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L11
  .line 131
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    int-to-float v1, v1
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L11
  .line 133
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalTextResId()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L12
  .line 134
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalTextResId()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    goto :L13
  :L12
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalText()Ljava/lang/String;
    move-result-object v1
  :L13
  .line 135
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L14
  .line 136
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L14
  .line 139
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomEditorTextResId()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L15
  .line 140
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomEditorTextResId()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    goto :L16
  :L15
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomEditorText()Ljava/lang/String;
    move-result-object v1
  :L16
  .line 141
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L17
  .line 142
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvImageEditor:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L17
  .line 144
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomEditorTextSize()I
    move-result v1
  .line 145
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L18
  .line 146
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvImageEditor:Landroid/widget/TextView;
    int-to-float v1, v1
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L18
  .line 148
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomEditorTextColor()I
    move-result v1
  .line 149
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L19
  .line 150
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvImageEditor:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L19
  .line 153
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalDrawableLeft()I
    move-result v1
  .line 154
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L20
  .line 155
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { v2, v1 }, Landroid/widget/CheckBox;->setButtonDrawable(I)V
  :L20
  .line 158
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextResId()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L21
  .line 159
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextResId()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    goto :L22
  :L21
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalText()Ljava/lang/String;
    move-result-object v1
  :L22
  .line 160
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L23
  .line 161
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { v2, v1 }, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V
  :L23
  .line 164
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextSize()I
    move-result v1
  .line 165
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L24
  .line 166
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    int-to-float v1, v1
    invoke-virtual { v2, v1 }, Landroid/widget/CheckBox;->setTextSize(F)V
  :L24
  .line 169
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomOriginalTextColor()I
    move-result v0
  .line 170
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L25
  .line 171
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    invoke-virtual { v1, v0 }, Landroid/widget/CheckBox;->setTextColor(I)V
  :L25
    return-void
.end method

.method public setOnBottomNavBarListener(Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;)V
  .registers 2
  .line 269
    iput-object p1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->bottomNavBarListener:Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;
    return-void
.end method

.method public setOriginalCheck()V
  .registers 3
  .line 179
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->originalCheckbox:Landroid/widget/CheckBox;
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isCheckOriginalImage:Z
    invoke-virtual { v0, v1 }, Landroid/widget/CheckBox;->setChecked(Z)V
    return-void
.end method

.method public setSelectedChange()V
  .registers 6
  .line 186
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->calculateFileTotalSize()V
  .line 187
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
  .line 188
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getBottomBarStyle()Lcom/luck/picture/lib/style/BottomNavBarStyle;
    move-result-object v0
  .line 189
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v1
    if-lez v1, :L7
  .line 190
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 191
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewSelectTextColor()I
    move-result v1
  .line 192
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v3
    if-eqz v3, :L0
  .line 193
    iget-object v3, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L1
  :L0
  .line 195
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v3
    sget v4, Lcom/luck/picture/lib/R$color;->ps_color_fa632d:I
    invoke-static { v3, v4 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  :L1
  .line 197
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewSelectTextResId()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L2
  .line 198
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewSelectTextResId()I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto :L3
  :L2
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewSelectText()Ljava/lang/String;
    move-result-object v0
  :L3
  .line 199
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L6
  .line 200
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->getFormatCount(Ljava/lang/String;)I
    move-result v1
    if-ne v1, v2, :L4
  .line 202
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { v0, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L13
  :L4
    const/4 v2, 2
    if-ne v1, v2, :L5
  .line 204
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    iget-object v3, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v2, v3 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { v0, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L13
  :L5
  .line 206
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L13
  :L6
  .line 209
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/luck/picture/lib/R$string;->ps_preview_num:I
    iget-object v3, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L13
  :L7
  .line 212
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 213
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalTextColor()I
    move-result v1
  .line 214
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L8
  .line 215
    iget-object v2, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L9
  :L8
  .line 217
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/luck/picture/lib/R$color;->ps_color_9b:I
    invoke-static { v2, v3 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L9
  .line 219
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalTextResId()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L10
  .line 220
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalTextResId()I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    goto :L11
  :L10
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomPreviewNormalText()Ljava/lang/String;
    move-result-object v0
  :L11
  .line 221
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L12
  .line 222
    iget-object v1, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L13
  :L12
  .line 224
    iget-object v0, p0, Lcom/luck/picture/lib/widget/BottomNavBar;->tvPreview:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/luck/picture/lib/R$string;->ps_preview:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L13
    return-void
.end method
