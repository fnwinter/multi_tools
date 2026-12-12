.class public Lcom/yalantis/ucrop/UCrop;
.super Ljava/lang/Object;
.source "UCrop.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/UCrop$Options;
  }
.end annotation

.field public final static EXTRA_ASPECT_RATIO_X:Ljava/lang/String; = "com.yalantis.ucrop.AspectRatioX"

.field public final static EXTRA_ASPECT_RATIO_Y:Ljava/lang/String; = "com.yalantis.ucrop.AspectRatioY"

.field public final static EXTRA_CROP_INPUT_ORIGINAL:Ljava/lang/String; = "com.yalantis.ucrop.CropInputOriginal"

.field public final static EXTRA_CROP_TOTAL_DATA_SOURCE:Ljava/lang/String; = "com.yalantis.ucrop.CropTotalDataSource"

.field public final static EXTRA_ERROR:Ljava/lang/String; = "com.yalantis.ucrop.Error"

.field public final static EXTRA_INPUT_URI:Ljava/lang/String; = "com.yalantis.ucrop.InputUri"

.field public final static EXTRA_MAX_SIZE_X:Ljava/lang/String; = "com.yalantis.ucrop.MaxSizeX"

.field public final static EXTRA_MAX_SIZE_Y:Ljava/lang/String; = "com.yalantis.ucrop.MaxSizeY"

.field public final static EXTRA_OUTPUT_CROP_ASPECT_RATIO:Ljava/lang/String; = "com.yalantis.ucrop.CropAspectRatio"

.field public final static EXTRA_OUTPUT_IMAGE_HEIGHT:Ljava/lang/String; = "com.yalantis.ucrop.ImageHeight"

.field public final static EXTRA_OUTPUT_IMAGE_WIDTH:Ljava/lang/String; = "com.yalantis.ucrop.ImageWidth"

.field public final static EXTRA_OUTPUT_OFFSET_X:Ljava/lang/String; = "com.yalantis.ucrop.OffsetX"

.field public final static EXTRA_OUTPUT_OFFSET_Y:Ljava/lang/String; = "com.yalantis.ucrop.OffsetY"

.field public final static EXTRA_OUTPUT_URI:Ljava/lang/String; = "com.yalantis.ucrop.OutputUri"

.field private final static EXTRA_PREFIX:Ljava/lang/String; = "com.yalantis.ucrop"

.field public final static MIN_SIZE:I = 10

.field public final static REQUEST_CROP:I = 69

.field public final static RESULT_ERROR:I = 96

.field private mCropIntent:Landroid/content/Intent;

.field private mCropOptionsBundle:Landroid/os/Bundle;

.method private constructor <init>(Landroid/net/Uri;Landroid/net/Uri;)V
  .registers 5
  .line 91
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 92
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0 }, Landroid/content/Intent;-><init>()V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropIntent:Landroid/content/Intent;
  .line 93
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
  .line 94
    const-string v1, "com.yalantis.ucrop.InputUri"
    invoke-virtual { v0, v1, p1 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
  .line 95
    iget-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v0, "com.yalantis.ucrop.OutputUri"
    invoke-virtual { p1, v0, p2 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    return-void
.end method

.method private constructor <init>(Landroid/net/Uri;Landroid/net/Uri;Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/net/Uri;",
      "Landroid/net/Uri;",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 105
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 106
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0 }, Landroid/content/Intent;-><init>()V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropIntent:Landroid/content/Intent;
  .line 107
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
    iput-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
  .line 108
    const-string v1, "com.yalantis.ucrop.InputUri"
    invoke-virtual { v0, v1, p1 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
  .line 109
    iget-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v0, "com.yalantis.ucrop.OutputUri"
    invoke-virtual { p1, v0, p2 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
  .line 110
    iget-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string p2, "com.yalantis.ucrop.CropTotalDataSource"
    invoke-virtual { p1, p2, p3 }, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V
    return-void
.end method

.method public static getError(Landroid/content/Intent;)Ljava/lang/Throwable;
  .registers 2
  .line 320
    const-string v0, "com.yalantis.ucrop.Error"
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;
    move-result-object p0
    check-cast p0, Ljava/lang/Throwable;
    return-object p0
.end method

.method public static getOutput(Landroid/content/Intent;)Landroid/net/Uri;
  .registers 2
  .line 263
    const-string v0, "com.yalantis.ucrop.OutputUri"
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object p0
    check-cast p0, Landroid/net/Uri;
    return-object p0
.end method

.method public static getOutputCropAspectRatio(Landroid/content/Intent;)F
  .registers 3
  .line 291
    const-string v0, "com.yalantis.ucrop.CropAspectRatio"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F
    move-result p0
    return p0
.end method

.method public static getOutputImageHeight(Landroid/content/Intent;)I
  .registers 3
  .line 281
    const-string v0, "com.yalantis.ucrop.ImageHeight"
    const/4 v1, -1
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getOutputImageOffsetX(Landroid/content/Intent;)I
  .registers 3
  .line 300
    const-string v0, "com.yalantis.ucrop.OffsetX"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getOutputImageOffsetY(Landroid/content/Intent;)I
  .registers 3
  .line 309
    const-string v0, "com.yalantis.ucrop.OffsetY"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getOutputImageWidth(Landroid/content/Intent;)I
  .registers 3
  .line 272
    const-string v0, "com.yalantis.ucrop.ImageWidth"
    const/4 v1, -1
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static of(Landroid/net/Uri;Landroid/net/Uri;)Lcom/yalantis/ucrop/UCrop;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Landroid/net/Uri;",
      "Landroid/net/Uri;",
      ")",
      "Lcom/yalantis/ucrop/UCrop;"
    }
  .end annotation
  .registers 3
  .line 82
    new-instance v0, Lcom/yalantis/ucrop/UCrop;
    invoke-direct { v0, p0, p1 }, Lcom/yalantis/ucrop/UCrop;-><init>(Landroid/net/Uri;Landroid/net/Uri;)V
    return-object v0
.end method

.method public static of(Landroid/net/Uri;Landroid/net/Uri;Ljava/util/ArrayList;)Lcom/yalantis/ucrop/UCrop;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/net/Uri;",
      "Landroid/net/Uri;",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;)",
      "Lcom/yalantis/ucrop/UCrop;"
    }
  .end annotation
  .registers 5
    if-eqz p2, :L1
  .line 66
    invoke-virtual { p2 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L1
  .line 69
    invoke-virtual { p2 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 70
    new-instance p2, Lcom/yalantis/ucrop/UCrop;
    invoke-direct { p2, p0, p1 }, Lcom/yalantis/ucrop/UCrop;-><init>(Landroid/net/Uri;Landroid/net/Uri;)V
    return-object p2
  :L0
  .line 72
    new-instance v0, Lcom/yalantis/ucrop/UCrop;
    invoke-direct { v0, p0, p1, p2 }, Lcom/yalantis/ucrop/UCrop;-><init>(Landroid/net/Uri;Landroid/net/Uri;Ljava/util/ArrayList;)V
    return-object v0
  :L1
  .line 67
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Missing required parameters, count cannot be less than 1"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public getFragment()Lcom/yalantis/ucrop/UCropFragment;
  .registers 2
  .line 248
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->newInstance(Landroid/os/Bundle;)Lcom/yalantis/ucrop/UCropFragment;
    move-result-object v0
    return-object v0
.end method

.method public getFragment(Landroid/os/Bundle;)Lcom/yalantis/ucrop/UCropFragment;
  .registers 2
  .line 252
    iput-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
  .line 253
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/UCrop;->getFragment()Lcom/yalantis/ucrop/UCropFragment;
    move-result-object p1
    return-object p1
.end method

.method public getIntent(Landroid/content/Context;)Landroid/content/Intent;
  .registers 4
  .line 232
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v1, "com.yalantis.ucrop.CropTotalDataSource"
    invoke-virtual { v0, v1 }, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v0
    if-eqz v0, :L0
  .line 233
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 1
    if-le v0, v1, :L0
  .line 234
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropIntent:Landroid/content/Intent;
    const-class v1, Lcom/yalantis/ucrop/UCropMultipleActivity;
    invoke-virtual { v0, p1, v1 }, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
    goto :L1
  :L0
  .line 236
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropIntent:Landroid/content/Intent;
    const-class v1, Lcom/yalantis/ucrop/UCropActivity;
    invoke-virtual { v0, p1, v1 }, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;
  :L1
  .line 238
    iget-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropIntent:Landroid/content/Intent;
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;
  .line 239
    iget-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropIntent:Landroid/content/Intent;
    return-object p1
.end method

.method public setImageEngine(Lcom/yalantis/ucrop/UCropImageEngine;)V
  .registers 6
  .line 120
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v1, "com.yalantis.ucrop.CropTotalDataSource"
    invoke-virtual { v0, v1 }, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v0
  .line 121
    iget-object v1, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v2, "com.yalantis.ucrop.CustomLoaderCropBitmap"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    if-eqz v0, :L0
  .line 122
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v2, 1
    if-gt v0, v2, :L1
  :L0
    if-eqz v1, :L3
  :L1
    if-eqz p1, :L2
    goto :L3
  :L2
  .line 124
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "Missing ImageEngine,please implement UCrop.setImageEngine"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 127
    sput-object p1, Lcom/yalantis/ucrop/UCropDevelopConfig;->imageEngine:Lcom/yalantis/ucrop/UCropImageEngine;
    return-void
.end method

.method public start(Landroid/app/Activity;)V
  .registers 3
    const/16 v0, 69
  .line 184
    invoke-virtual { p0, p1, v0 }, Lcom/yalantis/ucrop/UCrop;->start(Landroid/app/Activity;I)V
    return-void
.end method

.method public start(Landroid/app/Activity;I)V
  .registers 4
  .line 194
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/UCrop;->getIntent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { p1, v0, p2 }, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method

.method public start(Landroid/content/Context;Landroidx/fragment/app/Fragment;)V
  .registers 4
    const/16 v0, 69
  .line 203
    invoke-virtual { p0, p1, p2, v0 }, Lcom/yalantis/ucrop/UCrop;->start(Landroid/content/Context;Landroidx/fragment/app/Fragment;I)V
    return-void
.end method

.method public start(Landroid/content/Context;Landroidx/fragment/app/Fragment;I)V
  .registers 4
  .line 213
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/UCrop;->getIntent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object p1
    invoke-virtual { p2, p1, p3 }, Landroidx/fragment/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method

.method public startEdit(Landroid/content/Context;Landroidx/fragment/app/Fragment;I)V
  .registers 4
  .line 223
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/UCrop;->getIntent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object p1
    invoke-virtual { p2, p1, p3 }, Landroidx/fragment/app/Fragment;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method

.method public useSourceImageAspectRatio()Lcom/yalantis/ucrop/UCrop;
  .registers 4
  .line 148
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v1, "com.yalantis.ucrop.AspectRatioX"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V
  .line 149
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v1, "com.yalantis.ucrop.AspectRatioY"
    invoke-virtual { v0, v1, v2 }, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V
    return-object p0
.end method

.method public withAspectRatio(FF)Lcom/yalantis/ucrop/UCrop;
  .registers 5
  .line 138
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v1, "com.yalantis.ucrop.AspectRatioX"
    invoke-virtual { v0, v1, p1 }, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V
  .line 139
    iget-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v0, "com.yalantis.ucrop.AspectRatioY"
    invoke-virtual { p1, v0, p2 }, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V
    return-object p0
.end method

.method public withMaxResultSize(II)Lcom/yalantis/ucrop/UCrop;
  .registers 5
    const/16 v0, 10
    if-ge p1, v0, :L0
    move p1, v0
  :L0
    if-ge p2, v0, :L1
    move p2, v0
  :L1
  .line 168
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v1, "com.yalantis.ucrop.MaxSizeX"
    invoke-virtual { v0, v1, p1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  .line 169
    iget-object p1, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    const-string v0, "com.yalantis.ucrop.MaxSizeY"
    invoke-virtual { p1, v0, p2 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    return-object p0
.end method

.method public withOptions(Lcom/yalantis/ucrop/UCrop$Options;)Lcom/yalantis/ucrop/UCrop;
  .registers 3
  .line 174
    iget-object v0, p0, Lcom/yalantis/ucrop/UCrop;->mCropOptionsBundle:Landroid/os/Bundle;
    invoke-virtual { p1 }, Lcom/yalantis/ucrop/UCrop$Options;->getOptionBundle()Landroid/os/Bundle;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V
    return-object p0
.end method
