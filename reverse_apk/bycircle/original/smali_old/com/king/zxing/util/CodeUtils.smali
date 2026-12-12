.class public final Lcom/king/zxing/util/CodeUtils;
.super Ljava/lang/Object;
.source "CodeUtils.java"

.field public final static DEFAULT_REQ_HEIGHT:I = 640

.field public final static DEFAULT_REQ_WIDTH:I = 480

.method private constructor <init>()V
  .registers 2
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
.end method

.method private static addCode(Landroid/graphics/Bitmap;Ljava/lang/String;III)Landroid/graphics/Bitmap;
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 11
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 690
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
    return-object p0
  :L1
  .line 695
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
  .line 696
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    if-lez v1, :L6
    if-gtz v2, :L2
    goto :L6
  :L2
    add-int v3, v2, p2
    mul-int/lit8 v4, p4, 2
    add-int/2addr v3, v4
  :L3
  .line 704
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v1, v3, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v3
  .line 705
    new-instance v4, Landroid/graphics/Canvas;
    invoke-direct { v4, v3 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v5, 0
  .line 706
    invoke-virtual { v4, p0, v5, v5, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 707
    new-instance p0, Landroid/text/TextPaint;
    invoke-direct { p0 }, Landroid/text/TextPaint;-><init>()V
    int-to-float p2, p2
  .line 708
    invoke-virtual { p0, p2 }, Landroid/text/TextPaint;->setTextSize(F)V
  .line 709
    invoke-virtual { p0, p3 }, Landroid/text/TextPaint;->setColor(I)V
  .line 710
    sget-object p3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { p0, p3 }, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V
    int-to-float p3, v1
    const/high16 v1, 16384
    div-float/2addr p3, v1
    int-to-float v2, v2
    div-float/2addr p2, v1
    add-float/2addr v2, p2
    int-to-float p2, p4
    add-float/2addr v2, p2
  .line 711
    invoke-virtual { v4, p1, p3, v2, p0 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 712
    invoke-virtual { v4 }, Landroid/graphics/Canvas;->save()I
  .line 713
    invoke-virtual { v4 }, Landroid/graphics/Canvas;->restore()V
  :L4
    move-object v0, v3
    goto :L6
  :L5
    move-exception p0
  .line 716
    invoke-static { p0 }, Lcom/king/logx/LogX;->w(Ljava/lang/Throwable;)V
  :L6
    return-object v0
.end method

.method private static addLogo(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L6
  .registers 12
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
    if-nez p1, :L1
    return-object p0
  :L1
  .line 224
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
  .line 225
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
  .line 226
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
  .line 227
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    if-eqz v1, :L9
    if-nez v2, :L2
    goto :L9
  :L2
    if-eqz v3, :L8
    if-nez v4, :L3
    goto :L8
  :L3
    int-to-float v5, v1
    mul-float/2addr p2, v5
    int-to-float v6, v3
    div-float/2addr p2, v6
  :L4
  .line 241
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v1, v2, v6 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v6
  .line 242
    new-instance v7, Landroid/graphics/Canvas;
    invoke-direct { v7, v6 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v8, 0
  .line 243
    invoke-virtual { v7, p0, v8, v8, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    const/high16 p0, 16384
    div-float/2addr v5, p0
    int-to-float v8, v2
    div-float/2addr v8, p0
  .line 244
    invoke-virtual { v7, p2, p2, v5, v8 }, Landroid/graphics/Canvas;->scale(FFFF)V
    sub-int/2addr v1, v3
    int-to-float p2, v1
    div-float/2addr p2, p0
    sub-int/2addr v2, v4
    int-to-float v1, v2
    div-float/2addr v1, p0
  .line 245
    invoke-virtual { v7, p1, p2, v1, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 246
    invoke-virtual { v7 }, Landroid/graphics/Canvas;->save()I
  .line 247
    invoke-virtual { v7 }, Landroid/graphics/Canvas;->restore()V
  :L5
    move-object v0, v6
    goto :L7
  :L6
    move-exception p0
  .line 250
    invoke-static { p0 }, Lcom/king/logx/LogX;->w(Ljava/lang/Throwable;)V
  :L7
    return-object v0
  :L8
    return-object p0
  :L9
    return-object v0
.end method

.method private static compressBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;
  .registers 5
    if-lez p1, :L0
    if-lez p2, :L0
  .line 471
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 473
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 474
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 475
    invoke-static { p1, p2, v0 }, Lcom/king/zxing/util/CodeUtils;->getSampleSize(IILandroid/graphics/BitmapFactory$Options;)I
    move-result p1
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p1, 0
  .line 477
    iput-boolean p1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 479
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
  :L0
  .line 483
    invoke-static { p0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;II)Landroid/graphics/Bitmap;
  .registers 5
  .line 536
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    const/4 v1, 0
    invoke-static { p0, v0, p1, p2, v1 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;IIZ)Landroid/graphics/Bitmap;
  .registers 12
  .line 553
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    const/16 v6, 40
    const/high16 v7, -256
    const/4 v4, 0
    move-object v0, p0
    move v2, p1
    move v3, p2
    move v5, p3
    invoke-static/range { v0 .. v7 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZII)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;IIZI)Landroid/graphics/Bitmap;
  .registers 13
  .line 567
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    const/4 v4, 0
    const/16 v6, 40
    move-object v0, p0
    move v2, p1
    move v3, p2
    move v5, p3
    move v7, p4
    invoke-static/range { v0 .. v7 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZII)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Landroid/graphics/Bitmap;
  .registers 5
    const/4 v0, 0
  .line 549
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/BarcodeFormat;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)",
      "Landroid/graphics/Bitmap;"
    }
  .end annotation
  .registers 13
    const/16 v6, 40
    const/high16 v7, -256
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
    move-object v4, p4
  .line 581
    invoke-static/range { v0 .. v7 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZII)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;Z)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/BarcodeFormat;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;Z)",
      "Landroid/graphics/Bitmap;"
    }
  .end annotation
  .registers 14
    const/16 v6, 40
    const/high16 v7, -256
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
    move-object v4, p4
    move v5, p5
  .line 596
    invoke-static/range { v0 .. v7 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZII)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZI)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/BarcodeFormat;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;ZI)",
      "Landroid/graphics/Bitmap;"
    }
  .end annotation
  .registers 15
    const/16 v6, 40
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
    move-object v4, p4
    move v5, p5
    move v7, p6
  .line 626
    invoke-static/range { v0 .. v7 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZII)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZII)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/BarcodeFormat;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;ZII)",
      "Landroid/graphics/Bitmap;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L8 } :L10
  .registers 20
    move/from16 v0, p6
  .line 643
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
    return-object v2
  :L0
  .line 648
    new-instance v3, Lcom/google/zxing/MultiFormatWriter;
    invoke-direct { v3 }, Lcom/google/zxing/MultiFormatWriter;-><init>()V
    move-object v4, p0
    move-object v5, p1
    move v6, p2
    move v7, p3
    move-object/from16 v8, p4
  :L1
  .line 650
    invoke-virtual/range { v3 .. v8 }, Lcom/google/zxing/MultiFormatWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
    move-result-object v1
  .line 652
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v9
  .line 653
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v10
    mul-int v3, v9, v10
  .line 654
    new-array v4, v3, [I
    const/4 v3, 0
    move v5, v3
  :L2
    if-ge v5, v10, :L7
    mul-int v6, v5, v9
    move v7, v3
  :L3
    if-ge v7, v9, :L6
    add-int v8, v6, v7
  .line 659
    invoke-virtual { v1, v7, v5 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v11
    if-eqz v11, :L4
    move/from16 v11, p7
    goto :L5
  :L4
    const/4 v11, -1
  :L5
    aput v11, v4, v8
    add-int/lit8 v7, v7, 1
    goto :L3
  :L6
    add-int/lit8 v5, v5, 1
    goto :L2
  :L7
  .line 663
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v9, v10, v1 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v1
    const/4 v7, 0
    const/4 v8, 0
    const/4 v5, 0
    move-object v3, v1
    move v6, v9
  .line 665
    invoke-virtual/range { v3 .. v10 }, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    if-eqz p5, :L9
  .line 667
    div-int/lit8 v3, v0, 2
    move-object v4, p0
    move/from16 v5, p7
    invoke-static { v1, p0, v0, v5, v3 }, Lcom/king/zxing/util/CodeUtils;->addCode(Landroid/graphics/Bitmap;Ljava/lang/String;III)Landroid/graphics/Bitmap;
    move-result-object v0
  :L8
    return-object v0
  :L9
    return-object v1
  :L10
    move-exception v0
  .line 671
    invoke-static { v0 }, Lcom/king/logx/LogX;->w(Ljava/lang/Throwable;)V
    return-object v2
.end method

.method public static createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IIZI)Landroid/graphics/Bitmap;
  .registers 14
    const/4 v4, 0
    const/16 v6, 40
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
    move v5, p4
    move v7, p5
  .line 611
    invoke-static/range { v0 .. v7 }, Lcom/king/zxing/util/CodeUtils;->createBarCode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;ZII)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;I)Landroid/graphics/Bitmap;
  .registers 3
    const/4 v0, 0
  .line 76
    invoke-static { p0, p1, v0 }, Lcom/king/zxing/util/CodeUtils;->createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;II)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 88
    invoke-static { p0, p1, v0, p2 }, Lcom/king/zxing/util/CodeUtils;->createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .registers 4
    const/high16 v0, -256
  .line 100
    invoke-static { p0, p1, p2, v0 }, Lcom/king/zxing/util/CodeUtils;->createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
  .registers 7
  .line 127
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 128
    sget-object v1, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    const-string v2, "utf-8"
    invoke-interface { v0, v1, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 130
    sget-object v1, Lcom/google/zxing/EncodeHintType;->ERROR_CORRECTION:Lcom/google/zxing/EncodeHintType;
    sget-object v2, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->H:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    invoke-interface { v0, v1, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 132
    sget-object v1, Lcom/google/zxing/EncodeHintType;->MARGIN:Lcom/google/zxing/EncodeHintType;
    const/4 v2, 1
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 133
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/king/zxing/util/CodeUtils;->createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;FLjava/util/Map;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;
  .registers 11
  .line 148
    new-instance v4, Ljava/util/HashMap;
    invoke-direct { v4 }, Ljava/util/HashMap;-><init>()V
  .line 149
    sget-object v0, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    const-string v1, "utf-8"
    invoke-interface { v4, v0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 151
    sget-object v0, Lcom/google/zxing/EncodeHintType;->ERROR_CORRECTION:Lcom/google/zxing/EncodeHintType;
    sget-object v1, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->H:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    invoke-interface { v4, v0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 153
    sget-object v0, Lcom/google/zxing/EncodeHintType;->MARGIN:Lcom/google/zxing/EncodeHintType;
    const/4 v1, 1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v4, v0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-object v0, p0
    move v1, p1
    move-object v2, p2
    move v3, p3
    move v5, p4
  .line 154
    invoke-static/range { v0 .. v5 }, Lcom/king/zxing/util/CodeUtils;->createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;FLjava/util/Map;I)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;FLjava/util/Map;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "I",
      "Landroid/graphics/Bitmap;",
      "F",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)",
      "Landroid/graphics/Bitmap;"
    }
  .end annotation
  .registers 11
    const/high16 v5, -256
    move-object v0, p0
    move v1, p1
    move-object v2, p2
    move v3, p3
    move-object v4, p4
  .line 158
    invoke-static/range { v0 .. v5 }, Lcom/king/zxing/util/CodeUtils;->createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;FLjava/util/Map;I)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;FLjava/util/Map;I)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "I",
      "Landroid/graphics/Bitmap;",
      "F",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;I)",
      "Landroid/graphics/Bitmap;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L7 } :L8
  .registers 14
  :L0
  .line 176
    new-instance v0, Lcom/google/zxing/qrcode/QRCodeWriter;
    invoke-direct { v0 }, Lcom/google/zxing/qrcode/QRCodeWriter;-><init>()V
    sget-object v2, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    move-object v1, p0
    move v3, p1
    move v4, p1
    move-object v5, p4
    invoke-virtual/range { v0 .. v5 }, Lcom/google/zxing/qrcode/QRCodeWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p0
    mul-int p4, p1, p1
  .line 177
    new-array v1, p4, [I
    const/4 p4, 0
    move v0, p4
  :L1
    if-ge v0, p1, :L6
    move v2, p4
  :L2
    if-ge v2, p1, :L5
  .line 182
    invoke-virtual { p0, v2, v0 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L3
    mul-int v3, v0, p1
    add-int/2addr v3, v2
  .line 183
    aput p5, v1, v3
    goto :L4
  :L3
    mul-int v3, v0, p1
    add-int/2addr v3, v2
    const/4 v4, -1
  .line 185
    aput v4, v1, v3
  :L4
    add-int/lit8 v2, v2, 1
    goto :L2
  :L5
    add-int/lit8 v0, v0, 1
    goto :L1
  :L6
  .line 191
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { p1, p1, p0 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v2, 0
    move-object v0, p0
    move v3, p1
    move v6, p1
    move v7, p1
  .line 192
    invoke-virtual/range { v0 .. v7 }, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    if-eqz p2, :L7
  .line 195
    invoke-static { p0, p2, p3 }, Lcom/king/zxing/util/CodeUtils;->addLogo(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    move-result-object p0
  :L7
    return-object p0
  :L8
    move-exception p0
  .line 200
    invoke-static { p0 }, Lcom/king/logx/LogX;->w(Ljava/lang/Throwable;)V
    const/4 p0, 0
    return-object p0
.end method

.method public static createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 5
    const v0, 1045220557
  .line 113
    invoke-static { p0, p1, p2, v0, p3 }, Lcom/king/zxing/util/CodeUtils;->createQRCode(Ljava/lang/String;ILandroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method private static decodeInternal(Lcom/google/zxing/MultiFormatReader;Lcom/google/zxing/LuminanceSource;)Lcom/google/zxing/Result;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L6
  .registers 5
  :L0
  .line 447
    new-instance v0, Lcom/google/zxing/BinaryBitmap;
    new-instance v1, Lcom/google/zxing/common/HybridBinarizer;
    invoke-direct { v1, p1 }, Lcom/google/zxing/common/HybridBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V
    invoke-direct { v0, v1 }, Lcom/google/zxing/BinaryBitmap;-><init>(Lcom/google/zxing/Binarizer;)V
    invoke-virtual { p0, v0 }, Lcom/google/zxing/MultiFormatReader;->decodeWithState(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
    move-result-object v0
  :L1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    if-nez v0, :L6
  :L4
  .line 453
    new-instance v1, Lcom/google/zxing/BinaryBitmap;
    new-instance v2, Lcom/google/zxing/common/GlobalHistogramBinarizer;
    invoke-direct { v2, p1 }, Lcom/google/zxing/common/GlobalHistogramBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V
    invoke-direct { v1, v2 }, Lcom/google/zxing/BinaryBitmap;-><init>(Lcom/google/zxing/Binarizer;)V
    invoke-virtual { p0, v1 }, Lcom/google/zxing/MultiFormatReader;->decodeWithState(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
    move-result-object p0
  :L5
    move-object v0, p0
  :L6
    return-object v0
.end method

.method private static getRGBLuminanceSource(Landroid/graphics/Bitmap;)Lcom/google/zxing/RGBLuminanceSource;
  .registers 12
  .line 518
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
  .line 519
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    mul-int v2, v0, v1
  .line 521
    new-array v2, v2, [I
  .line 522
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v6
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v9
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v10
    const/4 v5, 0
    const/4 v7, 0
    const/4 v8, 0
    move-object v3, p0
    move-object v4, v2
    invoke-virtual/range { v3 .. v10 }, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
  .line 523
    new-instance p0, Lcom/google/zxing/RGBLuminanceSource;
    invoke-direct { p0, v0, v1, v2 }, Lcom/google/zxing/RGBLuminanceSource;-><init>(II[I)V
    return-object p0
.end method

.method private static getSampleSize(IILandroid/graphics/BitmapFactory$Options;)I
  .registers 6
  .line 493
    iget v0, p2, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    int-to-float v0, v0
  .line 494
    iget p2, p2, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    int-to-float p2, p2
    int-to-float p0, p0
    cmpl-float v1, v0, p0
    const/4 v2, 1
    if-lez v1, :L0
    div-float/2addr v0, p0
    float-to-int p0, v0
    goto :L1
  :L0
    move p0, v2
  :L1
    int-to-float p1, p1
    cmpl-float v0, p2, p1
    if-lez v0, :L2
    div-float/2addr p2, p1
    float-to-int p1, p2
    goto :L3
  :L2
    move p1, v2
  :L3
  .line 504
    invoke-static { p0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p0
    if-gtz p0, :L4
    goto :L5
  :L4
    move v2, p0
  :L5
    return v2
.end method

.method public static parseCode(Landroid/graphics/Bitmap;)Ljava/lang/String;
  .registers 2
  .line 341
    sget-object v0, Lcom/king/zxing/DecodeFormatManager;->ALL_HINTS:Ljava/util/Map;
    invoke-static { p0, v0 }, Lcom/king/zxing/util/CodeUtils;->parseCode(Landroid/graphics/Bitmap;Ljava/util/Map;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static parseCode(Landroid/graphics/Bitmap;Ljava/util/Map;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/Bitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 2
  .line 353
    invoke-static { p0, p1 }, Lcom/king/zxing/util/CodeUtils;->parseCodeResult(Landroid/graphics/Bitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p0
    if-eqz p0, :L0
  .line 355
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
    const/4 p0, 0
    return-object p0
.end method

.method public static parseCode(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 303
    sget-object v0, Lcom/king/zxing/DecodeFormatManager;->ALL_HINTS:Ljava/util/Map;
    invoke-static { p0, v0 }, Lcom/king/zxing/util/CodeUtils;->parseCode(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static parseCode(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 2
  .line 315
    invoke-static { p0, p1 }, Lcom/king/zxing/util/CodeUtils;->parseCodeResult(Ljava/lang/String;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p0
    if-eqz p0, :L0
  .line 317
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
    const/4 p0, 0
    return-object p0
.end method

.method public static parseCodeResult(Landroid/graphics/Bitmap;)Lcom/google/zxing/Result;
  .registers 2
  .line 394
    invoke-static { p0 }, Lcom/king/zxing/util/CodeUtils;->getRGBLuminanceSource(Landroid/graphics/Bitmap;)Lcom/google/zxing/RGBLuminanceSource;
    move-result-object p0
    sget-object v0, Lcom/king/zxing/DecodeFormatManager;->ALL_HINTS:Ljava/util/Map;
    invoke-static { p0, v0 }, Lcom/king/zxing/util/CodeUtils;->parseCodeResult(Lcom/google/zxing/LuminanceSource;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p0
    return-object p0
.end method

.method public static parseCodeResult(Landroid/graphics/Bitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/Bitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .registers 2
  .line 406
    invoke-static { p0 }, Lcom/king/zxing/util/CodeUtils;->getRGBLuminanceSource(Landroid/graphics/Bitmap;)Lcom/google/zxing/RGBLuminanceSource;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/king/zxing/util/CodeUtils;->parseCodeResult(Lcom/google/zxing/LuminanceSource;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p0
    return-object p0
.end method

.method public static parseCodeResult(Lcom/google/zxing/LuminanceSource;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/LuminanceSource;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L4
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L5 .. :L6 } :L3
  .registers 4
  .line 419
    new-instance v0, Lcom/google/zxing/MultiFormatReader;
    invoke-direct { v0 }, Lcom/google/zxing/MultiFormatReader;-><init>()V
    const/4 v1, 0
  :L0
  .line 421
    invoke-virtual { v0, p1 }, Lcom/google/zxing/MultiFormatReader;->setHints(Ljava/util/Map;)V
    if-eqz p0, :L2
  .line 423
    invoke-static { v0, p0 }, Lcom/king/zxing/util/CodeUtils;->decodeInternal(Lcom/google/zxing/MultiFormatReader;Lcom/google/zxing/LuminanceSource;)Lcom/google/zxing/Result;
    move-result-object v1
    if-nez v1, :L1
  .line 425
    invoke-virtual { p0 }, Lcom/google/zxing/LuminanceSource;->invert()Lcom/google/zxing/LuminanceSource;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/king/zxing/util/CodeUtils;->decodeInternal(Lcom/google/zxing/MultiFormatReader;Lcom/google/zxing/LuminanceSource;)Lcom/google/zxing/Result;
    move-result-object p1
    move-object v1, p1
  :L1
    if-nez v1, :L2
  .line 427
    invoke-virtual { p0 }, Lcom/google/zxing/LuminanceSource;->isRotateSupported()Z
    move-result p1
    if-eqz p1, :L2
  .line 428
    invoke-virtual { p0 }, Lcom/google/zxing/LuminanceSource;->rotateCounterClockwise()Lcom/google/zxing/LuminanceSource;
    move-result-object p0
    invoke-static { v0, p0 }, Lcom/king/zxing/util/CodeUtils;->decodeInternal(Lcom/google/zxing/MultiFormatReader;Lcom/google/zxing/LuminanceSource;)Lcom/google/zxing/Result;
    move-result-object v1
  :L2
  .line 435
    invoke-virtual { v0 }, Lcom/google/zxing/MultiFormatReader;->reset()V
    goto :L7
  :L3
    move-exception p0
    goto :L8
  :L4
    move-exception p0
  :L5
  .line 433
    invoke-static { p0 }, Lcom/king/logx/LogX;->w(Ljava/lang/Throwable;)V
  :L6
    goto :L2
  :L7
    return-object v1
  :L8
  .line 435
    invoke-virtual { v0 }, Lcom/google/zxing/MultiFormatReader;->reset()V
  .line 436
    throw p0
.end method

.method public static parseCodeResult(Ljava/lang/String;IILjava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .registers 4
  .line 383
    invoke-static { p0, p1, p2 }, Lcom/king/zxing/util/CodeUtils;->compressBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    move-result-object p0
    invoke-static { p0, p3 }, Lcom/king/zxing/util/CodeUtils;->parseCodeResult(Landroid/graphics/Bitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p0
    return-object p0
.end method

.method public static parseCodeResult(Ljava/lang/String;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .registers 4
    const/16 v0, 480
    const/16 v1, 640
  .line 369
    invoke-static { p0, v0, v1, p1 }, Lcom/king/zxing/util/CodeUtils;->parseCodeResult(Ljava/lang/String;IILjava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p0
    return-object p0
.end method

.method public static parseQRCode(Landroid/graphics/Bitmap;)Ljava/lang/String;
  .registers 2
  .line 330
    sget-object v0, Lcom/king/zxing/DecodeFormatManager;->QR_CODE_HINTS:Ljava/util/Map;
    invoke-static { p0, v0 }, Lcom/king/zxing/util/CodeUtils;->parseCode(Landroid/graphics/Bitmap;Ljava/util/Map;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static parseQRCode(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 264
    invoke-static { p0 }, Lcom/king/zxing/util/CodeUtils;->parseQRCodeResult(Ljava/lang/String;)Lcom/google/zxing/Result;
    move-result-object p0
    if-eqz p0, :L0
  .line 266
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
    const/4 p0, 0
    return-object p0
.end method

.method public static parseQRCodeResult(Ljava/lang/String;)Lcom/google/zxing/Result;
  .registers 3
    const/16 v0, 480
    const/16 v1, 640
  .line 279
    invoke-static { p0, v0, v1 }, Lcom/king/zxing/util/CodeUtils;->parseQRCodeResult(Ljava/lang/String;II)Lcom/google/zxing/Result;
    move-result-object p0
    return-object p0
.end method

.method public static parseQRCodeResult(Ljava/lang/String;II)Lcom/google/zxing/Result;
  .registers 4
  .line 292
    sget-object v0, Lcom/king/zxing/DecodeFormatManager;->QR_CODE_HINTS:Ljava/util/Map;
    invoke-static { p0, p1, p2, v0 }, Lcom/king/zxing/util/CodeUtils;->parseCodeResult(Ljava/lang/String;IILjava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p0
    return-object p0
.end method
