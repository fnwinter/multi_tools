.class public Lcom/previewlibrary/view/BasePhotoFragment;
.super Landroidx/fragment/app/Fragment;
.source "BasePhotoFragment.java"

.field final static synthetic $assertionsDisabled:Z = false

.field private final static KEY_DRAG:Ljava/lang/String; = "isDrag"

.field private final static KEY_PATH:Ljava/lang/String; = "key_item"

.field private final static KEY_SEN:Ljava/lang/String; = "sensitivity"

.field private final static KEY_SING_FILING:Ljava/lang/String; = "isSingleFling"

.field private final static KEY_TRANS_PHOTO:Ljava/lang/String; = "is_trans_photo"

.field public static listener:Lcom/previewlibrary/loader/VideoClickListener;

.field private beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;

.field protected btnVideo:Landroid/view/View;

.field protected imageView:Lcom/previewlibrary/wight/SmoothImageView;

.field private isTransPhoto:Z

.field protected loading:Landroid/view/View;

.field protected mySimpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;

.field protected rootView:Landroid/view/View;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 32
    invoke-direct { p0 }, Landroidx/fragment/app/Fragment;-><init>()V
    const/4 v0, 0
  .line 42
    iput-boolean v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->isTransPhoto:Z
    return-void
.end method

.method static synthetic access$000(Lcom/previewlibrary/view/BasePhotoFragment;)Lcom/previewlibrary/enitity/IThumbViewInfo;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
    return-object p0
.end method

.method public static getColorWithAlpha(FI)I
  .registers 3
    const/high16 v0, 17279
    mul-float/2addr p0, v0
    float-to-int p0, p0
    const/4 v0, 0
  .line 257
    invoke-static { v0, p0 }, Ljava/lang/Math;->max(II)I
    move-result p0
    const/16 v0, 255
    invoke-static { v0, p0 }, Ljava/lang/Math;->min(II)I
    move-result p0
    shl-int/lit8 p0, p0, 24
    const v0, 16777215
    and-int/2addr p1, v0
    add-int/2addr p0, p1
    return p0
.end method

.method public static getInstance(Ljava/lang/Class;Lcom/previewlibrary/enitity/IThumbViewInfo;ZZZF)Lcom/previewlibrary/view/BasePhotoFragment;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Lcom/previewlibrary/view/BasePhotoFragment;",
      ">;",
      "Lcom/previewlibrary/enitity/IThumbViewInfo;",
      "ZZZF)",
      "Lcom/previewlibrary/view/BasePhotoFragment;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 8
  :L0
  .line 58
    invoke-virtual { p0 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/previewlibrary/view/BasePhotoFragment;
  :L1
    goto :L3
  :L2
  .line 60
    new-instance p0, Lcom/previewlibrary/view/BasePhotoFragment;
    invoke-direct { p0 }, Lcom/previewlibrary/view/BasePhotoFragment;-><init>()V
  :L3
  .line 62
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
  .line 63
    const-string v1, "key_item"
    invoke-virtual { v0, v1, p1 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
  .line 64
    const-string p1, "is_trans_photo"
    invoke-virtual { v0, p1, p2 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
  .line 65
    const-string p1, "isSingleFling"
    invoke-virtual { v0, p1, p3 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
  .line 66
    const-string p1, "isDrag"
    invoke-virtual { v0, p1, p4 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
  .line 67
    const-string p1, "sensitivity"
    invoke-virtual { v0, p1, p5 }, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V
  .line 68
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/view/BasePhotoFragment;->setArguments(Landroid/os/Bundle;)V
    return-object p0
.end method

.method private initData()V
  .registers 6
  .line 171
    invoke-virtual { p0 }, Lcom/previewlibrary/view/BasePhotoFragment;->getArguments()Landroid/os/Bundle;
    move-result-object v0
    if-eqz v0, :L1
  .line 175
    const-string v1, "isSingleFling"
    invoke-virtual { v0, v1 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v1
  .line 177
    const-string v2, "key_item"
    invoke-virtual { v0, v2 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v2
    check-cast v2, Lcom/previewlibrary/enitity/IThumbViewInfo;
    iput-object v2, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
  .line 180
    iget-object v2, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    const-string v3, "isDrag"
    invoke-virtual { v0, v3 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result v3
    const-string v4, "sensitivity"
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F
    move-result v4
    invoke-virtual { v2, v3, v4 }, Lcom/previewlibrary/wight/SmoothImageView;->setDrag(ZF)V
  .line 181
    iget-object v2, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    iget-object v3, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
    invoke-interface { v3 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getBounds()Landroid/graphics/Rect;
    move-result-object v3
    invoke-virtual { v2, v3 }, Lcom/previewlibrary/wight/SmoothImageView;->setThumbRect(Landroid/graphics/Rect;)V
  .line 182
    iget-object v2, p0, Lcom/previewlibrary/view/BasePhotoFragment;->rootView:Landroid/view/View;
    iget-object v3, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
    invoke-interface { v3 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getUrl()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 184
    const-string v2, "is_trans_photo"
    const/4 v3, 0
    invoke-virtual { v0, v2, v3 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->isTransPhoto:Z
  .line 185
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
    invoke-interface { v0 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getUrl()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v2, ".gif"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 186
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { v0, v3 }, Lcom/previewlibrary/wight/SmoothImageView;->setZoomable(Z)V
  .line 188
    invoke-static { }, Lcom/previewlibrary/ZoomMediaLoader;->getInstance()Lcom/previewlibrary/ZoomMediaLoader;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/previewlibrary/ZoomMediaLoader;->getLoader()Lcom/previewlibrary/loader/IZoomMediaLoader;
    move-result-object v0
    iget-object v2, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
    invoke-interface { v2 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getUrl()Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    iget-object v4, p0, Lcom/previewlibrary/view/BasePhotoFragment;->mySimpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;
    invoke-interface { v0, p0, v2, v3, v4 }, Lcom/previewlibrary/loader/IZoomMediaLoader;->displayGifImage(Landroidx/fragment/app/Fragment;Ljava/lang/String;Landroid/widget/ImageView;Lcom/previewlibrary/loader/MySimpleTarget;)V
    goto :L2
  :L0
  .line 191
    invoke-static { }, Lcom/previewlibrary/ZoomMediaLoader;->getInstance()Lcom/previewlibrary/ZoomMediaLoader;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/previewlibrary/ZoomMediaLoader;->getLoader()Lcom/previewlibrary/loader/IZoomMediaLoader;
    move-result-object v0
    iget-object v2, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
    invoke-interface { v2 }, Lcom/previewlibrary/enitity/IThumbViewInfo;->getUrl()Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    iget-object v4, p0, Lcom/previewlibrary/view/BasePhotoFragment;->mySimpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;
    invoke-interface { v0, p0, v2, v3, v4 }, Lcom/previewlibrary/loader/IZoomMediaLoader;->displayImage(Landroidx/fragment/app/Fragment;Ljava/lang/String;Landroid/widget/ImageView;Lcom/previewlibrary/loader/MySimpleTarget;)V
    goto :L2
  :L1
    const/4 v1, 1
  :L2
  .line 195
    iget-boolean v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->isTransPhoto:Z
    if-nez v0, :L3
  .line 196
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->rootView:Landroid/view/View;
    const/high16 v2, -256
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackgroundColor(I)V
    goto :L4
  :L3
  .line 198
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    const v2, 1060320051
    invoke-virtual { v0, v2 }, Lcom/previewlibrary/wight/SmoothImageView;->setMinimumScale(F)V
  :L4
    if-eqz v1, :L5
  .line 201
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    new-instance v1, Lcom/previewlibrary/view/BasePhotoFragment$3;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$3;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setOnViewTapListener(Luk/co/senab2/photoview2/PhotoViewAttacher$OnViewTapListener;)V
  .line 207
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    new-instance v1, Lcom/previewlibrary/view/BasePhotoFragment$4;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$4;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setOnViewTapListener(Luk/co/senab2/photoview2/PhotoViewAttacher$OnViewTapListener;)V
    goto :L6
  :L5
  .line 216
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    new-instance v1, Lcom/previewlibrary/view/BasePhotoFragment$5;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$5;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setOnPhotoTapListener(Luk/co/senab2/photoview2/PhotoViewAttacher$OnPhotoTapListener;)V
  :L6
  .line 231
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    new-instance v1, Lcom/previewlibrary/view/BasePhotoFragment$6;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$6;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setAlphaChangeListener(Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;)V
  .line 248
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    new-instance v1, Lcom/previewlibrary/view/BasePhotoFragment$7;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$7;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setTransformOutListener(Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;)V
    return-void
.end method

.method private initView(Landroid/view/View;)V
  .registers 3
  .line 122
    sget v0, Lcom/previewlibrary/R$id;->loading:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->loading:Landroid/view/View;
  .line 123
    sget v0, Lcom/previewlibrary/R$id;->photoView:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/previewlibrary/wight/SmoothImageView;
    iput-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
  .line 124
    sget v0, Lcom/previewlibrary/R$id;->btnVideo:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
  .line 125
    sget v0, Lcom/previewlibrary/R$id;->rootView:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment;->rootView:Landroid/view/View;
    const/4 v0, 0
  .line 126
    invoke-virtual { p1, v0 }, Landroid/view/View;->setDrawingCacheEnabled(Z)V
  .line 127
    iget-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { p1, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->setDrawingCacheEnabled(Z)V
  .line 128
    iget-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    new-instance v0, Lcom/previewlibrary/view/BasePhotoFragment$1;
    invoke-direct { v0, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$1;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 142
    new-instance p1, Lcom/previewlibrary/view/BasePhotoFragment$2;
    invoke-direct { p1, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$2;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    iput-object p1, p0, Lcom/previewlibrary/view/BasePhotoFragment;->mySimpleTarget:Lcom/previewlibrary/loader/MySimpleTarget;
    return-void
.end method

.method public changeBg(I)V
  .registers 5
  .line 277
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->btnVideo:Landroid/view/View;
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->alpha(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    invoke-static { }, Lcom/previewlibrary/wight/SmoothImageView;->getDuration()I
    move-result v1
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V
  .line 278
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->rootView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method

.method public getBeanViewInfo()Lcom/previewlibrary/enitity/IThumbViewInfo;
  .registers 2
  .line 282
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->beanViewInfo:Lcom/previewlibrary/enitity/IThumbViewInfo;
    return-object v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
  .registers 5
  .line 75
    sget p3, Lcom/previewlibrary/R$layout;->fragment_image_photo_layout:I
    const/4 v0, 0
    invoke-virtual { p1, p3, p2, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public onDestroy()V
  .registers 3
  .line 107
    invoke-super { p0 }, Landroidx/fragment/app/Fragment;->onDestroy()V
  .line 108
    invoke-static { }, Lcom/previewlibrary/ZoomMediaLoader;->getInstance()Lcom/previewlibrary/ZoomMediaLoader;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/previewlibrary/ZoomMediaLoader;->getLoader()Lcom/previewlibrary/loader/IZoomMediaLoader;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/previewlibrary/view/BasePhotoFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/previewlibrary/loader/IZoomMediaLoader;->clearMemory(Landroid/content/Context;)V
  .line 109
    invoke-virtual { p0 }, Lcom/previewlibrary/view/BasePhotoFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/previewlibrary/view/BasePhotoFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
  .line 110
    sput-object v0, Lcom/previewlibrary/view/BasePhotoFragment;->listener:Lcom/previewlibrary/loader/VideoClickListener;
  :L0
    return-void
.end method

.method public onDestroyView()V
  .registers 1
  .line 96
    invoke-super { p0 }, Landroidx/fragment/app/Fragment;->onDestroyView()V
  .line 97
    invoke-virtual { p0 }, Lcom/previewlibrary/view/BasePhotoFragment;->release()V
    return-void
.end method

.method public onStop()V
  .registers 2
  .line 89
    invoke-static { }, Lcom/previewlibrary/ZoomMediaLoader;->getInstance()Lcom/previewlibrary/ZoomMediaLoader;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/previewlibrary/ZoomMediaLoader;->getLoader()Lcom/previewlibrary/loader/IZoomMediaLoader;
    move-result-object v0
    invoke-interface { v0, p0 }, Lcom/previewlibrary/loader/IZoomMediaLoader;->onStop(Landroidx/fragment/app/Fragment;)V
  .line 90
    invoke-super { p0 }, Landroidx/fragment/app/Fragment;->onStop()V
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
  .registers 3
  .line 81
    invoke-super { p0, p1, p2 }, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
  .line 82
    invoke-direct { p0, p1 }, Lcom/previewlibrary/view/BasePhotoFragment;->initView(Landroid/view/View;)V
  .line 83
    invoke-direct { p0 }, Lcom/previewlibrary/view/BasePhotoFragment;->initData()V
    return-void
.end method

.method public release()V
  .registers 2
    const/4 v0, 0
  .line 115
    iput-boolean v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->isTransPhoto:Z
    return-void
.end method

.method public setUserVisibleHint(Z)V
  .registers 2
  .line 102
    invoke-super { p0, p1 }, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V
    return-void
.end method

.method public transformIn()V
  .registers 3
  .line 263
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    new-instance v1, Lcom/previewlibrary/view/BasePhotoFragment$8;
    invoke-direct { v1, p0 }, Lcom/previewlibrary/view/BasePhotoFragment$8;-><init>(Lcom/previewlibrary/view/BasePhotoFragment;)V
    invoke-virtual { v0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->transformIn(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
    return-void
.end method

.method public transformOut(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
  .registers 3
  .line 272
    iget-object v0, p0, Lcom/previewlibrary/view/BasePhotoFragment;->imageView:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { v0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->transformOut(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
    return-void
.end method
