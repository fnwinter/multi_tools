.class final Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Result"
.end annotation

.field private final bytes:[B

.method constructor <init>(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)V
  .registers 11
  .line 933
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 934
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$1000(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;
    move-result-object v0
  .line 936
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 937
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 938
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 939
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$1100(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v4
    sget-object v5, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    const/4 v6, 0
    if-eq v4, v5, :L0
  .line 940
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$1100(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v4
    sget-object v5, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v4, v5, :L0
  .line 941
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$1100(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v4
    sget-object v5, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v4, v5, :L1
  :L0
  .line 942
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getEndMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v4
    sget-object v5, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-eq v4, v5, :L1
    const/16 v4, 254
  .line 943
    invoke-static { v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v4
    invoke-static { v4, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->prepend([BLjava/util/List;)I
    move-result v4
    goto :L2
  :L1
    move v4, v6
  :L2
    move-object v5, p1
  :L3
    if-eqz v5, :L9
  .line 947
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getDataBytes()[B
    move-result-object v7
    invoke-static { v7, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->prepend([BLjava/util/List;)I
    move-result v7
    add-int/2addr v4, v7
  .line 949
    invoke-static { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$1200(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    move-result-object v7
    if-eqz v7, :L4
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getPreviousStartMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v7
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v8
    if-eq v7, v8, :L8
  :L4
  .line 950
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getMode()Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v7
    sget-object v8, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    if-ne v7, v8, :L7
    const/16 v7, 249
    if-gt v4, v7, :L5
    int-to-byte v7, v4
  .line 952
    invoke-static { v7 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v7
    invoke-interface { v1, v6, v7 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    add-int/lit8 v4, v4, 1
    goto :L6
  :L5
  .line 955
    rem-int/lit16 v8, v4, 250
    int-to-byte v8, v8
    invoke-static { v8 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v8
    invoke-interface { v1, v6, v8 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 956
    div-int/lit16 v8, v4, 250
    add-int/2addr v8, v7
    int-to-byte v7, v8
    invoke-static { v7 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v7
    invoke-interface { v1, v6, v7 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    add-int/lit8 v4, v4, 2
  :L6
  .line 959
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v7
    invoke-static { v7 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-interface { v2, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 960
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { v3, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L7
  .line 962
    invoke-virtual { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getLatchBytes()[B
    move-result-object v4
    invoke-static { v4, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->prepend([BLjava/util/List;)I
    move v4, v6
  :L8
  .line 966
    invoke-static { v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->access$1200(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;)Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;
    move-result-object v5
    goto :L3
  :L9
  .line 968
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->access$1300(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;)I
    move-result v4
    const/4 v5, 5
    if-ne v4, v5, :L10
    const/16 v4, 236
  .line 969
    invoke-static { v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v4
    invoke-static { v4, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->prepend([BLjava/util/List;)I
    goto :L11
  :L10
  .line 970
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->access$1300(Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;)I
    move-result v4
    const/4 v5, 6
    if-ne v4, v5, :L11
    const/16 v4, 237
  .line 971
    invoke-static { v4 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v4
    invoke-static { v4, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->prepend([BLjava/util/List;)I
  :L11
  .line 974
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Input;->getFNC1Character()I
    move-result v0
    if-lez v0, :L12
    const/16 v0, 232
  .line 975
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getBytes(I)[B
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->prepend([BLjava/util/List;)I
  :L12
    move v0, v6
  :L13
  .line 977
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v4
    if-ge v0, v4, :L14
  .line 978
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v4
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    sub-int/2addr v4, v5
    invoke-interface { v3, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    invoke-static { v1, v4, v5 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->applyRandomPattern(Ljava/util/List;II)V
    add-int/lit8 v0, v0, 1
    goto :L13
  :L14
  .line 981
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Edge;->getMinSymbolSize(I)I
    move-result p1
  .line 982
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v0, p1, :L15
    const/16 v0, -127
  .line 983
    invoke-static { v0 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L15
  .line 985
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v0, p1, :L16
  .line 986
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, 1
    invoke-static { v0 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->randomize253State(I)I
    move-result v0
    int-to-byte v0, v0
    invoke-static { v0 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L15
  :L16
  .line 989
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result p1
    new-array p1, p1, [B
    iput-object p1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->bytes:[B
  :L17
  .line 990
    iget-object p1, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->bytes:[B
    array-length v0, p1
    if-ge v6, v0, :L18
  .line 991
    invoke-interface { v1, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Byte;
    invoke-virtual { v0 }, Ljava/lang/Byte;->byteValue()B
    move-result v0
    aput-byte v0, p1, v6
    add-int/lit8 v6, v6, 1
    goto :L17
  :L18
    return-void
.end method

.method static applyRandomPattern(Ljava/util/List;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Byte;",
      ">;II)V"
    }
  .end annotation
  .registers 8
    const/4 v0, 0
  :L0
    if-ge v0, p2, :L3
    add-int v1, p1, v0
  .line 1012
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Byte;
    invoke-virtual { v2 }, Ljava/lang/Byte;->byteValue()B
    move-result v2
    const/16 v3, 255
    and-int/2addr v2, v3
    add-int/lit8 v4, v1, 1
    mul-int/lit16 v4, v4, 149
  .line 1013
    rem-int/2addr v4, v3
    add-int/lit8 v4, v4, 1
    add-int/2addr v2, v4
    if-gt v2, v3, :L1
    goto :L2
  :L1
    add-int/lit16 v2, v2, -256
  :L2
    int-to-byte v2, v2
  .line 1015
    invoke-static { v2 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v2
    invoke-interface { p0, v1, v2 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return-void
.end method

.method static prepend([BLjava/util/List;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Ljava/util/List<",
      "Ljava/lang/Byte;",
      ">;)I"
    }
  .end annotation
  .registers 5
  .line 996
    array-length v0, p0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 997
    aget-byte v1, p0, v0
    invoke-static { v1 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v1
    const/4 v2, 0
    invoke-interface { p1, v2, v1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
  .line 999
    array-length p0, p0
    return p0
.end method

.method private static randomize253State(I)I
  .registers 3
    mul-int/lit16 p0, p0, 149
  .line 1003
    rem-int/lit16 p0, p0, 253
    add-int/lit16 v0, p0, 130
    const/16 v1, 254
    if-gt v0, v1, :L0
    goto :L1
  :L0
    add-int/lit8 v0, p0, -124
  :L1
    return v0
.end method

.method public getBytes()[B
  .registers 2
  .line 1020
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Result;->bytes:[B
    return-object v0
.end method
