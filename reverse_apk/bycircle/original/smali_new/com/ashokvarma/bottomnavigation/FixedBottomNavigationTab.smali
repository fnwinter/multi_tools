.class Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;
.super Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
.source "FixedBottomNavigationTab.java"

.field labelScale:F

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 26
    invoke-direct { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 30
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 34
    invoke-direct { p0, p1, p2, p3 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 5
  .line 39
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    return-void
.end method

.method init()V
  .registers 4
  .line 44
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_height_top_padding_active:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->paddingTopActive:I
  .line 45
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_height_top_padding_inactive:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->paddingTopInActive:I
  .line 47
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 48
    sget v1, Lcom/ashokvarma/bottomnavigation/R$layout;->fixed_bottom_navigation_item:I
    const/4 v2, 1
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 49
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->fixed_bottom_navigation_container:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->containerView:Landroid/view/View;
  .line 50
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->fixed_bottom_navigation_title:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->labelView:Landroid/widget/TextView;
  .line 51
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->fixed_bottom_navigation_icon:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->iconView:Landroid/widget/ImageView;
  .line 52
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->fixed_bottom_navigation_icon_container:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/FrameLayout;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->iconContainerView:Landroid/widget/FrameLayout;
  .line 53
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->fixed_bottom_navigation_badge:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
  .line 55
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_label_inactive:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_label_active:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
    div-float/2addr v0, v1
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->labelScale:F
  .line 57
    invoke-super { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->init()V
    return-void
.end method

.method public select(ZI)V
  .registers 6
  .line 62
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->labelView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    int-to-long v1, p2
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 64
    invoke-super { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->select(ZI)V
    return-void
.end method

.method protected setNoTitleIconContainerParams(Landroid/widget/FrameLayout$LayoutParams;)V
  .registers 4
  .line 76
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_no_title_icon_container_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I
  .line 77
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_no_title_icon_container_width:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I
    return-void
.end method

.method protected setNoTitleIconParams(Landroid/widget/FrameLayout$LayoutParams;)V
  .registers 4
  .line 82
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_no_title_icon_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I
  .line 83
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_no_title_icon_width:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I
    return-void
.end method

.method public unSelect(ZI)V
  .registers 6
  .line 69
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->labelView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->labelScale:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;->labelScale:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    int-to-long v1, p2
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 71
    invoke-super { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->unSelect(ZI)V
    return-void
.end method
