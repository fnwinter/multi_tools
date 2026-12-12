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
  .registers 40
  .line 2417
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/4 v0, 0
    const-string v2, "af"
    const-string v3, "AFRIKAANS"
    invoke-direct { v1, v3, v0, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->AFRIKAANS:Lcom/hbb20/CountryCodePicker$Language;
  .line 2418
    new-instance v2, Lcom/hbb20/CountryCodePicker$Language;
    const/4 v0, 1
    const-string v3, "ar"
    const-string v4, "ARABIC"
    invoke-direct { v2, v4, v0, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v2, Lcom/hbb20/CountryCodePicker$Language;->ARABIC:Lcom/hbb20/CountryCodePicker$Language;
  .line 2419
    new-instance v3, Lcom/hbb20/CountryCodePicker$Language;
    const/4 v0, 2
    const-string v4, "bn"
    const-string v5, "BENGALI"
    invoke-direct { v3, v5, v0, v4 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v3, Lcom/hbb20/CountryCodePicker$Language;->BENGALI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2420
    new-instance v4, Lcom/hbb20/CountryCodePicker$Language;
    const-string v10, "CN"
    const-string v11, "Hans"
    const-string v7, "CHINESE_SIMPLIFIED"
    const/4 v8, 3
    const-string/jumbo v9, "zh"
    move-object v6, v4
    invoke-direct/range { v6 .. v11 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    sput-object v4, Lcom/hbb20/CountryCodePicker$Language;->CHINESE_SIMPLIFIED:Lcom/hbb20/CountryCodePicker$Language;
  .line 2421
    new-instance v5, Lcom/hbb20/CountryCodePicker$Language;
    const-string v9, "TW"
    const-string v10, "Hant"
    const-string v6, "CHINESE_TRADITIONAL"
    const/4 v7, 4
    const-string/jumbo v8, "zh"
    invoke-direct/range { v5 .. v10 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    sput-object v5, Lcom/hbb20/CountryCodePicker$Language;->CHINESE_TRADITIONAL:Lcom/hbb20/CountryCodePicker$Language;
  .line 2422
    new-instance v6, Lcom/hbb20/CountryCodePicker$Language;
    const/4 v0, 5
    const-string v7, "cs"
    const-string v8, "CZECH"
    invoke-direct { v6, v8, v0, v7 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v6, Lcom/hbb20/CountryCodePicker$Language;->CZECH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2423
    new-instance v7, Lcom/hbb20/CountryCodePicker$Language;
    const/4 v0, 6
    const-string v8, "da"
    const-string v9, "DANISH"
    invoke-direct { v7, v9, v0, v8 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v7, Lcom/hbb20/CountryCodePicker$Language;->DANISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2424
    new-instance v8, Lcom/hbb20/CountryCodePicker$Language;
    const/4 v0, 7
    const-string v9, "nl"
    const-string v10, "DUTCH"
    invoke-direct { v8, v10, v0, v9 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v8, Lcom/hbb20/CountryCodePicker$Language;->DUTCH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2425
    new-instance v9, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v0, 8
    const-string v10, "en"
    const-string v11, "ENGLISH"
    invoke-direct { v9, v11, v0, v10 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v9, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2426
    new-instance v10, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v0, 9
    const-string v11, "fa"
    const-string v12, "FARSI"
    invoke-direct { v10, v12, v0, v11 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v10, Lcom/hbb20/CountryCodePicker$Language;->FARSI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2427
    new-instance v11, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v0, 10
    const-string v12, "fr"
    const-string v13, "FRENCH"
    invoke-direct { v11, v13, v0, v12 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v11, Lcom/hbb20/CountryCodePicker$Language;->FRENCH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2428
    new-instance v12, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v0, 11
    const-string v13, "de"
    const-string v14, "GERMAN"
    invoke-direct { v12, v14, v0, v13 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v12, Lcom/hbb20/CountryCodePicker$Language;->GERMAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2429
    new-instance v13, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v0, 12
    const-string v14, "el"
    const-string v15, "GREEK"
    invoke-direct { v13, v15, v0, v14 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v13, Lcom/hbb20/CountryCodePicker$Language;->GREEK:Lcom/hbb20/CountryCodePicker$Language;
  .line 2430
    new-instance v14, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v0, 13
    const-string v15, "gu"
    move-object/from16 v16, v1
    const-string v1, "GUJARATI"
    invoke-direct { v14, v1, v0, v15 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v14, Lcom/hbb20/CountryCodePicker$Language;->GUJARATI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2431
    new-instance v15, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v0, 14
    const-string v1, "iw"
    move-object/from16 v17, v2
    const-string v2, "HEBREW"
    invoke-direct { v15, v2, v0, v1 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v15, Lcom/hbb20/CountryCodePicker$Language;->HEBREW:Lcom/hbb20/CountryCodePicker$Language;
  .line 2432
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v1, 15
    const-string v2, "hi"
    move-object/from16 v18, v3
    const-string v3, "HINDI"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->HINDI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2433
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 16
    const-string v3, "in"
    move-object/from16 v19, v0
    const-string v0, "INDONESIA"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->INDONESIA:Lcom/hbb20/CountryCodePicker$Language;
  .line 2434
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 17
    const-string v3, "it"
    move-object/from16 v20, v1
    const-string v1, "ITALIAN"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->ITALIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2435
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 18
    const-string v3, "ja"
    move-object/from16 v21, v0
    const-string v0, "JAPANESE"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->JAPANESE:Lcom/hbb20/CountryCodePicker$Language;
  .line 2436
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 19
    const-string v3, "kk"
    move-object/from16 v22, v1
    const-string v1, "KAZAKH"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->KAZAKH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2437
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 20
    const-string v3, "ko"
    move-object/from16 v23, v0
    const-string v0, "KOREAN"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->KOREAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2438
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 21
    const-string v3, "mr"
    move-object/from16 v24, v1
    const-string v1, "MARATHI"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->MARATHI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2439
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 22
    const-string v3, "pl"
    move-object/from16 v25, v0
    const-string v0, "POLISH"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->POLISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2440
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 23
    const-string v3, "pt"
    move-object/from16 v26, v1
    const-string v1, "PORTUGUESE"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->PORTUGUESE:Lcom/hbb20/CountryCodePicker$Language;
  .line 2441
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 24
    const-string v3, "pa"
    move-object/from16 v27, v0
    const-string v0, "PUNJABI"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->PUNJABI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2442
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 25
    const-string v3, "ru"
    move-object/from16 v28, v1
    const-string v1, "RUSSIAN"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->RUSSIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2443
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 26
    const-string v3, "sk"
    move-object/from16 v29, v0
    const-string v0, "SLOVAK"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->SLOVAK:Lcom/hbb20/CountryCodePicker$Language;
  .line 2444
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 27
    const-string v3, "si"
    move-object/from16 v30, v1
    const-string v1, "SLOVENIAN"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->SLOVENIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2445
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 28
    const-string v3, "es"
    move-object/from16 v31, v0
    const-string v0, "SPANISH"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->SPANISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2446
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 29
    const-string v3, "sv"
    move-object/from16 v32, v1
    const-string v1, "SWEDISH"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->SWEDISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2447
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 30
    const-string/jumbo v3, "tl"
    move-object/from16 v33, v0
    const-string v0, "TAGALOG"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->TAGALOG:Lcom/hbb20/CountryCodePicker$Language;
  .line 2448
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 31
    const-string/jumbo v3, "th"
    move-object/from16 v34, v1
    const-string v1, "THAI"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->THAI:Lcom/hbb20/CountryCodePicker$Language;
  .line 2449
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 32
    const-string/jumbo v3, "tr"
    move-object/from16 v35, v0
    const-string v0, "TURKISH"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->TURKISH:Lcom/hbb20/CountryCodePicker$Language;
  .line 2450
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 33
    const-string/jumbo v3, "uk"
    move-object/from16 v36, v1
    const-string v1, "UKRAINIAN"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->UKRAINIAN:Lcom/hbb20/CountryCodePicker$Language;
  .line 2451
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 34
    const-string/jumbo v3, "ur"
    move-object/from16 v37, v0
    const-string v0, "URDU"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->URDU:Lcom/hbb20/CountryCodePicker$Language;
  .line 2452
    new-instance v0, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 35
    const-string/jumbo v3, "uz"
    move-object/from16 v38, v1
    const-string v1, "UZBEK"
    invoke-direct { v0, v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$Language;->UZBEK:Lcom/hbb20/CountryCodePicker$Language;
  .line 2453
    new-instance v1, Lcom/hbb20/CountryCodePicker$Language;
    const/16 v2, 36
    const-string/jumbo v3, "vi"
    move-object/from16 v39, v0
    const-string v0, "VIETNAMESE"
    invoke-direct { v1, v0, v2, v3 }, Lcom/hbb20/CountryCodePicker$Language;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$Language;->VIETNAMESE:Lcom/hbb20/CountryCodePicker$Language;
    move-object/from16 v2, v37
    move-object/from16 v37, v1
    move-object/from16 v1, v16
    move-object/from16 v16, v19
    move-object/from16 v19, v22
    move-object/from16 v22, v25
    move-object/from16 v25, v28
    move-object/from16 v28, v31
    move-object/from16 v31, v34
    move-object/from16 v34, v2
    move-object/from16 v2, v17
    move-object/from16 v3, v18
    move-object/from16 v17, v20
    move-object/from16 v18, v21
    move-object/from16 v20, v23
    move-object/from16 v21, v24
    move-object/from16 v23, v26
    move-object/from16 v24, v27
    move-object/from16 v26, v29
    move-object/from16 v27, v30
    move-object/from16 v29, v32
    move-object/from16 v30, v33
    move-object/from16 v32, v35
    move-object/from16 v33, v36
    move-object/from16 v35, v38
    move-object/from16 v36, v39
  .line 2416
    filled-new-array/range { v1 .. v37 }, [Lcom/hbb20/CountryCodePicker$Language;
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
