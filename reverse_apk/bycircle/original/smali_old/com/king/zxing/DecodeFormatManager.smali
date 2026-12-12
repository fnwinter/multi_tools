.class public final Lcom/king/zxing/DecodeFormatManager;
.super Ljava/lang/Object;
.source "DecodeFormatManager.java"

.field public final static ALL_HINTS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field public final static CODE_128_HINTS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field public final static DEFAULT_HINTS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field public final static ONE_DIMENSIONAL_HINTS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field public final static QR_CODE_HINTS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field public final static TWO_DIMENSIONAL_HINTS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 5
  .line 29
    new-instance v0, Ljava/util/EnumMap;
    const-class v1, Lcom/google/zxing/DecodeHintType;
    invoke-direct { v0, v1 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
    sput-object v0, Lcom/king/zxing/DecodeFormatManager;->ALL_HINTS:Ljava/util/Map;
  .line 33
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v1 }, Lcom/king/zxing/DecodeFormatManager;->createDecodeHint(Lcom/google/zxing/BarcodeFormat;)Ljava/util/Map;
    move-result-object v1
    sput-object v1, Lcom/king/zxing/DecodeFormatManager;->CODE_128_HINTS:Ljava/util/Map;
  .line 37
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    invoke-static { v1 }, Lcom/king/zxing/DecodeFormatManager;->createDecodeHint(Lcom/google/zxing/BarcodeFormat;)Ljava/util/Map;
    move-result-object v1
    sput-object v1, Lcom/king/zxing/DecodeFormatManager;->QR_CODE_HINTS:Ljava/util/Map;
  .line 41
    new-instance v1, Ljava/util/EnumMap;
    const-class v2, Lcom/google/zxing/DecodeHintType;
    invoke-direct { v1, v2 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
    sput-object v1, Lcom/king/zxing/DecodeFormatManager;->ONE_DIMENSIONAL_HINTS:Ljava/util/Map;
  .line 45
    new-instance v2, Ljava/util/EnumMap;
    const-class v3, Lcom/google/zxing/DecodeHintType;
    invoke-direct { v2, v3 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
    sput-object v2, Lcom/king/zxing/DecodeFormatManager;->TWO_DIMENSIONAL_HINTS:Ljava/util/Map;
  .line 49
    new-instance v3, Ljava/util/EnumMap;
    const-class v4, Lcom/google/zxing/DecodeHintType;
    invoke-direct { v3, v4 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
    sput-object v3, Lcom/king/zxing/DecodeFormatManager;->DEFAULT_HINTS:Ljava/util/Map;
  .line 53
    invoke-static { }, Lcom/king/zxing/DecodeFormatManager;->getAllFormats()Ljava/util/List;
    move-result-object v4
    invoke-static { v0, v4 }, Lcom/king/zxing/DecodeFormatManager;->addDecodeHintTypes(Ljava/util/Map;Ljava/util/List;)V
  .line 55
    invoke-static { }, Lcom/king/zxing/DecodeFormatManager;->getOneDimensionalFormats()Ljava/util/List;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/king/zxing/DecodeFormatManager;->addDecodeHintTypes(Ljava/util/Map;Ljava/util/List;)V
  .line 57
    invoke-static { }, Lcom/king/zxing/DecodeFormatManager;->getTwoDimensionalFormats()Ljava/util/List;
    move-result-object v0
    invoke-static { v2, v0 }, Lcom/king/zxing/DecodeFormatManager;->addDecodeHintTypes(Ljava/util/Map;Ljava/util/List;)V
  .line 59
    invoke-static { }, Lcom/king/zxing/DecodeFormatManager;->getDefaultFormats()Ljava/util/List;
    move-result-object v0
    invoke-static { v3, v0 }, Lcom/king/zxing/DecodeFormatManager;->addDecodeHintTypes(Ljava/util/Map;Ljava/util/List;)V
    return-void
.end method

.method private constructor <init>()V
  .registers 2
  .line 62
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 63
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
.end method

.method private static addDecodeHintTypes(Ljava/util/Map;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;",
      "Ljava/util/List<",
      "Lcom/google/zxing/BarcodeFormat;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 202
    sget-object v0, Lcom/google/zxing/DecodeHintType;->POSSIBLE_FORMATS:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p0, v0, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 204
    sget-object p1, Lcom/google/zxing/DecodeHintType;->TRY_HARDER:Lcom/google/zxing/DecodeHintType;
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-interface { p0, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 206
    sget-object p1, Lcom/google/zxing/DecodeHintType;->CHARACTER_SET:Lcom/google/zxing/DecodeHintType;
    const-string v0, "UTF-8"
    invoke-interface { p0, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public static createDecodeHint(Lcom/google/zxing/BarcodeFormat;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BarcodeFormat;",
      ")",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 190
    new-instance v0, Ljava/util/EnumMap;
    const-class v1, Lcom/google/zxing/DecodeHintType;
    invoke-direct { v0, v1 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
  .line 191
    invoke-static { p0 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p0
    invoke-static { v0, p0 }, Lcom/king/zxing/DecodeFormatManager;->addDecodeHintTypes(Ljava/util/Map;Ljava/util/List;)V
    return-object v0
.end method

.method public static varargs createDecodeHints([Lcom/google/zxing/BarcodeFormat;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Lcom/google/zxing/BarcodeFormat;",
      ")",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 178
    new-instance v0, Ljava/util/EnumMap;
    const-class v1, Lcom/google/zxing/DecodeHintType;
    invoke-direct { v0, v1 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
  .line 179
    invoke-static { p0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p0
    invoke-static { v0, p0 }, Lcom/king/zxing/DecodeFormatManager;->addDecodeHintTypes(Ljava/util/Map;Ljava/util/List;)V
    return-object v0
.end method

.method private static getAllFormats()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/zxing/BarcodeFormat;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 72
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 73
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->AZTEC:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 74
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODABAR:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 75
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_39:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 76
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_93:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 77
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 78
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->DATA_MATRIX:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 79
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_8:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 80
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 81
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->ITF:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 82
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->MAXICODE:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 83
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->PDF_417:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 84
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 85
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->RSS_14:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 86
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->RSS_EXPANDED:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 87
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 88
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_E:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 89
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_EAN_EXTENSION:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method private static getDefaultFormats()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/zxing/BarcodeFormat;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 163
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 164
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 165
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 166
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 167
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method private static getOneDimensionalFormats()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/zxing/BarcodeFormat;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 113
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 114
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODABAR:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 115
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_39:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 116
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_93:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 117
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 118
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_8:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 119
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 120
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->ITF:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 121
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->RSS_14:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 122
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->RSS_EXPANDED:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 123
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 124
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_E:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 125
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_EAN_EXTENSION:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method private static getTwoDimensionalFormats()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/zxing/BarcodeFormat;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 142
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 143
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->AZTEC:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 144
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->DATA_MATRIX:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 145
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->MAXICODE:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 146
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->PDF_417:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 147
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method
