.class public Lcom/previewlibrary/GPreviewActivity;
.super Landroidx/fragment/app/FragmentActivity;
.source "GPreviewActivity.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "com.previewlibrary.GPreviewActivity"

.field private bezierBannerView:Lcom/previewlibrary/wight/BezierBannerView;

.field protected currentIndex:I

.field private fragments:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/previewlibrary/view/BasePhotoFragment;",
      ">;"
    }
  .end annotation
.end field

.field private imgUrls:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/previewlibrary/enitity/IThumbViewInfo;",
      ">;"
    }
  .end annotation
.end field

.field private isShow:Z

.field protected isTransformOut:Z

.field private ltAddDot:Landroid/widget/TextView;

.field private type:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;

.field private viewPager:Lcom/previewlibrary/wight/PhotoViewPager;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 33
    invoke-direct { p0 }, Landroidx/fragment/app/FragmentActivity;-><init>()V
    const/4 v0, 0
  .line 35
    iput-boolean v0, p0, Lcom/previewlibrary/GPreviewActivity;->isTransformOut:Z
  .line 41
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
    const/4 v0, 1
  .line 51
    iput-boolean v0, p0, Lcom/previewlibrary/GPreviewActivity;->isShow:Z
    return-void
.end method

.method static synthetic access$000(Lcom/previewlibrary/GPreviewActivity;)Landroid/widget/TextView;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/GPreviewActivity;->ltAddDot:Landroid/widget/TextView;
    return-object p0
.end method

.method static synthetic access$100(Lcom/previewlibrary/GPreviewActivity;)Ljava/util/List;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$200(Lcom/previewlibrary/GPreviewActivity;)Lcom/previewlibrary/wight/PhotoViewPager;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    return-object p0
.end method

.method static synthetic access$300(Lcom/previewlibrary/GPreviewActivity;)Ljava/util/List;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$400(Lcom/previewlibrary/GPreviewActivity;)V
  .registers 1
  .line 33
    invoke-direct { p0 }, Lcom/previewlibrary/GPreviewActivity;->exit()V
    return-void
.end method

.method private exit()V
  .registers 2
  .line 242
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->finish()V
    const/4 v0, 0
  .line 243
    invoke-virtual { p0, v0, v0 }, Lcom/previewlibrary/GPreviewActivity;->overridePendingTransition(II)V
    return-void
.end method

.method private initData()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  .line 90
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "imagePaths"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v0
    iput-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
  .line 91
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "position"
    const/4 v2, -1
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
  .line 92
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "type"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    iput-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->type:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
  .line 93
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "isShow"
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/previewlibrary/GPreviewActivity;->isShow:Z
  .line 94
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "duration"
    const/16 v2, 300
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
  .line 95
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v2, "isFullscreen"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v1
  .line 96
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v2
    const-string v4, "isScale"
    invoke-virtual { v2, v4, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v2
  .line 97
    invoke-static { v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setFullscreen(Z)V
  .line 98
    invoke-static { v2 }, Lcom/previewlibrary/wight/SmoothImageView;->setIsScale(Z)V
    if-eqz v1, :L0
    const v1, 16973841
  .line 100
    invoke-virtual { p0, v1 }, Lcom/previewlibrary/GPreviewActivity;->setTheme(I)V
  :L0
  .line 103
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->setDuration(I)V
  .line 105
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "className"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;
    move-result-object v0
    check-cast v0, Ljava/lang/Class;
  .line 106
    iget-object v1, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
    iget v2, p0, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
    invoke-virtual { p0, v1, v2, v0 }, Lcom/previewlibrary/GPreviewActivity;->iniFragment(Ljava/util/List;ILjava/lang/Class;)V
  :L1
    goto :L3
  :L2
  .line 108
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
    iget v1, p0, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
    const-class v2, Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-virtual { p0, v0, v1, v2 }, Lcom/previewlibrary/GPreviewActivity;->iniFragment(Ljava/util/List;ILjava/lang/Class;)V
  :L3
    return-void
.end method

.method private initView()V
  .registers 6
  .line 142
    sget v0, Lcom/previewlibrary/R$id;->viewPager:I
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/GPreviewActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/wight/PhotoViewPager;
    iput-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
  .line 144
    new-instance v0, Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lcom/previewlibrary/GPreviewActivity$PhotoPagerAdapter;-><init>(Lcom/previewlibrary/GPreviewActivity;Landroidx/fragment/app/FragmentManager;)V
  .line 145
    iget-object v1, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    invoke-virtual { v1, v0 }, Lcom/previewlibrary/wight/PhotoViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
  .line 146
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    iget v1, p0, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/PhotoViewPager;->setCurrentItem(I)V
  .line 147
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/PhotoViewPager;->setOffscreenPageLimit(I)V
  .line 148
    sget v0, Lcom/previewlibrary/R$id;->bezierBannerView:I
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/GPreviewActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/wight/BezierBannerView;
    iput-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->bezierBannerView:Lcom/previewlibrary/wight/BezierBannerView;
  .line 149
    sget v0, Lcom/previewlibrary/R$id;->ltAddDot:I
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/GPreviewActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->ltAddDot:Landroid/widget/TextView;
  .line 150
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->type:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    sget-object v1, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;->Dot:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    const/4 v2, 1
    const/4 v3, 0
    if-ne v0, v1, :L0
  .line 151
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->bezierBannerView:Lcom/previewlibrary/wight/BezierBannerView;
    invoke-virtual { v0, v3 }, Lcom/previewlibrary/wight/BezierBannerView;->setVisibility(I)V
  .line 152
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->bezierBannerView:Lcom/previewlibrary/wight/BezierBannerView;
    iget-object v1, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/BezierBannerView;->attachToViewpager(Landroidx/viewpager/widget/ViewPager;)V
    goto :L1
  :L0
  .line 154
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->ltAddDot:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 155
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->ltAddDot:Landroid/widget/TextView;
    sget v1, Lcom/previewlibrary/R$string;->string_count:I
    iget v3, p0, Lcom/previewlibrary/GPreviewActivity;->currentIndex:I
    add-int/2addr v3, v2
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget-object v4, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v3, v4 }, [Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { p0, v1, v3 }, Lcom/previewlibrary/GPreviewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 156
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    new-instance v1, Lcom/previewlibrary/GPreviewActivity$1;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/GPreviewActivity$1;-><init>(Lcom/previewlibrary/GPreviewActivity;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/PhotoViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
  :L1
  .line 178
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ne v0, v2, :L2
  .line 179
    iget-boolean v0, p0, Lcom/previewlibrary/GPreviewActivity;->isShow:Z
    if-nez v0, :L2
  .line 180
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->bezierBannerView:Lcom/previewlibrary/wight/BezierBannerView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/BezierBannerView;->setVisibility(I)V
  .line 181
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->ltAddDot:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L2
  .line 184
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/PhotoViewPager;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    new-instance v1, Lcom/previewlibrary/GPreviewActivity$2;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/GPreviewActivity$2;-><init>(Lcom/previewlibrary/GPreviewActivity;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    return-void
.end method

.method public finish()V
  .registers 2
    const/4 v0, 0
  .line 226
    sput-object v0, Lcom/previewlibrary/view/BasePhotoFragment;->listener:Lcom/previewlibrary/loader/VideoClickListener;
  .line 227
    invoke-super { p0 }, Landroidx/fragment/app/FragmentActivity;->finish()V
    return-void
.end method

.method public getFragments()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/previewlibrary/view/BasePhotoFragment;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 235
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
    return-object v0
.end method

.method public getViewPager()Lcom/previewlibrary/wight/PhotoViewPager;
  .registers 2
  .line 251
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    return-object v0
.end method

.method protected iniFragment(Ljava/util/List;ILjava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/previewlibrary/enitity/IThumbViewInfo;",
      ">;I",
      "Ljava/lang/Class<",
      "+",
      "Lcom/previewlibrary/view/BasePhotoFragment;",
      ">;)V"
    }
  .end annotation
  .registers 15
    if-eqz p1, :L3
  .line 122
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L4
  .line 124
    iget-object v3, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
  .line 125
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    move-object v6, v4
    check-cast v6, Lcom/previewlibrary/enitity/IThumbViewInfo;
    if-ne p2, v2, :L1
    const/4 v4, 1
    move v7, v4
    goto :L2
  :L1
    move v7, v1
  :L2
  .line 127
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v4
    const-string v5, "isSingleFling"
    invoke-virtual { v4, v5, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v8
  .line 128
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v4
    const-string v5, "isDrag"
    invoke-virtual { v4, v5, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v9
  .line 129
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getIntent()Landroid/content/Intent;
    move-result-object v4
    const-string v5, "sensitivity"
    const/high16 v10, 16128
    invoke-virtual { v4, v5, v10 }, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F
    move-result v10
    move-object v5, p3
  .line 125
    invoke-static/range { v5 .. v10 }, Lcom/previewlibrary/view/BasePhotoFragment;->getInstance(Ljava/lang/Class;Lcom/previewlibrary/enitity/IThumbViewInfo;ZZZF)Lcom/previewlibrary/view/BasePhotoFragment;
    move-result-object v4
  .line 124
    invoke-interface { v3, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 133
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->finish()V
  :L4
    return-void
.end method

.method public onBackPressed()V
  .registers 2
    const/4 v0, 0
  .line 264
    iput-boolean v0, p0, Lcom/previewlibrary/GPreviewActivity;->isTransformOut:Z
  .line 265
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->transformOut()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 2
  .line 56
    invoke-super { p0, p1 }, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V
  .line 57
    invoke-direct { p0 }, Lcom/previewlibrary/GPreviewActivity;->initData()V
  .line 58
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->setContentLayout()I
    move-result p1
    if-nez p1, :L0
  .line 59
    sget p1, Lcom/previewlibrary/R$layout;->activity_image_preview_photo:I
    invoke-virtual { p0, p1 }, Lcom/previewlibrary/GPreviewActivity;->setContentView(I)V
    goto :L1
  :L0
  .line 61
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->setContentLayout()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/previewlibrary/GPreviewActivity;->setContentView(I)V
  :L1
  .line 63
    invoke-direct { p0 }, Lcom/previewlibrary/GPreviewActivity;->initView()V
    return-void
.end method

.method protected onDestroy()V
  .registers 3
  .line 68
    invoke-static { }, Lcom/previewlibrary/ZoomMediaLoader;->getInstance()Lcom/previewlibrary/ZoomMediaLoader;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/previewlibrary/ZoomMediaLoader;->getLoader()Lcom/previewlibrary/loader/IZoomMediaLoader;
    move-result-object v0
    invoke-interface { v0, p0 }, Lcom/previewlibrary/loader/IZoomMediaLoader;->clearMemory(Landroid/content/Context;)V
  .line 69
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 70
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/PhotoViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
  .line 71
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/PhotoViewPager;->clearOnPageChangeListeners()V
  .line 72
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/PhotoViewPager;->removeAllViews()V
  .line 73
    iput-object v1, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
  :L0
  .line 75
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
    if-eqz v0, :L1
  .line 76
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 77
    iput-object v1, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
  :L1
  .line 79
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
    if-eqz v0, :L2
  .line 80
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 81
    iput-object v1, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
  :L2
  .line 83
    invoke-super { p0 }, Landroidx/fragment/app/FragmentActivity;->onDestroy()V
    return-void
.end method

.method public setContentLayout()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public transformOut()V
  .registers 5
  .line 198
    iget-boolean v0, p0, Lcom/previewlibrary/GPreviewActivity;->isTransformOut:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 201
    invoke-virtual { p0 }, Lcom/previewlibrary/GPreviewActivity;->getViewPager()Lcom/previewlibrary/wight/PhotoViewPager;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/PhotoViewPager;->setEnabled(Z)V
    const/4 v0, 1
  .line 202
    iput-boolean v0, p0, Lcom/previewlibrary/GPreviewActivity;->isTransformOut:Z
  .line 203
    iget-object v0, p0, Lcom/previewlibrary/GPreviewActivity;->viewPager:Lcom/previewlibrary/wight/PhotoViewPager;
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/PhotoViewPager;->getCurrentItem()I
    move-result v0
  .line 204
    iget-object v2, p0, Lcom/previewlibrary/GPreviewActivity;->imgUrls:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v0, v2, :L3
  .line 205
    iget-object v2, p0, Lcom/previewlibrary/GPreviewActivity;->fragments:Ljava/util/List;
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/view/BasePhotoFragment;
  .line 206
    iget-object v2, p0, Lcom/previewlibrary/GPreviewActivity;->ltAddDot:Landroid/widget/TextView;
    const/16 v3, 8
    if-eqz v2, :L1
  .line 207
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L2
  :L1
  .line 209
    iget-object v2, p0, Lcom/previewlibrary/GPreviewActivity;->bezierBannerView:Lcom/previewlibrary/wight/BezierBannerView;
    invoke-virtual { v2, v3 }, Lcom/previewlibrary/wight/BezierBannerView;->setVisibility(I)V
  :L2
  .line 211
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/view/BasePhotoFragment;->changeBg(I)V
  .line 212
    new-instance v1, Lcom/previewlibrary/GPreviewActivity$3;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/GPreviewActivity$3;-><init>(Lcom/previewlibrary/GPreviewActivity;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/view/BasePhotoFragment;->transformOut(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
    goto :L4
  :L3
  .line 220
    invoke-direct { p0 }, Lcom/previewlibrary/GPreviewActivity;->exit()V
  :L4
    return-void
.end method
