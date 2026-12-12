.class public final enum Lcom/hbb20/CountryCodePicker$Language;
.super Ljava/lang/Enum;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodePicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "Language"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/hbb20/CountryCodePicker$Language;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum AFRIKAANS:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum ARABIC:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum BENGALI:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum CHINESE_SIMPLIFIED:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum CHINESE_TRADITIONAL:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum CZECH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum DANISH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum DUTCH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum ENGLISH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum FARSI:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum FRENCH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum GERMAN:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum GREEK:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum GUJARATI:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum HEBREW:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum HINDI:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum INDONESIA:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum ITALIAN:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum JAPANESE:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum KAZAKH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum KOREAN:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum MARATHI:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum POLISH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum PORTUGUESE:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum PUNJABI:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum RUSSIAN:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum SLOVAK:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum SLOVENIAN:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum SPANISH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum SWEDISH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum TAGALOG:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum THAI:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum TURKISH:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum UKRAINIAN:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum URDU:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum UZBEK:Lcom/hbb20/CountryCodePicker$Language;

.field public final static enum VIETNAMESE:Lcom/hbb20/CountryCodePicker$Language;

.field private code:Ljava/lang/String;

.field private country:Ljava/lang/String;

.field private script:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 41
  .line 2417
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    move-object v0, v1
    const/4 v2, 0
    const-string v3, "af"
    const-string v4, "AFRIKAANS"
    invoke-direct { v1, v4, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->AFRIKAANS:Lcom/hbb20/CountryCodePicker$Language;
  .line 2418
    new-instance v2, Lcom/hbb20/CountryCodePicker$Language;
    move-object v1, v2
    const/4 v3, 1
    const-string v4, "ar"
    const-string v5, "ARABIC"
    invoke-direct { v2, v5, v3, v4 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v2, Lcom/hbb20/CountryCodePicker$Language;->ARABIC:Lcom/hbb20/CountryCodePicker$Language;
  .line 2419
    new-instance v3, Lcom/hbb20/CountryCodePicker$Language;
    move-object v2, v3
    const/4 v4, 2
    const-string v5, "bn"
    const-string v6, "BENGALI"
    invoke-direct { v3, v6, v4, v5 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v3, Lcom/hbb20/CountryCodePicker$Language;->BENGALI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2420
    new-instance v4, Lcom/hbb20/CountryCodePicker$Language;
    move-object v3, v4
    const-string v11, "CN"
    const-string v12, "Hans"
    const-string v8, "CHINESE_SIMPLIFIED"
    const/4 v9, 3
    const-string/jumbo v10, "zh"
    move-object v7, v4
    invoke-direct/range { v7 .. v12 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    sput-object v4, Lcom/hbb20/CountryCodePicker$Language;->CHINESE_SIMPLIFIED:Lcom/hbb20/CountryCodePicker$Language;
  .line 2421
    new-instance v5, Lcom/hbb20/CountryCodePicker$Language;
    move-object v4, v5
    const-string v17, "TW"
    const-string v18, "Hant"
    const-string v14, "CHINESE_TRADITIONAL"
    const/4 v15, 4
    const-string/jumbo v16, "zh"
    move-object v13, v5
    invoke-direct/range { v13 .. v18 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    sput-object v5, Lcom/hbb20/CountryCodePicker$Language;->CHINESE_TRADITIONAL:Lcom/hbb20/CountryCodePicker$Language;
  .line 2422
    new-instance v6, Lcom/hbb20/CountryCodePicker$Language;
    move-object v5, v6
    const/4 v7, 5
    const-string v8, "cs"
    const-string v9, "CZECH"
    invoke-direct { v6, v9, v7, v8 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v6, Lcom/hbb20/CountryCodePicker$Language;->CZECH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2423
    new-instance v7, Lcom/hbb20/CountryCodePicker$Language;
    move-object v6, v7
    const/4 v8, 6
    const-string v9, "da"
    const-string v10, "DANISH"
    invoke-direct { v7, v10, v8, v9 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v7, Lcom/hbb20/CountryCodePicker$Language;->DANISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2424
    new-instance v8, Lcom/hbb20/CountryCodePicker$Language;
    move-object v7, v8
    const/4 v9, 7
    const-string v10, "nl"
    const-string v11, "DUTCH"
    invoke-direct { v8, v11, v9, v10 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v8, Lcom/hbb20/CountryCodePicker$Language;->DUTCH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2425
    new-instance v9, Lcom/hbb20/CountryCodePicker$Language;
    move-object v8, v9
    const/16 v10, 8
    const-string v11, "en"
    const-string v12, "ENGLISH"
    invoke-direct { v9, v12, v10, v11 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v9, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2426
    new-instance v10, Lcom/hbb20/CountryCodePicker$Language;
    move-object v9, v10
    const/16 v11, 9
    const-string v12, "fa"
    const-string v13, "FARSI"
    invoke-direct { v10, v13, v11, v12 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v10, Lcom/hbb20/CountryCodePicker$Language;->FARSI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2427
    new-instance v11, Lcom/hbb20/CountryCodePicker$Language;
    move-object v10, v11
    const/16 v12, 10
    const-string v13, "fr"
    const-string v14, "FRENCH"
    invoke-direct { v11, v14, v12, v13 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v11, Lcom/hbb20/CountryCodePicker$Language;->FRENCH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2428
    new-instance v12, Lcom/hbb20/CountryCodePicker$Language;
    move-object v11, v12
    const/16 v13, 11
    const-string v14, "de"
    const-string v15, "GERMAN"
    invoke-direct { v12, v15, v13, v14 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v12, Lcom/hbb20/CountryCodePicker$Language;->GERMAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2429
    new-instance v13, Lcom/hbb20/CountryCodePicker$Language;
    move-object v12, v13
    const/16 v14, 12
    const-string v15, "el"
    move-object/from16 v37, v0
    const-string v0, "GREEK"
    invoke-direct { v13, v0, v14, v15 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v13, Lcom/hbb20/CountryCodePicker$Language;->GREEK:Lcom/hbb20/CountryCodePicker$Language;
  .line 2430
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object v13, v0
    const/16 v14, 13
    const-string v15, "gu"
    move-object/from16 v38, v1
    const-string v1, "GUJARATI"
    invoke-direct { v0, v1, v14, v15 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->GUJARATI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2431
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object v14, v0
    const/16 v1, 14
    const-string v15, "iw"
    move-object/from16 v39, v2
    const-string v2, "HEBREW"
    invoke-direct { v0, v2, v1, v15 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->HEBREW:Lcom/hbb20/CountryCodePicker$Language;
  .line 2432
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object v15, v0
    const/16 v1, 15
    const-string v2, "hi"
    move-object/from16 v40, v3
    const-string v3, "HINDI"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->HINDI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2433
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v16, v0
    const/16 v1, 16
    const-string v2, "in"
    const-string v3, "INDONESIA"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->INDONESIA:Lcom/hbb20/CountryCodePicker$Language;
  .line 2434
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v17, v0
    const/16 v1, 17
    const-string v2, "it"
    const-string v3, "ITALIAN"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->ITALIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2435
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v18, v0
    const/16 v1, 18
    const-string v2, "ja"
    const-string v3, "JAPANESE"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->JAPANESE:Lcom/hbb20/CountryCodePicker$Language;
  .line 2436
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v19, v0
    const/16 v1, 19
    const-string v2, "kk"
    const-string v3, "KAZAKH"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->KAZAKH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2437
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v20, v0
    const/16 v1, 20
    const-string v2, "ko"
    const-string v3, "KOREAN"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->KOREAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2438
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v21, v0
    const/16 v1, 21
    const-string v2, "mr"
    const-string v3, "MARATHI"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->MARATHI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2439
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v22, v0
    const/16 v1, 22
    const-string v2, "pl"
    const-string v3, "POLISH"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->POLISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2440
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v23, v0
    const/16 v1, 23
    const-string v2, "pt"
    const-string v3, "PORTUGUESE"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->PORTUGUESE:Lcom/hbb20/CountryCodePicker$Language;
  .line 2441
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v24, v0
    const/16 v1, 24
    const-string v2, "pa"
    const-string v3, "PUNJABI"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->PUNJABI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2442
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v25, v0
    const/16 v1, 25
    const-string v2, "ru"
    const-string v3, "RUSSIAN"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->RUSSIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2443
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v26, v0
    const/16 v1, 26
    const-string v2, "sk"
    const-string v3, "SLOVAK"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->SLOVAK:Lcom/hbb20/CountryCodePicker$Language;
  .line 2444
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v27, v0
    const/16 v1, 27
    const-string v2, "si"
    const-string v3, "SLOVENIAN"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->SLOVENIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2445
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v28, v0
    const/16 v1, 28
    const-string v2, "es"
    const-string v3, "SPANISH"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->SPANISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2446
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v29, v0
    const/16 v1, 29
    const-string v2, "sv"
    const-string v3, "SWEDISH"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->SWEDISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2447
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v30, v0
    const/16 v1, 30
    const-string v2, "tl"
    const-string v3, "TAGALOG"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->TAGALOG:Lcom/hbb20/CountryCodePicker$Language;
  .line 2448
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v31, v0
    const/16 v1, 31
    const-string v2, "th"
    const-string v3, "THAI"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->THAI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2449
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v32, v0
    const/16 v1, 32
    const-string v2, "tr"
    const-string v3, "TURKISH"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->TURKISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2450
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v33, v0
    const/16 v1, 33
    const-string v2, "uk"
    const-string v3, "UKRAINIAN"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->UKRAINIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2451
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v34, v0
    const/16 v1, 34
    const-string v2, "ur"
    const-string v3, "URDU"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->URDU:Lcom/hbb20/CountryCodePicker$Language;
  .line 2452
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v35, v0
    const/16 v1, 35
    const-string v2, "uz"
    const-string v3, "UZBEK"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->UZBEK:Lcom/hbb20/CountryCodePicker$Language;
  .line 2453
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v36, v0
    const/16 v1, 36
    const-string v2, "vi"
    const-string v3, "VIETNAMESE"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->VIETNAMESE:Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v0, v37
    move-object/from16 v1, v38
    move-object/from16 v2, v39
    move-object/from16 v3, v40
  .line 2416
    filled-new-array/range { v0 .. v36 }, [Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->$VALUES:[Lcom/hbb20/CountryCodePicker$Language;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      0
    }
    names = {
      "$enum$name",
      "$enum$ordinal",
      "code"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 2465
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 2466
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker$Language;->code:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      0,
      0,
      0
    }
    names = {
      "$enum$name",
      "$enum$ordinal",
      "code",
      "country",
      "script"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 6
  .line 2459
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 2460
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker$Language;->code:Ljava/lang/String;
  .line 2461
    iput-object p4, p0, Lcom/hbb20/CountryCodePicker$Language;->country:Ljava/lang/String;
  .line 2462
    iput-object p5, p0, Lcom/hbb20/CountryCodePicker$Language;->script:Ljava/lang/String;
    return-void
.end method

.method public static forCountryNameCode(Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$Language;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "code"
    }
  .end annotation
  .registers 7
  .line 2470
    sget-object v0, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2471
    invoke-static { }, Lcom/hbb20/CountryCodePicker$Language;->values()[Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L2
    aget-object v4, v1, v3
  .line 2472
    iget-object v5, v4, Lcom/hbb20/CountryCodePicker$Language;->code:Ljava/lang/String;
    invoke-virtual { v5, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L1
    move-object v0, v4
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$Language;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 2416
    const-class v0, Lcom/hbb20/CountryCodePicker$Language;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/hbb20/CountryCodePicker$Language;
    return-object p0
.end method

.method public static values()[Lcom/hbb20/CountryCodePicker$Language;
  .registers 1
  .line 2416
    sget-object v0, Lcom/hbb20/CountryCodePicker$Language;->$VALUES:[Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v0 }, [Lcom/hbb20/CountryCodePicker$Language;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/hbb20/CountryCodePicker$Language;
    return-object v0
.end method

.method public getCode()Ljava/lang/String;
  .registers 2
  .line 2480
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$Language;->code:Ljava/lang/String;
    return-object v0
.end method

.method public getCountry()Ljava/lang/String;
  .registers 2
  .line 2488
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$Language;->country:Ljava/lang/String;
    return-object v0
.end method

.method public getScript()Ljava/lang/String;
  .registers 2
  .line 2496
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker$Language;->script:Ljava/lang/String;
    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "code"
    }
  .end annotation
  .registers 2
  .line 2484
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker$Language;->code:Ljava/lang/String;
    return-void
.end method

.method public setCountry(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "country"
    }
  .end annotation
  .registers 2
  .line 2492
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker$Language;->country:Ljava/lang/String;
    return-void
.end method

.method public setScript(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "script"
    }
  .end annotation
  .registers 2
  .line 2500
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker$Language;->script:Ljava/lang/String;
    return-void
.end method
