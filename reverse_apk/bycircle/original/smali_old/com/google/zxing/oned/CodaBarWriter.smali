.class public final Lcom/google/zxing/oned/CodaBarWriter;
.super Lcom/google/zxing/oned/OneDimensionalCodeWriter;
.source "CodaBarWriter.java"

.field private final static ALT_START_END_CHARS:[C

.field private final static CHARS_WHICH_ARE_TEN_LENGTH_EACH_AFTER_DECODED:[C

.field private final static DEFAULT_GUARD:C

.field private final static START_END_CHARS:[C

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 4
  .line 31
    new-array v1, v0, [C
    fill-array-data v1, :L0
    sput-object v1, Lcom/google/zxing/oned/CodaBarWriter;->START_END_CHARS:[C
  .line 32
    new-array v2, v0, [C
    fill-array-data v2, :L1
    sput-object v2, Lcom/google/zxing/oned/CodaBarWriter;->ALT_START_END_CHARS:[C
  .line 33
    new-array v0, v0, [C
    fill-array-data v0, :L2
    sput-object v0, Lcom/google/zxing/oned/CodaBarWriter;->CHARS_WHICH_ARE_TEN_LENGTH_EACH_AFTER_DECODED:[C
    const/4 v0, 0
  .line 34
    aget-char v0, v1, v0
    sput-char v0, Lcom/google/zxing/oned/CodaBarWriter;->DEFAULT_GUARD:C
    return-void
  :L0
  .array-data 2
    65t 0t
    66t 0t
    67t 0t
    68t 0t
  .end array-data
  :L1
  .array-data 2
    84t 0t
    78t 0t
    42t 0t
    69t 0t
  .end array-data
  :L2
  .array-data 2
    47t 0t
    58t 0t
    43t 0t
    46t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDimensionalCodeWriter;-><init>()V
    return-void
.end method

.method public encode(Ljava/lang/String;)[Z
  .registers 12
  .line 44
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 2
    const/4 v2, 0
    const/4 v3, 1
    if-ge v0, v1, :L0
  .line 46
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-char v1, Lcom/google/zxing/oned/CodaBarWriter;->DEFAULT_GUARD:C
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    goto/16 :L5
  :L0
  .line 49
    invoke-virtual { p1, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v0
  .line 50
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    sub-int/2addr v1, v3
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    invoke-static { v1 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v1
  .line 51
    sget-object v4, Lcom/google/zxing/oned/CodaBarWriter;->START_END_CHARS:[C
    invoke-static { v4, v0 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v5
  .line 52
    invoke-static { v4, v1 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v4
  .line 53
    sget-object v6, Lcom/google/zxing/oned/CodaBarWriter;->ALT_START_END_CHARS:[C
    invoke-static { v6, v0 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v0
  .line 54
    invoke-static { v6, v1 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v1
  .line 55
    const-string v6, "Invalid start/end guards: "
    if-eqz v5, :L2
    if-eqz v4, :L1
    goto :L5
  :L1
  .line 57
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
    if-eqz v0, :L4
    if-eqz v1, :L3
    goto :L5
  :L3
  .line 62
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
    if-nez v4, :L29
    if-nez v1, :L29
  .line 71
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-char v1, Lcom/google/zxing/oned/CodaBarWriter;->DEFAULT_GUARD:C
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L5
    const/16 v0, 20
    move v1, v3
  :L6
  .line 77
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v4
    sub-int/2addr v4, v3
    if-ge v1, v4, :L11
  .line 78
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    invoke-static { v4 }, Ljava/lang/Character;->isDigit(C)Z
    move-result v4
    if-nez v4, :L9
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 45
    if-eq v4, v5, :L9
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 36
    if-ne v4, v5, :L7
    goto :L9
  :L7
  .line 80
    sget-object v4, Lcom/google/zxing/oned/CodaBarWriter;->CHARS_WHICH_ARE_TEN_LENGTH_EACH_AFTER_DECODED:[C
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    invoke-static { v4, v5 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v4
    if-eqz v4, :L8
    add-int/lit8 v0, v0, 10
    goto :L10
  :L8
  .line 83
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Cannot encode : '"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result p1
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    const/16 v1, 39
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L9
    add-int/lit8 v0, v0, 9
  :L10
    add-int/lit8 v1, v1, 1
    goto :L6
  :L11
  .line 87
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    sub-int/2addr v1, v3
    add-int/2addr v0, v1
  .line 89
    new-array v0, v0, [Z
    move v1, v2
    move v4, v1
  :L12
  .line 91
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v5
    if-ge v1, v5, :L28
  .line 92
    invoke-virtual { p1, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    invoke-static { v5 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v5
    if-eqz v1, :L13
  .line 93
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v6
    sub-int/2addr v6, v3
    if-ne v1, v6, :L18
  :L13
    const/16 v6, 42
    if-eq v5, v6, :L17
    const/16 v6, 69
    if-eq v5, v6, :L16
    const/16 v6, 78
    if-eq v5, v6, :L15
    const/16 v6, 84
    if-eq v5, v6, :L14
    goto :L18
  :L14
    const/16 v5, 65
    goto :L18
  :L15
    const/16 v5, 66
    goto :L18
  :L16
    const/16 v5, 68
    goto :L18
  :L17
    const/16 v5, 67
  :L18
    move v6, v2
  :L19
  .line 111
    sget-object v7, Lcom/google/zxing/oned/CodaBarReader;->ALPHABET:[C
    array-length v7, v7
    if-ge v6, v7, :L21
  .line 113
    sget-object v7, Lcom/google/zxing/oned/CodaBarReader;->ALPHABET:[C
    aget-char v7, v7, v6
    if-ne v5, v7, :L20
  .line 114
    sget-object v5, Lcom/google/zxing/oned/CodaBarReader;->CHARACTER_ENCODINGS:[I
    aget v5, v5, v6
    goto :L22
  :L20
    add-int/lit8 v6, v6, 1
    goto :L19
  :L21
    move v5, v2
  :L22
    move v6, v2
    move v8, v6
    move v7, v3
  :L23
    const/4 v9, 7
    if-ge v6, v9, :L26
  .line 122
    aput-boolean v7, v0, v4
    add-int/lit8 v4, v4, 1
    rsub-int/lit8 v9, v6, 6
    shr-int v9, v5, v9
    and-int/2addr v9, v3
    if-eqz v9, :L25
    if-ne v8, v3, :L24
    goto :L25
  :L24
    add-int/lit8 v8, v8, 1
    goto :L23
  :L25
    xor-int/lit8 v7, v7, 1
    add-int/lit8 v6, v6, 1
    move v8, v2
    goto :L23
  :L26
  .line 132
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v5
    sub-int/2addr v5, v3
    if-ge v1, v5, :L27
  .line 133
    aput-boolean v2, v0, v4
    add-int/lit8 v4, v4, 1
  :L27
    add-int/lit8 v1, v1, 1
    goto :L12
  :L28
    return-object v0
  :L29
  .line 68
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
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
  .line 38
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->CODABAR:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v0 }, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
