.class public final Lcom/google/zxing/oned/EAN13Writer;
.super Lcom/google/zxing/oned/UPCEANWriter;
.source "EAN13Writer.java"

.field private final static CODE_WIDTH:I = 95

.method public constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Lcom/google/zxing/oned/UPCEANWriter;-><init>()V
    return-void
.end method

.method public encode(Ljava/lang/String;)[Z
  .catch Lcom/google/zxing/FormatException; { :L0 .. :L2 } :L2
  .catch Lcom/google/zxing/FormatException; { :L4 .. :L5 } :L12
  .registers 12
  .line 46
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 12
    if-eq v0, v1, :L4
    const/16 v2, 13
    if-ne v0, v2, :L3
  :L0
  .line 60
    invoke-static { p1 }, Lcom/google/zxing/oned/UPCEANReader;->checkStandardUPCEANChecksum(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    goto :L6
  :L1
  .line 61
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Contents do not pass checksum"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 64
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Illegal contents"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 68
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Requested contents should be 12 or 13 digits long, but got "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
  .line 52
    invoke-static { p1 }, Lcom/google/zxing/oned/UPCEANReader;->getStandardUPCEANChecksum(Ljava/lang/CharSequence;)I
    move-result v0
  :L5
  .line 56
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L6
  .line 72
    invoke-static { p1 }, Lcom/google/zxing/oned/EAN13Writer;->checkNumeric(Ljava/lang/String;)V
    const/4 v0, 0
  .line 74
    invoke-virtual { p1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 10
    invoke-static { v2, v3 }, Ljava/lang/Character;->digit(CI)I
    move-result v2
  .line 75
    sget-object v4, Lcom/google/zxing/oned/EAN13Reader;->FIRST_DIGIT_ENCODINGS:[I
    aget v2, v4, v2
    const/16 v4, 95
  .line 76
    new-array v4, v4, [Z
  .line 79
    sget-object v5, Lcom/google/zxing/oned/UPCEANReader;->START_END_PATTERN:[I
    const/4 v6, 1
    invoke-static { v4, v0, v5, v6 }, Lcom/google/zxing/oned/EAN13Writer;->appendPattern([ZI[IZ)I
    move-result v5
    move v7, v6
  :L7
    const/4 v8, 6
    if-gt v7, v8, :L9
  .line 83
    invoke-virtual { p1, v7 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    invoke-static { v8, v3 }, Ljava/lang/Character;->digit(CI)I
    move-result v8
    rsub-int/lit8 v9, v7, 6
    shr-int v9, v2, v9
    and-int/2addr v9, v6
    if-ne v9, v6, :L8
    add-int/lit8 v8, v8, 10
  :L8
  .line 87
    sget-object v9, Lcom/google/zxing/oned/UPCEANReader;->L_AND_G_PATTERNS:[[I
    aget-object v8, v9, v8
    invoke-static { v4, v5, v8, v0 }, Lcom/google/zxing/oned/EAN13Writer;->appendPattern([ZI[IZ)I
    move-result v8
    add-int/2addr v5, v8
    add-int/lit8 v7, v7, 1
    goto :L7
  :L9
  .line 90
    sget-object v2, Lcom/google/zxing/oned/UPCEANReader;->MIDDLE_PATTERN:[I
    invoke-static { v4, v5, v2, v0 }, Lcom/google/zxing/oned/EAN13Writer;->appendPattern([ZI[IZ)I
    move-result v0
    add-int/2addr v5, v0
    const/4 v0, 7
  :L10
    if-gt v0, v1, :L11
  .line 93
    invoke-virtual { p1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    invoke-static { v2, v3 }, Ljava/lang/Character;->digit(CI)I
    move-result v2
  .line 94
    sget-object v7, Lcom/google/zxing/oned/UPCEANReader;->L_PATTERNS:[[I
    aget-object v2, v7, v2
    invoke-static { v4, v5, v2, v6 }, Lcom/google/zxing/oned/EAN13Writer;->appendPattern([ZI[IZ)I
    move-result v2
    add-int/2addr v5, v2
    add-int/lit8 v0, v0, 1
    goto :L10
  :L11
  .line 96
    sget-object p1, Lcom/google/zxing/oned/UPCEANReader;->START_END_PATTERN:[I
    invoke-static { v4, v5, p1, v6 }, Lcom/google/zxing/oned/EAN13Writer;->appendPattern([ZI[IZ)I
    return-object v4
  :L12
    move-exception p1
  .line 54
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V
    throw v0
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
  .line 41
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v0 }, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
