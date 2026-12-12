.class Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;
.super Ljava/lang/Object;
.source "ColorResourcesTableCreator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/ColorResourcesTableCreator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "PackageChunk"
.end annotation

.field private final static HEADER_SIZE:S = 288S

.field private final static PACKAGE_NAME_MAX_LENGTH:I = 128

.field private final header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;

.field private final keyStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;

.field private final packageInfo:Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;

.field private final typeSpecChunk:Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;

.field private final typeStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;

.method constructor <init>(Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 339
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 340
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->packageInfo:Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;
  .line 342
    new-instance p1, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
    const/4 v0, 0
    invoke-direct { p0, p2 }, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->generateTypeStrings(Ljava/util/List;)[Ljava/lang/String;
    move-result-object v1
    invoke-direct { p1, v0, v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;-><init>(Z[Ljava/lang/String;)V
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->typeStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
  .line 343
    new-instance p1, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
    const/4 v0, 1
    invoke-direct { p0, p2 }, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->generateKeyStrings(Ljava/util/List;)[Ljava/lang/String;
    move-result-object v1
    invoke-direct { p1, v0, v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;-><init>(Z[Ljava/lang/String;)V
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->keyStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
  .line 344
    new-instance p1, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;
    invoke-direct { p1, p2 }, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;-><init>(Ljava/util/List;)V
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->typeSpecChunk:Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;
  .line 346
    new-instance p1, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    const/16 p2, 288
    invoke-virtual { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->getChunkSize()I
    move-result v0
    const/16 v1, 512
    invoke-direct { p1, v1, p2, v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;-><init>(SSI)V
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    return-void
.end method

.method private generateKeyStrings(Ljava/util/List;)[Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;",
      ">;)[",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 5
  .line 368
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
  :L0
  .line 369
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v1, v2, :L1
  .line 370
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;
    invoke-static { v2 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$100(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)Ljava/lang/String;
    move-result-object v2
    aput-object v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method private generateTypeStrings(Ljava/util/List;)[Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;",
      ">;)[",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 6
  .line 350
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L2
  .line 351
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;
    invoke-static { p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$200(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)B
    move-result p1
  .line 352
    new-array v0, p1, [Ljava/lang/String;
  :L0
    add-int/lit8 v2, p1, -1
    if-ge v1, v2, :L1
  .line 356
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "?"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    add-int/lit8 v3, v1, 1
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    aput-object v2, v0, v1
    move v1, v3
    goto :L0
  :L1
  .line 359
    const-string p1, "color"
    aput-object p1, v0, v2
    return-object v0
  :L2
  .line 363
    new-array p1, v1, [Ljava/lang/String;
    return-object p1
.end method

.method getChunkSize()I
  .registers 3
  .line 398
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->typeStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
  .line 399
    invoke-virtual { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->getChunkSize()I
    move-result v0
    add-int/lit16 v0, v0, 288
    iget-object v1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->keyStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
  .line 400
    invoke-virtual { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->getChunkSize()I
    move-result v1
    add-int/2addr v0, v1
    iget-object v1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->typeSpecChunk:Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;
  .line 401
    invoke-virtual { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;->getChunkSizeWithTypeChunk()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method writeTo(Ljava/io/ByteArrayOutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 376
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;->writeTo(Ljava/io/ByteArrayOutputStream;)V
  .line 377
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->packageInfo:Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;->access$1000(Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;)I
    move-result v0
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 378
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->packageInfo:Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;->access$1100(Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    const/4 v1, 0
    move v2, v1
  :L0
    const/16 v3, 128
    if-ge v2, v3, :L3
  .line 380
    array-length v3, v0
    if-ge v2, v3, :L1
  .line 381
    aget-char v3, v0, v2
    invoke-static { v3 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$1200(C)[B
    move-result-object v3
    invoke-virtual { p1, v3 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    goto :L2
  :L1
  .line 383
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$1200(C)[B
    move-result-object v3
    invoke-virtual { p1, v3 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    const/16 v0, 288
  .line 386
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 387
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 388
    iget-object v2, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->typeStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
  .line 389
    invoke-virtual { v2 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->getChunkSize()I
    move-result v2
    add-int/2addr v2, v0
    invoke-static { v2 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
  .line 388
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 390
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 391
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 392
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->typeStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->writeTo(Ljava/io/ByteArrayOutputStream;)V
  .line 393
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->keyStrings:Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->writeTo(Ljava/io/ByteArrayOutputStream;)V
  .line 394
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;->typeSpecChunk:Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;->writeTo(Ljava/io/ByteArrayOutputStream;)V
    return-void
.end method
