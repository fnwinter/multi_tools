.class public final Lcom/google/zxing/oned/ITFWriter;
.super Lcom/google/zxing/oned/OneDimensionalCodeWriter;
.source "ITFWriter.java"

.field private final static END_PATTERN:[I

.field private final static N:I = 1

.field private final static PATTERNS:[[I

.field private final static START_PATTERN:[I

.field private final static W:I = 3

.method static constructor <clinit>()V
  .registers 13
    const/4 v0, 1
  .line 32
    filled-new-array { v0, v0, v0, v0 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/zxing/oned/ITFWriter;->START_PATTERN:[I
    const/4 v1, 3
  .line 33
    filled-new-array { v1, v0, v0 }, [I
    move-result-object v2
    sput-object v2, Lcom/google/zxing/oned/ITFWriter;->END_PATTERN:[I
  .line 40
    filled-new-array { v0, v0, v1, v1, v0 }, [I
    move-result-object v3
    filled-new-array { v1, v0, v0, v0, v1 }, [I
    move-result-object v4
    filled-new-array { v0, v1, v0, v0, v1 }, [I
    move-result-object v5
    filled-new-array { v1, v1, v0, v0, v0 }, [I
    move-result-object v6
    filled-new-array { v0, v0, v1, v0, v1 }, [I
    move-result-object v7
    filled-new-array { v1, v0, v1, v0, v0 }, [I
    move-result-object v8
    filled-new-array { v0, v1, v1, v0, v0 }, [I
    move-result-object v9
    filled-new-array { v0, v0, v0, v1, v1 }, [I
    move-result-object v10
    filled-new-array { v1, v0, v0, v1, v0 }, [I
    move-result-object v11
    filled-new-array { v0, v1, v0, v1, v0 }, [I
    move-result-object v12
    filled-new-array/range { v3 .. v12 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/ITFWriter;->PATTERNS:[[I
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDimensionalCodeWriter;-><init>()V
    return-void
.end method

.method public encode(Ljava/lang/String;)[Z
  .registers 15
  .line 60
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
  .line 61
    rem-int/lit8 v1, v0, 2
    if-nez v1, :L5
    const/16 v1, 80
    if-gt v0, v1, :L4
  .line 69
    invoke-static { p1 }, Lcom/google/zxing/oned/ITFWriter;->checkNumeric(Ljava/lang/String;)V
    mul-int/lit8 v1, v0, 9
    add-int/lit8 v1, v1, 9
  .line 71
    new-array v1, v1, [Z
  .line 72
    sget-object v2, Lcom/google/zxing/oned/ITFWriter;->START_PATTERN:[I
    const/4 v3, 0
    const/4 v4, 1
    invoke-static { v1, v3, v2, v4 }, Lcom/google/zxing/oned/ITFWriter;->appendPattern([ZI[IZ)I
    move-result v2
    move v5, v3
  :L0
    if-ge v5, v0, :L3
  .line 74
    invoke-virtual { p1, v5 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    const/16 v7, 10
    invoke-static { v6, v7 }, Ljava/lang/Character;->digit(CI)I
    move-result v6
    add-int/lit8 v8, v5, 1
  .line 75
    invoke-virtual { p1, v8 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    invoke-static { v8, v7 }, Ljava/lang/Character;->digit(CI)I
    move-result v8
  .line 76
    new-array v7, v7, [I
    move v9, v3
  :L1
    const/4 v10, 5
    if-ge v9, v10, :L2
    mul-int/lit8 v10, v9, 2
  .line 78
    sget-object v11, Lcom/google/zxing/oned/ITFWriter;->PATTERNS:[[I
    aget-object v12, v11, v6
    aget v12, v12, v9
    aput v12, v7, v10
    add-int/2addr v10, v4
  .line 79
    aget-object v11, v11, v8
    aget v11, v11, v9
    aput v11, v7, v10
    add-int/lit8 v9, v9, 1
    goto :L1
  :L2
  .line 81
    invoke-static { v1, v2, v7, v4 }, Lcom/google/zxing/oned/ITFWriter;->appendPattern([ZI[IZ)I
    move-result v6
    add-int/2addr v2, v6
    add-int/lit8 v5, v5, 2
    goto :L0
  :L3
  .line 83
    sget-object p1, Lcom/google/zxing/oned/ITFWriter;->END_PATTERN:[I
    invoke-static { v1, v2, p1, v4 }, Lcom/google/zxing/oned/ITFWriter;->appendPattern([ZI[IZ)I
    return-object v1
  :L4
  .line 65
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Requested contents should be less than 80 digits long, but got "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 62
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "The length of the input should be even"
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
  .line 55
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->ITF:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v0 }, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
