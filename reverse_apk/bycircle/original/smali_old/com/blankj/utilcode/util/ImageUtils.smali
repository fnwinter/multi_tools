.class public final Lcom/blankj/utilcode/util/ImageUtils;
.super Ljava/lang/Object;
.source "ImageUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/ImageUtils$ImageType;
  }
.end annotation

.method private constructor <init>()V
  .registers 3
  .line 69
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 70
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static addBorder(Landroid/graphics/Bitmap;FIZFZ)Landroid/graphics/Bitmap;
  .registers 13
    const/16 v0, 8
  .line 997
    new-array v5, v0, [F
    const/4 v0, 0
    aput p4, v5, v0
    const/4 v0, 1
    aput p4, v5, v0
    const/4 v0, 2
    aput p4, v5, v0
    const/4 v0, 3
    aput p4, v5, v0
    const/4 v0, 4
    aput p4, v5, v0
    const/4 v0, 5
    aput p4, v5, v0
    const/4 v0, 6
    aput p4, v5, v0
    const/4 v0, 7
    aput p4, v5, v0
    move-object v1, p0
    move v2, p1
    move v3, p2
    move v4, p3
    move v6, p5
  .line 999
    invoke-static/range { v1 .. v6 }, Lcom/blankj/utilcode/util/ImageUtils;->addBorder(Landroid/graphics/Bitmap;FIZ[FZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method private static addBorder(Landroid/graphics/Bitmap;FIZ[FZ)Landroid/graphics/Bitmap;
  .registers 10
  .line 1019
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    const/4 v0, 1
    if-eqz p5, :L1
    goto :L2
  :L1
  .line 1020
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p5
    invoke-virtual { p0, p5, v0 }, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    move-result-object p0
  :L2
  .line 1021
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p5
  .line 1022
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
  .line 1023
    new-instance v2, Landroid/graphics/Canvas;
    invoke-direct { v2, p0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 1024
    new-instance v3, Landroid/graphics/Paint;
    invoke-direct { v3, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 1025
    invoke-virtual { v3, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1026
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v3, p2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 1027
    invoke-virtual { v3, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/high16 p2, 16384
    if-eqz p3, :L3
  .line 1029
    invoke-static { p5, v1 }, Ljava/lang/Math;->min(II)I
    move-result p3
    int-to-float p3, p3
    div-float/2addr p3, p2
    div-float/2addr p1, p2
    sub-float/2addr p3, p1
    int-to-float p1, p5
    div-float/2addr p1, p2
    int-to-float p4, v1
    div-float/2addr p4, p2
  .line 1030
    invoke-virtual { v2, p1, p4, p3, v3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    goto :L4
  :L3
  .line 1032
    new-instance p3, Landroid/graphics/RectF;
    int-to-float p5, p5
    int-to-float v0, v1
    const/4 v1, 0
    invoke-direct { p3, v1, v1, p5, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
    div-float/2addr p1, p2
  .line 1034
    invoke-virtual { p3, p1, p1 }, Landroid/graphics/RectF;->inset(FF)V
  .line 1035
    new-instance p1, Landroid/graphics/Path;
    invoke-direct { p1 }, Landroid/graphics/Path;-><init>()V
  .line 1036
    sget-object p2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { p1, p3, p4, p2 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V
  .line 1037
    invoke-virtual { v2, p1, v3 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L4
    return-object p0
.end method

.method public static addCircleBorder(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;
  .registers 9
    const/4 v4, 0
    const/4 v5, 0
    const/4 v3, 1
    move-object v0, p0
    move v1, p1
    move v2, p2
  .line 961
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->addBorder(Landroid/graphics/Bitmap;FIZFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addCircleBorder(Landroid/graphics/Bitmap;FIZ)Landroid/graphics/Bitmap;
  .registers 10
    const/4 v3, 1
    const/4 v4, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v5, p3
  .line 977
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->addBorder(Landroid/graphics/Bitmap;FIZFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addCornerBorder(Landroid/graphics/Bitmap;FIF)Landroid/graphics/Bitmap;
  .registers 10
    const/4 v3, 0
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v4, p3
  .line 895
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->addBorder(Landroid/graphics/Bitmap;FIZFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addCornerBorder(Landroid/graphics/Bitmap;FIFZ)Landroid/graphics/Bitmap;
  .registers 11
    const/4 v3, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v4, p3
    move v5, p4
  .line 947
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->addBorder(Landroid/graphics/Bitmap;FIZFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addCornerBorder(Landroid/graphics/Bitmap;FI[F)Landroid/graphics/Bitmap;
  .registers 10
    const/4 v3, 0
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move-object v4, p3
  .line 911
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->addBorder(Landroid/graphics/Bitmap;FIZ[FZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addCornerBorder(Landroid/graphics/Bitmap;FI[FZ)Landroid/graphics/Bitmap;
  .registers 11
    const/4 v3, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move-object v4, p3
    move v5, p4
  .line 929
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->addBorder(Landroid/graphics/Bitmap;FIZ[FZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addImageWatermark(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;III)Landroid/graphics/Bitmap;
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
  .line 1157
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->addImageWatermark(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addImageWatermark(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIIZ)Landroid/graphics/Bitmap;
  .registers 9
  .line 1177
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 1178
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 1179
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v2
    if-nez v2, :L1
  .line 1180
    new-instance v2, Landroid/graphics/Paint;
    invoke-direct { v2, v1 }, Landroid/graphics/Paint;-><init>(I)V
  .line 1181
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 1182
    invoke-virtual { v2, p4 }, Landroid/graphics/Paint;->setAlpha(I)V
    int-to-float p2, p2
    int-to-float p3, p3
  .line 1183
    invoke-virtual { v1, p1, p2, p3, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  :L1
    if-eqz p5, :L2
  .line 1185
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L2
    if-eq v0, p0, :L2
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
    return-object v0
.end method

.method public static addReflection(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 3
    const/4 v0, 0
  .line 1050
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->addReflection(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static addReflection(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
  .registers 25
    move-object/from16 v7, p0
  .line 1064
    invoke-static/range { p0 .. p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    const/4 v8, 0
    if-eqz v0, :L0
    return-object v8
  :L0
  .line 1066
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v9
  .line 1067
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v10
  .line 1068
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
    const/high16 v0, 16256
    const/high16 v1, -16512
  .line 1069
    invoke-virtual { v5, v0, v1 }, Landroid/graphics/Matrix;->preScale(FF)Z
    sub-int v2, v10, p1
    const/4 v6, 0
    const/4 v1, 0
    move-object/from16 v0, p0
    move v3, v9
    move/from16 v4, p1
  .line 1070
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object v0
    add-int v1, v10, p1
  .line 1072
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v2
    invoke-static { v9, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 1073
    new-instance v11, Landroid/graphics/Canvas;
    invoke-direct { v11, v1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v2, 0
  .line 1074
    invoke-virtual { v11, v7, v2, v2, v8 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    int-to-float v13, v10
  .line 1075
    invoke-virtual { v11, v0, v2, v13, v8 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 1076
    new-instance v2, Landroid/graphics/Paint;
    const/4 v3, 1
    invoke-direct { v2, v3 }, Landroid/graphics/Paint;-><init>(I)V
  .line 1077
    new-instance v3, Landroid/graphics/LinearGradient;
    int-to-float v4, v10
  .line 1079
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v5
    int-to-float v5, v5
    const v20, 16777215
    sget-object v21, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;
    const/4 v15, 0
    const/16 v17, 0
    const v19, 1895825407
    move-object v14, v3
    move/from16 v16, v4
    move/from16 v18, v5
    invoke-direct/range { v14 .. v21 }, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V
  .line 1083
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 1084
    new-instance v3, Landroid/graphics/PorterDuffXfermode;
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v3, v4 }, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
    int-to-float v14, v9
  .line 1085
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    int-to-float v15, v3
    const/4 v12, 0
    move-object/from16 v16, v2
    invoke-virtual/range { v11 .. v16 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 1086
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v2
    if-nez v2, :L1
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    if-eqz p2, :L2
  .line 1087
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v0
    if-nez v0, :L2
    if-eq v1, v7, :L2
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
    return-object v1
.end method

.method public static addTextWatermark(Landroid/graphics/Bitmap;Ljava/lang/String;FIFFZ)Landroid/graphics/Bitmap;
  .registers 12
  .line 1130
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-nez v0, :L2
    if-nez p1, :L0
    goto :L2
  :L0
  .line 1131
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 1132
    new-instance v2, Landroid/graphics/Paint;
    invoke-direct { v2, v1 }, Landroid/graphics/Paint;-><init>(I)V
  .line 1133
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 1134
    invoke-virtual { v2, p3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1135
    invoke-virtual { v2, p2 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 1136
    new-instance p3, Landroid/graphics/Rect;
    invoke-direct { p3 }, Landroid/graphics/Rect;-><init>()V
    const/4 v3, 0
  .line 1137
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v4
    invoke-virtual { v2, p1, v3, v4, p3 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
    add-float/2addr p5, p2
  .line 1138
    invoke-virtual { v1, p1, p4, p5, v2 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    if-eqz p6, :L1
  .line 1139
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L1
    if-eq v0, p0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object v0
  :L2
    const/4 p0, 0
    return-object p0
.end method

.method public static addTextWatermark(Landroid/graphics/Bitmap;Ljava/lang/String;IIFF)Landroid/graphics/Bitmap;
  .registers 13
    int-to-float v2, p2
    const/4 v6, 0
    move-object v0, p0
    move-object v1, p1
    move v3, p3
    move v4, p4
    move v5, p5
  .line 1108
    invoke-static/range { v0 .. v6 }, Lcom/blankj/utilcode/util/ImageUtils;->addTextWatermark(Landroid/graphics/Bitmap;Ljava/lang/String;FIFFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static bitmap2Bytes(Landroid/graphics/Bitmap;)[B
  .registers 3
  .line 80
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v1, 100
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ImageUtils;->bitmap2Bytes(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;I)[B
    move-result-object p0
    return-object p0
.end method

.method public static bitmap2Bytes(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;I)[B
  .registers 4
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 93
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 94
    invoke-virtual { p0, p1, p2, v0 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 95
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    return-object p0
.end method

.method public static bitmap2Drawable(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 150
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p0 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    move-object p0, v0
  :L1
    return-object p0
.end method

.method public static bytes2Bitmap([B)Landroid/graphics/Bitmap;
  .registers 3
    if-eqz p0, :L1
  .line 105
    array-length v0, p0
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  .line 107
    array-length v1, p0
    invoke-static { p0, v0, v1 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object p0
    goto :L2
  :L1
    const/4 p0, 0
  :L2
    return-object p0
.end method

.method public static bytes2Drawable([B)Landroid/graphics/drawable/Drawable;
  .registers 1
  .line 181
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->bytes2Bitmap([B)Landroid/graphics/Bitmap;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->bitmap2Drawable(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method public static calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
  .registers 5
  .line 2336
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
  .line 2337
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    const/4 v1, 1
  :L0
    if-gt v0, p2, :L2
    if-le p0, p1, :L1
    goto :L2
  :L1
    return v1
  :L2
    shr-int/lit8 v0, v0, 1
    shr-int/lit8 p0, p0, 1
    shl-int/lit8 v1, v1, 1
    goto :L0
.end method

.method public static clip(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
  .line 520
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->clip(Landroid/graphics/Bitmap;IIIIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static clip(Landroid/graphics/Bitmap;IIIIZ)Landroid/graphics/Bitmap;
  .registers 7
  .line 540
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 541
    invoke-static { p0, p1, p2, p3, p4 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object p1
    if-eqz p5, :L1
  .line 542
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L1
    if-eq p1, p0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object p1
.end method

.method public static compressByQuality(Landroid/graphics/Bitmap;I)[B
  .registers 3
    const/4 v0, 0
  .line 2144
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->compressByQuality(Landroid/graphics/Bitmap;IZ)[B
    move-result-object p0
    return-object p0
.end method

.method public static compressByQuality(Landroid/graphics/Bitmap;IZ)[B
  .registers 5
  .line 2158
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 2159
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 2160
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    invoke-virtual { p0, v1, p1, v0 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 2161
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
    if-eqz p2, :L1
  .line 2162
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object p1
.end method

.method public static compressByQuality(Landroid/graphics/Bitmap;J)[B
  .registers 4
    const/4 v0, 0
  .line 2174
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->compressByQuality(Landroid/graphics/Bitmap;JZ)[B
    move-result-object p0
    return-object p0
.end method

.method public static compressByQuality(Landroid/graphics/Bitmap;JZ)[B
  .registers 10
  .line 2188
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L10
    const-wide/16 v2, 0
    cmp-long v0, p1, v2
    if-gtz v0, :L0
    goto/16 :L10
  :L0
  .line 2189
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 2190
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v3, 100
    invoke-virtual { p0, v2, v3, v0 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 2192
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v2
    int-to-long v4, v2
    cmp-long v2, v4, p1
    if-gtz v2, :L1
  .line 2193
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
    goto :L8
  :L1
  .line 2195
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->reset()V
  .line 2196
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    invoke-virtual { p0, v2, v1, v0 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 2197
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v2
    int-to-long v4, v2
    cmp-long v2, v4, p1
    if-ltz v2, :L2
  .line 2198
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
    goto :L8
  :L2
    move v2, v1
  :L3
    if-ge v1, v3, :L6
    add-int v2, v1, v3
  .line 2205
    div-int/lit8 v2, v2, 2
  .line 2206
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->reset()V
  .line 2207
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    invoke-virtual { p0, v4, v2, v0 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 2208
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v4
    int-to-long v4, v4
    cmp-long v4, v4, p1
    if-nez v4, :L4
    goto :L6
  :L4
    if-lez v4, :L5
    add-int/lit8 v3, v2, -1
    goto :L3
  :L5
    add-int/lit8 v1, v2, 1
    goto :L3
  :L6
    add-int/lit8 v2, v2, -1
    if-ne v3, v2, :L7
  .line 2218
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->reset()V
  .line 2219
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    invoke-virtual { p0, p1, v1, v0 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  :L7
  .line 2221
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
  :L8
    if-eqz p3, :L9
  .line 2224
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L9
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L9
    return-object p1
  :L10
  .line 2188
    new-array p0, v1, [B
    return-object p0
.end method

.method public static compressBySampleSize(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 3
    const/4 v0, 0
  .line 2237
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->compressBySampleSize(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static compressBySampleSize(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 2272
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->compressBySampleSize(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static compressBySampleSize(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
  .registers 8
  .line 2288
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 2289
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 2290
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 2291
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 2292
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v3, 100
    invoke-virtual { p0, v2, v3, v1 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 2293
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v1
  .line 2294
    array-length v2, v1
    const/4 v3, 0
    invoke-static { v1, v3, v2, v0 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 2295
    invoke-static { v0, p1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p1
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
  .line 2296
    iput-boolean v3, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    if-eqz p3, :L1
  .line 2297
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
  .line 2298
    array-length p0, v1
    invoke-static { v1, v3, p0, v0 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static compressBySampleSize(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
  .registers 6
  .line 2251
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 2252
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
  .line 2253
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
  .line 2254
    new-instance p1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { p1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 2255
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v2, 100
    invoke-virtual { p0, v1, v2, p1 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 2256
    invoke-virtual { p1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
    if-eqz p2, :L1
  .line 2257
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    const/4 p0, 0
  .line 2258
    array-length p2, p1
    invoke-static { p1, p0, p2, v0 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static compressByScale(Landroid/graphics/Bitmap;FF)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 2116
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->scale(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static compressByScale(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
  .registers 4
  .line 2132
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->scale(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static compressByScale(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 2086
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->scale(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static compressByScale(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
  .registers 4
  .line 2102
    invoke-static { p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->scale(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static drawColor(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 3
    const/4 v0, 0
  .line 420
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->drawColor(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static drawColor(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
  .registers 4
  .line 434
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    if-eqz p2, :L1
    goto :L2
  :L1
  .line 435
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p2
    const/4 v0, 1
    invoke-virtual { p0, p2, v0 }, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    move-result-object p0
  :L2
  .line 436
    new-instance p2, Landroid/graphics/Canvas;
    invoke-direct { p2, p0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 437
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->DARKEN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { p2, p1, v0 }, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V
    return-object p0
.end method

.method public static drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
  .registers 6
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 118
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v0, :L1
  .line 119
    move-object v0, p0
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;
  .line 120
    invoke-virtual { v0 }, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v1
    if-eqz v1, :L1
  .line 121
    invoke-virtual { v0 }, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
  :L1
  .line 125
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    const/4 v1, -1
    if-lez v0, :L5
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    if-gtz v0, :L2
    goto :L5
  :L2
  .line 131
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
  .line 132
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
  .line 133
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getOpacity()I
    move-result v3
    if-eq v3, v1, :L3
  .line 134
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    goto :L4
  :L3
  .line 135
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
  :L4
  .line 131
    invoke-static { v0, v2, v1 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    goto :L8
  :L5
  .line 127
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getOpacity()I
    move-result v0
    if-eq v0, v1, :L6
  .line 128
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    goto :L7
  :L6
  .line 129
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
  :L7
    const/4 v1, 1
  .line 126
    invoke-static { v1, v1, v0 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  :L8
  .line 137
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 138
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->getWidth()I
    move-result v2
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->getHeight()I
    move-result v3
    const/4 v4, 0
    invoke-virtual { p0, v4, v4, v2, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 139
    invoke-virtual { p0, v1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    return-object v0
.end method

.method public static drawable2Bytes(Landroid/graphics/drawable/Drawable;)[B
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 160
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->bitmap2Bytes(Landroid/graphics/Bitmap;)[B
    move-result-object p0
  :L1
    return-object p0
.end method

.method public static drawable2Bytes(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap$CompressFormat;I)[B
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 171
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->bitmap2Bytes(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;I)[B
    move-result-object p0
  :L1
    return-object p0
.end method

.method public static fastBlur(Landroid/graphics/Bitmap;FF)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 1260
    invoke-static { p0, p1, p2, v0, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->fastBlur(Landroid/graphics/Bitmap;FFZZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static fastBlur(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
  .registers 5
    const/4 v0, 0
  .line 1280
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->fastBlur(Landroid/graphics/Bitmap;FFZZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static fastBlur(Landroid/graphics/Bitmap;FFZZ)Landroid/graphics/Bitmap;
  .registers 14
  .line 1303
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 1304
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
  .line 1305
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
  .line 1306
    new-instance v7, Landroid/graphics/Matrix;
    invoke-direct { v7 }, Landroid/graphics/Matrix;-><init>()V
  .line 1307
    invoke-virtual { v7, p1, p1 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 1309
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v6
    const/4 v8, 1
    const/4 v3, 0
    const/4 v4, 0
    move-object v2, p0
    invoke-static/range { v2 .. v8 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object v2
  .line 1310
    new-instance v3, Landroid/graphics/Paint;
    const/4 v4, 3
    invoke-direct { v3, v4 }, Landroid/graphics/Paint;-><init>(I)V
  .line 1311
    new-instance v4, Landroid/graphics/Canvas;
    invoke-direct { v4 }, Landroid/graphics/Canvas;-><init>()V
  .line 1312
    new-instance v5, Landroid/graphics/PorterDuffColorFilter;
    const/4 v6, 0
    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v5, v6, v7 }, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V
  .line 1314
    invoke-virtual { v3, v5 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 1315
    invoke-virtual { v4, p1, p1 }, Landroid/graphics/Canvas;->scale(FF)V
    const/4 v5, 0
  .line 1316
    invoke-virtual { v4, v2, v5, v5, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  .line 1318
    invoke-static { v2, p2, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->renderScriptBlur(Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;
    move-result-object p2
    const/high16 v2, 16256
    cmpl-float p1, p1, v2
    if-eqz p1, :L4
    if-eqz p4, :L1
    goto :L4
  :L1
    const/4 p1, 1
  .line 1326
    invoke-static { p2, v0, v1, p1 }, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p1
  .line 1327
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p4
    if-nez p4, :L2
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
    if-eqz p3, :L3
  .line 1328
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L3
    if-eq p1, p0, :L3
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L3
    return-object p1
  :L4
    if-eqz p3, :L5
  .line 1323
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L5
    if-eq p2, p0, :L5
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L5
    return-object p2
.end method

.method public static getBitmap(I)Landroid/graphics/Bitmap;
  .registers 6
  .line 347
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0, p0 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 351
    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct { v0 }, Landroid/graphics/Canvas;-><init>()V
  .line 352
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
  .line 353
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v2
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
  .line 352
    invoke-static { v1, v2, v3 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v1
  .line 355
    invoke-virtual { v0, v1 }, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V
  .line 356
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v2
    invoke-virtual { p0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v3
    const/4 v4, 0
    invoke-virtual { p0, v4, v4, v2, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 357
    invoke-virtual { p0, v0 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    return-object v1
.end method

.method public static getBitmap(III)Landroid/graphics/Bitmap;
  .registers 6
  .line 372
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
  .line 373
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const/4 v2, 1
  .line 374
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 375
    invoke-static { v1, p0, v0 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 376
    invoke-static { v0, p1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p1
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p1, 0
  .line 377
    iput-boolean p1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 378
    invoke-static { v1, p0, v0 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/io/File;)Landroid/graphics/Bitmap;
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 227
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/io/File;II)Landroid/graphics/Bitmap;
  .registers 5
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 240
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 241
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 242
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 243
    invoke-static { v0, p1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p1
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p1, 0
  .line 244
    iput-boolean p1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 245
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/io/FileDescriptor;)Landroid/graphics/Bitmap;
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 389
    invoke-static { p0 }, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/io/FileDescriptor;II)Landroid/graphics/Bitmap;
  .registers 6
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 404
    new-instance v1, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v1 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v2, 1
  .line 405
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 406
    invoke-static { p0, v0, v1 }, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 407
    invoke-static { v1, p1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p1
    iput p1, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p1, 0
  .line 408
    iput-boolean p1, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 409
    invoke-static { p0, v0, v1 }, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 285
    invoke-static { p0 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/io/InputStream;II)Landroid/graphics/Bitmap;
  .registers 6
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 298
    new-instance v1, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v1 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v2, 1
  .line 299
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 300
    invoke-static { p0, v0, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 301
    invoke-static { v1, p1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p1
    iput p1, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p1, 0
  .line 302
    iput-boolean p1, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 303
    invoke-static { p0, v0, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
  .registers 2
  .line 255
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 256
    invoke-static { p0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;
  .registers 5
  .line 268
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 269
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 270
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 271
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 272
    invoke-static { v0, p1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p1
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p1, 0
  .line 273
    iput-boolean p1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 274
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap([BI)Landroid/graphics/Bitmap;
  .registers 3
  .line 314
    array-length v0, p0
    if-nez v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 315
    array-length v0, p0
    invoke-static { p0, p1, v0 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap([BIII)Landroid/graphics/Bitmap;
  .registers 6
  .line 331
    array-length v0, p0
    if-nez v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 332
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 333
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 334
    array-length v1, p0
    invoke-static { p0, p1, v1, v0 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 335
    invoke-static { v0, p2, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p2
    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p2, 0
  .line 336
    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 337
    array-length p2, p0
    invoke-static { p0, p1, p2, v0 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getImageType(Ljava/io/File;)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L11
  .catchall { :L0 .. :L1 } :L10
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L9
  .catchall { :L1 .. :L2 } :L18
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L5
  .catch Ljava/io/IOException; { :L7 .. :L8 } :L16
  .catchall { :L12 .. :L13 } :L18
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .registers 3
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 1991
    new-instance v1, Ljava/io/FileInputStream;
    invoke-direct { v1, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  :L1
  .line 1992
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ImageUtils;->getImageType(Ljava/io/InputStream;)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    move-result-object p0
  :L2
    if-eqz p0, :L7
  :L3
  .line 2001
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L4
    goto :L6
  :L5
    move-exception v0
  .line 2004
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L6
    return-object p0
  :L7
  .line 2001
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L8
    goto :L17
  :L9
    move-exception p0
    goto :L12
  :L10
    move-exception p0
    goto :L19
  :L11
    move-exception p0
    move-object v1, v0
  :L12
  .line 1997
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    if-eqz v1, :L17
  :L14
  .line 2001
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L15
    goto :L17
  :L16
    move-exception p0
  .line 2004
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L17
    return-object v0
  :L18
    move-exception p0
    move-object v0, v1
  :L19
    if-eqz v0, :L23
  :L20
  .line 2001
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L21
    goto :L23
  :L22
    move-exception v0
  .line 2004
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L23
  .line 2006
    throw p0
.end method

.method private static getImageType(Ljava/io/InputStream;)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L3
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
    const/16 v1, 12
  :L1
  .line 2013
    new-array v1, v1, [B
  .line 2014
    invoke-virtual { p0, v1 }, Ljava/io/InputStream;->read([B)I
    move-result p0
    const/4 v2, -1
    if-eq p0, v2, :L2
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ImageUtils;->getImageType([B)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    move-result-object v0
  :L2
    return-object v0
  :L3
    move-exception p0
  .line 2016
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return-object v0
.end method

.method public static getImageType(Ljava/lang/String;)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
  .registers 1
  .line 1978
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->getImageType(Ljava/io/File;)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    move-result-object p0
    return-object p0
.end method

.method private static getImageType([B)Lcom/blankj/utilcode/util/ImageUtils$ImageType;
  .registers 2
  .line 2022
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->bytes2HexString([B)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object p0
  .line 2023
    const-string v0, "FFD8FF"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 2024
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_JPG:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
  :L0
  .line 2025
    const-string v0, "89504E47"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
  .line 2026
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_PNG:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
  :L1
  .line 2027
    const-string v0, "47494638"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
  .line 2028
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_GIF:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
  :L2
  .line 2029
    const-string v0, "49492A00"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L8
    const-string v0, "4D4D002A"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L3
    goto :L8
  :L3
  .line 2031
    const-string v0, "424D"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L4
  .line 2032
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_BMP:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
  :L4
  .line 2033
    const-string v0, "52494646"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L5
    const-string v0, "57454250"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L5
  .line 2034
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_WEBP:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
  :L5
  .line 2035
    const-string v0, "00000100"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L7
    const-string v0, "00000200"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L6
    goto :L7
  :L6
  .line 2038
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_UNKNOWN:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
  :L7
  .line 2036
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_ICO:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
  :L8
  .line 2030
    sget-object p0, Lcom/blankj/utilcode/util/ImageUtils$ImageType;->TYPE_TIFF:Lcom/blankj/utilcode/util/ImageUtils$ImageType;
    return-object p0
.end method

.method public static getRotateDegree(Ljava/lang/String;)I
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L5
  .registers 3
  :L0
  .line 665
    new-instance v0, Landroid/media/ExifInterface;
    invoke-direct { v0, p0 }, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V
  .line 666
    const-string p0, "Orientation"
    const/4 v1, 1
    invoke-virtual { v0, p0, v1 }, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I
    move-result p0
  :L1
    const/4 v0, 3
    if-eq p0, v0, :L4
    const/4 v0, 6
    if-eq p0, v0, :L3
    const/16 v0, 8
    if-eq p0, v0, :L2
    const/4 p0, 0
    return p0
  :L2
    const/16 p0, 270
    return p0
  :L3
    const/16 p0, 90
    return p0
  :L4
    const/16 p0, 180
    return p0
  :L5
    move-exception p0
  .line 681
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    const/4 p0, -1
    return p0
.end method

.method public static getSize(Ljava/io/File;)[I
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
  .line 2318
    filled-new-array { p0, p0 }, [I
    move-result-object p0
    return-object p0
  :L0
  .line 2319
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 2320
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 2321
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 2322
    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    filled-new-array { p0, v0 }, [I
    move-result-object p0
    return-object p0
.end method

.method public static getSize(Ljava/lang/String;)[I
  .registers 1
  .line 2308
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->getSize(Ljava/io/File;)[I
    move-result-object p0
    return-object p0
.end method

.method private static isBMP([B)Z
  .registers 4
  .line 2063
    array-length v0, p0
    const/4 v1, 2
    const/4 v2, 0
    if-lt v0, v1, :L0
    aget-byte v0, p0, v2
    const/16 v1, 66
    if-ne v0, v1, :L0
    const/4 v0, 1
    aget-byte p0, p0, v0
    const/16 v1, 77
    if-ne p0, v1, :L0
    move v2, v0
  :L0
    return v2
.end method

.method private static isEmptyBitmap(Landroid/graphics/Bitmap;)Z
  .registers 2
    if-eqz p0, :L1
  .line 2068
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method private static isGIF([B)Z
  .registers 5
  .line 2048
    array-length v0, p0
    const/4 v1, 6
    const/4 v2, 0
    if-lt v0, v1, :L1
    aget-byte v0, p0, v2
    const/16 v1, 71
    if-ne v0, v1, :L1
    const/4 v0, 1
    aget-byte v1, p0, v0
    const/16 v3, 73
    if-ne v1, v3, :L1
    const/4 v1, 2
    aget-byte v1, p0, v1
    const/16 v3, 70
    if-ne v1, v3, :L1
    const/4 v1, 3
    aget-byte v1, p0, v1
    const/16 v3, 56
    if-ne v1, v3, :L1
    const/4 v1, 4
    aget-byte v1, p0, v1
    const/16 v3, 55
    if-eq v1, v3, :L0
    const/16 v3, 57
    if-ne v1, v3, :L1
  :L0
    const/4 v1, 5
    aget-byte p0, p0, v1
    const/16 v1, 97
    if-ne p0, v1, :L1
    move v2, v0
  :L1
    return v2
.end method

.method public static isImage(Ljava/io/File;)Z
  .registers 2
    if-eqz p0, :L1
  .line 1948
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 1951
    invoke-virtual { p0 }, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isImage(Ljava/lang/String;)Z
    move-result p0
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method

.method public static isImage(Ljava/lang/String;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
    const/4 v0, 0
  :L0
  .line 1962
    new-instance v1, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v1 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v2, 1
  .line 1963
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 1964
    invoke-static { p0, v1 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 1965
    iget p0, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    if-lez p0, :L2
    iget p0, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I
  :L1
    if-lez p0, :L2
    move v0, v2
  :L2
    return v0
.end method

.method private static isJPEG([B)Z
  .registers 4
  .line 2043
    array-length v0, p0
    const/4 v1, 2
    const/4 v2, 0
    if-lt v0, v1, :L0
    aget-byte v0, p0, v2
    const/4 v1, -1
    if-ne v0, v1, :L0
    const/4 v0, 1
    aget-byte p0, p0, v0
    const/16 v1, -40
    if-ne p0, v1, :L0
    move v2, v0
  :L0
    return v2
.end method

.method private static isPNG([B)Z
  .registers 6
  .line 2055
    array-length v0, p0
    const/16 v1, 8
    const/4 v2, 0
    if-lt v0, v1, :L0
    aget-byte v0, p0, v2
    const/16 v1, -119
    if-ne v0, v1, :L0
    const/4 v0, 1
    aget-byte v1, p0, v0
    const/16 v3, 80
    if-ne v1, v3, :L0
    const/4 v1, 2
    aget-byte v1, p0, v1
    const/16 v3, 78
    if-ne v1, v3, :L0
    const/4 v1, 3
    aget-byte v1, p0, v1
    const/16 v3, 71
    if-ne v1, v3, :L0
    const/4 v1, 4
    aget-byte v1, p0, v1
    const/16 v3, 13
    if-ne v1, v3, :L0
    const/4 v1, 5
    aget-byte v1, p0, v1
    const/16 v3, 10
    if-ne v1, v3, :L0
    const/4 v1, 6
    aget-byte v1, p0, v1
    const/16 v4, 26
    if-ne v1, v4, :L0
    const/4 v1, 7
    aget-byte p0, p0, v1
    if-ne p0, v3, :L0
    move v2, v0
  :L0
    return v2
.end method

.method public static renderScriptBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
  .registers 3
    const/4 v0, 0
  .line 1344
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->renderScriptBlur(Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static renderScriptBlur(Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;
  .catchall { :L2 .. :L3 } :L5
  .registers 6
    const/4 v0, 1
    if-eqz p2, :L0
    goto :L1
  :L0
  .line 1362
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p2
    invoke-virtual { p0, p2, v0 }, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    move-result-object p0
  :L1
    const/4 p2, 0
  :L2
  .line 1364
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-static { v1 }, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;
    move-result-object p2
  .line 1365
    new-instance v1, Landroid/renderscript/RenderScript$RSMessageHandler;
    invoke-direct { v1 }, Landroid/renderscript/RenderScript$RSMessageHandler;-><init>()V
    invoke-virtual { p2, v1 }, Landroid/renderscript/RenderScript;->setMessageHandler(Landroid/renderscript/RenderScript$RSMessageHandler;)V
  .line 1366
    sget-object v1, Landroid/renderscript/Allocation$MipmapControl;->MIPMAP_NONE:Landroid/renderscript/Allocation$MipmapControl;
    invoke-static { p2, p0, v1, v0 }, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;Landroid/renderscript/Allocation$MipmapControl;I)Landroid/renderscript/Allocation;
    move-result-object v0
  .line 1370
    invoke-virtual { v0 }, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;
    move-result-object v1
    invoke-static { p2, v1 }, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;
    move-result-object v1
  .line 1371
    invoke-static { p2 }, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;
    move-result-object v2
    invoke-static { p2, v2 }, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;
    move-result-object v2
  .line 1372
    invoke-virtual { v2, v0 }, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V
  .line 1373
    invoke-virtual { v2, p1 }, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V
  .line 1374
    invoke-virtual { v2, v1 }, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V
  .line 1375
    invoke-virtual { v1, p0 }, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V
  :L3
    if-eqz p2, :L4
  .line 1378
    invoke-virtual { p2 }, Landroid/renderscript/RenderScript;->destroy()V
  :L4
    return-object p0
  :L5
    move-exception p0
    if-eqz p2, :L6
    invoke-virtual { p2 }, Landroid/renderscript/RenderScript;->destroy()V
  :L6
  .line 1380
    throw p0
.end method

.method public static rotate(Landroid/graphics/Bitmap;IFF)Landroid/graphics/Bitmap;
  .registers 5
    const/4 v0, 0
  .line 630
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->rotate(Landroid/graphics/Bitmap;IFFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static rotate(Landroid/graphics/Bitmap;IFFZ)Landroid/graphics/Bitmap;
  .registers 12
  .line 648
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    if-nez p1, :L1
    return-object p0
  :L1
  .line 650
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
    int-to-float p1, p1
  .line 651
    invoke-virtual { v5, p1, p2, p3 }, Landroid/graphics/Matrix;->setRotate(FFF)V
  .line 652
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    const/4 v6, 1
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p0
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p1
    if-eqz p4, :L2
  .line 653
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L2
    if-eq p1, p0, :L2
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
    return-object p1
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;)Z
  .registers 5
    const/16 v0, 100
    const/4 v1, 0
  .line 1623
    invoke-static { p0, p1, p2, v0, v1 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    return p0
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;I)Z
  .registers 5
    const/4 v0, 0
  .line 1689
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    return p0
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L11
  .catchall { :L3 .. :L4 } :L10
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L9
  .catchall { :L4 .. :L5 } :L8
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catchall { :L12 .. :L13 } :L10
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L7
  .catch Ljava/io/IOException; { :L17 .. :L18 } :L19
  .registers 9
  .line 1731
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    const-string v1, "ImageUtils"
    const/4 v2, 0
    if-eqz v0, :L0
  .line 1732
    const-string p0, "bitmap is empty."
    invoke-static { v1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v2
  :L0
  .line 1735
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v0
    if-eqz v0, :L1
  .line 1736
    const-string p0, "bitmap is recycled."
    invoke-static { v1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v2
  :L1
  .line 1739
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->createFileByDeleteOldFile(Ljava/io/File;)Z
    move-result v0
    if-nez v0, :L2
  .line 1740
    new-instance p0, Ljava/lang/StringBuilder;
    const-string p2, "create or delete file <"
    invoke-direct { p0, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "> failed."
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v2
  :L2
    const/4 v0, 0
  :L3
  .line 1746
    new-instance v1, Ljava/io/BufferedOutputStream;
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct { v3, p1 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-direct { v1, v3 }, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L4
  .line 1747
    invoke-virtual { p0, p2, p3, v1 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    move-result v2
    if-eqz p4, :L5
  .line 1748
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L5
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L5
  .line 1754
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L6
    goto :L15
  :L7
    move-exception p0
  .line 1757
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    goto :L15
  :L8
    move-exception p0
    move-object v0, v1
    goto :L16
  :L9
    move-exception p0
    move-object v0, v1
    goto :L12
  :L10
    move-exception p0
    goto :L16
  :L11
    move-exception p0
  :L12
  .line 1750
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    if-eqz v0, :L15
  :L14
  .line 1754
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  :L15
    return v2
  :L16
    if-eqz v0, :L20
  :L17
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  :L18
    goto :L20
  :L19
    move-exception p1
  .line 1757
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L20
  .line 1759
    throw p0
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;Z)Z
  .registers 5
    const/16 v0, 100
  .line 1655
    invoke-static { p0, p1, p2, v0, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    return p0
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;)Z
  .registers 5
    const/16 v0, 100
    const/4 v1, 0
  .line 1611
    invoke-static { p0, p1, p2, v0, v1 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    return p0
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;I)Z
  .registers 5
  .line 1674
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    const/4 v0, 0
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    return p0
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
  .registers 5
  .line 1710
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFileByPath(Ljava/lang/String;)Ljava/io/File;
    move-result-object p1
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    return p0
.end method

.method public static save(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;Z)Z
  .registers 5
    const/16 v0, 100
  .line 1639
    invoke-static { p0, p1, p2, v0, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    return p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;)Ljava/io/File;
  .registers 5
    const/16 v0, 100
    const/4 v1, 0
  .line 1771
    const-string v2, ""
    invoke-static { p0, v2, p1, v0, v1 }, Lcom/blankj/utilcode/util/ImageUtils;->save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;I)Ljava/io/File;
  .registers 5
  .line 1800
    const-string v0, ""
    const/4 v1, 0
    invoke-static { p0, v0, p1, p2, v1 }, Lcom/blankj/utilcode/util/ImageUtils;->save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
  .registers 5
  .line 1818
    const-string v0, ""
    invoke-static { p0, v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;Z)Ljava/io/File;
  .registers 5
  .line 1784
    const-string v0, ""
    const/16 v1, 100
    invoke-static { p0, v0, p1, v1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;)Ljava/io/File;
  .registers 5
    const/16 v0, 100
    const/4 v1, 0
  .line 1831
    invoke-static { p0, p1, p2, v0, v1 }, Lcom/blankj/utilcode/util/ImageUtils;->save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;I)Ljava/io/File;
  .registers 5
    const/4 v0, 0
  .line 1864
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L17
  .catchall { :L8 .. :L9 } :L16
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L15
  .catchall { :L9 .. :L10 } :L24
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catchall { :L18 .. :L19 } :L24
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .catch Ljava/io/IOException; { :L26 .. :L27 } :L28
  .registers 12
  .line 1884
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object p1
  :L0
  .line 1885
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    invoke-virtual { v0, p2 }, Landroid/graphics/Bitmap$CompressFormat;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const-string v0, "JPG"
    goto :L2
  :L1
    invoke-virtual { p2 }, Landroid/graphics/Bitmap$CompressFormat;->name()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 1886
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "."
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 1887
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 29
    const-string v3, "/"
    const/4 v4, 0
    const/4 v5, 1
    const/4 v6, 0
    if-ge v1, v2, :L5
  .line 1888
    new-array v1, v5, [Ljava/lang/String;
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"
    aput-object v2, v1, v4
    invoke-static { v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->isGranted([Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L3
  .line 1889
    const-string p0, "ImageUtils"
    const-string p1, "save to album need storage permission"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-object v6
  :L3
  .line 1892
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;
    invoke-static { v1 }, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
  .line 1893
    new-instance v2, Ljava/io/File;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v2, v1, p1 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 1894
    invoke-static { p0, v2, p2, p3, p4 }, Lcom/blankj/utilcode/util/ImageUtils;->save(Landroid/graphics/Bitmap;Ljava/io/File;Landroid/graphics/Bitmap$CompressFormat;IZ)Z
    move-result p0
    if-nez p0, :L4
    return-object v6
  :L4
  .line 1897
    invoke-static { v2 }, Lcom/blankj/utilcode/util/UtilsBridge;->notifySystemToScan(Ljava/io/File;)V
    return-object v2
  :L5
  .line 1900
    new-instance p4, Landroid/content/ContentValues;
    invoke-direct { p4 }, Landroid/content/ContentValues;-><init>()V
  .line 1901
    const-string v1, "_display_name"
    invoke-virtual { p4, v1, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 1902
    const-string v0, "mime_type"
    const-string v1, "image/*"
    invoke-virtual { p4, v0, v1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 1904
    invoke-static { }, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;
    move-result-object v0
    const-string v1, "mounted"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 1905
    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    goto :L7
  :L6
  .line 1907
    sget-object v0, Landroid/provider/MediaStore$Images$Media;->INTERNAL_CONTENT_URI:Landroid/net/Uri;
  :L7
  .line 1909
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v2, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v1, "relative_path"
    invoke-virtual { p4, v1, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  .line 1910
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    const-string v1, "is_pending"
    invoke-virtual { p4, v1, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
  .line 1911
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p1
    invoke-virtual { p1, v0, p4 }, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object p1
    if-nez p1, :L8
    return-object v6
  :L8
  .line 1917
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v0
  :L9
  .line 1918
    invoke-virtual { p0, p2, p3, v0 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 1920
    invoke-virtual { p4 }, Landroid/content/ContentValues;->clear()V
  .line 1921
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-virtual { p4, v1, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
  .line 1922
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    invoke-virtual { p0, p1, p4, v6, v6 }, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
  .line 1924
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->uri2File(Landroid/net/Uri;)Ljava/io/File;
    move-result-object p0
  :L10
    if-eqz v0, :L14
  :L11
  .line 1932
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  :L12
    goto :L14
  :L13
    move-exception p1
  .line 1935
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L14
    return-object p0
  :L15
    move-exception p0
    goto :L18
  :L16
    move-exception p0
    goto :L25
  :L17
    move-exception p0
    move-object v0, v6
  :L18
  .line 1926
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p2
    invoke-virtual { p2, p1, v6, v6 }, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
  .line 1927
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L19
    if-eqz v0, :L23
  :L20
  .line 1932
    invoke-virtual { v0 }, Ljava/io/OutputStream;->close()V
  :L21
    goto :L23
  :L22
    move-exception p0
  .line 1935
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L23
    return-object v6
  :L24
    move-exception p0
    move-object v6, v0
  :L25
    if-eqz v6, :L29
  :L26
  .line 1932
    invoke-virtual { v6 }, Ljava/io/OutputStream;->close()V
  :L27
    goto :L29
  :L28
    move-exception p1
  .line 1935
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L29
  .line 1937
    throw p0
.end method

.method public static save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;Z)Ljava/io/File;
  .registers 5
    const/16 v0, 100
  .line 1846
    invoke-static { p0, p1, p2, v0, p3 }, Lcom/blankj/utilcode/util/ImageUtils;->save2Album(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;IZ)Ljava/io/File;
    move-result-object p0
    return-object p0
.end method

.method public static scale(Landroid/graphics/Bitmap;FF)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 481
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->scale(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static scale(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
  .registers 11
  .line 497
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 498
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
  .line 499
    invoke-virtual { v5, p1, p2 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 500
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    const/4 v6, 1
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p0
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p1
    if-eqz p3, :L1
  .line 501
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L1
    if-eq p1, p0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object p1
.end method

.method public static scale(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 450
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->scale(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static scale(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
  .registers 5
  .line 466
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    const/4 v0, 1
  .line 467
    invoke-static { p0, p1, p2, v0 }, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p1
    if-eqz p3, :L1
  .line 468
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L1
    if-eq p1, p0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object p1
.end method

.method public static skew(Landroid/graphics/Bitmap;FF)Landroid/graphics/Bitmap;
  .registers 9
    const/4 v4, 0
    const/4 v5, 0
    const/4 v3, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
  .line 555
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->skew(Landroid/graphics/Bitmap;FFFFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static skew(Landroid/graphics/Bitmap;FFFF)Landroid/graphics/Bitmap;
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
  .line 589
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->skew(Landroid/graphics/Bitmap;FFFFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static skew(Landroid/graphics/Bitmap;FFFFZ)Landroid/graphics/Bitmap;
  .registers 13
  .line 609
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 610
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
  .line 611
    invoke-virtual { v5, p1, p2, p3, p4 }, Landroid/graphics/Matrix;->setSkew(FFFF)V
  .line 612
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    const/4 v6, 1
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p0
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p1
    if-eqz p5, :L1
  .line 613
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L1
    if-eq p1, p0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object p1
.end method

.method public static skew(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
  .registers 10
    const/4 v3, 0
    const/4 v4, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v5, p3
  .line 571
    invoke-static/range { v0 .. v5 }, Lcom/blankj/utilcode/util/ImageUtils;->skew(Landroid/graphics/Bitmap;FFFFZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static stackBlur(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 3
    const/4 v0, 0
  .line 1392
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->stackBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static stackBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
  .registers 39
    const/4 v0, 1
    if-eqz p2, :L0
    move-object/from16 v1, p0
    goto :L1
  :L0
  .line 1404
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v1
    move-object/from16 v2, p0
    invoke-virtual { v2, v1, v0 }, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    move-result-object v1
  :L1
    move/from16 v2, p1
    if-ge v2, v0, :L2
    move v10, v0
    goto :L3
  :L2
    move v10, v2
  :L3
  .line 1408
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v11
  .line 1409
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v12
    mul-int v13, v11, v12
  .line 1411
    new-array v14, v13, [I
    const/4 v6, 0
    const/4 v7, 0
    const/4 v4, 0
    move-object v2, v1
    move-object v3, v14
    move v5, v11
    move v8, v11
    move v9, v12
  .line 1412
    invoke-virtual/range { v2 .. v9 }, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    add-int/lit8 v2, v11, -1
    add-int/lit8 v3, v12, -1
    add-int v4, v10, v10
    add-int/lit8 v5, v4, 1
  .line 1419
    new-array v6, v13, [I
  .line 1420
    new-array v7, v13, [I
  .line 1421
    new-array v8, v13, [I
  .line 1423
    invoke-static { v11, v12 }, Ljava/lang/Math;->max(II)I
    move-result v9
    new-array v9, v9, [I
    const/4 v13, 2
    add-int/2addr v4, v13
    shr-int/2addr v4, v0
    mul-int/2addr v4, v4
    mul-int/lit16 v15, v4, 256
  .line 1427
    new-array v0, v15, [I
    const/4 v13, 0
  :L4
    if-ge v13, v15, :L5
  .line 1429
    div-int v17, v13, v4
    aput v17, v0, v13
    add-int/lit8 v13, v13, 1
    goto :L4
  :L5
    const/4 v13, 2
  .line 1434
    new-array v4, v13, [I
    const/4 v13, 3
    const/4 v15, 1
    aput v13, v4, v15
    const/4 v13, 0
    aput v5, v4, v13
    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v13, v4 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [[I
    add-int/lit8 v13, v10, 1
    const/4 v15, 0
    const/16 v17, 0
    const/16 v18, 0
  :L6
    if-ge v15, v12, :L15
    move-object/from16 p2, v1
    neg-int v1, v10
    move/from16 v27, v12
    const/16 v19, 0
    const/16 v20, 0
    const/16 v21, 0
    const/16 v22, 0
    const/16 v23, 0
    const/16 v24, 0
    const/16 v25, 0
    const/16 v26, 0
    move v12, v1
    const/4 v1, 0
  :L7
    const v28, 65280
    const/high16 v29, 255
    if-gt v12, v10, :L10
    move/from16 v30, v3
    move-object/from16 v31, v9
    const/4 v3, 0
  .line 1446
    invoke-static { v12, v3 }, Ljava/lang/Math;->max(II)I
    move-result v9
    invoke-static { v2, v9 }, Ljava/lang/Math;->min(II)I
    move-result v9
    add-int v9, v17, v9
    aget v9, v14, v9
    add-int v32, v12, v10
  .line 1447
    aget-object v32, v4, v32
    and-int v29, v9, v29
    shr-int/lit8 v29, v29, 16
  .line 1448
    aput v29, v32, v3
    and-int v28, v9, v28
    shr-int/lit8 v28, v28, 8
    const/16 v16, 1
  .line 1449
    aput v28, v32, v16
    and-int/lit16 v9, v9, 255
    const/16 v28, 2
  .line 1450
    aput v9, v32, v28
  .line 1451
    invoke-static { v12 }, Ljava/lang/Math;->abs(I)I
    move-result v9
    sub-int v9, v13, v9
  .line 1452
    aget v29, v32, v3
    mul-int v3, v29, v9
    add-int/2addr v1, v3
  .line 1453
    aget v3, v32, v16
    mul-int v33, v3, v9
    add-int v19, v19, v33
  .line 1454
    aget v32, v32, v28
    mul-int v9, v9, v32
    add-int v20, v20, v9
    if-lez v12, :L8
    add-int v24, v24, v29
    add-int v25, v25, v3
    add-int v26, v26, v32
    goto :L9
  :L8
    add-int v21, v21, v29
    add-int v22, v22, v3
    add-int v23, v23, v32
  :L9
    add-int/lit8 v12, v12, 1
    move/from16 v3, v30
    move-object/from16 v9, v31
    goto :L7
  :L10
    move/from16 v30, v3
    move-object/from16 v31, v9
    move v3, v1
    move v9, v10
    const/4 v1, 0
  :L11
    if-ge v1, v11, :L14
  .line 1469
    aget v12, v0, v3
    aput v12, v6, v17
  .line 1470
    aget v12, v0, v19
    aput v12, v7, v17
  .line 1471
    aget v12, v0, v20
    aput v12, v8, v17
    sub-int v3, v3, v21
    sub-int v19, v19, v22
    sub-int v20, v20, v23
    sub-int v12, v9, v10
    add-int/2addr v12, v5
  .line 1478
    rem-int/2addr v12, v5
    aget-object v12, v4, v12
    const/16 v32, 0
  .line 1480
    aget v33, v12, v32
    sub-int v21, v21, v33
    const/16 v16, 1
  .line 1481
    aget v32, v12, v16
    sub-int v22, v22, v32
    const/16 v32, 2
  .line 1482
    aget v33, v12, v32
    sub-int v23, v23, v33
    if-nez v15, :L12
    add-int v32, v1, v10
    move-object/from16 v33, v0
    add-int/lit8 v0, v32, 1
  .line 1485
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
    aput v0, v31, v1
    goto :L13
  :L12
    move-object/from16 v33, v0
  :L13
  .line 1487
    aget v0, v31, v1
    add-int v0, v18, v0
    aget v0, v14, v0
    and-int v32, v0, v29
    shr-int/lit8 v32, v32, 16
    const/16 v34, 0
  .line 1489
    aput v32, v12, v34
    and-int v34, v0, v28
    shr-int/lit8 v34, v34, 8
    const/16 v16, 1
  .line 1490
    aput v34, v12, v16
    and-int/lit16 v0, v0, 255
    const/16 v35, 2
  .line 1491
    aput v0, v12, v35
    add-int v24, v24, v32
    add-int v25, v25, v34
    add-int v26, v26, v0
    add-int v3, v3, v24
    add-int v19, v19, v25
    add-int v20, v20, v26
    add-int/lit8 v9, v9, 1
  .line 1501
    rem-int/2addr v9, v5
  .line 1502
    rem-int v0, v9, v5
    aget-object v0, v4, v0
    const/4 v12, 0
  .line 1504
    aget v32, v0, v12
    add-int v21, v21, v32
    const/4 v12, 1
  .line 1505
    aget v34, v0, v12
    add-int v22, v22, v34
    const/4 v12, 2
  .line 1506
    aget v0, v0, v12
    add-int v23, v23, v0
    sub-int v24, v24, v32
    sub-int v25, v25, v34
    sub-int v26, v26, v0
    add-int/lit8 v17, v17, 1
    add-int/lit8 v1, v1, 1
    move-object/from16 v0, v33
    goto/16 :L11
  :L14
    move-object/from16 v33, v0
    add-int v18, v18, v11
    add-int/lit8 v15, v15, 1
    move-object/from16 v1, p2
    move/from16 v12, v27
    move/from16 v3, v30
    move-object/from16 v9, v31
    goto/16 :L6
  :L15
    move-object/from16 v33, v0
    move-object/from16 p2, v1
    move/from16 v30, v3
    move-object/from16 v31, v9
    move/from16 v27, v12
    const/4 v0, 0
  :L16
    if-ge v0, v11, :L25
    neg-int v1, v10
    mul-int v2, v1, v11
    move/from16 v20, v5
    move-object/from16 v21, v14
    const/4 v3, 0
    const/4 v9, 0
    const/4 v12, 0
    const/4 v15, 0
    const/16 v17, 0
    const/16 v18, 0
    const/16 v19, 0
    move v5, v1
    move v14, v2
    const/4 v1, 0
    const/4 v2, 0
  :L17
    if-gt v5, v10, :L21
    move/from16 v22, v11
    const/4 v11, 0
  .line 1520
    invoke-static { v11, v14 }, Ljava/lang/Math;->max(II)I
    move-result v23
    add-int v23, v23, v0
    add-int v24, v5, v10
  .line 1522
    aget-object v24, v4, v24
  .line 1524
    aget v25, v6, v23
    aput v25, v24, v11
  .line 1525
    aget v11, v7, v23
    const/16 v16, 1
    aput v11, v24, v16
  .line 1526
    aget v11, v8, v23
    const/16 v25, 2
    aput v11, v24, v25
  .line 1528
    invoke-static { v5 }, Ljava/lang/Math;->abs(I)I
    move-result v11
    sub-int v11, v13, v11
  .line 1530
    aget v25, v6, v23
    mul-int v25, v25, v11
    add-int v1, v1, v25
  .line 1531
    aget v25, v7, v23
    mul-int v25, v25, v11
    add-int v2, v2, v25
  .line 1532
    aget v23, v8, v23
    mul-int v23, v23, v11
    add-int v3, v3, v23
    if-lez v5, :L18
    const/4 v11, 0
  .line 1535
    aget v23, v24, v11
    add-int v17, v17, v23
    const/16 v16, 1
  .line 1536
    aget v23, v24, v16
    add-int v18, v18, v23
    const/16 v23, 2
  .line 1537
    aget v24, v24, v23
    add-int v19, v19, v24
    goto :L19
  :L18
    const/4 v11, 0
    const/16 v16, 1
    const/16 v23, 2
  .line 1539
    aget v25, v24, v11
    add-int v9, v9, v25
  .line 1540
    aget v11, v24, v16
    add-int/2addr v12, v11
  .line 1541
    aget v11, v24, v23
    add-int/2addr v15, v11
  :L19
    move/from16 v11, v30
    if-ge v5, v11, :L20
    add-int v14, v14, v22
  :L20
    add-int/lit8 v5, v5, 1
    move/from16 v30, v11
    move/from16 v11, v22
    goto :L17
  :L21
    move/from16 v22, v11
    move/from16 v11, v30
    move/from16 v23, v0
    move/from16 v24, v10
    move/from16 v14, v27
    const/4 v5, 0
  :L22
    if-ge v5, v14, :L24
    const/high16 v25, -256
  .line 1552
    aget v26, v21, v23
    and-int v25, v26, v25
    aget v26, v33, v1
    shl-int/lit8 v26, v26, 16
    or-int v25, v25, v26
    aget v26, v33, v2
    shl-int/lit8 v26, v26, 8
    or-int v25, v25, v26
    aget v26, v33, v3
    or-int v25, v25, v26
    aput v25, v21, v23
    sub-int/2addr v1, v9
    sub-int/2addr v2, v12
    sub-int/2addr v3, v15
    sub-int v25, v24, v10
    add-int v25, v25, v20
  .line 1559
    rem-int v25, v25, v20
    aget-object v25, v4, v25
    const/16 v26, 0
  .line 1561
    aget v27, v25, v26
    sub-int v9, v9, v27
    const/16 v16, 1
  .line 1562
    aget v26, v25, v16
    sub-int v12, v12, v26
    const/16 v26, 2
  .line 1563
    aget v27, v25, v26
    sub-int v15, v15, v27
    move/from16 v26, v10
    if-nez v0, :L23
    add-int v10, v5, v13
  .line 1566
    invoke-static { v10, v11 }, Ljava/lang/Math;->min(II)I
    move-result v10
    mul-int v10, v10, v22
    aput v10, v31, v5
  :L23
  .line 1568
    aget v10, v31, v5
    add-int/2addr v10, v0
  .line 1570
    aget v27, v6, v10
    const/16 v28, 0
    aput v27, v25, v28
  .line 1571
    aget v28, v7, v10
    const/16 v16, 1
    aput v28, v25, v16
  .line 1572
    aget v10, v8, v10
    const/16 v29, 2
    aput v10, v25, v29
    add-int v17, v17, v27
    add-int v18, v18, v28
    add-int v19, v19, v10
    add-int v1, v1, v17
    add-int v2, v2, v18
    add-int v3, v3, v19
    add-int/lit8 v24, v24, 1
  .line 1582
    rem-int v24, v24, v20
  .line 1583
    aget-object v10, v4, v24
    const/16 v25, 0
  .line 1585
    aget v27, v10, v25
    add-int v9, v9, v27
    const/16 v16, 1
  .line 1586
    aget v28, v10, v16
    add-int v12, v12, v28
    const/16 v29, 2
  .line 1587
    aget v10, v10, v29
    add-int/2addr v15, v10
    sub-int v17, v17, v27
    sub-int v18, v18, v28
    sub-int v19, v19, v10
    add-int v23, v23, v22
    add-int/lit8 v5, v5, 1
    move/from16 v10, v26
    goto/16 :L22
  :L24
    move/from16 v26, v10
    const/16 v16, 1
    const/16 v25, 0
    const/16 v29, 2
    add-int/lit8 v0, v0, 1
    move/from16 v30, v11
    move/from16 v27, v14
    move/from16 v5, v20
    move-object/from16 v14, v21
    move/from16 v11, v22
    goto/16 :L16
  :L25
    move/from16 v22, v11
    move-object/from16 v21, v14
    move/from16 v14, v27
    const/4 v6, 0
    const/4 v7, 0
    const/4 v4, 0
    move-object/from16 v2, p2
    move-object/from16 v3, v21
    move/from16 v5, v22
    move/from16 v8, v22
    move v9, v14
  .line 1596
    invoke-virtual/range { v2 .. v9 }, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    return-object p2
.end method

.method public static toAlpha(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .registers 2
    const/4 v0, 0
  .line 1196
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->toAlpha(Landroid/graphics/Bitmap;Ljava/lang/Boolean;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toAlpha(Landroid/graphics/Bitmap;Ljava/lang/Boolean;)Landroid/graphics/Bitmap;
  .registers 3
  .line 1207
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 1208
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;
    move-result-object v0
  .line 1209
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L1
    if-eq v0, p0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object v0
.end method

.method public static toGray(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .registers 2
    const/4 v0, 0
  .line 1220
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->toGray(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toGray(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
  .registers 8
  .line 1231
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 1232
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 1233
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 1234
    new-instance v2, Landroid/graphics/Paint;
    invoke-direct { v2 }, Landroid/graphics/Paint;-><init>()V
  .line 1235
    new-instance v3, Landroid/graphics/ColorMatrix;
    invoke-direct { v3 }, Landroid/graphics/ColorMatrix;-><init>()V
    const/4 v4, 0
  .line 1236
    invoke-virtual { v3, v4 }, Landroid/graphics/ColorMatrix;->setSaturation(F)V
  .line 1237
    new-instance v5, Landroid/graphics/ColorMatrixColorFilter;
    invoke-direct { v5, v3 }, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V
  .line 1238
    invoke-virtual { v2, v5 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 1239
    invoke-virtual { v1, p0, v4, v4, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    if-eqz p1, :L1
  .line 1240
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L1
    if-eq v0, p0, :L1
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L1
    return-object v0
.end method

.method public static toRound(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .registers 2
    const/4 v0, 0
  .line 693
    invoke-static { p0, v0, v0, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->toRound(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRound(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
  .line 718
    invoke-static { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->toRound(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRound(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
  .registers 20
    move-object/from16 v0, p0
    move/from16 v1, p1
  .line 734
    invoke-static/range { p0 .. p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v2
    const/4 v3, 0
    if-eqz v2, :L0
    return-object v3
  :L0
  .line 735
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
  .line 736
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
  .line 737
    invoke-static { v2, v4 }, Ljava/lang/Math;->min(II)I
    move-result v5
  .line 738
    new-instance v6, Landroid/graphics/Paint;
    const/4 v7, 1
    invoke-direct { v6, v7 }, Landroid/graphics/Paint;-><init>(I)V
  .line 739
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v7
    invoke-static { v2, v4, v7 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v7
    int-to-float v8, v5
    const/high16 v9, 16384
    div-float v10, v8, v9
  .line 741
    new-instance v11, Landroid/graphics/RectF;
    int-to-float v12, v2
    int-to-float v13, v4
    const/4 v14, 0
    invoke-direct { v11, v14, v14, v12, v13 }, Landroid/graphics/RectF;-><init>(FFFF)V
    sub-int v14, v2, v5
    int-to-float v14, v14
    div-float/2addr v14, v9
    sub-int v5, v4, v5
    int-to-float v5, v5
    div-float/2addr v5, v9
  .line 742
    invoke-virtual { v11, v14, v5 }, Landroid/graphics/RectF;->inset(FF)V
  .line 743
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
  .line 744
    iget v14, v11, Landroid/graphics/RectF;->left:F
    iget v15, v11, Landroid/graphics/RectF;->top:F
    invoke-virtual { v5, v14, v15 }, Landroid/graphics/Matrix;->setTranslate(FF)V
    if-eq v2, v4, :L1
    div-float v2, v8, v12
    div-float/2addr v8, v13
  .line 746
    invoke-virtual { v5, v2, v8 }, Landroid/graphics/Matrix;->preScale(FF)Z
  :L1
  .line 748
    new-instance v2, Landroid/graphics/BitmapShader;
    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct { v2, v0, v4, v8 }, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
  .line 749
    invoke-virtual { v2, v5 }, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V
  .line 750
    invoke-virtual { v6, v2 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 751
    new-instance v2, Landroid/graphics/Canvas;
    invoke-direct { v2, v7 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 752
    invoke-virtual { v2, v11, v10, v10, v6 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    if-lez v1, :L2
  .line 754
    invoke-virtual { v6, v3 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    move/from16 v3, p2
  .line 755
    invoke-virtual { v6, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 756
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v6, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    int-to-float v1, v1
  .line 757
    invoke-virtual { v6, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    div-float/2addr v1, v9
    sub-float/2addr v10, v1
    div-float/2addr v12, v9
    div-float/2addr v13, v9
  .line 759
    invoke-virtual { v2, v12, v13, v10, v6 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L2
    if-eqz p3, :L3
  .line 761
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v1
    if-nez v1, :L3
    if-eq v7, v0, :L3
    invoke-virtual/range { p0 .. p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L3
    return-object v7
.end method

.method public static toRound(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
  .registers 3
    const/4 v0, 0
  .line 704
    invoke-static { p0, v0, v0, p1 }, Lcom/blankj/utilcode/util/ImageUtils;->toRound(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRoundCorner(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
  .line 773
    invoke-static { p0, p1, v0, v1, v1 }, Lcom/blankj/utilcode/util/ImageUtils;->toRoundCorner(Landroid/graphics/Bitmap;FFIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRoundCorner(Landroid/graphics/Bitmap;FFI)Landroid/graphics/Bitmap;
  .registers 5
    const/4 v0, 0
  .line 803
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->toRoundCorner(Landroid/graphics/Bitmap;FFIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRoundCorner(Landroid/graphics/Bitmap;FFIZ)Landroid/graphics/Bitmap;
  .registers 7
    const/16 v0, 8
  .line 837
    new-array v0, v0, [F
    const/4 v1, 0
    aput p1, v0, v1
    const/4 v1, 1
    aput p1, v0, v1
    const/4 v1, 2
    aput p1, v0, v1
    const/4 v1, 3
    aput p1, v0, v1
    const/4 v1, 4
    aput p1, v0, v1
    const/4 v1, 5
    aput p1, v0, v1
    const/4 v1, 6
    aput p1, v0, v1
    const/4 v1, 7
    aput p1, v0, v1
  .line 838
    invoke-static { p0, v0, p2, p3, p4 }, Lcom/blankj/utilcode/util/ImageUtils;->toRoundCorner(Landroid/graphics/Bitmap;[FFIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRoundCorner(Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;
  .registers 5
    const/4 v0, 0
    const/4 v1, 0
  .line 787
    invoke-static { p0, p1, v0, v1, p2 }, Lcom/blankj/utilcode/util/ImageUtils;->toRoundCorner(Landroid/graphics/Bitmap;FFIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRoundCorner(Landroid/graphics/Bitmap;[FFI)Landroid/graphics/Bitmap;
  .registers 5
    const/4 v0, 0
  .line 819
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/ImageUtils;->toRoundCorner(Landroid/graphics/Bitmap;[FFIZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static toRoundCorner(Landroid/graphics/Bitmap;[FFIZ)Landroid/graphics/Bitmap;
  .registers 13
  .line 856
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ImageUtils;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 857
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
  .line 858
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
  .line 859
    new-instance v3, Landroid/graphics/Paint;
    const/4 v4, 1
    invoke-direct { v3, v4 }, Landroid/graphics/Paint;-><init>(I)V
  .line 860
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v4
    invoke-static { v0, v2, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v4
  .line 861
    new-instance v5, Landroid/graphics/BitmapShader;
    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct { v5, p0, v6, v7 }, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
  .line 862
    invoke-virtual { v3, v5 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 863
    new-instance v5, Landroid/graphics/Canvas;
    invoke-direct { v5, v4 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 864
    new-instance v6, Landroid/graphics/RectF;
    int-to-float v0, v0
    int-to-float v2, v2
    const/4 v7, 0
    invoke-direct { v6, v7, v7, v0, v2 }, Landroid/graphics/RectF;-><init>(FFFF)V
    const/high16 v0, 16384
    div-float v0, p2, v0
  .line 866
    invoke-virtual { v6, v0, v0 }, Landroid/graphics/RectF;->inset(FF)V
  .line 867
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
  .line 868
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { v0, v6, p1, v2 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V
  .line 869
    invoke-virtual { v5, v0, v3 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    cmpl-float p1, p2, v7
    if-lez p1, :L1
  .line 871
    invoke-virtual { v3, v1 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 872
    invoke-virtual { v3, p3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 873
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v3, p1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 874
    invoke-virtual { v3, p2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 875
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v3, p1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 876
    invoke-virtual { v5, v0, v3 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L1
    if-eqz p4, :L2
  .line 878
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L2
    if-eq v4, p0, :L2
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
    return-object v4
.end method

.method public static view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;
  .registers 6
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 192
    invoke-virtual { p0 }, Landroid/view/View;->isDrawingCacheEnabled()Z
    move-result v0
  .line 193
    invoke-virtual { p0 }, Landroid/view/View;->willNotCacheDrawing()Z
    move-result v1
    const/4 v2, 1
  .line 194
    invoke-virtual { p0, v2 }, Landroid/view/View;->setDrawingCacheEnabled(Z)V
    const/4 v2, 0
  .line 195
    invoke-virtual { p0, v2 }, Landroid/view/View;->setWillNotCacheDrawing(Z)V
  .line 196
    invoke-virtual { p0 }, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;
    move-result-object v3
    if-eqz v3, :L2
  .line 198
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v4
    if-eqz v4, :L1
    goto :L2
  :L1
  .line 212
    invoke-static { v3 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v2
    goto :L5
  :L2
  .line 199
    invoke-static { v2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
  .line 200
    invoke-static { v2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
  .line 199
    invoke-virtual { p0, v3, v4 }, Landroid/view/View;->measure(II)V
  .line 201
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    invoke-virtual { p0, v2, v2, v3, v4 }, Landroid/view/View;->layout(IIII)V
  .line 202
    invoke-virtual { p0 }, Landroid/view/View;->buildDrawingCache()V
  .line 203
    invoke-virtual { p0 }, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;
    move-result-object v2
    if-eqz v2, :L4
  .line 204
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v3
    if-eqz v3, :L3
    goto :L4
  :L3
  .line 209
    invoke-static { v2 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v2
    goto :L5
  :L4
  .line 205
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    invoke-static { v2, v3, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v2
  .line 206
    new-instance v3, Landroid/graphics/Canvas;
    invoke-direct { v3, v2 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 207
    invoke-virtual { p0, v3 }, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
  :L5
  .line 214
    invoke-virtual { p0, v1 }, Landroid/view/View;->setWillNotCacheDrawing(Z)V
  .line 215
    invoke-virtual { p0, v0 }, Landroid/view/View;->setDrawingCacheEnabled(Z)V
    return-object v2
.end method
