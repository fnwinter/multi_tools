.class synthetic Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;
.super Ljava/lang/Object;
.source "MinimalEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I

.field final static synthetic $SwitchMap$com$google$zxing$datamatrix$encoder$SymbolShapeHint:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L8
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .registers 4
  .line 681
    invoke-static { }, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->values()[Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$SymbolShapeHint:[I
    const/4 v1, 1
  :L0
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_SQUARE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->ordinal()I
    move-result v2
    aput v1, v0, v2
  :L1
    const/4 v0, 2
  :L2
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$SymbolShapeHint:[I
    sget-object v3, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_RECTANGLE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    invoke-virtual { v3 }, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->ordinal()I
    move-result v3
    aput v0, v2, v3
  :L3
  .line 519
    invoke-static { }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->values()[Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    move-result-object v2
    array-length v2, v2
    new-array v2, v2, [I
    sput-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
  :L4
    sget-object v3, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ASCII:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v3 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v3
    aput v1, v2, v3
  :L5
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->B256:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v2
    aput v0, v1, v2
  :L6
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->C40:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L7
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->TEXT:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L8
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->X12:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L9
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$1;->$SwitchMap$com$google$zxing$datamatrix$encoder$MinimalEncoder$Mode:[I
    sget-object v1, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->EDF:Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder$Mode;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L10
    return-void
.end method
