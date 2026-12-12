.class synthetic Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/qrcode/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I

.field final static synthetic $SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .catch Ljava/lang/NoSuchFieldError; { :L10 .. :L11 } :L11
  .registers 6
  .line 182
    invoke-static { }, Lcom/google/zxing/qrcode/decoder/Mode;->values()[Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    const/4 v1, 1
  :L0
    sget-object v2, Lcom/google/zxing/qrcode/decoder/Mode;->KANJI:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v2
    aput v1, v0, v2
  :L1
    const/4 v0, 2
  :L2
    sget-object v2, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    sget-object v3, Lcom/google/zxing/qrcode/decoder/Mode;->ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-virtual { v3 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v3
    aput v0, v2, v3
  :L3
    const/4 v2, 3
  :L4
    sget-object v3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    sget-object v4, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v4
    aput v2, v3, v4
  :L5
    sget-object v3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    sget-object v4, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v4
    const/4 v5, 4
    aput v5, v3, v4
  :L6
    sget-object v3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    sget-object v4, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v4
    const/4 v5, 5
    aput v5, v3, v4
  :L7
  .line 158
    invoke-static { }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->values()[Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    move-result-object v3
    array-length v3, v3
    new-array v3, v3, [I
    sput-object v3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize:[I
  :L8
    sget-object v4, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->SMALL:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->ordinal()I
    move-result v4
    aput v1, v3, v4
  :L9
    sget-object v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize:[I
    sget-object v3, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->MEDIUM:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    invoke-virtual { v3 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->ordinal()I
    move-result v3
    aput v0, v1, v3
  :L10
    sget-object v0, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$qrcode$encoder$MinimalEncoder$VersionSize:[I
    sget-object v1, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->LARGE:Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$VersionSize;->ordinal()I
    move-result v1
    aput v2, v0, v1
  :L11
    return-void
.end method
