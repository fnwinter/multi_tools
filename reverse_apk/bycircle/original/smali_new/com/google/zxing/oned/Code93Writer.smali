.class public Lcom/google/zxing/oned/Code93Writer;
.super Lcom/google/zxing/oned/OneDimensionalCodeWriter;
.source "Code93Writer.java"

.method public constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDimensionalCodeWriter;-><init>()V
    return-void
.end method

.method private static appendPattern([ZII)I
  .registers 8
    const/4 v0, 0
    move v1, v0
  :L0
    const/16 v2, 9
    if-ge v1, v2, :L3
    rsub-int/lit8 v2, v1, 8
    const/4 v3, 1
    shl-int v2, v3, v2
    and-int/2addr v2, p2
    add-int v4, p1, v1
    if-eqz v2, :L1
    goto :L2
  :L1
    move v3, v0
  :L2
  .line 97
    aput-boolean v3, p0, v4
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return v2
.end method

.method protected static appendPattern([ZI[IZ)I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 8
  .line 88
    array-length p3, p2
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, p3, :L3
    aget v2, p2, v1
    add-int/lit8 v3, p1, 1
    if-eqz v2, :L1
    const/4 v2, 1
    goto :L2
  :L1
    move v2, v0
  :L2
  .line 89
    aput-boolean v2, p0, p1
    add-int/lit8 v1, v1, 1
    move p1, v3
    goto :L0
  :L3
    const/16 p0, 9
    return p0
.end method

.method private static computeChecksumIndex(Ljava/lang/String;I)I
  .registers 8
  .line 106
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
    const/4 v2, 0
    move v3, v1
  :L0
    if-ltz v0, :L2
  .line 107
    const-string v4, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/String;->indexOf(I)I
    move-result v4
    mul-int/2addr v4, v3
    add-int/2addr v2, v4
    add-int/2addr v3, v1
    if-le v3, p1, :L1
    move v3, v1
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
  .line 113
    rem-int/lit8 v2, v2, 47
    return v2
.end method

.method static convertToExtended(Ljava/lang/String;)Ljava/lang/String;
  .registers 7
  .line 117
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 118
    new-instance v1, Ljava/lang/StringBuilder;
    mul-int/lit8 v2, v0, 2
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L17
  .line 120
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    if-nez v3, :L1
  .line 124
    const-string v3, "bU"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L16
  :L1
    const/16 v4, 26
    if-gt v3, v4, :L2
    const/16 v4, 97
  .line 127
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 64
    int-to-char v3, v3
  .line 128
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L16
  :L2
    const/16 v4, 31
    const/16 v5, 98
    if-gt v3, v4, :L3
  .line 131
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 38
    int-to-char v3, v3
  .line 132
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L16
  :L3
    const/16 v4, 32
    if-eq v3, v4, :L15
    const/16 v4, 36
    if-eq v3, v4, :L15
    const/16 v4, 37
    if-eq v3, v4, :L15
    const/16 v4, 43
    if-ne v3, v4, :L4
    goto/16 :L15
  :L4
    const/16 v4, 44
    if-gt v3, v4, :L5
    const/16 v4, 99
  .line 138
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 32
    int-to-char v3, v3
  .line 139
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L16
  :L5
    const/16 v4, 57
    if-gt v3, v4, :L6
  .line 141
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L16
  :L6
    const/16 v4, 58
    if-ne v3, v4, :L7
  .line 144
    const-string v3, "cZ"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L16
  :L7
    const/16 v4, 63
    if-gt v3, v4, :L8
  .line 147
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 11
    int-to-char v3, v3
  .line 148
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L16
  :L8
    const/16 v4, 64
    if-ne v3, v4, :L9
  .line 151
    const-string v3, "bV"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L16
  :L9
    const/16 v4, 90
    if-gt v3, v4, :L10
  .line 154
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L16
  :L10
    const/16 v4, 95
    if-gt v3, v4, :L11
  .line 157
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, -16
    int-to-char v3, v3
  .line 158
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L16
  :L11
    const/16 v4, 96
    if-ne v3, v4, :L12
  .line 161
    const-string v3, "bW"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L16
  :L12
    const/16 v4, 122
    if-gt v3, v4, :L13
    const/16 v4, 100
  .line 164
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, -32
    int-to-char v3, v3
  .line 165
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L16
  :L13
    const/16 v4, 127
    if-gt v3, v4, :L14
  .line 168
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, -43
    int-to-char v3, v3
  .line 169
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L16
  :L14
  .line 171
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Requested content contains a non-encodable character: '"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "'"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L15
  .line 135
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L16
    add-int/lit8 v2, v2, 1
    goto/16 :L0
  :L17
  .line 175
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public encode(Ljava/lang/String;)[Z
  .registers 9
  .line 39
    invoke-static { p1 }, Lcom/google/zxing/oned/Code93Writer;->convertToExtended(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 40
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 80
    if-gt v0, v1, :L2
  .line 47
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, 4
    mul-int/lit8 v1, v1, 9
    const/4 v2, 1
    add-int/2addr v1, v2
  .line 49
    new-array v1, v1, [Z
  .line 52
    sget v3, Lcom/google/zxing/oned/Code93Reader;->ASTERISK_ENCODING:I
    const/4 v4, 0
    invoke-static { v1, v4, v3 }, Lcom/google/zxing/oned/Code93Writer;->appendPattern([ZII)I
    move-result v3
  :L0
  .line 54
    const-string v5, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*"
    if-ge v4, v0, :L1
  .line 55
    invoke-virtual { p1, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    invoke-virtual { v5, v6 }, Ljava/lang/String;->indexOf(I)I
    move-result v5
  .line 56
    sget-object v6, Lcom/google/zxing/oned/Code93Reader;->CHARACTER_ENCODINGS:[I
    aget v5, v6, v5
    invoke-static { v1, v3, v5 }, Lcom/google/zxing/oned/Code93Writer;->appendPattern([ZII)I
    move-result v5
    add-int/2addr v3, v5
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
    const/16 v0, 20
  .line 60
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/Code93Writer;->computeChecksumIndex(Ljava/lang/String;I)I
    move-result v0
  .line 61
    sget-object v4, Lcom/google/zxing/oned/Code93Reader;->CHARACTER_ENCODINGS:[I
    aget v4, v4, v0
    invoke-static { v1, v3, v4 }, Lcom/google/zxing/oned/Code93Writer;->appendPattern([ZII)I
    move-result v4
    add-int/2addr v3, v4
  .line 64
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { v5, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const/16 v0, 15
  .line 66
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/Code93Writer;->computeChecksumIndex(Ljava/lang/String;I)I
    move-result p1
  .line 67
    sget-object v0, Lcom/google/zxing/oned/Code93Reader;->CHARACTER_ENCODINGS:[I
    aget p1, v0, p1
    invoke-static { v1, v3, p1 }, Lcom/google/zxing/oned/Code93Writer;->appendPattern([ZII)I
    move-result p1
    add-int/2addr v3, p1
  .line 70
    sget p1, Lcom/google/zxing/oned/Code93Reader;->ASTERISK_ENCODING:I
    invoke-static { v1, v3, p1 }, Lcom/google/zxing/oned/Code93Writer;->appendPattern([ZII)I
    move-result p1
    add-int/2addr v3, p1
  .line 73
    aput-boolean v2, v1, v3
    return-object v1
  :L2
  .line 42
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Requested contents should be less than 80 digits long after converting to extended encoding, but got "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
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
  .line 30
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->CODE_93:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v0 }, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
