.class Lcom/youth/banner/Banner$BannerOnPageChangeCallback;
.super Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
.source "Banner.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/youth/banner/Banner;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "BannerOnPageChangeCallback"
.end annotation

.field private isScrolled:Z

.field private mTempPosition:I

.field final synthetic this$0:Lcom/youth/banner/Banner;

.method constructor <init>(Lcom/youth/banner/Banner;)V
  .registers 2
  .line 356
    iput-object p1, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;-><init>()V
    const/4 p1, -1
  .line 357
    iput p1, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->mTempPosition:I
    return-void
.end method

.method public onPageScrollStateChanged(I)V
  .registers 6
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v1, 2
    if-ne p1, v1, :L0
    goto :L2
  :L0
    if-nez p1, :L3
    const/4 v1, 0
  .line 392
    iput-boolean v1, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->isScrolled:Z
  .line 393
    iget v2, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->mTempPosition:I
    const/4 v3, -1
    if-eq v2, v3, :L3
    iget-object v2, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-static { v2 }, Lcom/youth/banner/Banner;->access$100(Lcom/youth/banner/Banner;)Z
    move-result v2
    if-eqz v2, :L3
  .line 394
    iget v2, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->mTempPosition:I
    if-nez v2, :L1
  .line 395
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getRealCount()I
    move-result v2
    invoke-virtual { v0, v2, v1 }, Lcom/youth/banner/Banner;->setCurrentItem(IZ)Lcom/youth/banner/Banner;
    goto :L3
  :L1
  .line 396
    iget-object v3, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v3 }, Lcom/youth/banner/Banner;->getItemCount()I
    move-result v3
    sub-int/2addr v3, v0
    if-ne v2, v3, :L3
  .line 397
    iget-object v2, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v2, v0, v1 }, Lcom/youth/banner/Banner;->setCurrentItem(IZ)Lcom/youth/banner/Banner;
    goto :L3
  :L2
  .line 389
    iput-boolean v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->isScrolled:Z
  :L3
  .line 401
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$000(Lcom/youth/banner/Banner;)Lcom/youth/banner/listener/OnPageChangeListener;
    move-result-object v0
    if-eqz v0, :L4
  .line 402
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$000(Lcom/youth/banner/Banner;)Lcom/youth/banner/listener/OnPageChangeListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/youth/banner/listener/OnPageChangeListener;->onPageScrollStateChanged(I)V
  :L4
  .line 404
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getIndicator()Lcom/youth/banner/indicator/Indicator;
    move-result-object v0
    if-eqz v0, :L5
  .line 405
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getIndicator()Lcom/youth/banner/indicator/Indicator;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/youth/banner/indicator/Indicator;->onPageScrollStateChanged(I)V
  :L5
    return-void
.end method

.method public onPageScrolled(IFI)V
  .registers 6
  .line 362
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->isInfiniteLoop()Z
    move-result v0
    iget-object v1, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v1 }, Lcom/youth/banner/Banner;->getRealCount()I
    move-result v1
    invoke-static { v0, p1, v1 }, Lcom/youth/banner/util/BannerUtils;->getRealPosition(ZII)I
    move-result p1
  .line 363
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$000(Lcom/youth/banner/Banner;)Lcom/youth/banner/listener/OnPageChangeListener;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getCurrentItem()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-ne p1, v0, :L0
  .line 364
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$000(Lcom/youth/banner/Banner;)Lcom/youth/banner/listener/OnPageChangeListener;
    move-result-object v0
    invoke-interface { v0, p1, p2, p3 }, Lcom/youth/banner/listener/OnPageChangeListener;->onPageScrolled(IFI)V
  :L0
  .line 366
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getIndicator()Lcom/youth/banner/indicator/Indicator;
    move-result-object v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getCurrentItem()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-ne p1, v0, :L1
  .line 367
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getIndicator()Lcom/youth/banner/indicator/Indicator;
    move-result-object v0
    invoke-interface { v0, p1, p2, p3 }, Lcom/youth/banner/indicator/Indicator;->onPageScrolled(IFI)V
  :L1
    return-void
.end method

.method public onPageSelected(I)V
  .registers 4
  .line 373
    iget-boolean v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->isScrolled:Z
    if-eqz v0, :L1
  .line 374
    iput p1, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->mTempPosition:I
  .line 375
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->isInfiniteLoop()Z
    move-result v0
    iget-object v1, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v1 }, Lcom/youth/banner/Banner;->getRealCount()I
    move-result v1
    invoke-static { v0, p1, v1 }, Lcom/youth/banner/util/BannerUtils;->getRealPosition(ZII)I
    move-result p1
  .line 376
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$000(Lcom/youth/banner/Banner;)Lcom/youth/banner/listener/OnPageChangeListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 377
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$000(Lcom/youth/banner/Banner;)Lcom/youth/banner/listener/OnPageChangeListener;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/youth/banner/listener/OnPageChangeListener;->onPageSelected(I)V
  :L0
  .line 379
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getIndicator()Lcom/youth/banner/indicator/Indicator;
    move-result-object v0
    if-eqz v0, :L1
  .line 380
    iget-object v0, p0, Lcom/youth/banner/Banner$BannerOnPageChangeCallback;->this$0:Lcom/youth/banner/Banner;
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getIndicator()Lcom/youth/banner/indicator/Indicator;
    move-result-object v0
    invoke-interface { v0, p1 }, Lcom/youth/banner/indicator/Indicator;->onPageSelected(I)V
  :L1
    return-void
.end method
