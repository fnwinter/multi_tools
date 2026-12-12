.class Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper;
.super Ljava/lang/Object;
.source "BottomNavigationHelper.java"

.method private constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static bindTabWithData(Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)V
  .registers 6
  .line 117
    invoke-virtual { p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 119
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->getTitle(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setLabel(Ljava/lang/String;)V
  .line 120
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->getIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setIcon(Landroid/graphics/drawable/Drawable;)V
  .line 122
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->getActiveColor(Landroid/content/Context;)I
    move-result v1
  .line 123
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->getInActiveColor(Landroid/content/Context;)I
    move-result v2
    if-eqz v1, :L0
  .line 126
    invoke-virtual { p1, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setActiveColor(I)V
    goto :L1
  :L0
  .line 128
    invoke-virtual { p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getActiveColor()I
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setActiveColor(I)V
  :L1
    if-eqz v2, :L2
  .line 132
    invoke-virtual { p1, v2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setInactiveColor(I)V
    goto :L3
  :L2
  .line 134
    invoke-virtual { p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getInActiveColor()I
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setInactiveColor(I)V
  :L3
  .line 137
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->isInActiveIconAvailable()Z
    move-result v1
    if-eqz v1, :L4
  .line 138
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->getInactiveIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L4
  .line 140
    invoke-virtual { p1, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setInactiveIcon(Landroid/graphics/drawable/Drawable;)V
  :L4
  .line 144
    invoke-virtual { p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getBackgroundColor()I
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setItemBackgroundColor(I)V
  .line 146
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->getBadgeItem()Lcom/ashokvarma/bottomnavigation/BadgeItem;
    move-result-object p0
    if-eqz p0, :L5
  .line 148
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BadgeItem;->bindToBottomTab(Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
  :L5
    return-void
.end method

.method static getMeasurementsForFixedMode(Landroid/content/Context;IIZ)[I
  .registers 8
    const/4 v0, 2
  .line 37
    new-array v0, v0, [I
  .line 39
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_min_width_small_views:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
    float-to-int v1, v1
  .line 40
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_min_width:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v2
    float-to-int v2, v2
  .line 42
    div-int/2addr p1, p2
    if-ge p1, v1, :L0
    if-eqz p3, :L0
  .line 45
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    sget p1, Lcom/ashokvarma/bottomnavigation/R$dimen;->fixed_min_width:I
    invoke-virtual { p0, p1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p0
    float-to-int v2, p0
    goto :L2
  :L0
    if-le p1, v2, :L1
    goto :L2
  :L1
    move v2, p1
  :L2
    const/4 p0, 0
  .line 50
    aput v2, v0, p0
    return-object v0
.end method

.method static getMeasurementsForShiftingMode(Landroid/content/Context;IIZ)[I
  .registers 23
  .line 68
    invoke-virtual/range { p0 .. p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_min_width_inactive:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    float-to-int v0, v0
  .line 69
    invoke-virtual/range { p0 .. p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/ashokvarma/bottomnavigation/R$dimen;->shifting_max_width_inactive:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
    float-to-int v1, v1
    int-to-double v2, v0
    move/from16 v4, p2
    int-to-double v4, v4
    const-wide/high16 v6, 16352
    add-double/2addr v6, v4
    mul-double v8, v2, v6
    int-to-double v10, v1
    const-wide/high16 v12, 16360
    add-double/2addr v12, v4
    mul-double v14, v10, v12
    move/from16 v16, v0
    move/from16 p0, v1
    move/from16 v0, p1
    int-to-double v0, v0
    cmpg-double v8, v0, v8
    const-wide/high16 v17, 16376
    if-gez v8, :L2
    if-eqz p3, :L0
    mul-double v2, v2, v17
    double-to-int v0, v2
    move v1, v0
    move/from16 v0, v16
    goto :L6
  :L0
    div-double/2addr v0, v6
    double-to-int v0, v0
    int-to-double v1, v0
    mul-double v1, v1, v17
  :L1
    double-to-int v1, v1
    goto :L6
  :L2
    cmpl-double v8, v0, v14
    const-wide/high16 v14, 16380
    if-lez v8, :L3
    mul-double/2addr v10, v14
    double-to-int v0, v10
    move v1, v0
    move/from16 v0, p0
    goto :L6
  :L3
    const-wide/high16 v8, 16356
    add-double/2addr v4, v8
    mul-double v8, v2, v4
    mul-double/2addr v2, v12
    div-double v6, v0, v6
    double-to-int v6, v6
    int-to-double v10, v6
    mul-double v10, v10, v17
    double-to-int v7, v10
    cmpl-double v8, v0, v8
    if-lez v8, :L5
    div-double v4, v0, v4
    double-to-int v4, v4
    int-to-double v5, v4
    const-wide/high16 v7, 16378
    mul-double/2addr v5, v7
    double-to-int v5, v5
    cmpl-double v2, v0, v2
    if-lez v2, :L4
    div-double/2addr v0, v12
    double-to-int v0, v0
    int-to-double v1, v0
    mul-double/2addr v1, v14
    goto :L1
  :L4
    move v0, v4
    move v1, v5
    goto :L6
  :L5
    move v0, v6
    move v1, v7
  :L6
  .line 103
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    return-object v0
.end method

.method static setBackgroundWithRipple(Landroid/view/View;Landroid/view/View;Landroid/view/View;II)V
  .registers 8
  .line 163
    invoke-virtual { p0 }, Landroid/view/View;->getX()F
    move-result v0
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    add-float/2addr v0, v1
    float-to-int v0, v0
  .line 164
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p0
    div-int/lit8 p0, p0, 2
  .line 165
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v1
  .line 167
    invoke-virtual { p1 }, Landroid/view/View;->clearAnimation()V
  .line 168
    invoke-virtual { p2 }, Landroid/view/View;->clearAnimation()V
    const/4 v2, 0
    int-to-float v1, v1
  .line 174
    invoke-static { p2, v0, p0, v2, v1 }, Landroid/view/ViewAnimationUtils;->createCircularReveal(Landroid/view/View;IIFF)Landroid/animation/Animator;
    move-result-object p0
    int-to-long v0, p4
  .line 180
    invoke-virtual { p0, v0, v1 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 181
    new-instance p4, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;
    invoke-direct { p4, p1, p3, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper$1;-><init>(Landroid/view/View;ILandroid/view/View;)V
    invoke-virtual { p0, p4 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 198
    invoke-virtual { p2, p3 }, Landroid/view/View;->setBackgroundColor(I)V
    const/4 p1, 0
  .line 199
    invoke-virtual { p2, p1 }, Landroid/view/View;->setVisibility(I)V
  .line 200
    invoke-virtual { p0 }, Landroid/animation/Animator;->start()V
    return-void
.end method
