.class public final enum Lcom/google/zxing/common/CharacterSetECI;
.super Ljava/lang/Enum;
.source "CharacterSetECI.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/zxing/common/CharacterSetECI;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ASCII:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum Big5:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum Cp1250:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum Cp1251:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum Cp1252:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum Cp1256:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum Cp437:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum EUC_KR:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum GB18030:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_1:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_10:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_11:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_13:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_14:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_15:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_16:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_2:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_3:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_4:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_5:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_6:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_7:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_8:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum ISO8859_9:Lcom/google/zxing/common/CharacterSetECI;

.field private final static NAME_TO_ECI:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/google/zxing/common/CharacterSetECI;",
      ">;"
    }
  .end annotation
.end field

.field public final static enum SJIS:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum UTF8:Lcom/google/zxing/common/CharacterSetECI;

.field public final static enum UnicodeBigUnmarked:Lcom/google/zxing/common/CharacterSetECI;

.field private final static VALUE_TO_ECI:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Lcom/google/zxing/common/CharacterSetECI;",
      ">;"
    }
  .end annotation
.end field

.field private final otherEncodingNames:[Ljava/lang/String;

.field private final values:[I

.method static constructor <clinit>()V
  .registers 32
  .line 35
    new-instance v1, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v0, 0
    const/4 v2, 2
    filled-new-array { v0, v2 }, [I
    move-result-object v3
    new-array v4, v0, [Ljava/lang/String;
    const-string v5, "Cp437"
    invoke-direct { v1, v5, v0, v3, v4 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;I[I[Ljava/lang/String;)V
    sput-object v1, Lcom/google/zxing/common/CharacterSetECI;->Cp437:Lcom/google/zxing/common/CharacterSetECI;
  .line 36
    new-instance v3, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v4, 1
    const/4 v5, 3
    filled-new-array { v4, v5 }, [I
    move-result-object v6
    new-array v7, v4, [Ljava/lang/String;
    const-string v8, "ISO-8859-1"
    aput-object v8, v7, v0
    const-string v8, "ISO8859_1"
    invoke-direct { v3, v8, v4, v6, v7 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;I[I[Ljava/lang/String;)V
    sput-object v3, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_1:Lcom/google/zxing/common/CharacterSetECI;
    move-object v6, v3
  .line 37
    new-instance v3, Lcom/google/zxing/common/CharacterSetECI;
    new-array v7, v4, [Ljava/lang/String;
    const-string v8, "ISO-8859-2"
    aput-object v8, v7, v0
    const-string v8, "ISO8859_2"
    const/4 v9, 4
    invoke-direct { v3, v8, v2, v9, v7 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v3, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_2:Lcom/google/zxing/common/CharacterSetECI;
  .line 38
    new-instance v7, Lcom/google/zxing/common/CharacterSetECI;
    new-array v8, v4, [Ljava/lang/String;
    const-string v10, "ISO-8859-3"
    aput-object v10, v8, v0
    const-string v10, "ISO8859_3"
    const/4 v11, 5
    invoke-direct { v7, v10, v5, v11, v8 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v7, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_3:Lcom/google/zxing/common/CharacterSetECI;
  .line 39
    new-instance v8, Lcom/google/zxing/common/CharacterSetECI;
    new-array v10, v4, [Ljava/lang/String;
    const-string v12, "ISO-8859-4"
    aput-object v12, v10, v0
    const-string v12, "ISO8859_4"
    const/4 v13, 6
    invoke-direct { v8, v12, v9, v13, v10 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v8, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_4:Lcom/google/zxing/common/CharacterSetECI;
    move-object v9, v6
  .line 40
    new-instance v6, Lcom/google/zxing/common/CharacterSetECI;
    new-array v10, v4, [Ljava/lang/String;
    const-string v12, "ISO-8859-5"
    aput-object v12, v10, v0
    const-string v12, "ISO8859_5"
    const/4 v14, 7
    invoke-direct { v6, v12, v11, v14, v10 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v6, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_5:Lcom/google/zxing/common/CharacterSetECI;
    move-object v10, v7
  .line 41
    new-instance v7, Lcom/google/zxing/common/CharacterSetECI;
    new-array v11, v4, [Ljava/lang/String;
    const-string v12, "ISO-8859-6"
    aput-object v12, v11, v0
    const-string v12, "ISO8859_6"
    const/16 v15, 8
    invoke-direct { v7, v12, v13, v15, v11 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v7, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_6:Lcom/google/zxing/common/CharacterSetECI;
    move-object v11, v8
  .line 42
    new-instance v8, Lcom/google/zxing/common/CharacterSetECI;
    new-array v12, v4, [Ljava/lang/String;
    const-string v13, "ISO-8859-7"
    aput-object v13, v12, v0
    const-string v13, "ISO8859_7"
    move/from16 v28, v0
    const/16 v0, 9
    invoke-direct { v8, v13, v14, v0, v12 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v8, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_7:Lcom/google/zxing/common/CharacterSetECI;
    move-object v12, v9
  .line 43
    new-instance v9, Lcom/google/zxing/common/CharacterSetECI;
    new-array v13, v4, [Ljava/lang/String;
    const-string v14, "ISO-8859-8"
    aput-object v14, v13, v28
    const-string v14, "ISO8859_8"
    const/16 v5, 10
    invoke-direct { v9, v14, v15, v5, v13 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v9, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_8:Lcom/google/zxing/common/CharacterSetECI;
    move-object v13, v10
  .line 44
    new-instance v10, Lcom/google/zxing/common/CharacterSetECI;
    new-array v14, v4, [Ljava/lang/String;
    const-string v15, "ISO-8859-9"
    aput-object v15, v14, v28
    const-string v15, "ISO8859_9"
    const/16 v2, 11
    invoke-direct { v10, v15, v0, v2, v14 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v10, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_9:Lcom/google/zxing/common/CharacterSetECI;
    move-object v0, v11
  .line 45
    new-instance v11, Lcom/google/zxing/common/CharacterSetECI;
    new-array v14, v4, [Ljava/lang/String;
    const-string v15, "ISO-8859-10"
    aput-object v15, v14, v28
    const-string v15, "ISO8859_10"
    const/16 v2, 12
    invoke-direct { v11, v15, v5, v2, v14 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v11, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_10:Lcom/google/zxing/common/CharacterSetECI;
    move-object v5, v12
  .line 46
    new-instance v12, Lcom/google/zxing/common/CharacterSetECI;
    new-array v14, v4, [Ljava/lang/String;
    const-string v15, "ISO-8859-11"
    aput-object v15, v14, v28
    const-string v15, "ISO8859_11"
    const/16 v2, 13
    const/16 v4, 11
    invoke-direct { v12, v15, v4, v2, v14 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v12, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_11:Lcom/google/zxing/common/CharacterSetECI;
    move-object v4, v13
  .line 47
    new-instance v13, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v15, v14, [Ljava/lang/String;
    const-string v18, "ISO-8859-13"
    aput-object v18, v15, v28
    const-string v2, "ISO8859_13"
    const/16 v14, 15
    move-object/from16 v21, v0
    const/16 v0, 12
    invoke-direct { v13, v2, v0, v14, v15 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v13, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_13:Lcom/google/zxing/common/CharacterSetECI;
  .line 48
    new-instance v0, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v2, 1
    new-array v15, v2, [Ljava/lang/String;
    const-string v19, "ISO-8859-14"
    aput-object v19, v15, v28
    const-string v14, "ISO8859_14"
    const/16 v2, 16
    move-object/from16 v22, v1
    const/16 v1, 13
    invoke-direct { v0, v14, v1, v2, v15 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_14:Lcom/google/zxing/common/CharacterSetECI;
  .line 49
    new-instance v15, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v1, v14, [Ljava/lang/String;
    const-string v18, "ISO-8859-15"
    aput-object v18, v1, v28
    const-string v2, "ISO8859_15"
    const/16 v14, 14
    move-object/from16 v23, v0
    const/16 v0, 17
    invoke-direct { v15, v2, v14, v0, v1 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v15, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_15:Lcom/google/zxing/common/CharacterSetECI;
  .line 50
    new-instance v1, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v2, v14, [Ljava/lang/String;
    const-string v20, "ISO-8859-16"
    aput-object v20, v2, v28
    const-string v0, "ISO8859_16"
    const/16 v14, 18
    move-object/from16 v25, v3
    const/16 v3, 15
    invoke-direct { v1, v0, v3, v14, v2 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v1, Lcom/google/zxing/common/CharacterSetECI;->ISO8859_16:Lcom/google/zxing/common/CharacterSetECI;
  .line 51
    new-instance v0, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v2, 1
    new-array v3, v2, [Ljava/lang/String;
    const-string v19, "Shift_JIS"
    aput-object v19, v3, v28
    const-string v14, "SJIS"
    const/16 v2, 20
    move-object/from16 v26, v1
    const/16 v1, 16
    invoke-direct { v0, v14, v1, v2, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->SJIS:Lcom/google/zxing/common/CharacterSetECI;
  .line 52
    new-instance v1, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v3, v14, [Ljava/lang/String;
    const-string/jumbo v18, "windows-1250"
    aput-object v18, v3, v28
    const-string v2, "Cp1250"
    const/16 v14, 21
    move-object/from16 v27, v0
    const/16 v0, 17
    invoke-direct { v1, v2, v0, v14, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v1, Lcom/google/zxing/common/CharacterSetECI;->Cp1250:Lcom/google/zxing/common/CharacterSetECI;
  .line 53
    new-instance v0, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v2, 1
    new-array v3, v2, [Ljava/lang/String;
    const-string/jumbo v20, "windows-1251"
    aput-object v20, v3, v28
    const-string v14, "Cp1251"
    const/16 v2, 22
    move-object/from16 v29, v1
    const/16 v1, 18
    invoke-direct { v0, v14, v1, v2, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->Cp1251:Lcom/google/zxing/common/CharacterSetECI;
  .line 54
    new-instance v1, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v3, v14, [Ljava/lang/String;
    const-string/jumbo v19, "windows-1252"
    aput-object v19, v3, v28
    const-string v2, "Cp1252"
    const/16 v14, 19
    move-object/from16 v30, v0
    const/16 v0, 23
    invoke-direct { v1, v2, v14, v0, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v1, Lcom/google/zxing/common/CharacterSetECI;->Cp1252:Lcom/google/zxing/common/CharacterSetECI;
  .line 55
    new-instance v2, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v3, v14, [Ljava/lang/String;
    const-string/jumbo v14, "windows-1256"
    aput-object v14, v3, v28
    const-string v14, "Cp1256"
    const/16 v0, 24
    move-object/from16 v31, v1
    const/16 v1, 20
    invoke-direct { v2, v14, v1, v0, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v2, Lcom/google/zxing/common/CharacterSetECI;->Cp1256:Lcom/google/zxing/common/CharacterSetECI;
  .line 56
    new-instance v0, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v1, 2
    new-array v3, v1, [Ljava/lang/String;
    const-string v1, "UTF-16BE"
    aput-object v1, v3, v28
    const-string v1, "UnicodeBig"
    const/4 v14, 1
    aput-object v1, v3, v14
    const-string v1, "UnicodeBigUnmarked"
    const/16 v14, 25
    move-object/from16 v18, v2
    const/16 v2, 21
    invoke-direct { v0, v1, v2, v14, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->UnicodeBigUnmarked:Lcom/google/zxing/common/CharacterSetECI;
  .line 57
    new-instance v1, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v2, v14, [Ljava/lang/String;
    const-string v3, "UTF-8"
    aput-object v3, v2, v28
    const-string v3, "UTF8"
    const/16 v14, 26
    move-object/from16 v24, v0
    const/16 v0, 22
    invoke-direct { v1, v3, v0, v14, v2 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v1, Lcom/google/zxing/common/CharacterSetECI;->UTF8:Lcom/google/zxing/common/CharacterSetECI;
  .line 58
    new-instance v0, Lcom/google/zxing/common/CharacterSetECI;
    const/16 v2, 27
    const/16 v3, 170
    filled-new-array { v2, v3 }, [I
    move-result-object v2
    const/4 v14, 1
    new-array v3, v14, [Ljava/lang/String;
    const-string v14, "US-ASCII"
    aput-object v14, v3, v28
    const-string v14, "ASCII"
    move-object/from16 v19, v1
    const/16 v1, 23
    invoke-direct { v0, v14, v1, v2, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;I[I[Ljava/lang/String;)V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->ASCII:Lcom/google/zxing/common/CharacterSetECI;
  .line 59
    new-instance v1, Lcom/google/zxing/common/CharacterSetECI;
    const/16 v2, 24
    const/16 v3, 28
    const-string v14, "Big5"
    invoke-direct { v1, v14, v2, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II)V
    sput-object v1, Lcom/google/zxing/common/CharacterSetECI;->Big5:Lcom/google/zxing/common/CharacterSetECI;
  .line 60
    new-instance v2, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v3, 3
    new-array v3, v3, [Ljava/lang/String;
    const-string v14, "GB2312"
    aput-object v14, v3, v28
    const-string v14, "EUC_CN"
    move-object/from16 v16, v0
    const/4 v0, 1
    aput-object v14, v3, v0
    const-string v14, "GBK"
    const/16 v17, 2
    aput-object v14, v3, v17
    const-string v14, "GB18030"
    const/16 v0, 25
    move-object/from16 v17, v1
    const/16 v1, 29
    invoke-direct { v2, v14, v0, v1, v3 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v2, Lcom/google/zxing/common/CharacterSetECI;->GB18030:Lcom/google/zxing/common/CharacterSetECI;
  .line 61
    new-instance v0, Lcom/google/zxing/common/CharacterSetECI;
    const/4 v14, 1
    new-array v1, v14, [Ljava/lang/String;
    const-string v3, "EUC-KR"
    aput-object v3, v1, v28
    const-string v3, "EUC_KR"
    const/16 v14, 26
    move-object/from16 v20, v2
    const/16 v2, 30
    invoke-direct { v0, v3, v14, v2, v1 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;II[Ljava/lang/String;)V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->EUC_KR:Lcom/google/zxing/common/CharacterSetECI;
    move-object v2, v5
    move-object/from16 v5, v21
    move-object/from16 v1, v22
    move-object/from16 v14, v23
    move-object/from16 v22, v24
    move-object/from16 v3, v25
    move-object/from16 v24, v16
    move-object/from16 v25, v17
    move-object/from16 v21, v18
    move-object/from16 v23, v19
    move-object/from16 v16, v26
    move-object/from16 v17, v27
    move-object/from16 v18, v29
    move-object/from16 v19, v30
    move-object/from16 v27, v0
    move-object/from16 v26, v20
    move-object/from16 v20, v31
  .line 32
    filled-new-array/range { v1 .. v27 }, [Lcom/google/zxing/common/CharacterSetECI;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->$VALUES:[Lcom/google/zxing/common/CharacterSetECI;
  .line 64
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->VALUE_TO_ECI:Ljava/util/Map;
  .line 65
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/google/zxing/common/CharacterSetECI;->NAME_TO_ECI:Ljava/util/Map;
  .line 67
    invoke-static { }, Lcom/google/zxing/common/CharacterSetECI;->values()[Lcom/google/zxing/common/CharacterSetECI;
    move-result-object v0
    array-length v1, v0
    move/from16 v2, v28
  :L0
    if-ge v2, v1, :L5
    aget-object v3, v0, v2
  .line 68
    invoke-virtual { v3 }, Lcom/google/zxing/common/CharacterSetECI;->name()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/nio/charset/Charset;->isSupported(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L4
  .line 69
    iget-object v4, v3, Lcom/google/zxing/common/CharacterSetECI;->values:[I
    array-length v5, v4
    move/from16 v6, v28
  :L1
    if-ge v6, v5, :L2
    aget v7, v4, v6
  .line 70
    sget-object v8, Lcom/google/zxing/common/CharacterSetECI;->VALUE_TO_ECI:Ljava/util/Map;
    invoke-static { v7 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-interface { v8, v7, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v6, v6, 1
    goto :L1
  :L2
  .line 72
    sget-object v4, Lcom/google/zxing/common/CharacterSetECI;->NAME_TO_ECI:Ljava/util/Map;
    invoke-virtual { v3 }, Lcom/google/zxing/common/CharacterSetECI;->name()Ljava/lang/String;
    move-result-object v5
    invoke-interface { v4, v5, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 73
    iget-object v4, v3, Lcom/google/zxing/common/CharacterSetECI;->otherEncodingNames:[Ljava/lang/String;
    array-length v5, v4
    move/from16 v6, v28
  :L3
    if-ge v6, v5, :L4
    aget-object v7, v4, v6
  .line 74
    sget-object v8, Lcom/google/zxing/common/CharacterSetECI;->NAME_TO_ECI:Ljava/util/Map;
    invoke-interface { v8, v7, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v6, v6, 1
    goto :L3
  :L4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)V"
    }
  .end annotation
  .registers 5
  .line 84
    filled-new-array { p3 }, [I
    move-result-object p3
    const/4 v0, 0
    new-array v0, v0, [Ljava/lang/String;
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/google/zxing/common/CharacterSetECI;-><init>(Ljava/lang/String;I[I[Ljava/lang/String;)V
    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;II[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I[",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 87
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 88
    filled-new-array { p3 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/google/zxing/common/CharacterSetECI;->values:[I
  .line 89
    iput-object p4, p0, Lcom/google/zxing/common/CharacterSetECI;->otherEncodingNames:[Ljava/lang/String;
    return-void
.end method

.method private varargs constructor <init>(Ljava/lang/String;I[I[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([I[",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 92
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 93
    iput-object p3, p0, Lcom/google/zxing/common/CharacterSetECI;->values:[I
  .line 94
    iput-object p4, p0, Lcom/google/zxing/common/CharacterSetECI;->otherEncodingNames:[Ljava/lang/String;
    return-void
.end method

.method public static getCharacterSetECI(Ljava/nio/charset/Charset;)Lcom/google/zxing/common/CharacterSetECI;
  .registers 2
  .line 111
    sget-object v0, Lcom/google/zxing/common/CharacterSetECI;->NAME_TO_ECI:Ljava/util/Map;
    invoke-virtual { p0 }, Ljava/nio/charset/Charset;->name()Ljava/lang/String;
    move-result-object p0
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/common/CharacterSetECI;
    return-object p0
.end method

.method public static getCharacterSetECIByName(Ljava/lang/String;)Lcom/google/zxing/common/CharacterSetECI;
  .registers 2
  .line 133
    sget-object v0, Lcom/google/zxing/common/CharacterSetECI;->NAME_TO_ECI:Ljava/util/Map;
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/common/CharacterSetECI;
    return-object p0
.end method

.method public static getCharacterSetECIByValue(I)Lcom/google/zxing/common/CharacterSetECI;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 2
    if-ltz p0, :L0
    const/16 v0, 900
    if-ge p0, v0, :L0
  .line 124
    sget-object v0, Lcom/google/zxing/common/CharacterSetECI;->VALUE_TO_ECI:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/common/CharacterSetECI;
    return-object p0
  :L0
  .line 122
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/zxing/common/CharacterSetECI;
  .registers 2
  .line 32
    const-class v0, Lcom/google/zxing/common/CharacterSetECI;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/common/CharacterSetECI;
    return-object p0
.end method

.method public static values()[Lcom/google/zxing/common/CharacterSetECI;
  .registers 1
  .line 32
    sget-object v0, Lcom/google/zxing/common/CharacterSetECI;->$VALUES:[Lcom/google/zxing/common/CharacterSetECI;
    invoke-virtual { v0 }, [Lcom/google/zxing/common/CharacterSetECI;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/common/CharacterSetECI;
    return-object v0
.end method

.method public getCharset()Ljava/nio/charset/Charset;
  .registers 2
  .line 102
    invoke-virtual { p0 }, Lcom/google/zxing/common/CharacterSetECI;->name()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    return-object v0
.end method

.method public getValue()I
  .registers 3
  .line 98
    iget-object v0, p0, Lcom/google/zxing/common/CharacterSetECI;->values:[I
    const/4 v1, 0
    aget v0, v0, v1
    return v0
.end method
