.class public final Lcom/google/zxing/oned/Code39Writer;
.super Lcom/google/zxing/oned/OneDimensionalCodeWriter;
.source "Code39Writer.java"

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDimensionalCodeWriter;-><init>()V
    return-void
.end method

.method private static toIntArray(I[I)V
  .registers 5
    const/4 v0, 0
  :L0
    const/16 v1, 9
    if-ge v0, v1, :L3
    rsub-int/lit8 v1, v0, 8
    const/4 v2, 1
    shl-int v1, v2, v1
    and-int/2addr v1, p0
    if-nez v1, :L1
    goto :L2
  :L1
    const/4 v2, 2
  :L2
  .line 80
    aput v2, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return-void
.end method

.method private static tryToConvertToExtendedMode(Ljava/lang/String;)Ljava/lang/String;
  .registers 8
  .line 85
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 86
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L16
  .line 88
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    if-eqz v3, :L14
    const/16 v4, 32
    if-eq v3, v4, :L13
    const/16 v5, 64
    if-eq v3, v5, :L12
    const/16 v5, 96
    if-eq v3, v5, :L11
    const/16 v5, 45
    if-eq v3, v5, :L13
    const/16 v5, 46
    if-eq v3, v5, :L13
    const/16 v5, 26
    if-gt v3, v5, :L1
    const/16 v4, 36
  .line 106
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 64
    int-to-char v3, v3
  .line 107
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L15
  :L1
    const/16 v5, 37
    if-ge v3, v4, :L2
  .line 109
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 38
    int-to-char v3, v3
  .line 110
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L15
  :L2
    const/16 v4, 44
    const/16 v6, 47
    if-le v3, v4, :L10
    if-eq v3, v6, :L10
    const/16 v4, 58
    if-ne v3, v4, :L3
    goto/16 :L10
  :L3
    const/16 v4, 57
    if-gt v3, v4, :L4
    int-to-char v3, v3
  .line 115
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L15
  :L4
    const/16 v4, 63
    if-gt v3, v4, :L5
  .line 117
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 11
    int-to-char v3, v3
  .line 118
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L15
  :L5
    const/16 v4, 90
    if-gt v3, v4, :L6
    int-to-char v3, v3
  .line 120
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L15
  :L6
    const/16 v4, 95
    if-gt v3, v4, :L7
  .line 122
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, -16
    int-to-char v3, v3
  .line 123
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L15
  :L7
    const/16 v4, 122
    if-gt v3, v4, :L8
    const/16 v4, 43
  .line 125
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, -32
    int-to-char v3, v3
  .line 126
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L15
  :L8
    const/16 v4, 127
    if-gt v3, v4, :L9
  .line 128
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, -43
    int-to-char v3, v3
  .line 129
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L15
  :L9
  .line 131
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "Requested content contains a non-encodable character: '"
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 132
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, "'"
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L10
  .line 112
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 32
    int-to-char v3, v3
  .line 113
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L15
  :L11
  .line 102
    const-string v3, "%W"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L15
  :L12
  .line 99
    const-string v3, "%V"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L15
  :L13
  .line 96
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L15
  :L14
  .line 91
    const-string v3, "%U"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L15
    add-int/lit8 v2, v2, 1
    goto/16 :L0
  :L16
  .line 138
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public encode(Ljava/lang/String;)[Z
  .registers 14
  .line 39
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
  .line 40
    const-string v1, "Requested contents should be less than 80 digits long, but got "
    const/16 v2, 80
    if-gt v0, v2, :L6
    const/4 v3, 0
    move v4, v3
  :L0
  .line 45
    const-string v5, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%"
    if-ge v4, v0, :L3
  .line 46
    invoke-virtual { p1, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    invoke-virtual { v5, v6 }, Ljava/lang/String;->indexOf(I)I
    move-result v6
    if-gez v6, :L2
  .line 48
    invoke-static { p1 }, Lcom/google/zxing/oned/Code39Writer;->tryToConvertToExtendedMode(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 49
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    if-gt v0, v2, :L1
    goto :L3
  :L1
  .line 51
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " (extended full ASCII mode)"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    add-int/lit8 v4, v4, 1
    goto :L0
  :L3
    const/16 v1, 9
  .line 58
    new-array v1, v1, [I
    mul-int/lit8 v2, v0, 13
    add-int/lit8 v2, v2, 25
  .line 60
    new-array v2, v2, [Z
    const/16 v4, 148
  .line 61
    invoke-static { v4, v1 }, Lcom/google/zxing/oned/Code39Writer;->toIntArray(I[I)V
    const/4 v6, 1
  .line 62
    invoke-static { v2, v3, v1, v6 }, Lcom/google/zxing/oned/Code39Writer;->appendPattern([ZI[IZ)I
    move-result v7
  .line 63
    filled-new-array { v6 }, [I
    move-result-object v8
  .line 64
    invoke-static { v2, v7, v8, v3 }, Lcom/google/zxing/oned/Code39Writer;->appendPattern([ZI[IZ)I
    move-result v9
    add-int/2addr v7, v9
    move v9, v3
  :L4
    if-ge v9, v0, :L5
  .line 67
    invoke-virtual { p1, v9 }, Ljava/lang/String;->charAt(I)C
    move-result v10
    invoke-virtual { v5, v10 }, Ljava/lang/String;->indexOf(I)I
    move-result v10
  .line 68
    sget-object v11, Lcom/google/zxing/oned/Code39Reader;->CHARACTER_ENCODINGS:[I
    aget v10, v11, v10
    invoke-static { v10, v1 }, Lcom/google/zxing/oned/Code39Writer;->toIntArray(I[I)V
  .line 69
    invoke-static { v2, v7, v1, v6 }, Lcom/google/zxing/oned/Code39Writer;->appendPattern([ZI[IZ)I
    move-result v10
    add-int/2addr v7, v10
  .line 70
    invoke-static { v2, v7, v8, v3 }, Lcom/google/zxing/oned/Code39Writer;->appendPattern([ZI[IZ)I
    move-result v10
    add-int/2addr v7, v10
    add-int/lit8 v9, v9, 1
    goto :L4
  :L5
  .line 72
    invoke-static { v4, v1 }, Lcom/google/zxing/oned/Code39Writer;->toIntArray(I[I)V
  .line 73
    invoke-static { v2, v7, v1, v6 }, Lcom/google/zxing/oned/Code39Writer;->appendPattern([ZI[IZ)I
    return-object v2
  :L6
  .line 41
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method protected getSupportedWriteFormats()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/BarcodeFormat;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 34
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->CODE_39:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v0 }, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
