.class public Lcom/luck/picture/lib/widget/CompleteSelectView;
.super Landroid/widget/LinearLayout;
.source "CompleteSelectView.java"

.field private config:Lcom/luck/picture/lib/config/SelectorConfig;

.field private numberChangeAnimation:Landroid/view/animation/Animation;

.field private tvComplete:Landroid/widget/TextView;

.field private tvSelectNum:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 37
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 38
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 42
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 43
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 47
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 48
    invoke-direct { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->init()V
    return-void
.end method

.method private init()V
  .registers 3
  .line 52
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->inflateLayout()V
    const/4 v0, 0
  .line 53
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setOrientation(I)V
  .line 54
    sget v0, Lcom/luck/picture/lib/R$id;->ps_tv_select_num:I
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
  .line 55
    sget v0, Lcom/luck/picture/lib/R$id;->ps_tv_complete:I
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    const/16 v0, 16
  .line 56
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setGravity(I)V
  .line 57
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/luck/picture/lib/R$anim;->ps_anim_modal_in:I
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->numberChangeAnimation:Landroid/view/animation/Animation;
  .line 58
    invoke-static { }, Lcom/luck/picture/lib/config/SelectorProviders;->getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    return-void
.end method

.method protected inflateLayout()V
  .registers 3
  .line 62
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/luck/picture/lib/R$layout;->ps_complete_selected_layout:I
    invoke-virtual { v0, v1, p0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    return-void
.end method

.method public setCompleteSelectViewStyle()V
  .registers 7
  .line 69
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
  .line 70
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object v1
  .line 71
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalBackgroundResources()I
    move-result v2
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L0
  .line 72
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalBackgroundResources()I
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setBackgroundResource(I)V
  :L0
  .line 74
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextResId()I
    move-result v2
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L1
  .line 75
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextResId()I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    goto :L2
  :L1
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalText()Ljava/lang/String;
    move-result-object v2
  :L2
  .line 76
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L5
  .line 77
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->getFormatCount(Ljava/lang/String;)I
    move-result v3
    const/4 v4, 1
    if-ne v3, v4, :L3
  .line 79
    iget-object v3, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    iget-object v4, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-static { v2, v4 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L5
  :L3
    const/4 v4, 2
    if-ne v3, v4, :L4
  .line 81
    iget-object v3, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    iget-object v4, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    iget-object v5, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v4, v5 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-static { v2, v4 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L5
  :L4
  .line 83
    iget-object v3, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L5
  .line 87
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextSize()I
    move-result v2
  .line 88
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v3
    if-eqz v3, :L6
  .line 89
    iget-object v3, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    int-to-float v2, v2
    invoke-virtual { v3, v2 }, Landroid/widget/TextView;->setTextSize(F)V
  :L6
  .line 92
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextColor()I
    move-result v1
  .line 93
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L7
  .line 94
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L7
  .line 97
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getBottomBarStyle()Lcom/luck/picture/lib/style/BottomNavBarStyle;
    move-result-object v0
  .line 99
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->isCompleteCountTips()Z
    move-result v1
    if-eqz v1, :L10
  .line 100
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomSelectNumResources()I
    move-result v1
  .line 101
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L8
  .line 102
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  :L8
  .line 104
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomSelectNumTextSize()I
    move-result v1
  .line 105
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L9
  .line 106
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    int-to-float v1, v1
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L9
  .line 109
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->getBottomSelectNumTextColor()I
    move-result v0
  .line 110
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L10
  .line 111
    iget-object v1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  :L10
    return-void
.end method

.method public setSelectedChange(Z)V
  .registers 8
  .line 120
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
  .line 121
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object v1
  .line 122
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v2
    const/4 v3, 2
    const/16 v4, 8
    const/4 v5, 1
    if-lez v2, :L16
  .line 123
    invoke-virtual { p0, v5 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setEnabled(Z)V
  .line 124
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectBackgroundResources()I
    move-result p1
  .line 125
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L0
  .line 126
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setBackgroundResource(I)V
    goto :L1
  :L0
  .line 128
    sget p1, Lcom/luck/picture/lib/R$drawable;->ps_ic_trans_1px:I
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setBackgroundResource(I)V
  :L1
  .line 130
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectTextResId()I
    move-result p1
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result p1
    if-eqz p1, :L2
  .line 131
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectTextResId()I
    move-result v2
    invoke-virtual { p1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    goto :L3
  :L2
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectText()Ljava/lang/String;
    move-result-object p1
  :L3
  .line 132
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L6
  .line 133
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->getFormatCount(Ljava/lang/String;)I
    move-result v2
    if-ne v2, v5, :L4
  .line 135
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-static { p1, v3 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v2, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L7
  :L4
    if-ne v2, v3, :L5
  .line 137
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget-object v5, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v3, v5 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-static { p1, v3 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v2, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L7
  :L5
  .line 139
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { v2, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L7
  :L6
  .line 142
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/luck/picture/lib/R$string;->ps_completed:I
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L7
  .line 144
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectTextSize()I
    move-result p1
  .line 145
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L8
  .line 146
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    int-to-float p1, p1
    invoke-virtual { v2, p1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L8
  .line 148
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectTextColor()I
    move-result p1
  .line 149
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L9
  .line 150
    iget-object v1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L10
  :L9
  .line 152
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/luck/picture/lib/R$color;->ps_color_fa632d:I
    invoke-static { v1, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L10
  .line 154
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getBottomBarStyle()Lcom/luck/picture/lib/style/BottomNavBarStyle;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/luck/picture/lib/style/BottomNavBarStyle;->isCompleteCountTips()Z
    move-result p1
    if-eqz p1, :L15
  .line 155
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-virtual { p1 }, Landroid/widget/TextView;->getVisibility()I
    move-result p1
    if-eq p1, v4, :L11
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-virtual { p1 }, Landroid/widget/TextView;->getVisibility()I
    move-result p1
    const/4 v0, 4
    if-ne p1, v0, :L12
  :L11
  .line 156
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L12
  .line 158
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { p1, v0 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L13
    goto/16 :L31
  :L13
  .line 161
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 162
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->onSelectAnimListener:Lcom/luck/picture/lib/interfaces/OnSelectAnimListener;
    if-eqz p1, :L14
  .line 163
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->onSelectAnimListener:Lcom/luck/picture/lib/interfaces/OnSelectAnimListener;
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-interface { p1, v0 }, Lcom/luck/picture/lib/interfaces/OnSelectAnimListener;->onSelectAnim(Landroid/view/View;)J
    goto/16 :L31
  :L14
  .line 165
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->numberChangeAnimation:Landroid/view/animation/Animation;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L31
  :L15
  .line 169
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-virtual { p1, v4 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L31
  :L16
    if-eqz p1, :L20
  .line 172
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->isCompleteSelectRelativeTop()Z
    move-result p1
    if-eqz p1, :L20
  .line 173
    invoke-virtual { p0, v5 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setEnabled(Z)V
  .line 174
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectBackgroundResources()I
    move-result p1
  .line 175
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v0
    if-eqz v0, :L17
  .line 176
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setBackgroundResource(I)V
    goto :L18
  :L17
  .line 178
    sget p1, Lcom/luck/picture/lib/R$drawable;->ps_ic_trans_1px:I
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setBackgroundResource(I)V
  :L18
  .line 180
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectTextColor()I
    move-result p1
  .line 181
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v0
    if-eqz v0, :L19
  .line 182
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L24
  :L19
  .line 184
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/luck/picture/lib/R$color;->ps_color_9b:I
    invoke-static { v0, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L24
  :L20
  .line 187
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isEmptyResultReturn:Z
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setEnabled(Z)V
  .line 188
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalBackgroundResources()I
    move-result p1
  .line 189
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v0
    if-eqz v0, :L21
  .line 190
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setBackgroundResource(I)V
    goto :L22
  :L21
  .line 192
    sget p1, Lcom/luck/picture/lib/R$drawable;->ps_ic_trans_1px:I
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setBackgroundResource(I)V
  :L22
  .line 194
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextColor()I
    move-result p1
  .line 195
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v0
    if-eqz v0, :L23
  .line 196
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L24
  :L23
  .line 198
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/luck/picture/lib/R$color;->ps_color_9b:I
    invoke-static { v0, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  :L24
  .line 202
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvSelectNum:Landroid/widget/TextView;
    invoke-virtual { p1, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 203
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextResId()I
    move-result p1
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result p1
    if-eqz p1, :L25
  .line 204
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextResId()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    goto :L26
  :L25
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalText()Ljava/lang/String;
    move-result-object p1
  :L26
  .line 205
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L29
  .line 206
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->getFormatCount(Ljava/lang/String;)I
    move-result v0
    if-ne v0, v5, :L27
  .line 208
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { p1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L30
  :L27
    if-ne v0, v3, :L28
  .line 210
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    iget-object v3, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v2, v3 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { p1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L30
  :L28
  .line 212
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L30
  :L29
  .line 215
    iget-object p1, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/luck/picture/lib/R$string;->ps_please_select:I
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L30
  .line 217
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectNormalTextSize()I
    move-result p1
  .line 218
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v0
    if-eqz v0, :L31
  .line 219
    iget-object v0, p0, Lcom/luck/picture/lib/widget/CompleteSelectView;->tvComplete:Landroid/widget/TextView;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L31
    return-void
.end method
