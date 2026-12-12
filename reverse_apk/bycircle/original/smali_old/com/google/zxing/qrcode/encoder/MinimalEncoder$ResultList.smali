.class final Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "ResultList"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
  }
.end annotation

.field private final list:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/google/zxing/qrcode/encoder/MinimalEncoder;

.field private final version:Lcom/google/zxing/qrcode/decoder/Version;

.method constructor <init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)V
  .registers 16
  .line 458
    iput-object p1, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->this$0:Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 455
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
    const/4 v3, 1
    if-eqz p3, :L9
  .line 464
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$000(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v4
    add-int v10, v1, v4
  .line 465
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$700(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;
    move-result-object v1
  .line 467
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$200(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v4
    sget-object v5, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    if-ne v4, v5, :L1
    if-nez v1, :L1
  .line 468
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v4
    if-nez v4, :L2
  :L1
    if-eqz v1, :L3
  .line 469
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v4
    invoke-static { v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v5
    if-eq v4, v5, :L3
  :L2
    move v4, v3
    goto :L4
  :L3
    move v4, v0
  :L4
    if-eqz v4, :L5
    move v2, v3
  :L5
    if-eqz v1, :L6
  .line 475
    invoke-static { v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$200(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v3
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$200(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v5
    if-ne v3, v5, :L6
    if-eqz v4, :L7
  :L6
  .line 476
    iget-object v3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    new-instance v11, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$200(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v7
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$800(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v8
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v9
    move-object v5, v11
    move-object v6, p0
    invoke-direct/range { v5 .. v10 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
    invoke-interface { v3, v0, v11 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    move v10, v0
  :L7
    if-eqz v4, :L8
  .line 481
    iget-object v3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    new-instance v11, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
    sget-object v6, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$800(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v7
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;->access$100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$Edge;)I
    move-result v8
    const/4 v9, 0
    move-object v4, v11
    move-object v5, p0
    invoke-direct/range { v4 .. v9 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
    invoke-interface { v3, v0, v11 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L8
    move-object p3, v1
    move v1, v10
    goto :L0
  :L9
  .line 488
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->access$900(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Z
    move-result p3
    if-eqz p3, :L13
  .line 489
    iget-object p3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    invoke-interface { p3, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
    if-eqz p3, :L10
  .line 490
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;->access$1000(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object p3
    sget-object v1, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
    if-eq p3, v1, :L10
    if-eqz v2, :L10
  .line 492
    iget-object p3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    new-instance v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
    sget-object v6, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v8, 0
    const/4 v9, 0
    const/4 v7, 0
    move-object v4, v1
    move-object v5, p0
    invoke-direct/range { v4 .. v9 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
    invoke-interface { p3, v0, v1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L10
  .line 494
    iget-object p3, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    invoke-interface { p3, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
  .line 496
    iget-object v1, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;->access$1000(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object p3
    sget-object v2, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
    if-eq p3, v2, :L11
    goto :L12
  :L11
    move v0, v3
  :L12
    new-instance p3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
    sget-object v6, Lcom/google/zxing/qrcode/decoder/Mode;->FNC1_FIRST_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v8, 0
    const/4 v9, 0
    const/4 v7, 0
    move-object v4, p3
    move-object v5, p0
    invoke-direct/range { v4 .. v9 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;-><init>(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;Lcom/google/zxing/qrcode/decoder/Mode;III)V
    invoke-interface { v1, v0, p3 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L13
  .line 500
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result p3
  .line 503
    sget-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize:[I
    invoke-static { p2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->getVersionSize(Lcom/google/zxing/qrcode/decoder/Version;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->ordinal()I
    move-result v1
    aget v0, v0, v1
    if-eq v0, v3, :L15
    const/4 v1, 2
    if-eq v0, v1, :L14
    const/16 v3, 27
    const/16 v0, 40
    goto :L16
  :L14
    const/16 v3, 10
    const/16 v0, 26
    goto :L16
  :L15
    const/16 v0, 9
  :L16
  .line 518
    invoke-direct { p0, p2 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->getSize(Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result p2
  :L17
    if-ge p3, v0, :L18
  .line 520
    invoke-static { p3 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v1
  .line 521
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->access$1100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    move-result-object v2
  .line 520
    invoke-static { p2, v1, v2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->willFit(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
    move-result v1
    if-nez v1, :L18
    add-int/lit8 p3, p3, 1
    goto :L17
  :L18
    if-le p3, v3, :L19
    add-int/lit8 v0, p3, -1
  .line 525
    invoke-static { v0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v0
  .line 526
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->access$1100(Lcom/google/zxing/qrcode/encoder/MinimalEncoder;)Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    move-result-object v1
  .line 525
    invoke-static { p2, v0, v1 }, Lcom/google/zxing/qrcode/encoder/Encoder;->willFit(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
    move-result v0
    if-eqz v0, :L19
    add-int/lit8 p3, p3, -1
    goto :L18
  :L19
  .line 529
    invoke-static { p3 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p1
    iput-object p1, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->version:Lcom/google/zxing/qrcode/decoder/Version;
    return-void
.end method

.method static synthetic access$1400(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;)Lcom/google/zxing/qrcode/decoder/Version;
  .registers 1
  .line 453
    iget-object p0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->version:Lcom/google/zxing/qrcode/decoder/Version;
    return-object p0
.end method

.method private getSize(Lcom/google/zxing/qrcode/decoder/Version;)I
  .registers 5
  .line 541
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
  .line 542
    invoke-static { v2, p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;->access$1200(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result v2
    add-int/2addr v1, v2
    goto :L0
  :L1
    return v1
.end method

.method getBits(Lcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 4
  .line 551
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
  .line 552
    invoke-static { v1, p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;->access$1300(Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;Lcom/google/zxing/common/BitArray;)V
    goto :L0
  :L1
    return-void
.end method

.method getSize()I
  .registers 2
  .line 536
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->version:Lcom/google/zxing/qrcode/decoder/Version;
    invoke-direct { p0, v0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->getSize(Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result v0
    return v0
.end method

.method getVersion()Lcom/google/zxing/qrcode/decoder/Version;
  .registers 2
  .line 557
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->version:Lcom/google/zxing/qrcode/decoder/Version;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .line 561
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 563
    iget-object v1, p0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->list:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v2, 0
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;
    if-eqz v2, :L1
  .line 565
    const-string v2, ","
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 567
    invoke-virtual { v3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList$ResultNode;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-object v2, v3
    goto :L0
  :L2
  .line 570
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
