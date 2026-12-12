.class public Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
.super Ljava/lang/Object;
.source "GifHeaderParser.java"

.field final static DEFAULT_FRAME_DELAY:I = 10

.field private final static DESCRIPTOR_MASK_INTERLACE_FLAG:I = 64

.field private final static DESCRIPTOR_MASK_LCT_FLAG:I = 128

.field private final static DESCRIPTOR_MASK_LCT_SIZE:I = 7

.field private final static EXTENSION_INTRODUCER:I = 33

.field private final static GCE_DISPOSAL_METHOD_SHIFT:I = 2

.field private final static GCE_MASK_DISPOSAL_METHOD:I = 28

.field private final static GCE_MASK_TRANSPARENT_COLOR_FLAG:I = 1

.field private final static IMAGE_SEPARATOR:I = 44

.field private final static LABEL_APPLICATION_EXTENSION:I = 255

.field private final static LABEL_COMMENT_EXTENSION:I = 254

.field private final static LABEL_GRAPHIC_CONTROL_EXTENSION:I = 249

.field private final static LABEL_PLAIN_TEXT_EXTENSION:I = 1

.field private final static LSD_MASK_GCT_FLAG:I = 128

.field private final static LSD_MASK_GCT_SIZE:I = 7

.field private final static MASK_INT_LOWEST_BYTE:I = 255

.field private final static MAX_BLOCK_SIZE:I = 256

.field final static MIN_FRAME_DELAY:I = 2

.field private final static TAG:Ljava/lang/String; = "GifHeaderParser"

.field private final static TRAILER:I = 59

.field private final block:[B

.field private blockSize:I

.field private header:Lcom/bumptech/glide/gifdecoder/GifHeader;

.field private rawData:Ljava/nio/ByteBuffer;

.method public constructor <init>()V
  .registers 2
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 256
  .line 121
    new-array v0, v0, [B
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->block:[B
    const/4 v0, 0
  .line 125
    iput v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->blockSize:I
    return-void
.end method

.method private err()Z
  .registers 2
  .line 513
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private read()I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 497
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->get()B
    move-result v0
  :L1
    and-int/lit16 v0, v0, 255
    return v0
  :L2
  .line 499
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    const/4 v1, 1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
    const/4 v0, 0
    return v0
.end method

.method private readBitmap()V
  .registers 9
  .line 303
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readShort()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->ix:I
  .line 304
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readShort()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->iy:I
  .line 305
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readShort()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
  .line 306
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readShort()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->ih:I
  .line 320
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v0
    and-int/lit16 v1, v0, 128
    const/4 v2, 0
    const/4 v3, 1
    if-eqz v1, :L0
    move v1, v3
    goto :L1
  :L0
    move v1, v2
  :L1
    and-int/lit8 v4, v0, 7
    add-int/2addr v4, v3
    int-to-double v4, v4
    const-wide/high16 v6, 16384
  .line 322
    invoke-static { v6, v7, v4, v5 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    double-to-int v4, v4
  .line 323
    iget-object v5, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v5, v5, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    and-int/lit8 v0, v0, 64
    if-eqz v0, :L2
    move v2, v3
  :L2
    iput-boolean v2, v5, Lcom/bumptech/glide/gifdecoder/GifFrame;->interlace:Z
    if-eqz v1, :L3
  .line 325
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { p0, v4 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readColorTable(I)[I
    move-result-object v1
    iput-object v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->lct:[I
    goto :L4
  :L3
  .line 328
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    const/4 v1, 0
    iput-object v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->lct:[I
  :L4
  .line 332
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v1 }, Ljava/nio/ByteBuffer;->position()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->bufferFrameStart:I
  .line 335
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->skipImageData()V
  .line 337
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->err()Z
    move-result v0
    if-eqz v0, :L5
    return-void
  :L5
  .line 341
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    add-int/2addr v1, v3
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
  .line 343
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frames:Ljava/util/List;
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private readBlock()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  .line 470
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v0
    iput v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->blockSize:I
    if-lez v0, :L4
    const/4 v0, 0
    move v1, v0
  :L0
  .line 475
    iget v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->blockSize:I
    if-ge v0, v1, :L4
    sub-int/2addr v1, v0
  .line 477
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    iget-object v3, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->block:[B
    invoke-virtual { v2, v3, v0, v1 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
  :L1
    add-int/2addr v0, v1
    goto :L0
  :L2
    move-exception v2
    const/4 v3, 3
  .line 482
    const-string v4, "GifHeaderParser"
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v3
    if-eqz v3, :L3
  .line 483
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v5, "Error Reading Block n: "
    invoke-direct { v3, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " count: "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " blockSize: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->blockSize:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v4, v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
  .line 486
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    const/4 v1, 1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
  :L4
    return-void
.end method

.method private readColorTable(I)[I
  .catch Ljava/nio/BufferUnderflowException; { :L0 .. :L2 } :L4
  .registers 11
    mul-int/lit8 v0, p1, 3
  .line 418
    new-array v0, v0, [B
    const/4 v1, 0
  :L0
  .line 421
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v2, v0 }, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    const/16 v2, 256
  .line 425
    new-array v1, v2, [I
    const/4 v2, 0
    move v3, v2
  :L1
    if-ge v2, p1, :L3
    add-int/lit8 v4, v3, 1
  .line 429
    aget-byte v5, v0, v3
    and-int/lit16 v5, v5, 255
    add-int/lit8 v6, v3, 2
  .line 430
    aget-byte v4, v0, v4
    and-int/lit16 v4, v4, 255
    add-int/lit8 v3, v3, 3
  .line 431
    aget-byte v6, v0, v6
    and-int/lit16 v6, v6, 255
    add-int/lit8 v7, v2, 1
    shl-int/lit8 v5, v5, 16
    const/high16 v8, -256
    or-int/2addr v5, v8
    shl-int/lit8 v4, v4, 8
    or-int/2addr v4, v5
    or-int/2addr v4, v6
  .line 432
    aput v4, v1, v2
  :L2
    move v2, v7
    goto :L1
  :L3
    return-object v1
  :L4
    move-exception p1
  .line 435
    const-string v0, "GifHeaderParser"
    const/4 v2, 3
    invoke-static { v0, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L5
  .line 436
    const-string v2, "Format Error Reading Color Table"
    invoke-static { v0, v2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L5
  .line 438
    iget-object p1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    const/4 v0, 1
    iput v0, p1, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
    return-object v1
.end method

.method private readContents()V
  .registers 2
    const v0, 2147483647
  .line 193
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readContents(I)V
    return-void
.end method

.method private readContents(I)V
  .registers 7
    const/4 v0, 0
    move v1, v0
  :L0
    if-nez v1, :L12
  .line 202
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->err()Z
    move-result v2
    if-nez v2, :L12
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    if-gt v2, p1, :L12
  .line 203
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v2
    const/16 v3, 33
    const/4 v4, 1
    if-eq v2, v3, :L4
    const/16 v3, 44
    if-eq v2, v3, :L2
    const/16 v3, 59
    if-eq v2, v3, :L1
  .line 254
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iput v4, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
    goto :L0
  :L1
    move v1, v4
    goto :L0
  :L2
  .line 210
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    if-nez v2, :L3
  .line 211
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    new-instance v3, Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { v3 }, Lcom/bumptech/glide/gifdecoder/GifFrame;-><init>()V
    iput-object v3, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
  :L3
  .line 213
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readBitmap()V
    goto :L0
  :L4
  .line 216
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v2
    if-eq v2, v4, :L11
    const/16 v3, 249
    if-eq v2, v3, :L10
    const/16 v3, 254
    if-eq v2, v3, :L9
    const/16 v3, 255
    if-eq v2, v3, :L5
  .line 244
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->skip()V
    goto :L0
  :L5
  .line 224
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readBlock()V
  .line 225
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    move v3, v0
  :L6
    const/16 v4, 11
    if-ge v3, v4, :L7
  .line 227
    iget-object v4, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->block:[B
    aget-byte v4, v4, v3
    int-to-char v4, v4
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 1
    goto :L6
  :L7
  .line 229
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "NETSCAPE2.0"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L8
  .line 230
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readNetscapeExt()V
    goto :L0
  :L8
  .line 233
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->skip()V
    goto :L0
  :L9
  .line 237
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->skip()V
    goto :L0
  :L10
  .line 220
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    new-instance v3, Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { v3 }, Lcom/bumptech/glide/gifdecoder/GifFrame;-><init>()V
    iput-object v3, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
  .line 221
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readGraphicControlExt()V
    goto/16 :L0
  :L11
  .line 240
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->skip()V
    goto/16 :L0
  :L12
    return-void
.end method

.method private readGraphicControlExt()V
  .registers 5
  .line 264
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
  .line 276
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v0
  .line 279
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    and-int/lit8 v2, v0, 28
    const/4 v3, 2
    shr-int/2addr v2, v3
    iput v2, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
  .line 280
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    iget v1, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    const/4 v2, 1
    if-nez v1, :L0
  .line 282
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    iput v2, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
  :L0
  .line 284
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    and-int/2addr v0, v2
    if-eqz v0, :L1
    goto :L2
  :L1
    const/4 v2, 0
  :L2
    iput-boolean v2, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->transparency:Z
  .line 286
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readShort()I
    move-result v0
    const/16 v1, 10
    if-ge v0, v3, :L3
    move v0, v1
  :L3
  .line 291
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    mul-int/2addr v0, v1
    iput v0, v2, Lcom/bumptech/glide/gifdecoder/GifFrame;->delay:I
  .line 293
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->currentFrame:Lcom/bumptech/glide/gifdecoder/GifFrame;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->transIndex:I
  .line 295
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    return-void
.end method

.method private readHeader()V
  .registers 4
  .line 366
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, 0
  :L0
    const/4 v2, 6
    if-ge v1, v2, :L1
  .line 368
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v2
    int-to-char v2, v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 370
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "GIF"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
  .line 371
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    const/4 v1, 1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
    return-void
  :L2
  .line 374
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readLSD()V
  .line 375
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-boolean v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->gctFlag:Z
    if-eqz v0, :L3
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->err()Z
    move-result v0
    if-nez v0, :L3
  .line 376
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->gctSize:I
    invoke-direct { p0, v1 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readColorTable(I)[I
    move-result-object v1
    iput-object v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->gct:[I
  .line 377
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->gct:[I
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->bgIndex:I
    aget v1, v1, v2
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->bgColor:I
  :L3
    return-void
.end method

.method private readLSD()V
  .registers 7
  .line 386
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readShort()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->width:I
  .line 387
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readShort()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->height:I
  .line 399
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v0
  .line 400
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    and-int/lit16 v2, v0, 128
    const/4 v3, 1
    if-eqz v2, :L0
    move v2, v3
    goto :L1
  :L0
    const/4 v2, 0
  :L1
    iput-boolean v2, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->gctFlag:Z
  .line 401
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    and-int/lit8 v0, v0, 7
    add-int/2addr v0, v3
    int-to-double v2, v0
    const-wide/high16 v4, 16384
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    double-to-int v0, v2
    iput v0, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->gctSize:I
  .line 403
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->bgIndex:I
  .line 405
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->pixelAspect:I
    return-void
.end method

.method private readNetscapeExt()V
  .registers 4
  :L0
  .line 351
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readBlock()V
  .line 352
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->block:[B
    const/4 v1, 0
    aget-byte v1, v0, v1
    const/4 v2, 1
    if-ne v1, v2, :L1
  .line 354
    aget-byte v1, v0, v2
    and-int/lit16 v1, v1, 255
    const/4 v2, 2
  .line 355
    aget-byte v0, v0, v2
    and-int/lit16 v0, v0, 255
  .line 356
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    shl-int/lit8 v0, v0, 8
    or-int/2addr v0, v1
    iput v0, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->loopCount:I
  :L1
  .line 358
    iget v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->blockSize:I
    if-lez v0, :L2
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->err()Z
    move-result v0
    if-eqz v0, :L0
  :L2
    return-void
.end method

.method private readShort()I
  .registers 2
  .line 509
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->getShort()S
    move-result v0
    return v0
.end method

.method private reset()V
  .registers 3
    const/4 v0, 0
  .line 151
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
  .line 152
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->block:[B
    const/4 v1, 0
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([BB)V
  .line 153
    new-instance v0, Lcom/bumptech/glide/gifdecoder/GifHeader;
    invoke-direct { v0 }, Lcom/bumptech/glide/gifdecoder/GifHeader;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
  .line 154
    iput v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->blockSize:I
    return-void
.end method

.method private skip()V
  .registers 4
  :L0
  .line 460
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
    move-result v0
  .line 461
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v1 }, Ljava/nio/ByteBuffer;->position()I
    move-result v1
    add-int/2addr v1, v0
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v2 }, Ljava/nio/ByteBuffer;->limit()I
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 462
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v2, v1 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    if-gtz v0, :L0
    return-void
.end method

.method private skipImageData()V
  .registers 1
  .line 449
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->read()I
  .line 451
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->skip()V
    return-void
.end method

.method public clear()V
  .registers 2
    const/4 v0, 0
  .line 146
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
  .line 147
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    return-void
.end method

.method public isAnimated()Z
  .registers 3
  .line 182
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readHeader()V
  .line 183
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->err()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 2
  .line 184
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readContents(I)V
  :L0
  .line 186
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    const/4 v1, 1
    if-le v0, v1, :L1
    return v1
  :L1
    const/4 v0, 0
    return v0
.end method

.method public parseHeader()Lcom/bumptech/glide/gifdecoder/GifHeader;
  .registers 3
  .line 159
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    if-eqz v0, :L2
  .line 162
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->err()Z
    move-result v0
    if-eqz v0, :L0
  .line 163
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    return-object v0
  :L0
  .line 166
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readHeader()V
  .line 167
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->err()Z
    move-result v0
    if-nez v0, :L1
  .line 168
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->readContents()V
  .line 169
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    if-gez v0, :L1
  .line 170
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    const/4 v1, 1
    iput v1, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
  :L1
  .line 174
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    return-object v0
  :L2
  .line 160
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "You must call setData() before parseHeader()"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public setData(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
  .registers 3
  .line 128
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->reset()V
  .line 129
    invoke-virtual { p1 }, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    const/4 v0, 0
  .line 130
    invoke-virtual { p1, v0 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
  .line 131
    iget-object p1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
    invoke-virtual { p1, v0 }, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    return-object p0
.end method

.method public setData([B)Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
  .registers 3
    if-eqz p1, :L0
  .line 137
    invoke-static { p1 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->setData(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    return-object p0
  :L0
    const/4 p1, 0
  .line 139
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->rawData:Ljava/nio/ByteBuffer;
  .line 140
    iget-object p1, p0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    const/4 v0, 2
    iput v0, p1, Lcom/bumptech/glide/gifdecoder/GifHeader;->status:I
    return-object p0
.end method
