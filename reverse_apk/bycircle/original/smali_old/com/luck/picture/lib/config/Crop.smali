.class public Lcom/luck/picture/lib/config/Crop;
.super Ljava/lang/Object;
.source "Crop.java"

.field public final static EXTRA_ERROR:Ljava/lang/String; = "com.yalantis.ucrop.Error"

.field public final static EXTRA_OUTPUT_CROP_ASPECT_RATIO:Ljava/lang/String; = "com.yalantis.ucrop.CropAspectRatio"

.field public final static EXTRA_OUTPUT_IMAGE_HEIGHT:Ljava/lang/String; = "com.yalantis.ucrop.ImageHeight"

.field public final static EXTRA_OUTPUT_IMAGE_WIDTH:Ljava/lang/String; = "com.yalantis.ucrop.ImageWidth"

.field public final static EXTRA_OUTPUT_OFFSET_X:Ljava/lang/String; = "com.yalantis.ucrop.OffsetX"

.field public final static EXTRA_OUTPUT_OFFSET_Y:Ljava/lang/String; = "com.yalantis.ucrop.OffsetY"

.field private final static EXTRA_PREFIX:Ljava/lang/String; = "com.yalantis.ucrop"

.field public final static REQUEST_CROP:I = 69

.field public final static REQUEST_EDIT_CROP:I = 696

.field public final static RESULT_CROP_ERROR:I = 96

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getError(Landroid/content/Intent;)Ljava/lang/Throwable;
  .registers 2
  .line 116
    const-string v0, "com.yalantis.ucrop.Error"
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;
    move-result-object p0
    check-cast p0, Ljava/lang/Throwable;
    return-object p0
.end method

.method public static getOutput(Landroid/content/Intent;)Landroid/net/Uri;
  .registers 2
  .line 46
    const-string v0, "output"
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v0
    check-cast v0, Landroid/net/Uri;
    if-nez v0, :L0
  .line 48
    const-string v0, "com.yalantis.ucrop.OutputUri"
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object p0
    move-object v0, p0
    check-cast v0, Landroid/net/Uri;
  :L0
    return-object v0
.end method

.method public static getOutputCropAspectRatio(Landroid/content/Intent;)F
  .registers 3
  .line 87
    const-string v0, "com.yalantis.ucrop.CropAspectRatio"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F
    move-result p0
    return p0
.end method

.method public static getOutputCustomExtraData(Landroid/content/Intent;)Ljava/lang/String;
  .registers 2
  .line 59
    const-string v0, "customExtraData"
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getOutputImageHeight(Landroid/content/Intent;)I
  .registers 3
  .line 77
    const-string v0, "com.yalantis.ucrop.ImageHeight"
    const/4 v1, -1
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getOutputImageOffsetX(Landroid/content/Intent;)I
  .registers 3
  .line 96
    const-string v0, "com.yalantis.ucrop.OffsetX"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getOutputImageOffsetY(Landroid/content/Intent;)I
  .registers 3
  .line 105
    const-string v0, "com.yalantis.ucrop.OffsetY"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static getOutputImageWidth(Landroid/content/Intent;)I
  .registers 3
  .line 68
    const-string v0, "com.yalantis.ucrop.ImageWidth"
    const/4 v1, -1
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method
