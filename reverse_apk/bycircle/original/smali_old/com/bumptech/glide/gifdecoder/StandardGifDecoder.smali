.class public Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/gifdecoder/GifDecoder;
.source "StandardGifDecoder.java"

.field private final static BYTES_PER_INTEGER:I = 4

.field private final static COLOR_TRANSPARENT_BLACK:I = 0

.field private final static INITIAL_FRAME_POINTER:I = -1

.field private final static MASK_INT_LOWEST_BYTE:I = 255

.field private final static MAX_STACK_SIZE:I = 4096

.field private final static NULL_CODE:I = -1

.field private final static TAG:Ljava/lang/String; = "StandardGifDecoder"

.field private act:[I

.field private bitmapConfig:Landroid/graphics/Bitmap$Config;

.field private final bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;

.field private block:[B

.field private downsampledHeight:I

.field private downsampledWidth:I

.field private framePointer:I

.field private header:Lcom/bumptech/glide/gifdecoder/GifHeader;

.field private isFirstFrameTransparent:Ljava/lang/Boolean;

.field private mainPixels:[B

.field private mainScratch:[I

.field private parser:Lcom/bumptech/glide/gifdecoder/GifHeaderParser;

.field private final pct:[I

.field private pixelStack:[B

.field private prefix:[S

.field private previousImage:Landroid/graphics/Bitmap;

.field private rawData:Ljava/nio/ByteBuffer;

.field private sampleSize:I

.field private savePrevious:Z

.field private status:I

.field private suffix:[B

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;)V
  .registers 3
  .line 137
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 256
  .line 87
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->pct:[I
  .line 119
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
  .line 138
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
  .line 139
    new-instance p1, Lcom/bumptech/glide/gifdecoder/GifHeader;
    invoke-direct { p1 }, Lcom/bumptech/glide/gifdecoder/GifHeader;-><init>()V
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    return-void
.end method

.method public constructor <init>(Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;)V
  .registers 5
    const/4 v0, 1
  .line 126
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;-><init>(Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;I)V
    return-void
.end method

.method public constructor <init>(Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;I)V
  .registers 5
  .line 132
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;-><init>(Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;)V
  .line 133
    invoke-virtual { p0, p2, p3, p4 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->setData(Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;I)V
    return-void
.end method

.method private averageColorsNear(III)I
  .registers 13
    const/4 v0, 0
    move v1, p1
    move v2, v0
    move v3, v2
    move v4, v3
    move v5, v4
    move v6, v5
  :L0
  .line 656
    iget v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    add-int/2addr v7, p1
    if-ge v1, v7, :L2
    iget-object v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
    array-length v8, v7
    if-ge v1, v8, :L2
    if-ge v1, p2, :L2
  .line 657
    aget-byte v7, v7, v1
    and-int/lit16 v7, v7, 255
  .line 658
    iget-object v8, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->act:[I
    aget v7, v8, v7
    if-eqz v7, :L1
    shr-int/lit8 v8, v7, 24
    and-int/lit16 v8, v8, 255
    add-int/2addr v2, v8
    shr-int/lit8 v8, v7, 16
    and-int/lit16 v8, v8, 255
    add-int/2addr v3, v8
    shr-int/lit8 v8, v7, 8
    and-int/lit16 v8, v8, 255
    add-int/2addr v4, v8
    and-int/lit16 v7, v7, 255
    add-int/2addr v5, v7
    add-int/lit8 v6, v6, 1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    add-int/2addr p1, p3
    move p3, p1
  :L3
  .line 670
    iget v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    add-int/2addr v1, p1
    if-ge p3, v1, :L5
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
    array-length v7, v1
    if-ge p3, v7, :L5
    if-ge p3, p2, :L5
  .line 671
    aget-byte v1, v1, p3
    and-int/lit16 v1, v1, 255
  .line 672
    iget-object v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->act:[I
    aget v1, v7, v1
    if-eqz v1, :L4
    shr-int/lit8 v7, v1, 24
    and-int/lit16 v7, v7, 255
    add-int/2addr v2, v7
    shr-int/lit8 v7, v1, 16
    and-int/lit16 v7, v7, 255
    add-int/2addr v3, v7
    shr-int/lit8 v7, v1, 8
    and-int/lit16 v7, v7, 255
    add-int/2addr v4, v7
    and-int/lit16 v1, v1, 255
    add-int/2addr v5, v1
    add-int/lit8 v6, v6, 1
  :L4
    add-int/lit8 p3, p3, 1
    goto :L3
  :L5
    if-nez v6, :L6
    return v0
  :L6
  .line 684
    div-int/2addr v2, v6
    shl-int/lit8 p1, v2, 24
    div-int/2addr v3, v6
    shl-int/lit8 p2, v3, 16
    or-int/2addr p1, p2
    div-int/2addr v4, v6
    shl-int/lit8 p2, v4, 8
    or-int/2addr p1, p2
    div-int/2addr v5, v6
    or-int/2addr p1, v5
    return p1
.end method

.method private copyCopyIntoScratchRobust(Lcom/bumptech/glide/gifdecoder/GifFrame;)V
  .registers 26
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 550
    iget-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainScratch:[I
  .line 551
    iget v3, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->ih:I
    iget v4, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr v3, v4
  .line 552
    iget v4, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iy:I
    iget v5, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr v4, v5
  .line 553
    iget v5, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
    iget v6, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr v5, v6
  .line 554
    iget v6, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->ix:I
    iget v7, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr v6, v7
  .line 559
    iget v8, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    const/4 v9, 1
  .line 613
    invoke-static { v9 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v10
    if-nez v8, :L0
    move v8, v9
    goto :L1
  :L0
    const/4 v8, 0
  :L1
  .line 561
    iget v12, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
  .line 562
    iget v13, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledHeight:I
  .line 563
    iget-object v14, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
  .line 564
    iget-object v15, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->act:[I
  .line 566
    iget-object v11, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
    const/16 v16, 8
    move/from16 v19, v9
    move-object/from16 v18, v10
    const/4 v9, 0
    const/4 v10, 0
  :L2
    if-ge v9, v3, :L24
    move-object/from16 v20, v11
  .line 569
    iget-boolean v11, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->interlace:Z
    if-eqz v11, :L9
    if-lt v10, v3, :L7
    add-int/lit8 v11, v19, 1
    move/from16 v21, v3
    const/4 v3, 2
    if-eq v11, v3, :L6
    const/4 v3, 3
    if-eq v11, v3, :L5
    const/4 v3, 4
    if-eq v11, v3, :L4
  :L3
    move/from16 v19, v11
    goto :L8
  :L4
    move/from16 v19, v11
    const/4 v10, 1
    const/16 v16, 2
    goto :L8
  :L5
    const/4 v3, 4
    move/from16 v16, v3
    move/from16 v19, v11
    const/4 v10, 2
    goto :L8
  :L6
    const/4 v3, 4
    move v10, v3
    goto :L3
  :L7
    move/from16 v21, v3
  :L8
    add-int v3, v10, v16
    goto :L10
  :L9
    move/from16 v21, v3
    move v3, v10
    move v10, v9
  :L10
    add-int/2addr v10, v4
    const/4 v11, 1
    if-ne v7, v11, :L11
    move/from16 v17, v11
    goto :L12
  :L11
    const/16 v17, 0
  :L12
    if-ge v10, v13, :L21
    mul-int/2addr v10, v12
    add-int v22, v10, v6
    add-int v11, v22, v5
    add-int/2addr v10, v12
    if-ge v10, v11, :L13
    move v11, v10
  :L13
    mul-int v10, v9, v7
    move/from16 v23, v3
  .line 604
    iget v3, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
    mul-int/2addr v10, v3
    if-eqz v17, :L17
    move/from16 v3, v22
  :L14
    if-ge v3, v11, :L22
    move/from16 v17, v4
  .line 608
    aget-byte v4, v14, v10
    and-int/lit16 v4, v4, 255
  .line 609
    aget v4, v15, v4
    if-eqz v4, :L15
  .line 611
    aput v4, v2, v3
    goto :L16
  :L15
    if-eqz v8, :L16
    if-nez v20, :L16
    move-object/from16 v20, v18
  :L16
    add-int/2addr v10, v7
    add-int/lit8 v3, v3, 1
    move/from16 v4, v17
    goto :L14
  :L17
    move/from16 v17, v4
    sub-int v3, v11, v22
    mul-int/2addr v3, v7
    add-int/2addr v3, v10
    move/from16 v4, v22
  :L18
    move/from16 v22, v5
    if-ge v4, v11, :L23
  .line 625
    iget v5, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
    invoke-direct { v0, v10, v3, v5 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->averageColorsNear(III)I
    move-result v5
    if-eqz v5, :L19
  .line 627
    aput v5, v2, v4
    goto :L20
  :L19
    if-eqz v8, :L20
    if-nez v20, :L20
    move-object/from16 v20, v18
  :L20
    add-int/2addr v10, v7
    add-int/lit8 v4, v4, 1
    move/from16 v5, v22
    goto :L18
  :L21
    move/from16 v23, v3
  :L22
    move/from16 v17, v4
    move/from16 v22, v5
  :L23
    move-object/from16 v11, v20
    add-int/lit8 v9, v9, 1
    move/from16 v4, v17
    move/from16 v3, v21
    move/from16 v5, v22
    move/from16 v10, v23
    goto/16 :L2
  :L24
    move-object/from16 v20, v11
  .line 638
    iget-object v1, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
    if-nez v1, :L27
    if-nez v20, :L25
    const/4 v11, 0
    goto :L26
  :L25
  .line 640
    invoke-virtual/range { v20 .. v20 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v11
  :L26
  .line 639
    invoke-static { v11 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    iput-object v1, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
  :L27
    return-void
.end method

.method private copyIntoScratchFast(Lcom/bumptech/glide/gifdecoder/GifFrame;)V
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 503
    iget-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainScratch:[I
  .line 504
    iget v3, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->ih:I
  .line 505
    iget v4, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iy:I
  .line 506
    iget v5, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
  .line 507
    iget v6, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->ix:I
  .line 509
    iget v7, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    if-nez v7, :L0
    const/4 v7, 1
    goto :L1
  :L0
    const/4 v7, 0
  :L1
  .line 510
    iget v10, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
  .line 511
    iget-object v11, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
  .line 512
    iget-object v12, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->act:[I
    const/4 v14, 0
    const/4 v15, -1
  :L2
    if-ge v14, v3, :L8
    add-int v16, v14, v4
    mul-int v16, v16, v10
    add-int v17, v16, v6
    add-int v8, v17, v5
    add-int v9, v16, v10
    if-ge v9, v8, :L3
    move v8, v9
  :L3
  .line 526
    iget v9, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
    mul-int/2addr v9, v14
    move/from16 v13, v17
  :L4
    if-ge v13, v8, :L7
  .line 529
    aget-byte v1, v11, v9
    move/from16 v17, v3
    and-int/lit16 v3, v1, 255
    if-eq v3, v15, :L6
  .line 532
    aget v3, v12, v3
    if-eqz v3, :L5
  .line 534
    aput v3, v2, v13
    goto :L6
  :L5
    move v15, v1
  :L6
    add-int/lit8 v9, v9, 1
    add-int/lit8 v13, v13, 1
    move-object/from16 v1, p1
    move/from16 v3, v17
    goto :L4
  :L7
    move/from16 v17, v3
    add-int/lit8 v14, v14, 1
    move-object/from16 v1, p1
    goto :L2
  :L8
  .line 544
    iget-object v1, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
    if-eqz v1, :L9
  .line 545
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    if-nez v1, :L10
  :L9
    iget-object v1, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
    if-nez v1, :L11
    if-eqz v7, :L11
    const/4 v1, -1
    if-eq v15, v1, :L11
  :L10
    const/4 v8, 1
    goto :L12
  :L11
    const/4 v8, 0
  :L12
    invoke-static { v8 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    iput-object v1, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
    return-void
.end method

.method private decodeBitmapData(Lcom/bumptech/glide/gifdecoder/GifFrame;)V
  .registers 30
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    if-eqz v1, :L0
  .line 697
    iget-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
    iget v3, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->bufferFrameStart:I
    invoke-virtual { v2, v3 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
  :L0
    if-nez v1, :L1
  .line 700
    iget-object v1, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->width:I
    iget-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->height:I
    mul-int/2addr v1, v2
    goto :L2
  :L1
    iget v2, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
    iget v1, v1, Lcom/bumptech/glide/gifdecoder/GifFrame;->ih:I
    mul-int/2addr v1, v2
  :L2
  .line 704
    iget-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
    if-eqz v2, :L3
    array-length v2, v2
    if-ge v2, v1, :L4
  :L3
  .line 706
    iget-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    invoke-interface { v2, v1 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->obtainByteArray(I)[B
    move-result-object v2
    iput-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
  :L4
  .line 708
    iget-object v2, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
  .line 709
    iget-object v3, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->prefix:[S
    const/16 v4, 4096
    if-nez v3, :L5
  .line 710
    new-array v3, v4, [S
    iput-object v3, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->prefix:[S
  :L5
  .line 712
    iget-object v3, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->prefix:[S
  .line 713
    iget-object v5, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->suffix:[B
    if-nez v5, :L6
  .line 714
    new-array v5, v4, [B
    iput-object v5, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->suffix:[B
  :L6
  .line 716
    iget-object v5, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->suffix:[B
  .line 717
    iget-object v6, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->pixelStack:[B
    if-nez v6, :L7
    const/16 v6, 4097
  .line 718
    new-array v6, v6, [B
    iput-object v6, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->pixelStack:[B
  :L7
  .line 720
    iget-object v6, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->pixelStack:[B
  .line 723
    invoke-direct/range { p0 .. p0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->readByte()I
    move-result v7
    const/4 v8, 1
    shl-int v9, v8, v7
    add-int/lit8 v10, v9, 1
    add-int/lit8 v11, v9, 2
    add-int/2addr v7, v8
    shl-int v12, v8, v7
    sub-int/2addr v12, v8
    const/4 v13, 0
    move v14, v13
  :L8
    if-ge v14, v9, :L9
  .line 733
    aput-short v13, v3, v14
    int-to-byte v15, v14
  .line 734
    aput-byte v15, v5, v14
    add-int/lit8 v14, v14, 1
    goto :L8
  :L9
  .line 736
    iget-object v14, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->block:[B
    const/4 v15, -1
    move/from16 v23, v7
    move/from16 v21, v11
    move/from16 v22, v12
    move/from16 v16, v13
    move/from16 v17, v16
    move/from16 v18, v17
    move/from16 v19, v18
    move/from16 v20, v19
    move/from16 v25, v20
    move/from16 v26, v25
    move/from16 v24, v15
  :L10
    if-ge v13, v1, :L24
    if-nez v16, :L12
  .line 742
    invoke-direct/range { p0 .. p0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->readBlock()I
    move-result v16
    if-gtz v16, :L11
    const/4 v3, 3
  .line 744
    iput v3, v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
    goto/16 :L24
  :L11
    const/16 v17, 0
  :L12
  .line 750
    aget-byte v4, v14, v17
    and-int/lit16 v4, v4, 255
    shl-int v4, v4, v18
    add-int v19, v19, v4
    add-int/lit8 v18, v18, 8
    add-int/lit8 v17, v17, 1
    add-int/lit8 v16, v16, -1
    move/from16 v4, v18
    move/from16 v8, v21
    move/from16 v15, v23
    move/from16 v0, v24
    move/from16 v23, v7
    move/from16 v7, v25
  :L13
    if-lt v4, v15, :L23
    move/from16 v24, v11
    and-int v11, v19, v22
    shr-int v19, v19, v15
    sub-int/2addr v4, v15
    if-ne v11, v9, :L14
    move/from16 v22, v12
    move/from16 v15, v23
    move/from16 v8, v24
    move v11, v8
    const/4 v0, -1
    goto :L13
  :L14
    if-ne v11, v10, :L15
    move/from16 v18, v4
    move/from16 v25, v7
    move/from16 v21, v8
    move/from16 v7, v23
    move/from16 v11, v24
    const/16 v4, 4096
    const/4 v8, 1
    move/from16 v24, v0
    move/from16 v23, v15
    const/4 v15, -1
    move-object/from16 v0, p0
    goto :L10
  :L15
    move/from16 v25, v4
    const/4 v4, -1
    if-ne v0, v4, :L16
  .line 772
    aget-byte v0, v5, v11
    aput-byte v0, v2, v20
    add-int/lit8 v20, v20, 1
    add-int/lit8 v13, v13, 1
    move v0, v11
    move v7, v0
    move/from16 v11, v24
    move/from16 v4, v25
    goto :L13
  :L16
    if-lt v11, v8, :L17
    int-to-byte v7, v7
  .line 782
    aput-byte v7, v6, v26
    add-int/lit8 v26, v26, 1
    move v7, v0
    goto :L18
  :L17
    move v7, v11
  :L18
    if-lt v7, v9, :L19
  .line 788
    aget-byte v21, v5, v7
    aput-byte v21, v6, v26
    add-int/lit8 v26, v26, 1
  .line 790
    aget-short v7, v3, v7
    goto :L18
  :L19
  .line 792
    aget-byte v7, v5, v7
    and-int/lit16 v7, v7, 255
    int-to-byte v4, v7
  .line 794
    aput-byte v4, v2, v20
  :L20
    add-int/lit8 v20, v20, 1
    add-int/lit8 v13, v13, 1
    if-lez v26, :L21
    add-int/lit8 v26, v26, -1
  .line 800
    aget-byte v27, v6, v26
    aput-byte v27, v2, v20
    goto :L20
  :L21
    move-object/from16 v27, v6
    const/16 v6, 4096
    if-ge v8, v6, :L22
    int-to-short v0, v0
  .line 807
    aput-short v0, v3, v8
  .line 808
    aput-byte v4, v5, v8
    add-int/lit8 v8, v8, 1
    and-int v0, v8, v22
    if-nez v0, :L22
    if-ge v8, v6, :L22
    add-int/lit8 v15, v15, 1
    add-int v22, v22, v8
  :L22
    move v0, v11
    move/from16 v11, v24
    move/from16 v4, v25
    move-object/from16 v6, v27
    goto/16 :L13
  :L23
    move/from16 v25, v4
    move/from16 v24, v0
    move/from16 v21, v8
    move/from16 v18, v25
    const/16 v4, 4096
    const/4 v8, 1
    move-object/from16 v0, p0
    move/from16 v25, v7
    move/from16 v7, v23
    move/from16 v23, v15
    const/4 v15, -1
    goto/16 :L10
  :L24
    move/from16 v13, v20
    const/4 v0, 0
  .line 820
    invoke-static { v2, v13, v1, v0 }, Ljava/util/Arrays;->fill([BIIB)V
    return-void
.end method

.method private getHeaderParser()Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
  .registers 2
  .line 392
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->parser:Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    if-nez v0, :L0
  .line 393
    new-instance v0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    invoke-direct { v0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->parser:Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
  :L0
  .line 395
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->parser:Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    return-object v0
.end method

.method private getNextBitmap()Landroid/graphics/Bitmap;
  .registers 5
  .line 845
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    goto :L2
  :L1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
  :L2
  .line 847
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    iget v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
    iget v3, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledHeight:I
    invoke-interface { v1, v2, v3, v0 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->obtain(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    const/4 v1, 1
  .line 848
    invoke-virtual { v0, v1 }, Landroid/graphics/Bitmap;->setHasAlpha(Z)V
    return-object v0
.end method

.method private readBlock()I
  .registers 6
  .line 836
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->readByte()I
    move-result v0
    if-gtz v0, :L0
    return v0
  :L0
  .line 840
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->block:[B
    invoke-virtual { v1 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v3
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(II)I
    move-result v3
    const/4 v4, 0
    invoke-virtual { v1, v2, v4, v3 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    return v0
.end method

.method private readByte()I
  .registers 2
  .line 827
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->get()B
    move-result v0
    and-int/lit16 v0, v0, 255
    return v0
.end method

.method private setPixels(Lcom/bumptech/glide/gifdecoder/GifFrame;Lcom/bumptech/glide/gifdecoder/GifFrame;)Landroid/graphics/Bitmap;
  .registers 12
  .line 425
    iget-object v8, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainScratch:[I
    const/4 v0, 0
    if-nez p2, :L1
  .line 429
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
    if-eqz v1, :L0
  .line 430
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    invoke-interface { v2, v1 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->release(Landroid/graphics/Bitmap;)V
  :L0
    const/4 v1, 0
  .line 432
    iput-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
  .line 433
    invoke-static { v8, v0 }, Ljava/util/Arrays;->fill([II)V
  :L1
    const/4 v1, 3
    if-eqz p2, :L2
  .line 439
    iget v2, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    if-ne v2, v1, :L2
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
    if-nez v2, :L2
  .line 441
    invoke-static { v8, v0 }, Ljava/util/Arrays;->fill([II)V
  :L2
    if-eqz p2, :L9
  .line 445
    iget v2, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    if-lez v2, :L9
  .line 448
    iget v2, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    const/4 v3, 2
    if-ne v2, v3, :L8
  .line 451
    iget-boolean v1, p1, Lcom/bumptech/glide/gifdecoder/GifFrame;->transparency:Z
    if-nez v1, :L4
  .line 452
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->bgColor:I
  .line 453
    iget-object v2, p1, Lcom/bumptech/glide/gifdecoder/GifFrame;->lct:[I
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->bgIndex:I
    iget v3, p1, Lcom/bumptech/glide/gifdecoder/GifFrame;->transIndex:I
    if-ne v2, v3, :L3
    goto :L4
  :L3
    move v0, v1
  :L4
  .line 458
    iget v1, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->ih:I
    iget v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr v1, v2
  .line 459
    iget v2, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->iy:I
    iget v3, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr v2, v3
  .line 460
    iget v3, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->iw:I
    iget v4, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr v3, v4
  .line 461
    iget p2, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->ix:I
    iget v4, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    div-int/2addr p2, v4
  .line 462
    iget v4, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
    mul-int/2addr v2, v4
    add-int/2addr v2, p2
    mul-int/2addr v1, v4
    add-int/2addr v1, v2
  :L5
    if-ge v2, v1, :L9
    add-int p2, v2, v3
    move v4, v2
  :L6
    if-ge v4, p2, :L7
  .line 467
    aput v0, v8, v4
    add-int/lit8 v4, v4, 1
    goto :L6
  :L7
  .line 464
    iget p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
    add-int/2addr v2, p2
    goto :L5
  :L8
  .line 470
    iget p2, p2, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    if-ne p2, v1, :L9
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
    if-eqz v0, :L9
  .line 472
    iget v6, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
    const/4 v5, 0
    iget v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledHeight:I
    const/4 v2, 0
    const/4 v4, 0
    move-object v1, v8
    move v3, v6
    invoke-virtual/range { v0 .. v7 }, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
  :L9
  .line 478
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->decodeBitmapData(Lcom/bumptech/glide/gifdecoder/GifFrame;)V
  .line 480
    iget-boolean p2, p1, Lcom/bumptech/glide/gifdecoder/GifFrame;->interlace:Z
    const/4 v0, 1
    if-nez p2, :L11
    iget p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
    if-eq p2, v0, :L10
    goto :L11
  :L10
  .line 483
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->copyIntoScratchFast(Lcom/bumptech/glide/gifdecoder/GifFrame;)V
    goto :L12
  :L11
  .line 481
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->copyCopyIntoScratchRobust(Lcom/bumptech/glide/gifdecoder/GifFrame;)V
  :L12
  .line 487
    iget-boolean p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->savePrevious:Z
    if-eqz p2, :L15
    iget p2, p1, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    if-eqz p2, :L13
    iget p1, p1, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    if-ne p1, v0, :L15
  :L13
  .line 489
    iget-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
    if-nez p1, :L14
  .line 490
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->getNextBitmap()Landroid/graphics/Bitmap;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
  :L14
  .line 492
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
    iget v6, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
    const/4 v5, 0
    iget v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledHeight:I
    const/4 v2, 0
    const/4 v4, 0
    move-object v1, v8
    move v3, v6
    invoke-virtual/range { v0 .. v7 }, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
  :L15
  .line 497
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->getNextBitmap()Landroid/graphics/Bitmap;
    move-result-object p1
  .line 498
    iget v6, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
    const/4 v5, 0
    iget v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledHeight:I
    const/4 v2, 0
    const/4 v4, 0
    move-object v0, p1
    move-object v1, v8
    move v3, v6
    invoke-virtual/range { v0 .. v7 }, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    return-object p1
.end method

.method public advance()V
  .registers 3
  .line 165
    iget v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    add-int/lit8 v0, v0, 1
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v1, v1, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    rem-int/2addr v0, v1
    iput v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    return-void
.end method

.method public clear()V
  .registers 4
    const/4 v0, 0
  .line 328
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
  .line 329
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
    if-eqz v1, :L0
  .line 330
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    invoke-interface { v2, v1 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->release([B)V
  :L0
  .line 332
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainScratch:[I
    if-eqz v1, :L1
  .line 333
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    invoke-interface { v2, v1 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->release([I)V
  :L1
  .line 335
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
    if-eqz v1, :L2
  .line 336
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    invoke-interface { v2, v1 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->release(Landroid/graphics/Bitmap;)V
  :L2
  .line 338
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->previousImage:Landroid/graphics/Bitmap;
  .line 339
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
  .line 340
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
  .line 341
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->block:[B
    if-eqz v0, :L3
  .line 342
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    invoke-interface { v1, v0 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->release([B)V
  :L3
    return-void
.end method

.method public getByteSize()I
  .registers 3
  .line 228
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->limit()I
    move-result v0
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
    array-length v1, v1
    add-int/2addr v0, v1
    iget-object v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainScratch:[I
    array-length v1, v1
    mul-int/lit8 v1, v1, 4
    add-int/2addr v0, v1
    return v0
.end method

.method public getCurrentFrameIndex()I
  .registers 2
  .line 193
    iget v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    return v0
.end method

.method public getData()Ljava/nio/ByteBuffer;
  .registers 2
  .line 155
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
    return-object v0
.end method

.method public getDelay(I)I
  .registers 3
    if-ltz p1, :L0
  .line 171
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    if-ge p1, v0, :L0
  .line 172
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frames:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/gifdecoder/GifFrame;
    iget p1, p1, Lcom/bumptech/glide/gifdecoder/GifFrame;->delay:I
    goto :L1
  :L0
    const/4 p1, -1
  :L1
    return p1
.end method

.method public getFrameCount()I
  .registers 2
  .line 188
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    return v0
.end method

.method public getHeight()I
  .registers 2
  .line 149
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->height:I
    return v0
.end method

.method public getLoopCount()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 204
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->loopCount:I
    const/4 v1, -1
    if-ne v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
  .line 207
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->loopCount:I
    return v0
.end method

.method public getNetscapeLoopCount()I
  .registers 2
  .line 212
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->loopCount:I
    return v0
.end method

.method public getNextDelay()I
  .registers 2
  .line 179
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    if-lez v0, :L1
    iget v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    if-gez v0, :L0
    goto :L1
  :L0
  .line 183
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->getDelay(I)I
    move-result v0
    return v0
  :L1
    const/4 v0, 0
    return v0
.end method

.method public declared-synchronized getNextFrame()Landroid/graphics/Bitmap;
  .catchall { :L0 .. :L11 } :L17
  .catchall { :L12 .. :L14 } :L17
  .catchall { :L15 .. :L16 } :L17
  .catchall { :L18 .. :L19 } :L17
  .registers 10
    const-string v0, "No valid color table found for frame #"
    const-string v1, "Unable to decode frame, status="
    const-string v2, "Unable to decode frame, frameCount="
    monitor-enter p0
  :L0
  .line 234
    iget-object v3, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v3, v3, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    const/4 v4, 3
    const/4 v5, 1
    if-lez v3, :L1
    iget v3, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    if-gez v3, :L3
  :L1
  .line 235
    sget-object v3, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->TAG:Ljava/lang/String;
    invoke-static { v3, v4 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v6
    if-eqz v6, :L2
  .line 236
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->frameCount:I
    invoke-virtual { v6, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v6, ", framePointer="
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v6, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v3, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 241
    iput v5, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
  :L3
  .line 243
    iget v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
    const/4 v3, 0
    if-eq v2, v5, :L15
    const/4 v6, 2
    if-ne v2, v6, :L4
    goto/16 :L15
  :L4
    const/4 v1, 0
  .line 249
    iput v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
  .line 251
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->block:[B
    if-nez v2, :L5
  .line 252
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    const/16 v7, 255
    invoke-interface { v2, v7 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->obtainByteArray(I)[B
    move-result-object v2
    iput-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->block:[B
  :L5
  .line 255
    iget-object v2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v2, v2, Lcom/bumptech/glide/gifdecoder/GifHeader;->frames:Ljava/util/List;
    iget v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    invoke-interface { v2, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/gifdecoder/GifFrame;
  .line 257
    iget v7, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    sub-int/2addr v7, v5
    if-ltz v7, :L6
  .line 259
    iget-object v8, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v8, v8, Lcom/bumptech/glide/gifdecoder/GifHeader;->frames:Ljava/util/List;
    invoke-interface { v8, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/bumptech/glide/gifdecoder/GifFrame;
    goto :L7
  :L6
    move-object v7, v3
  :L7
  .line 263
    iget-object v8, v2, Lcom/bumptech/glide/gifdecoder/GifFrame;->lct:[I
    if-eqz v8, :L8
    iget-object v8, v2, Lcom/bumptech/glide/gifdecoder/GifFrame;->lct:[I
    goto :L9
  :L8
    iget-object v8, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget-object v8, v8, Lcom/bumptech/glide/gifdecoder/GifHeader;->gct:[I
  :L9
    iput-object v8, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->act:[I
    if-nez v8, :L12
  .line 265
    sget-object v1, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->TAG:Ljava/lang/String;
    invoke-static { v1, v4 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L10
  .line 266
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L10
  .line 269
    iput v5, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
  :L11
  .line 270
    monitor-exit p0
    return-object v3
  :L12
  .line 274
    iget-boolean v0, v2, Lcom/bumptech/glide/gifdecoder/GifFrame;->transparency:Z
    if-eqz v0, :L13
  .line 276
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->act:[I
    iget-object v3, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->pct:[I
    array-length v4, v0
    invoke-static { v0, v1, v3, v1, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 278
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->pct:[I
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->act:[I
  .line 280
    iget v3, v2, Lcom/bumptech/glide/gifdecoder/GifFrame;->transIndex:I
    aput v1, v0, v3
  .line 282
    iget v0, v2, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    if-ne v0, v6, :L13
    iget v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    if-nez v0, :L13
  .line 286
    invoke-static { v5 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->isFirstFrameTransparent:Ljava/lang/Boolean;
  :L13
  .line 291
    invoke-direct { p0, v2, v7 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->setPixels(Lcom/bumptech/glide/gifdecoder/GifFrame;Lcom/bumptech/glide/gifdecoder/GifFrame;)Landroid/graphics/Bitmap;
    move-result-object v0
  :L14
    monitor-exit p0
    return-object v0
  :L15
  .line 244
    sget-object v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->TAG:Ljava/lang/String;
    invoke-static { v0, v4 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L16
  .line 245
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L16
  .line 247
    monitor-exit p0
    return-object v3
  :L17
    move-exception v0
  :L18
    monitor-exit p0
  :L19
    throw v0
.end method

.method public getStatus()I
  .registers 2
  .line 160
    iget v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
    return v0
.end method

.method public getTotalIterationCount()I
  .registers 4
  .line 217
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->loopCount:I
    const/4 v1, -1
    const/4 v2, 1
    if-ne v0, v1, :L0
    return v2
  :L0
  .line 220
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->loopCount:I
    if-nez v0, :L1
    const/4 v0, 0
    return v0
  :L1
  .line 223
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->loopCount:I
    add-int/2addr v0, v2
    return v0
.end method

.method public getWidth()I
  .registers 2
  .line 144
    iget-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifHeader;->width:I
    return v0
.end method

.method public read(Ljava/io/InputStream;I)I
  .catch Ljava/io/IOException; { :L1 .. :L4 } :L5
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L10
  .registers 8
    if-eqz p1, :L6
    const/16 v0, 16384
    if-lez p2, :L0
    add-int/lit16 p2, p2, 4096
    goto :L1
  :L0
    move p2, v0
  :L1
  .line 299
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1, p2 }, Ljava/io/ByteArrayOutputStream;-><init>(I)V
  .line 301
    new-array p2, v0, [B
  :L2
    const/4 v2, 0
  .line 302
    invoke-virtual { p1, p2, v2, v0 }, Ljava/io/InputStream;->read([BII)I
    move-result v3
    const/4 v4, -1
    if-eq v3, v4, :L3
  .line 303
    invoke-virtual { v1, p2, v2, v3 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L2
  :L3
  .line 305
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->flush()V
  .line 307
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p2
    invoke-virtual { p0, p2 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->read([B)I
  :L4
    goto :L7
  :L5
    move-exception p2
  .line 309
    sget-object v0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->TAG:Ljava/lang/String;
    const-string v1, "Error reading data from stream"
    invoke-static { v0, v1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L7
  :L6
    const/4 p2, 2
  .line 312
    iput p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
  :L7
    if-eqz p1, :L11
  :L8
  .line 317
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L9
    goto :L11
  :L10
    move-exception p1
  .line 320
    sget-object p2, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->TAG:Ljava/lang/String;
    const-string v0, "Error closing stream"
    invoke-static { p2, v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L11
  .line 323
    iget p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
    return p1
.end method

.method public declared-synchronized read([B)I
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 3
    monitor-enter p0
  :L0
  .line 401
    invoke-direct { p0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->getHeaderParser()Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->setData([B)Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->parseHeader()Lcom/bumptech/glide/gifdecoder/GifHeader;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    if-eqz p1, :L1
  .line 403
    invoke-virtual { p0, v0, p1 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->setData(Lcom/bumptech/glide/gifdecoder/GifHeader;[B)V
  :L1
  .line 406
    iget p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
  :L2
    monitor-exit p0
    return p1
  :L3
    move-exception p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method

.method public resetFrameIndex()V
  .registers 2
    const/4 v0, -1
  .line 198
    iput v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
    return-void
.end method

.method public declared-synchronized setData(Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
    const/4 v0, 1
  :L0
  .line 353
    invoke-virtual { p0, p1, p2, v0 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->setData(Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;I)V
  :L1
  .line 354
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized setData(Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;I)V
  .catchall { :L0 .. :L3 } :L4
  .catchall { :L5 .. :L7 } :L4
  .registers 6
    const-string v0, "Sample size must be >=0, not: "
    monitor-enter p0
    if-lez p3, :L5
  :L0
  .line 363
    invoke-static { p3 }, Ljava/lang/Integer;->highestOneBit(I)I
    move-result p3
    const/4 v0, 0
  .line 364
    iput v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->status:I
  .line 365
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->header:Lcom/bumptech/glide/gifdecoder/GifHeader;
    const/4 v1, -1
  .line 366
    iput v1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->framePointer:I
  .line 368
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;
    move-result-object p2
    iput-object p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
  .line 369
    invoke-virtual { p2, v0 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
  .line 370
    iget-object p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->rawData:Ljava/nio/ByteBuffer;
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
    invoke-virtual { p2, v1 }, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
  .line 373
    iput-boolean v0, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->savePrevious:Z
  .line 374
    iget-object p2, p1, Lcom/bumptech/glide/gifdecoder/GifHeader;->frames:Ljava/util/List;
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/gifdecoder/GifFrame;
  .line 375
    iget v0, v0, Lcom/bumptech/glide/gifdecoder/GifFrame;->dispose:I
    const/4 v1, 3
    if-ne v0, v1, :L1
    const/4 p2, 1
  .line 376
    iput-boolean p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->savePrevious:Z
  :L2
  .line 381
    iput p3, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->sampleSize:I
  .line 382
    iget p2, p1, Lcom/bumptech/glide/gifdecoder/GifHeader;->width:I
    div-int/2addr p2, p3
    iput p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
  .line 383
    iget p2, p1, Lcom/bumptech/glide/gifdecoder/GifHeader;->height:I
    div-int/2addr p2, p3
    iput p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledHeight:I
  .line 386
    iget-object p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    iget p3, p1, Lcom/bumptech/glide/gifdecoder/GifHeader;->width:I
    iget p1, p1, Lcom/bumptech/glide/gifdecoder/GifHeader;->height:I
    mul-int/2addr p3, p1
    invoke-interface { p2, p3 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->obtainByteArray(I)[B
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainPixels:[B
  .line 387
    iget-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapProvider:Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    iget p2, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledWidth:I
    iget p3, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->downsampledHeight:I
    mul-int/2addr p2, p3
    invoke-interface { p1, p2 }, Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;->obtainIntArray(I)[I
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->mainScratch:[I
  :L3
  .line 388
    monitor-exit p0
    return-void
  :L4
    move-exception p1
    goto :L6
  :L5
  .line 360
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
    monitor-exit p0
  :L7
    throw p1
.end method

.method public declared-synchronized setData(Lcom/bumptech/glide/gifdecoder/GifHeader;[B)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 348
    invoke-static { p2 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->setData(Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;)V
  :L1
  .line 349
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public setDefaultBitmapConfig(Landroid/graphics/Bitmap$Config;)V
  .registers 5
  .line 411
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    if-eq p1, v0, :L1
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 412
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unsupported format: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ", must be one of "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " or "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 416
    iput-object p1, p0, Lcom/bumptech/glide/gifdecoder/StandardGifDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    return-void
.end method
