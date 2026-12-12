.class Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;
.super Ljava/lang/Object;
.source "ColorResourcesTableCreator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/ColorResourcesTableCreator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "TypeChunk"
.end annotation

.field private final static CONFIG_SIZE:B = 64t

.field private final static HEADER_SIZE:S = 84S

.field private final static OFFSET_NO_ENTRY:I = -1

.field private final config:[B

.field private final entryCount:I

.field private final header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;

.field private final offsetTable:[I

.field private final resEntries:[Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;

.method constructor <init>(Ljava/util/List;Ljava/util/Set;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;",
      ">;",
      "Ljava/util/Set<",
      "Ljava/lang/Short;",
      ">;I)V"
    }
  .end annotation
  .registers 9
  .line 479
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 64
  .line 475
    new-array v1, v0, [B
    iput-object v1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->config:[B
  .line 480
    iput p3, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->entryCount:I
    const/4 v2, 0
  .line 481
    aput-byte v0, v1, v2
  .line 483
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    new-array v0, v0, [Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;
    iput-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->resEntries:[Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;
    move v0, v2
  :L0
  .line 485
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L1
  .line 486
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;
  .line 487
    iget-object v3, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->resEntries:[Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;
    new-instance v4, Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$1400(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)I
    move-result v1
    invoke-direct { v4, v0, v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;-><init>(II)V
    aput-object v4, v3, v0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 490
    new-array p1, p3, [I
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->offsetTable:[I
    move p1, v2
  :L2
    if-ge v2, p3, :L5
  .line 493
    invoke-static { v2 }, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;
    move-result-object v0
    invoke-interface { p2, v0 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 494
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->offsetTable:[I
    aput p1, v0, v2
    add-int/lit8 p1, p1, 16
    goto :L4
  :L3
  .line 497
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->offsetTable:[I
    const/4 v1, -1
    aput v1, v0, v2
  :L4
    add-int/lit8 v2, v2, 1
    int-to-short v2, v2
    goto :L2
  :L5
  .line 501
    new-instance p1, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    const/16 p2, 84
    invoke-virtual { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->getChunkSize()I
    move-result p3
    const/16 v0, 513
    invoke-direct { p1, v0, p2, p3 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;-><init>(SSI)V
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    return-void
.end method

.method private getEntryStart()I
  .registers 2
  .line 523
    invoke-direct { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->getOffsetTableSize()I
    move-result v0
    add-int/lit8 v0, v0, 84
    return v0
.end method

.method private getOffsetTableSize()I
  .registers 2
  .line 527
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->offsetTable:[I
    array-length v0, v0
    mul-int/lit8 v0, v0, 4
    return v0
.end method

.method getChunkSize()I
  .registers 3
  .line 519
    invoke-direct { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->getEntryStart()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->resEntries:[Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;
    array-length v1, v1
    mul-int/lit8 v1, v1, 16
    add-int/2addr v0, v1
    return v0
.end method

.method writeTo(Ljava/io/ByteArrayOutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 505
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;->writeTo(Ljava/io/ByteArrayOutputStream;)V
  .line 506
    invoke-static { }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$1300()B
    move-result v0
    const/4 v1, 4
    new-array v1, v1, [B
    const/4 v2, 0
    aput-byte v0, v1, v2
    const/4 v0, 1
    aput-byte v2, v1, v0
    const/4 v0, 2
    aput-byte v2, v1, v0
    const/4 v0, 3
    aput-byte v2, v1, v0
    invoke-virtual { p1, v1 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 507
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->entryCount:I
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 508
    invoke-direct { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->getEntryStart()I
    move-result v0
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 509
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->config:[B
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 510
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->offsetTable:[I
    array-length v1, v0
    move v3, v2
  :L0
    if-ge v3, v1, :L1
    aget v4, v0, v3
  .line 511
    invoke-static { v4 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v4
    invoke-virtual { p1, v4 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 513
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;->resEntries:[Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;
    array-length v1, v0
  :L2
    if-ge v2, v1, :L3
    aget-object v3, v0, v2
  .line 514
    invoke-virtual { v3, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;->writeTo(Ljava/io/ByteArrayOutputStream;)V
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
    return-void
.end method
