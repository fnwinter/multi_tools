.class public Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageDecoder;
.super Ljava/lang/Object;
.implements Lcom/davemorrissey/labs/subscaleview/decoder/ImageDecoder;
.source "SkiaImageDecoder.java"

.field private final static ASSET_PREFIX:Ljava/lang/String; = "file:///android_asset/"

.field private final static FILE_PREFIX:Ljava/lang/String; = "file://"

.field private final static RESOURCE_PREFIX:Ljava/lang/String; = "android.resource://"

.field private final bitmapConfig:Landroid/graphics/Bitmap$Config;

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 37
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageDecoder;-><init>(Landroid/graphics/Bitmap$Config;)V
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap$Config;)V
  .registers 3
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 42
    invoke-static { }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPreferredBitmapConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v0
    if-eqz p1, :L0
  .line 44
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    return-void
  :L0
    if-eqz v0, :L1
  .line 46
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    return-void
  :L1
  .line 48
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    return-void
.end method

.method public decode(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L3 .. :L4 } :L4
  .catchall { :L7 .. :L8 } :L15
  .catchall { :L8 .. :L9 } :L14
  .catch Ljava/lang/Exception; { :L10 .. :L11 } :L11
  .catch Ljava/lang/Exception; { :L17 .. :L18 } :L18
  .registers 11
  .line 55
    invoke-virtual { p2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
  .line 56
    new-instance v1, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v1 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
  .line 58
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
  .line 59
    const-string v2, "android.resource://"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L5
  .line 61
    invoke-virtual { p2 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object v0
  .line 62
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  .line 63
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    goto :L1
  :L0
  .line 65
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
  .line 66
    invoke-virtual { v2, v0 }, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;
    move-result-object v2
  :L1
  .line 70
    invoke-virtual { p2 }, Landroid/net/Uri;->getPathSegments()Ljava/util/List;
    move-result-object p2
  .line 71
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v3
    const/4 v4, 2
    const/4 v5, 1
    const/4 v6, 0
    if-ne v3, v4, :L2
  .line 72
    invoke-interface { p2, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    const-string v7, "drawable"
    invoke-virtual { v4, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L2
  .line 73
    invoke-interface { p2, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
  .line 74
    invoke-virtual { v2, p2, v7, v0 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    goto :L4
  :L2
    if-ne v3, v5, :L4
  .line 75
    invoke-interface { p2, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L4
  :L3
  .line 77
    invoke-interface { p2, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
    invoke-static { p2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v6
  :L4
  .line 82
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-static { p1, v6, v1 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p1
    goto :L12
  :L5
  .line 83
    const-string v2, "file:///android_asset/"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    const/4 v4, 0
    if-eqz v3, :L6
  .line 84
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result p2
    invoke-virtual { v0, p2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p2
  .line 85
    invoke-virtual { p1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p1
    invoke-static { p1, v4, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p1
    goto :L12
  :L6
  .line 86
    const-string v2, "file://"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L7
  .line 87
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p1
    goto :L12
  :L7
  .line 91
    invoke-virtual { p1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p1
  .line 92
    invoke-virtual { p1, p2 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p1
  :L8
  .line 93
    invoke-static { p1, v4, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p2
  :L9
    if-eqz p1, :L11
  :L10
  .line 96
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L11
    move-object p1, p2
  :L12
    if-eqz p1, :L13
    return-object p1
  :L13
  .line 101
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Skia image region decoder returned null bitmap - image format may not be supported"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L14
    move-exception p2
    move-object v4, p1
    goto :L16
  :L15
    move-exception p2
  :L16
    if-eqz v4, :L18
  :L17
  .line 96
    invoke-virtual { v4 }, Ljava/io/InputStream;->close()V
  :L18
    throw p2
.end method
