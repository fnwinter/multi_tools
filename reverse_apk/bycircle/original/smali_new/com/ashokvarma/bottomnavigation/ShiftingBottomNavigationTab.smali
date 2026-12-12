.class Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;
.super Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
.source "ShiftingBottomNavigationTab.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;
  }
.end annotation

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
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_height_top_padding_active:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->paddingTopActive:I
  .line 45
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_height_top_padding_inactive:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->paddingTopInActive:I
  .line 47
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 48
    sget v1, Lcom/ashokvarma/bottomnavigation/R$layout;->shifting_bottom_navigation_item:I
    const/4 v2, 1
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 49
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->shifting_bottom_navigation_container:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->containerView:Landroid/view/View;
  .line 50
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->shifting_bottom_navigation_title:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->labelView:Landroid/widget/TextView;
  .line 51
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->shifting_bottom_navigation_icon:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->iconView:Landroid/widget/ImageView;
  .line 52
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->shifting_bottom_navigation_icon_container:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/FrameLayout;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->iconContainerView:Landroid/widget/FrameLayout;
  .line 53
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->shifting_bottom_navigation_badge:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/ashokvarma/bottomnavigation/BadgeTextView;
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->badgeView:Lcom/ashokvarma/bottomnavigation/BadgeTextView;
  .line 55
    invoke-super { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->init()V
    return-void
.end method

.method public select(ZI)V
  .registers 5
  .line 60
    invoke-super { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->select(ZI)V
  .line 62
    new-instance p1, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->mActiveWidth:I
    invoke-direct { p1, p0, p0, v0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;-><init>(Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;Landroid/view/View;I)V
    int-to-long v0, p2
  .line 63
    invoke-virtual { p1, v0, v1 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->setDuration(J)V
  .line 64
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->startAnimation(Landroid/view/animation/Animation;)V
  .line 66
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->labelView:Landroid/widget/TextView;
    invoke-virtual { p1 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/high16 p2, 16256
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method protected setNoTitleIconContainerParams(Landroid/widget/FrameLayout$LayoutParams;)V
  .registers 4
  .line 82
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_no_title_icon_container_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I
  .line 83
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_no_title_icon_container_width:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I
    return-void
.end method

.method protected setNoTitleIconParams(Landroid/widget/FrameLayout$LayoutParams;)V
  .registers 4
  .line 88
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_no_title_icon_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I
  .line 89
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_no_title_icon_width:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I
    return-void
.end method

.method public unSelect(ZI)V
  .registers 5
  .line 71
    invoke-super { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->unSelect(ZI)V
  .line 73
    new-instance p1, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->mInActiveWidth:I
    invoke-direct { p1, p0, p0, v0 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;-><init>(Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;Landroid/view/View;I)V
    int-to-long v0, p2
  .line 74
    invoke-virtual { p1, v0, v1 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab$ResizeWidthAnimation;->setDuration(J)V
  .line 75
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->startAnimation(Landroid/view/animation/Animation;)V
  .line 77
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;->labelView:Landroid/widget/TextView;
    invoke-virtual { p1 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const-wide/16 v0, 0
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method
