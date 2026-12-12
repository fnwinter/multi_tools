.class abstract Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
.super Landroid/widget/FrameLayout;
.source "BottomNavigationTab.java"

.field protected badgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;

.field badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;

.field containerView:Landroid/view/View;

.field iconContainerView:Landroid/widget/FrameLayout;

.field iconView:Landroid/widget/ImageView;

.field isActive:Z

.field protected isInActiveIconSet:Z

.field protected isNoTitleMode:Z

.field labelView:Landroid/widget/TextView;

.field protected mActiveColor:I

.field protected mActiveWidth:I

.field protected mBackgroundColor:I

.field protected mCompactIcon:Landroid/graphics/drawable/Drawable;

.field protected mCompactInActiveIcon:Landroid/graphics/drawable/Drawable;

.field protected mInActiveColor:I

.field protected mInActiveWidth:I

.field protected mLabel:Ljava/lang/String;

.field protected mPosition:I

.field protected paddingTopActive:I

.field protected paddingTopInActive:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 58
    invoke-direct { p0, p1, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 62
    invoke-direct { p0, p1, p2, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 66
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 44
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isInActiveIconSet:Z
  .line 49
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isActive:Z
  .line 67
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 5
  .line 72
    invoke-direct { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    const/4 p1, 0
  .line 44
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isInActiveIconSet:Z
  .line 49
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isActive:Z
  .line 73
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->init()V
    return-void
.end method

.method public getActiveColor()I
  .registers 2
  .line 118
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mActiveColor:I
    return v0
.end method

.method public getIsNoTitleMode()Z
  .registers 2
  .line 85
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isNoTitleMode:Z
    return v0
.end method

.method public getPosition()I
  .registers 2
  .line 139
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mPosition:I
    return v0
.end method

.method init()V
  .registers 4
  .line 77
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;
    const/4 v1, -2
    const/4 v2, -1
    invoke-direct { v0, v1, v2 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public initialise(Z)V
  .registers 6
  .line 196
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconView:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setSelected(Z)V
  .line 197
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isInActiveIconSet:Z
    const v2, -16842913
    const v3, 16842913
    if-eqz v0, :L0
  .line 198
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { p1 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
  .line 199
    filled-new-array { v3 }, [I
    move-result-object v0
    iget-object v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1, v0, v3 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 201
    filled-new-array { v2 }, [I
    move-result-object v0
    iget-object v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactInActiveIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1, v0, v2 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 203
    new-array v0, v1, [I
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactInActiveIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 205
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L3
  :L0
    if-eqz p1, :L1
  .line 208
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactIcon:Landroid/graphics/drawable/Drawable;
    new-instance v0, Landroid/content/res/ColorStateList;
    filled-new-array { v3 }, [I
    move-result-object v3
    filled-new-array { v2 }, [I
    move-result-object v2
    new-array v1, v1, [I
    filled-new-array { v3, v2, v1 }, [[I
    move-result-object v1
    iget v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mActiveColor:I
    iget v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mInActiveColor:I
    filled-new-array { v2, v3, v3 }, [I
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    invoke-static { p1, v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->setTintList(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V
    goto :L2
  :L1
  .line 221
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactIcon:Landroid/graphics/drawable/Drawable;
    new-instance v0, Landroid/content/res/ColorStateList;
    filled-new-array { v3 }, [I
    move-result-object v3
    filled-new-array { v2 }, [I
    move-result-object v2
    new-array v1, v1, [I
    filled-new-array { v3, v2, v1 }, [[I
    move-result-object v1
    iget v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mBackgroundColor:I
    iget v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mInActiveColor:I
    filled-new-array { v2, v3, v3 }, [I
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    invoke-static { p1, v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->setTintList(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V
  :L2
  .line 234
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconView:Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L3
  .line 237
    iget-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isNoTitleMode:Z
    if-eqz p1, :L4
  .line 238
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->labelView:Landroid/widget/TextView;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 240
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconContainerView:Landroid/widget/FrameLayout;
    invoke-virtual { p1 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v0, 17
  .line 241
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 242
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setNoTitleIconContainerParams(Landroid/widget/FrameLayout$LayoutParams;)V
  .line 243
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconContainerView:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 245
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconView:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;
  .line 246
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setNoTitleIconParams(Landroid/widget/FrameLayout$LayoutParams;)V
  .line 247
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconView:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L4
    return-void
.end method

.method public select(ZI)V
  .registers 7
    const/4 v0, 1
  .line 143
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isActive:Z
  .line 145
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->containerView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getPaddingTop()I
    move-result v1
    iget v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->paddingTopActive:I
    filled-new-array { v1, v2 }, [I
    move-result-object v1
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 146
    new-instance v2, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$1;
    invoke-direct { v2, p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$1;-><init>(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    int-to-long v2, p2
  .line 155
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 156
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
  .line 158
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconView:Landroid/widget/ImageView;
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setSelected(Z)V
    if-eqz p1, :L0
  .line 160
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->labelView:Landroid/widget/TextView;
    iget p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mActiveColor:I
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L1
  :L0
  .line 162
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->labelView:Landroid/widget/TextView;
    iget p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mBackgroundColor:I
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L1
  .line 165
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    if-eqz p1, :L2
  .line 166
    invoke-virtual { p1 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->select()V
  :L2
    return-void
.end method

.method public setActiveColor(I)V
  .registers 2
  .line 114
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mActiveColor:I
    return-void
.end method

.method public setActiveWidth(I)V
  .registers 2
  .line 89
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mActiveWidth:I
    return-void
.end method

.method public setBadgeItem(Lcom/ashokvarma/bottomnavigation/BadgeItem;)V
  .registers 2
  .line 135
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 100
    invoke-static { p1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactIcon:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public setInactiveColor(I)V
  .registers 3
  .line 122
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mInActiveColor:I
  .line 123
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->labelView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
    return-void
.end method

.method public setInactiveIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 104
    invoke-static { p1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mCompactInActiveIcon:Landroid/graphics/drawable/Drawable;
    const/4 p1, 1
  .line 105
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isInActiveIconSet:Z
    return-void
.end method

.method public setInactiveWidth(I)V
  .registers 3
  .line 93
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mInActiveWidth:I
  .line 94
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
  .line 95
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mInActiveWidth:I
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 96
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public setIsNoTitleMode(Z)V
  .registers 2
  .line 81
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isNoTitleMode:Z
    return-void
.end method

.method public setItemBackgroundColor(I)V
  .registers 2
  .line 127
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mBackgroundColor:I
    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
  .registers 3
  .line 109
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mLabel:Ljava/lang/String;
  .line 110
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->labelView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected abstract setNoTitleIconContainerParams(Landroid/widget/FrameLayout$LayoutParams;)V
.end method

.method protected abstract setNoTitleIconParams(Landroid/widget/FrameLayout$LayoutParams;)V
.end method

.method public setPosition(I)V
  .registers 2
  .line 131
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mPosition:I
    return-void
.end method

.method public unSelect(ZI)V
  .registers 6
    const/4 p1, 0
  .line 171
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->isActive:Z
  .line 173
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->containerView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingTop()I
    move-result v0
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->paddingTopInActive:I
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 174
    new-instance v1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;
    invoke-direct { v1, p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab$2;-><init>(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    int-to-long v1, p2
  .line 183
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 184
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 186
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->labelView:Landroid/widget/TextView;
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->mInActiveColor:I
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 187
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->iconView:Landroid/widget/ImageView;
    invoke-virtual { p2, p1 }, Landroid/widget/ImageView;->setSelected(Z)V
  .line 189
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->badgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    if-eqz p1, :L0
  .line 190
    invoke-virtual { p1 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->unSelect()V
  :L0
    return-void
.end method
