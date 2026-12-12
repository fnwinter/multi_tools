.class public final Lcom/baidu/trace/j;
.super Ljava/lang/Object;

.field private static a:Lcom/baidubce/services/bos/BosClient;

.field private static b:Z = false

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;)Ljava/lang/String;
  .registers 17
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getImageProcessCommand()Lcom/baidu/trace/api/bos/ImageProcessCommand;
    move-result-object v1
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getImageWatermarkCommand()Lcom/baidu/trace/api/bos/ImageWatermarkCommand;
    move-result-object v2
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;->getTextWatermarkCommand()Lcom/baidu/trace/api/bos/TextWatermarkCommand;
    move-result-object v3
    const/16 v4, 100
    const/4 v5, 2
    const-string v6, "a_"
    const-string/jumbo v7, "y_"
    const/16 v9, -360
    const-string/jumbo v10, "x_"
    const-string/jumbo v11, "|"
    const/4 v12, 1
    const/16 v13, 4096
    const-string v14, ","
    if-eqz v1, :L11
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getScale()I
    move-result v15
    const/4 v8, 0
    invoke-static { v15, v8, v5 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v15
    if-eqz v15, :L0
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getScale()I
    move-result v15
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v8, "s_"
    invoke-direct { v5, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v15 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L0
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getMaxWidth()I
    move-result v5
    invoke-static { v5, v12, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v5
    const-string/jumbo v8, "w_"
    if-eqz v5, :L1
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getMaxWidth()I
    move-result v5
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v15, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L1
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getMaxHeight()I
    move-result v5
    invoke-static { v5, v12, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v5
    const-string v15, "h_"
    if-eqz v5, :L2
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getMaxHeight()I
    move-result v5
    new-instance v13, Ljava/lang/StringBuilder;
    invoke-direct { v13, v15 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v13, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v5
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L2
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getQuality()I
    move-result v5
    invoke-static { v5, v12, v4 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v5
    if-eqz v5, :L3
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getQuality()I
    move-result v5
    new-instance v13, Ljava/lang/StringBuilder;
    const-string v4, "q_"
    invoke-direct { v13, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v13, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L3
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getFormat()Lcom/baidu/trace/api/bos/ImageFormat;
    move-result-object v4
    if-eqz v4, :L4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getFormat()Lcom/baidu/trace/api/bos/ImageFormat;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/baidu/trace/api/bos/ImageFormat;->name()Ljava/lang/String;
    move-result-object v4
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v13, "f_"
    invoke-direct { v5, v13 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getAngle()I
    move-result v4
    const/16 v5, 360
    invoke-static { v4, v9, v5 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v4
    if-eqz v4, :L5
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getAngle()I
    move-result v4
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L5
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getDisplay()Lcom/baidu/trace/api/bos/ImageDisplay;
    move-result-object v4
    if-eqz v4, :L6
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getDisplay()Lcom/baidu/trace/api/bos/ImageDisplay;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/baidu/trace/api/bos/ImageDisplay;->name()Ljava/lang/String;
    move-result-object v4
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v13, "d_"
    invoke-direct { v5, v13 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L6
    const-string v4, "l_"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->isLimit()Z
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getOffsetX()I
    move-result v4
    const/4 v5, 0
    const/16 v13, 4096
    invoke-static { v4, v5, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v4
    if-eqz v4, :L7
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getOffsetX()I
    move-result v9
    invoke-virtual { v4, v9 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L7
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getOffsetY()I
    move-result v4
    invoke-static { v4, v5, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v4
    if-eqz v4, :L8
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getOffsetY()I
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L8
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getCropWidth()I
    move-result v4
    invoke-static { v4, v12, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v4
    if-eqz v4, :L9
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getCropWidth()I
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L9
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getCropHeight()I
    move-result v4
    invoke-static { v4, v12, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v4
    if-eqz v4, :L10
    invoke-virtual { v0, v15 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->getCropHeight()I
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L10
    const-string v4, "c_"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/bos/ImageProcessCommand;->isCrop()Z
    move-result v1
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
  :L11
    const-string v1, "g_"
    const/16 v4, 9
    const/16 v5, -4096
    if-eqz v2, :L19
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v8
    invoke-static { v8 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v8
    if-nez v8, :L12
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L12
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getObjectKey()Ljava/lang/String;
    move-result-object v8
    invoke-static { v8 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v8
    if-nez v8, :L13
    const-string v8, "k_"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getObjectKey()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v8, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L13
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getGravity()I
    move-result v8
    invoke-static { v8, v12, v4 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v8
    if-eqz v8, :L14
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getGravity()I
    move-result v9
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v8, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L14
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getGravityX()I
    move-result v8
    const/16 v13, 4096
    invoke-static { v8, v5, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v8
    if-eqz v8, :L15
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getGravityX()I
    move-result v9
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v8, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L15
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getGravityY()I
    move-result v8
    invoke-static { v8, v5, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v8
    if-eqz v8, :L16
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getGravityY()I
    move-result v9
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v8, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L16
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getAngle()I
    move-result v8
    const/16 v9, 360
    const/16 v13, -360
    invoke-static { v8, v13, v9 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v8
    if-eqz v8, :L17
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getAngle()I
    move-result v9
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v8, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L17
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getOpacity()I
    move-result v8
    const/16 v9, 100
    invoke-static { v8, v12, v9 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v8
    if-eqz v8, :L18
    const-string v8, "o_"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->getOpacity()I
    move-result v2
    invoke-virtual { v8, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { v2, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L18
    const-string/jumbo v2, "wm_1"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L19
    if-eqz v3, :L30
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L20
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L20
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getText()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L21
    const-string v2, "t_"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getText()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { v2, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L21
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getGravity()I
    move-result v2
    invoke-static { v2, v12, v4 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v2
    if-eqz v2, :L22
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getGravity()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L22
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getGravityX()I
    move-result v1
    const/16 v13, 4096
    invoke-static { v1, v5, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v1
    if-eqz v1, :L23
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getGravityX()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L23
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getGravityY()I
    move-result v1
    invoke-static { v1, v5, v13 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v1
    if-eqz v1, :L24
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getGravityY()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L24
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getAngle()I
    move-result v1
    const/16 v5, 360
    const/16 v13, -360
    invoke-static { v1, v13, v5 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v1
    if-eqz v1, :L25
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getAngle()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L25
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontSize()I
    move-result v1
    const/16 v2, 1024
    invoke-static { v1, v12, v2 }, Lcom/baidu/trace/b/g;->a(III)Z
    move-result v1
    if-eqz v1, :L26
    const-string v1, "sz_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontSize()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L26
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontColor()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L27
    const-string v1, "fc_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontColor()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L27
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontFamily()Lcom/baidu/trace/api/bos/FontFamily;
    move-result-object v1
    if-eqz v1, :L28
    const-string v1, "ff_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontFamily()Lcom/baidu/trace/api/bos/FontFamily;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/FontFamily;->name()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->getBytes()[B
    move-result-object v2
    const/4 v4, 2
    invoke-static { v2, v4 }, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L28
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontStyle()Lcom/baidu/trace/api/bos/FontStyle;
    move-result-object v1
    if-eqz v1, :L29
    const-string v1, "fs_"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v3 }, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->getFontStyle()Lcom/baidu/trace/api/bos/FontStyle;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/baidu/trace/api/bos/FontStyle;->name()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L29
    const-string/jumbo v1, "wm_2"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L30
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected static a()V
  .registers 5
    new-instance v0, Lcom/baidubce/services/bos/BosClientConfiguration;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/BosClientConfiguration;-><init>()V
    new-instance v1, Lcom/baidubce/auth/DefaultBceSessionCredentials;
    sget-object v2, Lcom/baidu/trace/h;->a:Ljava/lang/String;
    sget-object v3, Lcom/baidu/trace/h;->c:Ljava/lang/String;
    sget-object v4, Lcom/baidu/trace/h;->d:Ljava/lang/String;
    invoke-direct { v1, v2, v3, v4 }, Lcom/baidubce/auth/DefaultBceSessionCredentials;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setCredentials(Lcom/baidubce/auth/BceCredentials;)V
    const-string v1, "gz.bcebos.com"
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setEndpoint(Ljava/lang/String;)V
    sget-object v1, Lcom/baidubce/Protocol;->HTTPS:Lcom/baidubce/Protocol;
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProtocol(Lcom/baidubce/Protocol;)V
    new-instance v1, Lcom/baidubce/services/bos/BosClient;
    invoke-direct { v1, v0 }, Lcom/baidubce/services/bos/BosClient;-><init>(Lcom/baidubce/services/bos/BosClientConfiguration;)V
    sput-object v1, Lcom/baidu/trace/j;->a:Lcom/baidubce/services/bos/BosClient;
    const/4 v0, 1
    sput-boolean v0, Lcom/baidu/trace/j;->b:Z
    return-void
.end method

.method private static a(ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
  .registers 5
    new-instance v0, Lcom/baidu/trace/m;
    invoke-direct { v0, p0, p2, p1 }, Lcom/baidu/trace/m;-><init>(ILcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosObjectResponse;)V
    invoke-virtual { p3, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private static a(ILjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectRequest;Lcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
  .catch Lcom/baidubce/BceServiceException; { :L3 .. :L5 } :L8
  .catch Lcom/baidubce/BceClientException; { :L3 .. :L5 } :L7
  .catch Ljava/io/IOException; { :L3 .. :L5 } :L6
  .catchall { :L9 .. :L11 } :L13
  .registers 13
    sget-object v0, Lcom/baidu/trace/j;->a:Lcom/baidubce/services/bos/BosClient;
    const/4 v1, 0
    if-nez v0, :L0
    const/16 p1, 16000
    invoke-virtual { p3, p1 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    const-string/jumbo p1, "\u5b58\u50a8\u670d\u52a1\u672a\u521d\u59cb\u5316"
    invoke-virtual { p3, p1 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    invoke-static { p0, p3, p4, p5 }, Lcom/baidu/trace/j;->a(ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    sput-boolean v1, Lcom/baidu/trace/j;->b:Z
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/trace/bm;->b()Z
    move-result p0
    if-nez p0, :L2
    sget-object p0, Lcom/baidu/trace/LBSTraceClient;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-virtual { p0 }, Lcom/baidu/trace/LBSTraceClient;->a()V
    return-void
  :L0
    sget-boolean v0, Lcom/baidu/trace/j;->b:Z
    const/16 v2, 14001
    if-nez v0, :L1
    invoke-virtual { p3, v2 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    const-string/jumbo p1, "\u8bf7\u6c42\u5931\u8d25"
    invoke-virtual { p3, p1 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    invoke-static { p0, p3, p4, p5 }, Lcom/baidu/trace/j;->a(ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L1
    sget-wide v3, Lcom/baidu/trace/h;->b:J
    const/4 v0, 1
    if-eq p0, v0, :L4
    const/4 v0, 2
    if-eq p0, v0, :L3
  :L2
    return-void
  :L3
    move-object v0, p3
    check-cast v0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;
    invoke-static { p1, p2, v0, p4, p5 }, Lcom/baidu/trace/j;->a(Ljava/lang/String;Lcom/baidu/trace/api/bos/BosObjectRequest;Lcom/baidu/trace/api/bos/BosGetObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L4
    check-cast p2, Lcom/baidu/trace/api/bos/BosPutObjectRequest;
    move-object v0, p3
    check-cast v0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;
    invoke-static { p1, p2, v0, p4, p5 }, Lcom/baidu/trace/j;->a(Ljava/lang/String;Lcom/baidu/trace/api/bos/BosPutObjectRequest;Lcom/baidu/trace/api/bos/BosPutObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
  :L5
    return-void
  :L6
    invoke-virtual { p3, v2 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    const-string/jumbo p1, "\u8bf7\u6c42\u5931\u8d25"
    invoke-virtual { p3, p1 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    invoke-static { p0, p3, p4, p5 }, Lcom/baidu/trace/j;->a(ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L7
    invoke-virtual { p3, v2 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    const-string/jumbo p1, "\u8bf7\u6c42\u5931\u8d25"
    invoke-virtual { p3, p1 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    invoke-static { p0, p3, p4, p5 }, Lcom/baidu/trace/j;->a(ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L8
    move-exception p1
    const-class p2, Lcom/baidu/trace/j;
    monitor-enter p2
  :L9
    invoke-virtual { p1 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result v0
    const/16 v5, 400
    if-ne v5, v0, :L10
    sget-boolean v0, Lcom/baidu/trace/j;->b:Z
    if-eqz v0, :L10
    sget-wide v5, Lcom/baidu/trace/h;->b:J
    cmp-long v0, v3, v5
    if-nez v0, :L10
    sput-boolean v1, Lcom/baidu/trace/j;->b:Z
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/bm;->b()Z
    move-result v0
    if-nez v0, :L10
    sget-object v0, Lcom/baidu/trace/LBSTraceClient;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceClient;->a()V
  :L10
    monitor-exit p2
  :L11
    const-string/jumbo p2, "\u8bf7\u6c42\u5931\u8d25"
    const/16 v0, 404
    invoke-virtual { p1 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result p1
    if-ne v0, p1, :L12
    const-string/jumbo p2, "\u6307\u5b9aobjectKey\u4e0d\u5b58\u5728"
    const/16 v2, 16001
  :L12
    invoke-virtual { p3, v2 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    invoke-virtual { p3, p2 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    invoke-static { p0, p3, p4, p5 }, Lcom/baidu/trace/j;->a(ILcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L13
    move-exception p0
    monitor-exit p2
    throw p0
.end method

.method public static a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L10
  .registers 11
    invoke-virtual { p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v0
    move v1, p2
    move-object p2, p0
    check-cast p2, Lcom/baidu/trace/api/bos/BosObjectRequest;
    new-instance v2, Ljava/lang/StringBuffer;
    invoke-direct { v2 }, Ljava/lang/StringBuffer;-><init>()V
    const/4 v3, 1
    if-eq p1, v3, :L5
    const/4 v3, 2
    if-eq p1, v3, :L2
    const/4 p6, 3
    if-eq p1, p6, :L0
    goto/16 :L8
  :L0
    new-instance p1, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;
    invoke-direct { p1, v0, p3, p4 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;-><init>(IILjava/lang/String;)V
    if-eqz v1, :L1
    invoke-virtual { p2 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p1, p3 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->setObjectKey(Ljava/lang/String;)V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->setObjectType(Lcom/baidu/trace/api/bos/BosObjectType;)V
    invoke-static { p4, v2, p1 }, Lcom/baidu/trace/j;->a(Ljava/lang/String;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/bos/BosObjectResponse;)Z
    move-result p2
    if-eqz p2, :L1
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->setStatus(I)V
    const-string/jumbo p2, "\u6210\u529f"
    invoke-virtual { p1, p2 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->setMessage(Ljava/lang/String;)V
  :L1
    invoke-interface { p5, p1 }, Lcom/baidu/trace/api/bos/OnBosListener;->onGeneratePresignedUrlCallback(Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;)V
    goto :L8
  :L2
    move p1, p3
    new-instance p3, Lcom/baidu/trace/api/bos/BosGetObjectResponse;
    invoke-direct { p3, v0, p1, p4 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;-><init>(IILjava/lang/String;)V
    if-eqz v1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p3, p1 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->setObjectKey(Ljava/lang/String;)V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object p1
    invoke-virtual { p3, p1 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->setObjectType(Lcom/baidu/trace/api/bos/BosObjectType;)V
    invoke-static { p4, v2, p3 }, Lcom/baidu/trace/j;->a(Ljava/lang/String;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/bos/BosObjectResponse;)Z
    move-result p1
    if-eqz p1, :L4
    const/4 p0, 2
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p1
    move-object p4, p5
    move-object p5, p6
  :L3
    invoke-static/range { p0 .. p5 }, Lcom/baidu/trace/j;->a(ILjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectRequest;Lcom/baidu/trace/api/bos/BosObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
    return-void
  :L4
    move-object p2, p5
    move-object p5, p6
    new-instance p1, Lcom/baidu/trace/l;
    invoke-direct { p1, p2, p3 }, Lcom/baidu/trace/l;-><init>(Lcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosGetObjectResponse;)V
    goto :L7
  :L5
    move p1, p3
    move-object p3, p4
    move-object p4, p5
    move-object p5, p6
    new-instance p6, Lcom/baidu/trace/api/bos/BosPutObjectResponse;
    invoke-direct { p6, v0, p1, p3 }, Lcom/baidu/trace/api/bos/BosPutObjectResponse;-><init>(IILjava/lang/String;)V
    if-eqz v1, :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p6, p1 }, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->setObjectKey(Ljava/lang/String;)V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object p1
    invoke-virtual { p6, p1 }, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->setObjectType(Lcom/baidu/trace/api/bos/BosObjectType;)V
    invoke-static { p3, v2, p6 }, Lcom/baidu/trace/j;->a(Ljava/lang/String;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/bos/BosObjectResponse;)Z
    move-result p1
    if-eqz p1, :L6
    const/4 p0, 1
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p1
    move-object p3, p6
    goto :L3
  :L6
    move-object p3, p6
    new-instance p1, Lcom/baidu/trace/k;
    invoke-direct { p1, p4, p3 }, Lcom/baidu/trace/k;-><init>(Lcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosPutObjectResponse;)V
  :L7
    invoke-virtual { p5, p1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L8
    instance-of p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;
    if-eqz p1, :L10
    check-cast p0, Lcom/baidu/trace/api/bos/BosPutObjectRequest;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getStreamData()Ljava/io/InputStream;
    move-result-object p0
    if-eqz p0, :L10
  :L9
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L10
    return-void
.end method

.method private static a(Ljava/lang/String;Lcom/baidu/trace/api/bos/BosObjectRequest;Lcom/baidu/trace/api/bos/BosGetObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L4
  .registers 9
    sget-object v0, Lcom/baidu/trace/j;->a:Lcom/baidubce/services/bos/BosClient;
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getServiceId()J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object p1
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "/"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p0, p1 }, Lcom/baidubce/services/bos/BosClient;->getObject(Ljava/lang/String;Ljava/lang/String;)Lcom/baidubce/services/bos/model/BosObject;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->setMetaData(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object p0
    new-instance p1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { p1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v0, 4096
    new-array v1, v0, [B
    if-eqz p0, :L2
  :L0
    const/4 v2, 0
    invoke-virtual { p0, v1, v2, v0 }, Ljava/io/InputStream;->read([BII)I
    move-result v3
    if-lez v3, :L1
    invoke-virtual { p1, v1, v2, v3 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L0
  :L1
    invoke-virtual { p2, v2 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->setStatus(I)V
    const-string/jumbo v0, "\u6210\u529f"
    invoke-virtual { p2, v0 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->setObjectContent(Ljava/io/ByteArrayOutputStream;)V
  :L2
    new-instance v0, Lcom/baidu/trace/o;
    invoke-direct { v0, p3, p2 }, Lcom/baidu/trace/o;-><init>(Lcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosGetObjectResponse;)V
    invoke-virtual { p4, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L3
    invoke-virtual { p1 }, Ljava/io/ByteArrayOutputStream;->close()V
    if-eqz p0, :L4
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L4
    return-void
.end method

.method private static a(Ljava/lang/String;Lcom/baidu/trace/api/bos/BosPutObjectRequest;Lcom/baidu/trace/api/bos/BosPutObjectResponse;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
  .registers 11
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectSize()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
    sget-object v1, Lcom/baidu/trace/api/bos/BosObjectType;->image:Lcom/baidu/trace/api/bos/BosObjectType;
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v2
    if-ne v1, v2, :L0
    const-string v1, "image/jpeg"
    invoke-virtual { v0, v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentType(Ljava/lang/String;)V
  :L0
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getServiceId()J
    move-result-wide v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getFile()Ljava/io/File;
    move-result-object v3
    const-string v4, "/"
    if-eqz v3, :L1
    sget-object v3, Lcom/baidu/trace/j;->a:Lcom/baidubce/services/bos/BosClient;
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v2
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getFile()Ljava/io/File;
    move-result-object p1
    invoke-virtual { v3, p0, v1, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p0
    goto/16 :L5
  :L1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getStreamData()Ljava/io/InputStream;
    move-result-object v3
    if-eqz v3, :L2
    sget-object v3, Lcom/baidu/trace/j;->a:Lcom/baidubce/services/bos/BosClient;
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v2
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getStreamData()Ljava/io/InputStream;
    move-result-object p1
    invoke-virtual { v3, p0, v1, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p0
    goto :L5
  :L2
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getByteArray()[B
    move-result-object v3
    if-eqz v3, :L3
    sget-object v3, Lcom/baidu/trace/j;->a:Lcom/baidubce/services/bos/BosClient;
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v2
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getByteArray()[B
    move-result-object p1
    invoke-virtual { v3, p0, v1, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Ljava/lang/String;Ljava/lang/String;[BLcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p0
    goto :L5
  :L3
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getStringData()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L4
    sget-object v3, Lcom/baidu/trace/j;->a:Lcom/baidubce/services/bos/BosClient;
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getObjectKey()Ljava/lang/String;
    move-result-object v2
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/bos/BosPutObjectRequest;->getStringData()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v3, p0, v1, p1, v0 }, Lcom/baidubce/services/bos/BosClient;->putObject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/PutObjectResponse;
    move-result-object p0
    goto :L5
  :L4
    const/4 p0, 0
  :L5
    if-eqz p0, :L6
    const/4 p1, 0
    invoke-virtual { p2, p1 }, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->setStatus(I)V
    const-string/jumbo p1, "\u6210\u529f"
    invoke-virtual { p2, p1 }, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/model/PutObjectResponse;->getETag()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->setETag(Ljava/lang/String;)V
  :L6
    new-instance p0, Lcom/baidu/trace/n;
    invoke-direct { p0, p3, p2 }, Lcom/baidu/trace/n;-><init>(Lcom/baidu/trace/api/bos/OnBosListener;Lcom/baidu/trace/api/bos/BosPutObjectResponse;)V
    invoke-virtual { p4, p0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/bos/BosObjectResponse;)Z
  .catch Lorg/json/JSONException; { :L3 .. :L9 } :L10
  .registers 13
    const-string v0, "message"
    const-string v1, "bucket"
    const-string/jumbo v2, "url"
    const-string v3, "status"
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    const/16 v5, 14001
    const-string/jumbo v6, "\u8bf7\u6c42\u5931\u8d25"
    const/4 v7, 0
    if-eqz v4, :L0
    invoke-virtual { p2, v5 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    invoke-virtual { p2, v6 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    return v7
  :L0
    const-string/jumbo v4, "\u54cd\u5e94\u89e3\u6790\u5931\u8d25"
    invoke-virtual { v4, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    const/16 v9, 14000
    if-eqz v8, :L1
    invoke-virtual { p2, v9 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    invoke-virtual { p2, v4 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    return v7
  :L1
    invoke-virtual { v6, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L2
    invoke-virtual { p2, v5 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    invoke-virtual { p2, v6 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    return v7
  :L2
    invoke-static { p0, p2 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v5
    if-nez v5, :L3
    return v7
  :L3
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L6
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L6
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L4
    instance-of p0, p2, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;
    if-eqz p0, :L4
    move-object p0, p2
    check-cast p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->setUrl(Ljava/lang/String;)V
  :L4
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L5
    invoke-virtual { v5, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L5
    const/4 p0, 1
    return p0
  :L6
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L8
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    invoke-virtual { v5, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L7
    invoke-virtual { v5, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
  :L7
    return v7
  :L8
    invoke-virtual { p2, v9 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    invoke-virtual { p2, v4 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
  :L9
    return v7
  :L10
    invoke-virtual { p2, v9 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setStatus(I)V
    invoke-virtual { p2, v4 }, Lcom/baidu/trace/api/bos/BosObjectResponse;->setMessage(Ljava/lang/String;)V
    return v7
.end method
