.class public final Lcom/bumptech/glide/load/data/ExifOrientationStream;
.super Ljava/io/FilterInputStream;
.source "ExifOrientationStream.java"

.field private final static EXIF_SEGMENT:[B

.field private final static ORIENTATION_POSITION:I = 0

.field private final static SEGMENT_LENGTH:I = 0

.field private final static SEGMENT_START_POSITION:I = 2

.field private final orientation:B

.field private position:I

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 29
  .line 19
    new-array v0, v0, [B
    fill-array-data v0, :L0
    sput-object v0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->EXIF_SEGMENT:[B
  .line 63
    array-length v0, v0
    sput v0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->SEGMENT_LENGTH:I
    add-int/lit8 v0, v0, 2
  .line 64
    sput v0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->ORIENTATION_POSITION:I
    return-void
  :L0
  .array-data 1
    -1t
    -31t
    0t
    28t
    69t
    120t
    105t
    102t
    0t
    0t
    77t
    77t
    0t
    0t
    0t
    0t
    0t
    8t
    0t
    1t
    1t
    18t
    0t
    2t
    0t
    0t
    0t
    1t
    0t
  .end array-data
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
  .registers 5
  .line 69
    invoke-direct { p0, p1 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
    const/4 p1, -1
    if-lt p2, p1, :L0
    const/16 p1, 8
    if-gt p2, p1, :L0
    int-to-byte p1, p2
  .line 73
    iput-byte p1, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->orientation:B
    return-void
  :L0
  .line 71
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Cannot add invalid orientation: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public mark(I)V
  .registers 2
  .line 85
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    invoke-direct { p1 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw p1
.end method

.method public markSupported()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 91
    iget v0, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
    const/4 v1, 2
    if-lt v0, v1, :L2
    sget v2, Lcom/bumptech/glide/load/data/ExifOrientationStream;->ORIENTATION_POSITION:I
    if-le v0, v2, :L0
    goto :L2
  :L0
    if-ne v0, v2, :L1
  .line 94
    iget-byte v0, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->orientation:B
    goto :L3
  :L1
  .line 96
    sget-object v2, Lcom/bumptech/glide/load/data/ExifOrientationStream;->EXIF_SEGMENT:[B
    sub-int/2addr v0, v1
    aget-byte v0, v2, v0
    and-int/lit16 v0, v0, 255
    goto :L3
  :L2
  .line 92
    invoke-super { p0 }, Ljava/io/FilterInputStream;->read()I
    move-result v0
  :L3
    const/4 v1, -1
    if-eq v0, v1, :L4
  .line 99
    iget v1, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
    add-int/lit8 v1, v1, 1
    iput v1, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
  :L4
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 107
    iget v0, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
    sget v1, Lcom/bumptech/glide/load/data/ExifOrientationStream;->ORIENTATION_POSITION:I
    if-le v0, v1, :L0
  .line 108
    invoke-super { p0, p1, p2, p3 }, Ljava/io/FilterInputStream;->read([BII)I
    move-result p1
    goto :L3
  :L0
    if-ne v0, v1, :L1
  .line 110
    iget-byte p3, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->orientation:B
    aput-byte p3, p1, p2
    const/4 p1, 1
    goto :L3
  :L1
    const/4 v2, 2
    if-ge v0, v2, :L2
    sub-int/2addr v2, v0
  .line 113
    invoke-super { p0, p1, p2, v2 }, Ljava/io/FilterInputStream;->read([BII)I
    move-result p1
    goto :L3
  :L2
    sub-int/2addr v1, v0
  .line 115
    invoke-static { v1, p3 }, Ljava/lang/Math;->min(II)I
    move-result p3
  .line 116
    sget-object v0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->EXIF_SEGMENT:[B
    iget v1, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
    sub-int/2addr v1, v2
    invoke-static { v0, v1, p1, p2, p3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    move p1, p3
  :L3
    if-lez p1, :L4
  .line 119
    iget p2, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
    add-int/2addr p2, p1
    iput p2, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
  :L4
    return p1
.end method

.method public reset()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 138
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw v0
.end method

.method public skip(J)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 126
    invoke-super { p0, p1, p2 }, Ljava/io/FilterInputStream;->skip(J)J
    move-result-wide p1
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-lez v0, :L0
  .line 129
    iget v0, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
    int-to-long v0, v0
    add-long/2addr v0, p1
    long-to-int v0, v0
    iput v0, p0, Lcom/bumptech/glide/load/data/ExifOrientationStream;->position:I
  :L0
    return-wide p1
.end method
