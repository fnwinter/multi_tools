.class public Lcom/king/camera/scan/config/AdaptiveCameraConfig;
.super Lcom/king/camera/scan/config/CameraConfig;
.source "AdaptiveCameraConfig.java"

.field private final static IMAGE_QUALITY_1080P:I = 1080

.field private final static IMAGE_QUALITY_1440P:I = 1440

.field private final static IMAGE_QUALITY_480P:I = 480

.field private final static IMAGE_QUALITY_720P:I = 720

.field private mAnalysisQuality:I

.field private mAnalysisTargetSize:Landroid/util/Size;

.field private mAspectRatioStrategy:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;

.field private mPreviewQuality:I

.field private mPreviewTargetSize:Landroid/util/Size;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 60
    invoke-direct { p0 }, Lcom/king/camera/scan/config/CameraConfig;-><init>()V
  .line 61
    invoke-direct { p0, p1 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->initAdaptiveCameraConfig(Landroid/content/Context;)V
    return-void
.end method

.method private createAnalysisResolutionSelector()Landroidx/camera/core/resolutionselector/ResolutionSelector;
  .registers 5
  .line 174
    new-instance v0, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    invoke-direct { v0 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;-><init>()V
    iget-object v1, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAspectRatioStrategy:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
  .line 175
    invoke-virtual { v0, v1 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setAspectRatioStrategy(Landroidx/camera/core/resolutionselector/AspectRatioStrategy;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    move-result-object v0
    new-instance v1, Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    iget-object v2, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisTargetSize:Landroid/util/Size;
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Landroidx/camera/core/resolutionselector/ResolutionStrategy;-><init>(Landroid/util/Size;I)V
  .line 176
    invoke-virtual { v0, v1 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setResolutionStrategy(Landroidx/camera/core/resolutionselector/ResolutionStrategy;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    move-result-object v0
    new-instance v1, Lcom/king/camera/scan/config/AdaptiveCameraConfig$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig$$ExternalSyntheticLambda0;-><init>(Lcom/king/camera/scan/config/AdaptiveCameraConfig;)V
  .line 177
    invoke-virtual { v0, v1 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setResolutionFilter(Landroidx/camera/core/resolutionselector/ResolutionFilter;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    move-result-object v0
  .line 188
    invoke-virtual { v0 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->build()Landroidx/camera/core/resolutionselector/ResolutionSelector;
    move-result-object v0
    return-object v0
.end method

.method private createPreviewResolutionSelector()Landroidx/camera/core/resolutionselector/ResolutionSelector;
  .registers 5
  .line 151
    new-instance v0, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    invoke-direct { v0 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;-><init>()V
    iget-object v1, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAspectRatioStrategy:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
  .line 152
    invoke-virtual { v0, v1 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setAspectRatioStrategy(Landroidx/camera/core/resolutionselector/AspectRatioStrategy;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    move-result-object v0
    new-instance v1, Landroidx/camera/core/resolutionselector/ResolutionStrategy;
    iget-object v2, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewTargetSize:Landroid/util/Size;
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Landroidx/camera/core/resolutionselector/ResolutionStrategy;-><init>(Landroid/util/Size;I)V
  .line 153
    invoke-virtual { v0, v1 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setResolutionStrategy(Landroidx/camera/core/resolutionselector/ResolutionStrategy;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    move-result-object v0
    new-instance v1, Lcom/king/camera/scan/config/AdaptiveCameraConfig$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig$$ExternalSyntheticLambda1;-><init>(Lcom/king/camera/scan/config/AdaptiveCameraConfig;)V
  .line 154
    invoke-virtual { v0, v1 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->setResolutionFilter(Landroidx/camera/core/resolutionselector/ResolutionFilter;)Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;
    move-result-object v0
  .line 165
    invoke-virtual { v0 }, Landroidx/camera/core/resolutionselector/ResolutionSelector$Builder;->build()Landroidx/camera/core/resolutionselector/ResolutionSelector;
    move-result-object v0
    return-object v0
.end method

.method private initAdaptiveCameraConfig(Landroid/content/Context;)V
  .registers 12
  .line 70
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
  .line 71
    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I
  .line 72
    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I
  .line 73
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "displayMetrics: %dx%d"
    invoke-static { v2, v1 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 74
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Runtime;->availableProcessors()I
    move-result v1
  .line 75
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "processors: %d"
    invoke-static { v3, v2 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    const/16 v2, 480
    const/16 v3, 8
    const/16 v4, 1440
    const v5, 1071877689
    const v6, 1068149419
    const/16 v7, 720
    const/16 v8, 1080
    if-ge v0, p1, :L7
    int-to-float p1, p1
    int-to-float v9, v0
    div-float/2addr p1, v9
    sub-float v6, p1, v6
  .line 78
    invoke-static { v6 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    sub-float v5, p1, v5
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpg-float v5, v6, v5
    if-gez v5, :L0
  .line 79
    sget-object v5, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->RATIO_4_3_FALLBACK_AUTO_STRATEGY:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    iput-object v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAspectRatioStrategy:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    goto :L1
  :L0
  .line 81
    sget-object v5, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->RATIO_16_9_FALLBACK_AUTO_STRATEGY:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    iput-object v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAspectRatioStrategy:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
  :L1
    if-lt v0, v8, :L2
  .line 85
    iput v8, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
    goto :L3
  :L2
  .line 87
    invoke-static { v0, v7 }, Ljava/lang/Math;->max(II)I
    move-result v5
    iput v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
  :L3
  .line 89
    new-instance v5, Landroid/util/Size;
    iget v6, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
    int-to-float v9, v6
    mul-float/2addr v9, p1
    invoke-static { v9 }, Ljava/lang/Math;->round(F)I
    move-result v9
    invoke-direct { v5, v6, v9 }, Landroid/util/Size;-><init>(II)V
    iput-object v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewTargetSize:Landroid/util/Size;
    if-lt v0, v4, :L4
    if-lt v1, v3, :L4
  .line 92
    iput v8, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    goto :L6
  :L4
    if-le v0, v7, :L5
  .line 94
    iput v7, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    goto :L6
  :L5
  .line 96
    iput v2, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
  :L6
  .line 98
    new-instance v0, Landroid/util/Size;
    iget v1, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    int-to-float v2, v1
    mul-float/2addr v2, p1
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result p1
    invoke-direct { v0, v1, p1 }, Landroid/util/Size;-><init>(II)V
    iput-object v0, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisTargetSize:Landroid/util/Size;
    goto :L15
  :L7
    int-to-float v0, v0
    int-to-float v9, p1
    div-float/2addr v0, v9
    sub-float v6, v0, v6
  .line 101
    invoke-static { v6 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    sub-float v5, v0, v5
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpg-float v5, v6, v5
    if-gez v5, :L8
  .line 102
    sget-object v5, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->RATIO_4_3_FALLBACK_AUTO_STRATEGY:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    iput-object v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAspectRatioStrategy:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    goto :L9
  :L8
  .line 104
    sget-object v5, Landroidx/camera/core/resolutionselector/AspectRatioStrategy;->RATIO_16_9_FALLBACK_AUTO_STRATEGY:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
    iput-object v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAspectRatioStrategy:Landroidx/camera/core/resolutionselector/AspectRatioStrategy;
  :L9
    if-lt p1, v8, :L10
  .line 108
    iput v8, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
    goto :L11
  :L10
  .line 110
    invoke-static { p1, v7 }, Ljava/lang/Math;->max(II)I
    move-result v5
    iput v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
  :L11
  .line 112
    new-instance v5, Landroid/util/Size;
    iget v6, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
    int-to-float v6, v6
    mul-float/2addr v6, v0
    invoke-static { v6 }, Ljava/lang/Math;->round(F)I
    move-result v6
    iget v9, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
    invoke-direct { v5, v6, v9 }, Landroid/util/Size;-><init>(II)V
    iput-object v5, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewTargetSize:Landroid/util/Size;
    if-lt p1, v4, :L12
    if-lt v1, v3, :L12
  .line 115
    iput v8, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    goto :L14
  :L12
    if-le p1, v7, :L13
  .line 117
    iput v7, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    goto :L14
  :L13
  .line 119
    iput v2, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
  :L14
  .line 121
    new-instance p1, Landroid/util/Size;
    iget v1, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    int-to-float v1, v1
    mul-float/2addr v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iget v1, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    invoke-direct { p1, v0, v1 }, Landroid/util/Size;-><init>(II)V
    iput-object p1, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisTargetSize:Landroid/util/Size;
  :L15
    return-void
.end method

.method synthetic lambda$createAnalysisResolutionSelector$1$com\u002dking\u002dcamera\u002dscan\u002dconfig\u002dAdaptiveCameraConfig(Ljava/util/List;I)Ljava/util/List;
  .registers 6
  .line 178
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "ImageAnalysis supportedSizes: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    const/4 v0, 0
    new-array v0, v0, [Ljava/lang/Object;
    invoke-static { p2, v0 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 179
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2 }, Ljava/util/ArrayList;-><init>()V
  .line 180
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/util/Size;
  .line 181
    invoke-virtual { v0 }, Landroid/util/Size;->getWidth()I
    move-result v1
    invoke-virtual { v0 }, Landroid/util/Size;->getHeight()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 182
    iget v2, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mAnalysisQuality:I
    if-gt v1, v2, :L0
  .line 183
    invoke-interface { p2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-object p2
.end method

.method synthetic lambda$createPreviewResolutionSelector$0$com\u002dking\u002dcamera\u002dscan\u002dconfig\u002dAdaptiveCameraConfig(Ljava/util/List;I)Ljava/util/List;
  .registers 6
  .line 155
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Preview supportedSizes: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    const/4 v0, 0
    new-array v0, v0, [Ljava/lang/Object;
    invoke-static { p2, v0 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 156
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2 }, Ljava/util/ArrayList;-><init>()V
  .line 157
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/util/Size;
  .line 158
    invoke-virtual { v0 }, Landroid/util/Size;->getWidth()I
    move-result v1
    invoke-virtual { v0 }, Landroid/util/Size;->getHeight()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 159
    iget v2, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->mPreviewQuality:I
    if-gt v1, v2, :L0
  .line 160
    invoke-interface { p2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-object p2
.end method

.method public options(Landroidx/camera/core/CameraSelector$Builder;)Landroidx/camera/core/CameraSelector;
  .registers 2
  .line 128
    invoke-super { p0, p1 }, Lcom/king/camera/scan/config/CameraConfig;->options(Landroidx/camera/core/CameraSelector$Builder;)Landroidx/camera/core/CameraSelector;
    move-result-object p1
    return-object p1
.end method

.method public options(Landroidx/camera/core/ImageAnalysis$Builder;)Landroidx/camera/core/ImageAnalysis;
  .registers 3
  .line 141
    invoke-direct { p0 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->createAnalysisResolutionSelector()Landroidx/camera/core/resolutionselector/ResolutionSelector;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/camera/core/ImageAnalysis$Builder;->setResolutionSelector(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/ImageAnalysis$Builder;
  .line 142
    invoke-super { p0, p1 }, Lcom/king/camera/scan/config/CameraConfig;->options(Landroidx/camera/core/ImageAnalysis$Builder;)Landroidx/camera/core/ImageAnalysis;
    move-result-object p1
    return-object p1
.end method

.method public options(Landroidx/camera/core/Preview$Builder;)Landroidx/camera/core/Preview;
  .registers 3
  .line 134
    invoke-direct { p0 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->createPreviewResolutionSelector()Landroidx/camera/core/resolutionselector/ResolutionSelector;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/camera/core/Preview$Builder;->setResolutionSelector(Landroidx/camera/core/resolutionselector/ResolutionSelector;)Landroidx/camera/core/Preview$Builder;
  .line 135
    invoke-super { p0, p1 }, Lcom/king/camera/scan/config/CameraConfig;->options(Landroidx/camera/core/Preview$Builder;)Landroidx/camera/core/Preview;
    move-result-object p1
    return-object p1
.end method
