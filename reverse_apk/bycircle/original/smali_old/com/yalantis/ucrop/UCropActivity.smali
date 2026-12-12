.class public Lcom/yalantis/ucrop/UCropActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "UCropActivity.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/UCropActivity$GestureTypes;
  }
.end annotation

.field public final static ALL:I = 3

.field private final static CONTROLS_ANIMATION_DURATION:J = 50L

.field public final static DEFAULT_COMPRESS_FORMAT:Landroid/graphics/Bitmap$CompressFormat;

.field public final static DEFAULT_COMPRESS_QUALITY:I = 90

.field public final static NONE:I = 0

.field public final static ROTATE:I = 2

.field private final static ROTATE_WIDGET_SENSITIVITY_COEFFICIENT:I = 42

.field public final static SCALE:I = 1

.field private final static SCALE_WIDGET_SENSITIVITY_COEFFICIENT:I = 15000

.field private final static TABS_COUNT:I = 3

.field private final static TAG:Ljava/lang/String; = "UCropActivity"

.field private isForbidCropGifWebp:Z

.field private isUseCustomBitmap:Z

.field private mActiveControlsWidgetColor:I

.field private mAllowedGestures:[I

.field private mBlockingView:Landroid/view/View;

.field private mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;

.field private mCompressQuality:I

.field private mControlsTransition:Landroidx/transition/Transition;

.field private mCropAspectRatioViews:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/view/ViewGroup;",
      ">;"
    }
  .end annotation
.end field

.field private mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;

.field private mImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;

.field private mLayoutAspectRatio:Landroid/view/ViewGroup;

.field private mLayoutRotate:Landroid/view/ViewGroup;

.field private mLayoutScale:Landroid/view/ViewGroup;

.field private mLogoColor:I

.field private mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;

.field private mRootViewBackgroundColor:I

.field private mShowBottomControls:Z

.field private mShowLoader:Z

.field private final mStateClickListener:Landroid/view/View$OnClickListener;

.field private mStatusBarColor:I

.field private mTextViewRotateAngle:Landroid/widget/TextView;

.field private mTextViewScalePercent:Landroid/widget/TextView;

.field private mToolbarCancelDrawable:I

.field private mToolbarColor:I

.field private mToolbarCropDrawable:I

.field private mToolbarTitle:Ljava/lang/String;

.field private mToolbarTitleSize:I

.field private mToolbarWidgetColor:I

.field private mUCropView:Lcom/yalantis/ucrop/view/UCropView;

.field private mWrapperStateAspectRatio:Landroid/view/ViewGroup;

.field private mWrapperStateRotate:Landroid/view/ViewGroup;

.field private mWrapperStateScale:Landroid/view/ViewGroup;

.method static constructor <clinit>()V
  .registers 1
  .line 74
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    sput-object v0, Lcom/yalantis/ucrop/UCropActivity;->DEFAULT_COMPRESS_FORMAT:Landroid/graphics/Bitmap$CompressFormat;
    const/4 v0, 1
  .line 130
    invoke-static { v0 }, Landroidx/appcompat/app/AppCompatDelegate;->setCompatVectorFromResourcesEnabled(Z)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 71
    invoke-direct { p0 }, Landroidx/appcompat/app/AppCompatActivity;-><init>()V
    const/4 v0, 1
  .line 111
    iput-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowLoader:Z
  .line 119
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iput-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mCropAspectRatioViews:Ljava/util/List;
  .line 125
    sget-object v1, Lcom/yalantis/ucrop/UCropActivity;->DEFAULT_COMPRESS_FORMAT:Landroid/graphics/Bitmap$CompressFormat;
    iput-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v1, 90
  .line 126
    iput v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mCompressQuality:I
    const/4 v1, 2
    const/4 v2, 3
  .line 127
    filled-new-array { v0, v1, v2 }, [I
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mAllowedGestures:[I
  .line 407
    new-instance v0, Lcom/yalantis/ucrop/UCropActivity$1;
    invoke-direct { v0, p0 }, Lcom/yalantis/ucrop/UCropActivity$1;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
  .line 627
    new-instance v0, Lcom/yalantis/ucrop/UCropActivity$7;
    invoke-direct { v0, p0 }, Lcom/yalantis/ucrop/UCropActivity$7;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mStateClickListener:Landroid/view/View$OnClickListener;
    return-void
.end method

.method static synthetic access$000(Lcom/yalantis/ucrop/UCropActivity;F)V
  .registers 2
  .line 71
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setAngleText(F)V
    return-void
.end method

.method static synthetic access$100(Lcom/yalantis/ucrop/UCropActivity;F)V
  .registers 2
  .line 71
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setScaleText(F)V
    return-void
.end method

.method static synthetic access$200(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/UCropView;
  .registers 1
  .line 71
    iget-object p0, p0, Lcom/yalantis/ucrop/UCropActivity;->mUCropView:Lcom/yalantis/ucrop/view/UCropView;
    return-object p0
.end method

.method static synthetic access$300(Lcom/yalantis/ucrop/UCropActivity;)Landroid/view/View;
  .registers 1
  .line 71
    iget-object p0, p0, Lcom/yalantis/ucrop/UCropActivity;->mBlockingView:Landroid/view/View;
    return-object p0
.end method

.method static synthetic access$402(Lcom/yalantis/ucrop/UCropActivity;Z)Z
  .registers 2
  .line 71
    iput-boolean p1, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowLoader:Z
    return p1
.end method

.method static synthetic access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
  .registers 1
  .line 71
    iget-object p0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    return-object p0
.end method

.method static synthetic access$600(Lcom/yalantis/ucrop/UCropActivity;)Ljava/util/List;
  .registers 1
  .line 71
    iget-object p0, p0, Lcom/yalantis/ucrop/UCropActivity;->mCropAspectRatioViews:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$700(Lcom/yalantis/ucrop/UCropActivity;)V
  .registers 1
  .line 71
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->resetRotation()V
    return-void
.end method

.method static synthetic access$800(Lcom/yalantis/ucrop/UCropActivity;I)V
  .registers 2
  .line 71
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->rotateByAngle(I)V
    return-void
.end method

.method static synthetic access$900(Lcom/yalantis/ucrop/UCropActivity;I)V
  .registers 2
  .line 71
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setWidgetState(I)V
    return-void
.end method

.method private addBlockingView()V
  .registers 4
  .line 691
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mBlockingView:Landroid/view/View;
    if-nez v0, :L0
  .line 692
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p0 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mBlockingView:Landroid/view/View;
  .line 693
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, -1
    invoke-direct { v0, v1, v1 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
    const/4 v1, 3
  .line 694
    sget v2, Lcom/yalantis/ucrop/R$id;->toolbar:I
    invoke-virtual { v0, v1, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 695
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mBlockingView:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 696
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mBlockingView:Landroid/view/View;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  :L0
  .line 699
    sget v0, Lcom/yalantis/ucrop/R$id;->ucrop_photobox:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mBlockingView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method private changeSelectedTab(I)V
  .registers 6
  .line 671
    sget v0, Lcom/yalantis/ucrop/R$id;->ucrop_photobox:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mControlsTransition:Landroidx/transition/Transition;
    invoke-static { v0, v1 }, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V
  .line 673
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateScale:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->text_view_scale:I
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/yalantis/ucrop/R$id;->state_scale:I
    const/4 v2, 0
    const/16 v3, 8
    if-ne p1, v1, :L0
    move v1, v2
    goto :L1
  :L0
    move v1, v3
  :L1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 674
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateAspectRatio:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->text_view_crop:I
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/yalantis/ucrop/R$id;->state_aspect_ratio:I
    if-ne p1, v1, :L2
    move v1, v2
    goto :L3
  :L2
    move v1, v3
  :L3
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 675
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateRotate:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->text_view_rotate:I
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/yalantis/ucrop/R$id;->state_rotate:I
    if-ne p1, v1, :L4
    goto :L5
  :L4
    move v2, v3
  :L5
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method

.method private immersive()V
  .registers 5
  .line 146
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
  .line 147
    const-string v1, "com.yalantis.ucrop.isDarkStatusBarBlack"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v1
  .line 148
    sget v2, Lcom/yalantis/ucrop/R$color;->ucrop_color_statusbar:I
    invoke-static { p0, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v2
    const-string v3, "com.yalantis.ucrop.StatusBarColor"
    invoke-virtual { v0, v3, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mStatusBarColor:I
  .line 149
    invoke-static { p0, v0, v0, v1 }, Lcom/yalantis/ucrop/statusbar/ImmersiveManager;->immersiveAboveAPI23(Landroidx/appcompat/app/AppCompatActivity;IIZ)V
    return-void
.end method

.method private initiateRootViews()V
  .registers 4
  .line 391
    sget v0, Lcom/yalantis/ucrop/R$id;->ucrop:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/view/UCropView;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mUCropView:Lcom/yalantis/ucrop/view/UCropView;
  .line 392
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/UCropView;->getCropImageView()Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
  .line 393
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mUCropView:Lcom/yalantis/ucrop/view/UCropView;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/UCropView;->getOverlayView()Lcom/yalantis/ucrop/view/OverlayView;
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
  .line 395
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setTransformImageListener(Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;)V
  .line 397
    sget v0, Lcom/yalantis/ucrop/R$id;->image_view_logo:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mLogoColor:I
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 399
    sget v0, Lcom/yalantis/ucrop/R$id;->ucrop_frame:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mRootViewBackgroundColor:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 400
    iget-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowBottomControls:Z
    if-nez v0, :L0
  .line 401
    sget v0, Lcom/yalantis/ucrop/R$id;->ucrop_frame:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/4 v1, 0
  .line 402
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 403
    sget v0, Lcom/yalantis/ucrop/R$id;->ucrop_frame:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->requestLayout()V
  :L0
    return-void
.end method

.method private processOptions(Landroid/content/Intent;)V
  .registers 9
  .line 245
    const-string v0, "com.yalantis.ucrop.CompressionFormatName"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 247
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
  .line 248
    invoke-static { v0 }, Landroid/graphics/Bitmap$CompressFormat;->valueOf(Ljava/lang/String;)Landroid/graphics/Bitmap$CompressFormat;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-nez v0, :L2
  .line 250
    sget-object v0, Lcom/yalantis/ucrop/UCropActivity;->DEFAULT_COMPRESS_FORMAT:Landroid/graphics/Bitmap$CompressFormat;
  :L2
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;
  .line 252
    const-string v0, "com.yalantis.ucrop.CompressionQuality"
    const/16 v1, 90
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mCompressQuality:I
  .line 255
    const-string v0, "com.yalantis.ucrop.AllowedGestures"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I
    move-result-object v0
    if-eqz v0, :L3
  .line 256
    array-length v1, v0
    const/4 v2, 3
    if-ne v1, v2, :L3
  .line 257
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mAllowedGestures:[I
  :L3
  .line 260
    const-string v0, "com.yalantis.ucrop.CustomLoaderCropBitmap"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->isUseCustomBitmap:Z
  .line 263
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    const-string v2, "com.yalantis.ucrop.MaxBitmapSize"
    invoke-virtual { p1, v2, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setMaxBitmapSize(I)V
  .line 264
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    const-string v2, "com.yalantis.ucrop.MaxScaleMultiplier"
    const/high16 v3, 16672
    invoke-virtual { p1, v2, v3 }, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setMaxScaleMultiplier(F)V
  .line 265
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    const-string v2, "com.yalantis.ucrop.ImageToCropBoundsAnimDuration"
    const/16 v3, 500
    invoke-virtual { p1, v2, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    int-to-long v2, v2
    invoke-virtual { v0, v2, v3 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setImageToWrapCropBoundsAnimDuration(J)V
  .line 268
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    const-string v2, "com.yalantis.ucrop.FreeStyleCrop"
    invoke-virtual { p1, v2, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setFreestyleCropEnabled(Z)V
  .line 269
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    const-string v2, "com.yalantis.ucrop.DragSmoothToCenter"
    invoke-virtual { p1, v2, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setDragSmoothToCenter(Z)V
  .line 270
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_dimmed:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    const-string v3, "com.yalantis.ucrop.DimmedLayerColor"
    invoke-virtual { p1, v3, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setDimmedColor(I)V
  .line 271
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_dimmed:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    const-string v3, "com.yalantis.ucrop.CircleStrokeColor"
    invoke-virtual { p1, v3, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCircleStrokeColor(I)V
  .line 272
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    const-string v2, "com.yalantis.ucrop.CircleDimmedLayer"
    invoke-virtual { p1, v2, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCircleDimmedLayer(Z)V
  .line 274
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    const-string v2, "com.yalantis.ucrop.ShowCropFrame"
    const/4 v3, 1
    invoke-virtual { p1, v2, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setShowCropFrame(Z)V
  .line 275
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v4, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_crop_frame:I
    invoke-virtual { v2, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    const-string v4, "com.yalantis.ucrop.CropFrameColor"
    invoke-virtual { p1, v4, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCropFrameColor(I)V
  .line 276
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v4, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_frame_stoke_width:I
    invoke-virtual { v2, v4 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    const-string v4, "com.yalantis.ucrop.CropFrameStrokeWidth"
    invoke-virtual { p1, v4, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCropFrameStrokeWidth(I)V
  .line 278
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    const-string v2, "com.yalantis.ucrop.ShowCropGrid"
    invoke-virtual { p1, v2, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setShowCropGrid(Z)V
  .line 279
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    const-string v2, "com.yalantis.ucrop.CropGridRowCount"
    const/4 v3, 2
    invoke-virtual { p1, v2, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCropGridRowCount(I)V
  .line 280
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    const-string v2, "com.yalantis.ucrop.CropGridColumnCount"
    invoke-virtual { p1, v2, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCropGridColumnCount(I)V
  .line 281
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_crop_grid:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    const-string v3, "com.yalantis.ucrop.CropGridColor"
    invoke-virtual { p1, v3, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCropGridColor(I)V
  .line 282
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_grid_stoke_width:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    const-string v3, "com.yalantis.ucrop.CropGridStrokeWidth"
    invoke-virtual { p1, v3, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setCropGridStrokeWidth(I)V
  .line 283
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mOverlayView:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_grid_stoke_width:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    const-string v3, "com.yalantis.ucrop.CircleStrokeWidth"
    invoke-virtual { p1, v3, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->setDimmedStrokeWidth(I)V
  .line 285
    const-string v0, "com.yalantis.ucrop.AspectRatioX"
    const/high16 v2, -16512
    invoke-virtual { p1, v0, v2 }, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F
    move-result v0
  .line 286
    const-string v3, "com.yalantis.ucrop.AspectRatioY"
    invoke-virtual { p1, v3, v2 }, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F
    move-result v2
  .line 288
    const-string v3, "com.yalantis.ucrop.AspectRatioSelectedByDefault"
    invoke-virtual { p1, v3, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3
  .line 289
    const-string v4, "com.yalantis.ucrop.AspectRatioOptions"
    invoke-virtual { p1, v4 }, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v4
    const/4 v5, 0
    cmpl-float v6, v0, v5
    if-ltz v6, :L7
    cmpl-float v6, v2, v5
    if-ltz v6, :L7
  .line 292
    iget-object v3, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateAspectRatio:Landroid/view/ViewGroup;
    if-eqz v3, :L4
    const/16 v4, 8
  .line 293
    invoke-virtual { v3, v4 }, Landroid/view/ViewGroup;->setVisibility(I)V
  :L4
    div-float/2addr v0, v2
  .line 296
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-static { v0 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v3
    if-eqz v3, :L5
    goto :L6
  :L5
    move v5, v0
  :L6
    invoke-virtual { v2, v5 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setTargetAspectRatio(F)V
    goto :L11
  :L7
    if-eqz v4, :L10
  .line 297
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v3, v0, :L10
  .line 298
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/model/AspectRatio;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/model/AspectRatio;->getAspectRatioX()F
    move-result v0
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/yalantis/ucrop/model/AspectRatio;
    invoke-virtual { v2 }, Lcom/yalantis/ucrop/model/AspectRatio;->getAspectRatioY()F
    move-result v2
    div-float/2addr v0, v2
  .line 299
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-static { v0 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v3
    if-eqz v3, :L8
    goto :L9
  :L8
    move v5, v0
  :L9
    invoke-virtual { v2, v5 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setTargetAspectRatio(F)V
    goto :L11
  :L10
  .line 301
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { v0, v5 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setTargetAspectRatio(F)V
  :L11
  .line 305
    const-string v0, "com.yalantis.ucrop.MaxSizeX"
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
  .line 306
    const-string v2, "com.yalantis.ucrop.MaxSizeY"
    invoke-virtual { p1, v2, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p1
    if-lez v0, :L12
    if-lez p1, :L12
  .line 309
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { v1, v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setMaxResultImageSizeX(I)V
  .line 310
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { v0, p1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setMaxResultImageSizeY(I)V
  :L12
    return-void
.end method

.method private resetRotation()V
  .registers 3
  .line 618
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getCurrentAngle()F
    move-result v1
    neg-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->postRotate(F)V
  .line 619
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setImageToWrapCropBounds()V
    return-void
.end method

.method private rotateByAngle(I)V
  .registers 3
  .line 623
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->postRotate(F)V
  .line 624
    iget-object p1, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { p1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setImageToWrapCropBounds()V
    return-void
.end method

.method private setAllowedGestures(I)V
  .registers 7
  .line 680
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mAllowedGestures:[I
    aget v1, v1, p1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 3
    if-eq v1, v4, :L1
    if-ne v1, v3, :L0
    goto :L1
  :L0
    move v1, v2
    goto :L2
  :L1
    move v1, v3
  :L2
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setScaleEnabled(Z)V
  .line 681
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mAllowedGestures:[I
    aget p1, v1, p1
    if-eq p1, v4, :L3
    const/4 v1, 2
    if-ne p1, v1, :L4
  :L3
    move v2, v3
  :L4
    invoke-virtual { v0, v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setRotateEnabled(Z)V
  .line 682
    iget-object p1, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "com.yalantis.ucrop.isDragImages"
    invoke-virtual { v0, v1, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setGestureEnabled(Z)V
    return-void
.end method

.method private setAngleText(F)V
  .registers 5
  .line 594
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mTextViewRotateAngle:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 595
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v2, "%.1f\u00b0"
    invoke-static { v1, v2, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method private setAngleTextColor(I)V
  .registers 3
  .line 600
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mTextViewRotateAngle:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 601
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L0
    return-void
.end method

.method private setImageData(Landroid/content/Intent;)V
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 6
  .line 215
    const-string v0, "com.yalantis.ucrop.InputUri"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v0
    check-cast v0, Landroid/net/Uri;
  .line 216
    const-string v1, "com.yalantis.ucrop.OutputUri"
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v1
    check-cast v1, Landroid/net/Uri;
  .line 217
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->processOptions(Landroid/content/Intent;)V
    if-eqz v0, :L4
    if-eqz v1, :L4
  :L0
  .line 221
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getIntent()Landroid/content/Intent;
    move-result-object p1
    const-string v2, "com.yalantis.ucrop.CropOutputDir"
    invoke-virtual { p1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 222
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L1
    const-string v2, "file"
    invoke-virtual { v1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L1
  .line 223
    new-instance v2, Ljava/io/File;
    invoke-virtual { v1 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v2, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 224
    new-instance v1, Ljava/io/File;
    invoke-virtual { v2 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, p1, v2 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static { v1 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object v1
  :L1
  .line 226
    iget-boolean p1, p0, Lcom/yalantis/ucrop/UCropActivity;->isForbidCropGifWebp:Z
    invoke-static { p0, p1, v0, v1 }, Lcom/yalantis/ucrop/util/FileUtils;->replaceOutputUri(Landroid/content/Context;ZLandroid/net/Uri;Landroid/net/Uri;)Landroid/net/Uri;
    move-result-object p1
  .line 227
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    iget-boolean v2, p0, Lcom/yalantis/ucrop/UCropActivity;->isUseCustomBitmap:Z
    invoke-virtual { v1, v0, p1, v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setImageUri(Landroid/net/Uri;Landroid/net/Uri;Z)V
  :L2
    goto :L5
  :L3
    move-exception p1
  .line 229
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setResultError(Ljava/lang/Throwable;)V
  .line 230
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->finish()V
    goto :L5
  :L4
  .line 233
    new-instance p1, Ljava/lang/NullPointerException;
    sget v0, Lcom/yalantis/ucrop/R$string;->ucrop_error_input_data_is_absent:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setResultError(Ljava/lang/Throwable;)V
  .line 234
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->finish()V
  :L5
    return-void
.end method

.method private setInitialState()V
  .registers 2
  .line 637
    iget-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowBottomControls:Z
    if-eqz v0, :L1
  .line 638
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateAspectRatio:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L0
  .line 639
    sget v0, Lcom/yalantis/ucrop/R$id;->state_aspect_ratio:I
    invoke-direct { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->setWidgetState(I)V
    goto :L2
  :L0
  .line 641
    sget v0, Lcom/yalantis/ucrop/R$id;->state_scale:I
    invoke-direct { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->setWidgetState(I)V
    goto :L2
  :L1
    const/4 v0, 0
  .line 644
    invoke-direct { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->setAllowedGestures(I)V
  :L2
    return-void
.end method

.method private setScaleText(F)V
  .registers 5
  .line 606
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mTextViewScalePercent:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 607
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v1
    const/high16 v2, 17096
    mul-float/2addr p1, v2
    float-to-int p1, p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v2, "%d%%"
    invoke-static { v1, v2, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method private setScaleTextColor(I)V
  .registers 3
  .line 612
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mTextViewScalePercent:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 613
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L0
    return-void
.end method

.method private setStatusBarColor(I)V
  .registers 4
  .line 463
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :L0
    const/high16 v1, -32768
  .line 465
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 466
    invoke-virtual { v0, p1 }, Landroid/view/Window;->setStatusBarColor(I)V
  :L0
    return-void
.end method

.method private setWidgetState(I)V
  .registers 7
  .line 649
    iget-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowBottomControls:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 651
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateAspectRatio:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->state_aspect_ratio:I
    const/4 v2, 1
    const/4 v3, 0
    if-ne p1, v1, :L1
    move v1, v2
    goto :L2
  :L1
    move v1, v3
  :L2
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setSelected(Z)V
  .line 652
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateRotate:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->state_rotate:I
    if-ne p1, v1, :L3
    move v1, v2
    goto :L4
  :L3
    move v1, v3
  :L4
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setSelected(Z)V
  .line 653
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateScale:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->state_scale:I
    if-ne p1, v1, :L5
    move v1, v2
    goto :L6
  :L5
    move v1, v3
  :L6
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setSelected(Z)V
  .line 655
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mLayoutAspectRatio:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->state_aspect_ratio:I
    const/16 v4, 8
    if-ne p1, v1, :L7
    move v1, v3
    goto :L8
  :L7
    move v1, v4
  :L8
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 656
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mLayoutRotate:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->state_rotate:I
    if-ne p1, v1, :L9
    move v1, v3
    goto :L10
  :L9
    move v1, v4
  :L10
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 657
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mLayoutScale:Landroid/view/ViewGroup;
    sget v1, Lcom/yalantis/ucrop/R$id;->state_scale:I
    if-ne p1, v1, :L11
    move v4, v3
  :L11
    invoke-virtual { v0, v4 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 659
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->changeSelectedTab(I)V
  .line 661
    sget v0, Lcom/yalantis/ucrop/R$id;->state_scale:I
    if-ne p1, v0, :L12
  .line 662
    invoke-direct { p0, v3 }, Lcom/yalantis/ucrop/UCropActivity;->setAllowedGestures(I)V
    goto :L14
  :L12
  .line 663
    sget v0, Lcom/yalantis/ucrop/R$id;->state_rotate:I
    if-ne p1, v0, :L13
  .line 664
    invoke-direct { p0, v2 }, Lcom/yalantis/ucrop/UCropActivity;->setAllowedGestures(I)V
    goto :L14
  :L13
    const/4 p1, 2
  .line 666
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setAllowedGestures(I)V
  :L14
    return-void
.end method

.method private setupAppBar()V
  .registers 5
  .line 365
    iget v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mStatusBarColor:I
    invoke-direct { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->setStatusBarColor(I)V
  .line 367
    sget v0, Lcom/yalantis/ucrop/R$id;->toolbar:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroidx/appcompat/widget/Toolbar;
  .line 370
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarColor:I
    invoke-virtual { v0, v1 }, Landroidx/appcompat/widget/Toolbar;->setBackgroundColor(I)V
  .line 371
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarWidgetColor:I
    invoke-virtual { v0, v1 }, Landroidx/appcompat/widget/Toolbar;->setTitleTextColor(I)V
  .line 373
    sget v1, Lcom/yalantis/ucrop/R$id;->toolbar_title:I
    invoke-virtual { v0, v1 }, Landroidx/appcompat/widget/Toolbar;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 374
    iget v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarWidgetColor:I
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 375
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarTitle:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 376
    iget v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarTitleSize:I
    int-to-float v2, v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 379
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarCancelDrawable:I
    invoke-static { p0, v1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 380
    iget v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarWidgetColor:I
    sget-object v3, Landroidx/core/graphics/BlendModeCompat;->SRC_ATOP:Landroidx/core/graphics/BlendModeCompat;
    invoke-static { v2, v3 }, Landroidx/core/graphics/BlendModeColorFilterCompat;->createBlendModeColorFilterCompat(ILandroidx/core/graphics/BlendModeCompat;)Landroid/graphics/ColorFilter;
    move-result-object v2
  .line 381
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 382
    invoke-virtual { v0, v1 }, Landroidx/appcompat/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V
  .line 383
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V
  .line 384
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v1, 0
  .line 386
    invoke-virtual { v0, v1 }, Landroidx/appcompat/app/ActionBar;->setDisplayShowTitleEnabled(Z)V
  :L0
    return-void
.end method

.method private setupAspectRatioWidget(Landroid/content/Intent;)V
  .registers 11
  .line 473
    const-string v0, "com.yalantis.ucrop.AspectRatioSelectedByDefault"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
  .line 474
    const-string v2, "com.yalantis.ucrop.AspectRatioOptions"
    invoke-virtual { p1, v2 }, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object p1
    const/high16 v2, 16256
    const/4 v3, 0
    if-eqz p1, :L0
  .line 476
    invoke-virtual { p1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-eqz v4, :L1
  :L0
  .line 479
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
  .line 480
    new-instance v0, Lcom/yalantis/ucrop/model/AspectRatio;
    invoke-direct { v0, v3, v2, v2 }, Lcom/yalantis/ucrop/model/AspectRatio;-><init>(Ljava/lang/String;FF)V
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 481
    new-instance v0, Lcom/yalantis/ucrop/model/AspectRatio;
    const/high16 v4, 16512
    const/high16 v5, 16448
    invoke-direct { v0, v3, v5, v4 }, Lcom/yalantis/ucrop/model/AspectRatio;-><init>(Ljava/lang/String;FF)V
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 482
    new-instance v0, Lcom/yalantis/ucrop/model/AspectRatio;
    sget v4, Lcom/yalantis/ucrop/R$string;->ucrop_label_original:I
    invoke-virtual { p0, v4 }, Lcom/yalantis/ucrop/UCropActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v4
    const/4 v6, 0
    invoke-direct { v0, v4, v6, v6 }, Lcom/yalantis/ucrop/model/AspectRatio;-><init>(Ljava/lang/String;FF)V
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 484
    new-instance v0, Lcom/yalantis/ucrop/model/AspectRatio;
    const/high16 v4, 16384
    invoke-direct { v0, v3, v5, v4 }, Lcom/yalantis/ucrop/model/AspectRatio;-><init>(Ljava/lang/String;FF)V
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 485
    new-instance v0, Lcom/yalantis/ucrop/model/AspectRatio;
    const/high16 v4, 16768
    const/high16 v5, 16656
    invoke-direct { v0, v3, v4, v5 }, Lcom/yalantis/ucrop/model/AspectRatio;-><init>(Ljava/lang/String;FF)V
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    const/4 v0, 2
  :L1
  .line 488
    sget v4, Lcom/yalantis/ucrop/R$id;->layout_aspect_ratio:I
    invoke-virtual { p0, v4 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/LinearLayout;
  .line 492
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -1
    invoke-direct { v5, v1, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 493
    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 494
    invoke-virtual { p1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/yalantis/ucrop/model/AspectRatio;
  .line 495
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v6
    sget v7, Lcom/yalantis/ucrop/R$layout;->ucrop_aspect_ratio:I
    invoke-virtual { v6, v7, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v6
    check-cast v6, Landroid/widget/FrameLayout;
  .line 496
    invoke-virtual { v6, v5 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 497
    invoke-virtual { v6, v1 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v7
    check-cast v7, Lcom/yalantis/ucrop/view/widget/AspectRatioTextView;
  .line 498
    iget v8, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-virtual { v7, v8 }, Lcom/yalantis/ucrop/view/widget/AspectRatioTextView;->setActiveColor(I)V
  .line 499
    invoke-virtual { v7, v2 }, Lcom/yalantis/ucrop/view/widget/AspectRatioTextView;->setAspectRatio(Lcom/yalantis/ucrop/model/AspectRatio;)V
  .line 501
    invoke-virtual { v4, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 502
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mCropAspectRatioViews:Ljava/util/List;
    invoke-interface { v2, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 505
    iget-object p1, p0, Lcom/yalantis/ucrop/UCropActivity;->mCropAspectRatioViews:Ljava/util/List;
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/ViewGroup;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->setSelected(Z)V
  .line 507
    iget-object p1, p0, Lcom/yalantis/ucrop/UCropActivity;->mCropAspectRatioViews:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 508
    new-instance v1, Lcom/yalantis/ucrop/UCropActivity$2;
    invoke-direct { v1, p0 }, Lcom/yalantis/ucrop/UCropActivity$2;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L4
  :L5
    return-void
.end method

.method private setupRotateWidget()V
  .registers 3
  .line 525
    sget v0, Lcom/yalantis/ucrop/R$id;->text_view_rotate:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mTextViewRotateAngle:Landroid/widget/TextView;
  .line 526
    sget v0, Lcom/yalantis/ucrop/R$id;->rotate_scroll_wheel:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;
    new-instance v1, Lcom/yalantis/ucrop/UCropActivity$3;
    invoke-direct { v1, p0 }, Lcom/yalantis/ucrop/UCropActivity$3;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
  .line 527
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;->setScrollingListener(Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView$ScrollingListener;)V
  .line 544
    sget v0, Lcom/yalantis/ucrop/R$id;->rotate_scroll_wheel:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;->setMiddleLineColor(I)V
  .line 547
    sget v0, Lcom/yalantis/ucrop/R$id;->wrapper_reset_rotate:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/yalantis/ucrop/UCropActivity$4;
    invoke-direct { v1, p0 }, Lcom/yalantis/ucrop/UCropActivity$4;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 553
    sget v0, Lcom/yalantis/ucrop/R$id;->wrapper_rotate_by_angle:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/yalantis/ucrop/UCropActivity$5;
    invoke-direct { v1, p0 }, Lcom/yalantis/ucrop/UCropActivity$5;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 560
    iget v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-direct { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->setAngleTextColor(I)V
    return-void
.end method

.method private setupScaleWidget()V
  .registers 3
  .line 564
    sget v0, Lcom/yalantis/ucrop/R$id;->text_view_scale:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mTextViewScalePercent:Landroid/widget/TextView;
  .line 565
    sget v0, Lcom/yalantis/ucrop/R$id;->scale_scroll_wheel:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;
    new-instance v1, Lcom/yalantis/ucrop/UCropActivity$6;
    invoke-direct { v1, p0 }, Lcom/yalantis/ucrop/UCropActivity$6;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
  .line 566
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;->setScrollingListener(Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView$ScrollingListener;)V
  .line 588
    sget v0, Lcom/yalantis/ucrop/R$id;->scale_scroll_wheel:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-virtual { v0, v1 }, Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView;->setMiddleLineColor(I)V
  .line 590
    iget v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-direct { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->setScaleTextColor(I)V
    return-void
.end method

.method private setupStatesWrapper()V
  .registers 7
  .line 445
    sget v0, Lcom/yalantis/ucrop/R$id;->image_view_state_scale:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 446
    sget v1, Lcom/yalantis/ucrop/R$id;->image_view_state_rotate:I
    invoke-virtual { p0, v1 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
  .line 447
    sget v2, Lcom/yalantis/ucrop/R$id;->image_view_state_aspect_ratio:I
    invoke-virtual { p0, v2 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
  .line 449
    new-instance v3, Lcom/yalantis/ucrop/util/SelectedStateListDrawable;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    iget v5, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-direct { v3, v4, v5 }, Lcom/yalantis/ucrop/util/SelectedStateListDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 450
    new-instance v0, Lcom/yalantis/ucrop/util/SelectedStateListDrawable;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    iget v4, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-direct { v0, v3, v4 }, Lcom/yalantis/ucrop/util/SelectedStateListDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 451
    new-instance v0, Lcom/yalantis/ucrop/util/SelectedStateListDrawable;
    invoke-virtual { v2 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iget v3, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
    invoke-direct { v0, v1, v3 }, Lcom/yalantis/ucrop/util/SelectedStateListDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private setupViews(Landroid/content/Intent;)V
  .registers 6
  .line 315
    const-string v0, "com.yalantis.ucrop.ForbidCropGifWebp"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->isForbidCropGifWebp:Z
  .line 316
    sget v0, Lcom/yalantis/ucrop/R$color;->ucrop_color_statusbar:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    const-string v2, "com.yalantis.ucrop.StatusBarColor"
    invoke-virtual { p1, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mStatusBarColor:I
  .line 317
    sget v0, Lcom/yalantis/ucrop/R$color;->ucrop_color_toolbar:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    const-string v2, "com.yalantis.ucrop.ToolbarColor"
    invoke-virtual { p1, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarColor:I
  .line 318
    sget v0, Lcom/yalantis/ucrop/R$color;->ucrop_color_active_controls_color:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    const-string v2, "com.yalantis.ucrop.UcropColorControlsWidgetActive"
    invoke-virtual { p1, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mActiveControlsWidgetColor:I
  .line 320
    sget v0, Lcom/yalantis/ucrop/R$color;->ucrop_color_toolbar_widget:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    const-string v2, "com.yalantis.ucrop.UcropToolbarWidgetColor"
    invoke-virtual { p1, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarWidgetColor:I
  .line 321
    const-string v0, "com.yalantis.ucrop.UcropToolbarCancelDrawable"
    sget v2, Lcom/yalantis/ucrop/R$drawable;->ucrop_ic_cross:I
    invoke-virtual { p1, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarCancelDrawable:I
  .line 322
    const-string v0, "com.yalantis.ucrop.UcropToolbarCropDrawable"
    sget v2, Lcom/yalantis/ucrop/R$drawable;->ucrop_ic_done:I
    invoke-virtual { p1, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarCropDrawable:I
  .line 323
    const-string v0, "com.yalantis.ucrop.UcropToolbarTitleText"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarTitle:Ljava/lang/String;
  .line 324
    const-string v0, "com.yalantis.ucrop.UcropToolbarTitleTextSize"
    const/16 v2, 18
    invoke-virtual { p1, v0, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarTitleSize:I
  .line 325
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarTitle:Ljava/lang/String;
    if-eqz v0, :L0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v2, Lcom/yalantis/ucrop/R$string;->ucrop_label_edit_photo:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
  :L1
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarTitle:Ljava/lang/String;
  .line 326
    sget v0, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_logo:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    const-string v2, "com.yalantis.ucrop.UcropLogoColor"
    invoke-virtual { p1, v2, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mLogoColor:I
  .line 327
    const-string v0, "com.yalantis.ucrop.HideBottomControls"
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    const/4 v2, 1
    xor-int/2addr v0, v2
    iput-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowBottomControls:Z
  .line 328
    sget v0, Lcom/yalantis/ucrop/R$color;->ucrop_color_crop_background:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    const-string v3, "com.yalantis.ucrop.UcropRootViewBackgroundColor"
    invoke-virtual { p1, v3, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mRootViewBackgroundColor:I
  .line 330
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->setupAppBar()V
  .line 331
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->initiateRootViews()V
  .line 333
    iget-boolean v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowBottomControls:Z
    if-eqz v0, :L2
  .line 335
    sget v0, Lcom/yalantis/ucrop/R$id;->ucrop_photobox:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 336
    sget v3, Lcom/yalantis/ucrop/R$id;->controls_wrapper:I
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 337
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 338
    invoke-static { p0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v1
    sget v3, Lcom/yalantis/ucrop/R$layout;->ucrop_controls:I
    invoke-virtual { v1, v3, v0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  .line 340
    new-instance v0, Landroidx/transition/AutoTransition;
    invoke-direct { v0 }, Landroidx/transition/AutoTransition;-><init>()V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mControlsTransition:Landroidx/transition/Transition;
    const-wide/16 v1, 50
  .line 341
    invoke-virtual { v0, v1, v2 }, Landroidx/transition/Transition;->setDuration(J)Landroidx/transition/Transition;
  .line 343
    sget v0, Lcom/yalantis/ucrop/R$id;->state_aspect_ratio:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateAspectRatio:Landroid/view/ViewGroup;
  .line 344
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mStateClickListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 345
    sget v0, Lcom/yalantis/ucrop/R$id;->state_rotate:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateRotate:Landroid/view/ViewGroup;
  .line 346
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mStateClickListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 347
    sget v0, Lcom/yalantis/ucrop/R$id;->state_scale:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mWrapperStateScale:Landroid/view/ViewGroup;
  .line 348
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mStateClickListener:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 350
    sget v0, Lcom/yalantis/ucrop/R$id;->layout_aspect_ratio:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mLayoutAspectRatio:Landroid/view/ViewGroup;
  .line 351
    sget v0, Lcom/yalantis/ucrop/R$id;->layout_rotate_wheel:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mLayoutRotate:Landroid/view/ViewGroup;
  .line 352
    sget v0, Lcom/yalantis/ucrop/R$id;->layout_scale_wheel:I
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/UCropActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mLayoutScale:Landroid/view/ViewGroup;
  .line 354
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setupAspectRatioWidget(Landroid/content/Intent;)V
  .line 355
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->setupRotateWidget()V
  .line 356
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->setupScaleWidget()V
  .line 357
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->setupStatesWrapper()V
  :L2
    return-void
.end method

.method protected cropAndSaveImage()V
  .registers 5
  .line 703
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mBlockingView:Landroid/view/View;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  .line 704
    iput-boolean v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowLoader:Z
  .line 705
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->supportInvalidateOptionsMenu()V
  .line 707
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;
    iget v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mCompressQuality:I
    new-instance v3, Lcom/yalantis/ucrop/UCropActivity$8;
    invoke-direct { v3, p0 }, Lcom/yalantis/ucrop/UCropActivity$8;-><init>(Lcom/yalantis/ucrop/UCropActivity;)V
    invoke-virtual { v0, v1, v2, v3 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->cropAndSaveImage(Landroid/graphics/Bitmap$CompressFormat;ILcom/yalantis/ucrop/callback/BitmapCropCallback;)V
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
  .registers 2
  .line 135
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V
  .line 136
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->immersive()V
  .line 137
    sget p1, Lcom/yalantis/ucrop/R$layout;->ucrop_activity_photobox:I
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setContentView(I)V
  .line 138
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getIntent()Landroid/content/Intent;
    move-result-object p1
  .line 139
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setupViews(Landroid/content/Intent;)V
  .line 140
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setImageData(Landroid/content/Intent;)V
  .line 141
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->setInitialState()V
  .line 142
    invoke-direct { p0 }, Lcom/yalantis/ucrop/UCropActivity;->addBlockingView()V
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
  .catch Ljava/lang/IllegalStateException; { :L0 .. :L1 } :L2
  .registers 6
  .line 154
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getMenuInflater()Landroid/view/MenuInflater;
    move-result-object v0
    sget v1, Lcom/yalantis/ucrop/R$menu;->ucrop_menu_activity:I
    invoke-virtual { v0, v1, p1 }, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V
  .line 158
    sget v0, Lcom/yalantis/ucrop/R$id;->menu_loader:I
    invoke-interface { p1, v0 }, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;
    move-result-object v0
  .line 159
    invoke-interface { v0 }, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :L4
  :L0
  .line 162
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
  .line 163
    iget v2, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarWidgetColor:I
    sget-object v3, Landroidx/core/graphics/BlendModeCompat;->SRC_ATOP:Landroidx/core/graphics/BlendModeCompat;
    invoke-static { v2, v3 }, Landroidx/core/graphics/BlendModeColorFilterCompat;->createBlendModeColorFilterCompat(ILandroidx/core/graphics/BlendModeCompat;)Landroid/graphics/ColorFilter;
    move-result-object v2
  .line 164
    invoke-virtual { v1, v2 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 165
    invoke-interface { v0, v1 }, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;
  :L1
    goto :L3
  :L2
    move-exception v1
  .line 167
    invoke-virtual { v1 }, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;
    move-result-object v1
    sget v2, Lcom/yalantis/ucrop/R$string;->ucrop_mutate_exception_hint:I
    invoke-virtual { p0, v2 }, Lcom/yalantis/ucrop/UCropActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "%s - %s"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "UCropActivity"
    invoke-static { v2, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L3
  .line 169
    invoke-interface { v0 }, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/Animatable;
    invoke-interface { v0 }, Landroid/graphics/drawable/Animatable;->start()V
  :L4
  .line 172
    sget v0, Lcom/yalantis/ucrop/R$id;->menu_crop:I
    invoke-interface { p1, v0 }, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;
    move-result-object p1
  .line 173
    iget v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarCropDrawable:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L5
  .line 175
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
  .line 176
    iget v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mToolbarWidgetColor:I
    sget-object v2, Landroidx/core/graphics/BlendModeCompat;->SRC_ATOP:Landroidx/core/graphics/BlendModeCompat;
    invoke-static { v1, v2 }, Landroidx/core/graphics/BlendModeColorFilterCompat;->createBlendModeColorFilterCompat(ILandroidx/core/graphics/BlendModeCompat;)Landroid/graphics/ColorFilter;
    move-result-object v1
  .line 177
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 178
    invoke-interface { p1, v0 }, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;
  :L5
    const/4 p1, 1
    return p1
.end method

.method protected onDestroy()V
  .registers 1
  .line 742
    invoke-static { }, Lcom/yalantis/ucrop/UCropDevelopConfig;->destroy()V
  .line 743
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
  .registers 5
  .line 193
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    sget v1, Lcom/yalantis/ucrop/R$id;->menu_crop:I
    const/4 v2, 1
    if-ne v0, v1, :L0
  .line 194
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->cropAndSaveImage()V
    return v2
  :L0
  .line 196
    invoke-interface { p1 }, Landroid/view/MenuItem;->getItemId()I
    move-result v0
    const v1, 16908332
    if-ne v0, v1, :L1
  .line 197
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->onBackPressed()V
    return v2
  :L1
  .line 200
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
    move-result p1
    return p1
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
  .registers 4
  .line 186
    sget v0, Lcom/yalantis/ucrop/R$id;->menu_crop:I
    invoke-interface { p1, v0 }, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;
    move-result-object v0
    iget-boolean v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowLoader:Z
    xor-int/lit8 v1, v1, 1
    invoke-interface { v0, v1 }, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;
  .line 187
    sget v0, Lcom/yalantis/ucrop/R$id;->menu_loader:I
    invoke-interface { p1, v0 }, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;
    move-result-object v0
    iget-boolean v1, p0, Lcom/yalantis/ucrop/UCropActivity;->mShowLoader:Z
    invoke-interface { v0, v1 }, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;
  .line 188
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z
    move-result p1
    return p1
.end method

.method protected onStop()V
  .registers 2
  .line 205
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatActivity;->onStop()V
  .line 206
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity;->mGestureCropImageView:Lcom/yalantis/ucrop/view/GestureCropImageView;
    if-eqz v0, :L0
  .line 207
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->cancelAllAnimations()V
  :L0
    return-void
.end method

.method protected setResultError(Ljava/lang/Throwable;)V
  .registers 4
  .line 737
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0 }, Landroid/content/Intent;-><init>()V
    const-string v1, "com.yalantis.ucrop.Error"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;
    move-result-object p1
    const/16 v0, 96
    invoke-virtual { p0, v0, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setResult(ILandroid/content/Intent;)V
    return-void
.end method

.method protected setResultUri(Landroid/net/Uri;FIIII)V
  .registers 10
  .line 724
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCropActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "com.yalantis.ucrop.InputUri"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v0
    check-cast v0, Landroid/net/Uri;
  .line 725
    new-instance v1, Landroid/content/Intent;
    invoke-direct { v1 }, Landroid/content/Intent;-><init>()V
    const-string v2, "com.yalantis.ucrop.OutputUri"
  .line 726
    invoke-virtual { v1, v2, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
    move-result-object p1
    const-string v1, "com.yalantis.ucrop.CropAspectRatio"
  .line 727
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;
    move-result-object p1
    const-string p2, "com.yalantis.ucrop.ImageWidth"
  .line 728
    invoke-virtual { p1, p2, p5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
    const-string p2, "com.yalantis.ucrop.ImageHeight"
  .line 729
    invoke-virtual { p1, p2, p6 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
    const-string p2, "com.yalantis.ucrop.OffsetX"
  .line 730
    invoke-virtual { p1, p2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
    const-string p2, "com.yalantis.ucrop.OffsetY"
  .line 731
    invoke-virtual { p1, p2, p4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
    const-string p2, "com.yalantis.ucrop.CropInputOriginal"
  .line 732
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->getInputPath(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p1, p2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
    const/4 p2, -1
  .line 725
    invoke-virtual { p0, p2, p1 }, Lcom/yalantis/ucrop/UCropActivity;->setResult(ILandroid/content/Intent;)V
    return-void
.end method
