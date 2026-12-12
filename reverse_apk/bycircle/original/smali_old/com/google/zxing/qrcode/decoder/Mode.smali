.class public final enum Lcom/google/zxing/qrcode/decoder/Mode;
.super Ljava/lang/Enum;
.source "Mode.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/qrcode/decoder/Mode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum BYTE:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum ECI:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum FNC1_FIRST_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum FNC1_SECOND_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum HANZI:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum KANJI:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum STRUCTURED_APPEND:Lcom/google/zxing/qrcode/decoder/Mode;

.field public final static enum TERMINATOR:Lcom/google/zxing/qrcode/decoder/Mode;

.field private final bits:I

.field private final characterCountBitsForVersions:[I

.method static constructor <clinit>()V
  .registers 16
  .line 27
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v1, 0
    filled-new-array { v1, v1, v1 }, [I
    move-result-object v2
    const-string v3, "TERMINATOR"
    invoke-direct { v0, v3, v1, v2, v1 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->TERMINATOR:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 28
    new-instance v2, Lcom/google/zxing/qrcode/decoder/Mode;
    const/16 v3, 14
    const/16 v4, 10
    const/16 v5, 12
    filled-new-array { v4, v5, v3 }, [I
    move-result-object v3
    const-string v6, "NUMERIC"
    const/4 v7, 1
    invoke-direct { v2, v6, v7, v3, v7 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v2, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 29
    new-instance v3, Lcom/google/zxing/qrcode/decoder/Mode;
    const/16 v6, 9
    const/16 v7, 11
    const/16 v8, 13
    filled-new-array { v6, v7, v8 }, [I
    move-result-object v7
    const-string v9, "ALPHANUMERIC"
    const/4 v10, 2
    invoke-direct { v3, v9, v10, v7, v10 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v3, Lcom/google/zxing/qrcode/decoder/Mode;->ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 30
    new-instance v7, Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v9, 3
    filled-new-array { v1, v1, v1 }, [I
    move-result-object v10
    const-string v11, "STRUCTURED_APPEND"
    invoke-direct { v7, v11, v9, v10, v9 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v7, Lcom/google/zxing/qrcode/decoder/Mode;->STRUCTURED_APPEND:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 31
    new-instance v9, Lcom/google/zxing/qrcode/decoder/Mode;
    const/16 v10, 16
    const/16 v11, 8
    filled-new-array { v11, v10, v10 }, [I
    move-result-object v10
    const-string v12, "BYTE"
    const/4 v13, 4
    invoke-direct { v9, v12, v13, v10, v13 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v9, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 32
    new-instance v10, Lcom/google/zxing/qrcode/decoder/Mode;
    filled-new-array { v1, v1, v1 }, [I
    move-result-object v12
    const-string v13, "ECI"
    const/4 v14, 5
    const/4 v15, 7
    invoke-direct { v10, v13, v14, v12, v15 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v10, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 33
    new-instance v12, Lcom/google/zxing/qrcode/decoder/Mode;
    const/4 v13, 6
    filled-new-array { v11, v4, v5 }, [I
    move-result-object v8
    const-string v4, "KANJI"
    invoke-direct { v12, v4, v13, v8, v11 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v12, Lcom/google/zxing/qrcode/decoder/Mode;->KANJI:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 34
    new-instance v8, Lcom/google/zxing/qrcode/decoder/Mode;
    const-string v4, "FNC1_FIRST_POSITION"
    filled-new-array { v1, v1, v1 }, [I
    move-result-object v13
    invoke-direct { v8, v4, v15, v13, v14 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v8, Lcom/google/zxing/qrcode/decoder/Mode;->FNC1_FIRST_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 35
    new-instance v13, Lcom/google/zxing/qrcode/decoder/Mode;
    const-string v4, "FNC1_SECOND_POSITION"
    filled-new-array { v1, v1, v1 }, [I
    move-result-object v1
    invoke-direct { v13, v4, v11, v1, v6 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v13, Lcom/google/zxing/qrcode/decoder/Mode;->FNC1_SECOND_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 37
    new-instance v14, Lcom/google/zxing/qrcode/decoder/Mode;
    const-string v1, "HANZI"
    const/16 v4, 10
    filled-new-array { v11, v4, v5 }, [I
    move-result-object v4
    const/16 v5, 13
    invoke-direct { v14, v1, v6, v4, v5 }, Lcom/google/zxing/qrcode/decoder/Mode;-><init>(Ljava/lang/String;I[II)V
    sput-object v14, Lcom/google/zxing/qrcode/decoder/Mode;->HANZI:Lcom/google/zxing/qrcode/decoder/Mode;
    move-object v1, v2
    move-object v2, v3
    move-object v3, v7
    move-object v4, v9
    move-object v5, v10
    move-object v6, v12
    move-object v7, v8
    move-object v8, v13
    move-object v9, v14
  .line 25
    filled-new-array/range { v0 .. v9 }, [Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->$VALUES:[Lcom/google/zxing/qrcode/decoder/Mode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I[II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([II)V"
    }
  .end annotation
  .registers 5
  .line 42
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 43
    iput-object p3, p0, Lcom/google/zxing/qrcode/decoder/Mode;->characterCountBitsForVersions:[I
  .line 44
    iput p4, p0, Lcom/google/zxing/qrcode/decoder/Mode;->bits:I
    return-void
.end method

.method public static forBits(I)Lcom/google/zxing/qrcode/decoder/Mode;
  .registers 2
    if-eqz p0, :L9
    const/4 v0, 1
    if-eq p0, v0, :L8
    const/4 v0, 2
    if-eq p0, v0, :L7
    const/4 v0, 3
    if-eq p0, v0, :L6
    const/4 v0, 4
    if-eq p0, v0, :L5
    const/4 v0, 5
    if-eq p0, v0, :L4
    const/4 v0, 7
    if-eq p0, v0, :L3
    const/16 v0, 8
    if-eq p0, v0, :L2
    const/16 v0, 9
    if-eq p0, v0, :L1
    const/16 v0, 13
    if-ne p0, v0, :L0
  .line 74
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->HANZI:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L0
  .line 76
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
  :L1
  .line 71
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->FNC1_SECOND_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L2
  .line 69
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->KANJI:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L3
  .line 67
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L4
  .line 65
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->FNC1_FIRST_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L5
  .line 63
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L6
  .line 61
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->STRUCTURED_APPEND:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L7
  .line 59
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L8
  .line 57
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L9
  .line 55
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->TERMINATOR:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/qrcode/decoder/Mode;
  .registers 2
  .line 25
    const-class v0, Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/qrcode/decoder/Mode;
  .registers 1
  .line 25
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->$VALUES:[Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-virtual { v0 }, [Lcom/google/zxing/qrcode/decoder/Mode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/qrcode/decoder/Mode;
    return-object v0
.end method

.method public getBits()I
  .registers 2
  .line 99
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/Mode;->bits:I
    return v0
.end method

.method public getCharacterCountBits(Lcom/google/zxing/qrcode/decoder/Version;)I
  .registers 3
  .line 86
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result p1
    const/16 v0, 9
    if-gt p1, v0, :L0
    const/4 p1, 0
    goto :L2
  :L0
    const/16 v0, 26
    if-gt p1, v0, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 2
  :L2
  .line 95
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/Mode;->characterCountBitsForVersions:[I
    aget p1, v0, p1
    return p1
.end method
