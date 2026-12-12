.class public Lcom/hbb20/CCPCountry;
.super Ljava/lang/Object;
.implements Ljava/lang/Comparable;
.source "CCPCountry.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/lang/Comparable<",
    "Lcom/hbb20/CCPCountry;",
    ">;"
  }
.end annotation

.field private static ANGUILLA_AREA_CODES:Ljava/lang/String; = "264"

.field private static ANTIGUA_AND_BARBUDA_AREA_CODES:Ljava/lang/String; = "268"

.field private static BAHAMAS_AREA_CODES:Ljava/lang/String; = "242"

.field private static BARBADOS_AREA_CODES:Ljava/lang/String; = "246"

.field private static BERMUDA_AREA_CODES:Ljava/lang/String; = "441"

.field private static BRITISH_VIRGIN_ISLANDS_AREA_CODES:Ljava/lang/String; = "284"

.field private static CANADA_AREA_CODES:Ljava/lang/String; = "204/226/236/249/250/289/306/343/365/403/416/418/431/437/438/450/506/514/519/579/581/587/600/604/613/639/647/705/709/769/778/780/782/807/819/825/867/873/902/905/"

.field private static CAYMAN_ISLANDS_AREA_CODES:Ljava/lang/String; = "345"

.field static DEFAULT_FLAG_RES:I = -99

.field private static DOMINICAN_REPUBLIC_AREA_CODES:Ljava/lang/String; = "809/829/849"

.field private static DOMINICA_AREA_CODES:Ljava/lang/String; = "767"

.field private static GRENADA_AREA_CODES:Ljava/lang/String; = "473"

.field private static ISLE_OF_MAN:Ljava/lang/String; = "1624"

.field private static JAMAICA_AREA_CODES:Ljava/lang/String; = "876"

.field private static MONTSERRAT_AREA_CODES:Ljava/lang/String; = "664"

.field private static PUERTO_RICO_AREA_CODES:Ljava/lang/String; = "787"

.field private static SAINT_KITTS_AND_NEVIS_AREA_CODES:Ljava/lang/String; = "869"

.field private static SAINT_LUCIA_AREA_CODES:Ljava/lang/String; = "758"

.field private static SAINT_VINCENT_AND_THE_GRENADINES_AREA_CODES:Ljava/lang/String; = "784"

.field private static SINT_MAARTEN_AREA_CODES:Ljava/lang/String; = "721"

.field static TAG:Ljava/lang/String; = "Class Country"

.field private static TRINIDAD_AND_TOBAGO_AREA_CODES:Ljava/lang/String; = "868"

.field private static TURKS_AND_CAICOS_ISLANDS_AREA_CODES:Ljava/lang/String; = "649"

.field private static US_VIRGIN_ISLANDS_AREA_CODES:Ljava/lang/String; = "340"

.field static dialogTitle:Ljava/lang/String;

.field static loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;

.field static loadedLibraryMaterList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
.end field

.field static noResultFoundAckMessage:Ljava/lang/String;

.field static searchHintMessage:Ljava/lang/String;

.field englishName:Ljava/lang/String;

.field flagResID:I

.field name:Ljava/lang/String;

.field nameCode:Ljava/lang/String;

.field phoneCode:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 58
    sget v0, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    iput v0, p0, Lcom/hbb20/CCPCountry;->flagResID:I
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "nameCode",
      "phoneCode",
      "name",
      "flagResID"
    }
  .end annotation
  .registers 6
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 58
    sget v0, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    iput v0, p0, Lcom/hbb20/CCPCountry;->flagResID:I
  .line 65
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
  .line 66
    iput-object p2, p0, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
  .line 67
    iput-object p3, p0, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
  .line 68
    iput p4, p0, Lcom/hbb20/CCPCountry;->flagResID:I
    return-void
.end method

.method private containsQueryWord(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "fieldName",
      "fieldValue",
      "query"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
    const/4 v0, 0
    if-eqz p2, :L3
    if-nez p3, :L0
    goto :L3
  :L0
  .line 1735
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p2, v1 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, p3 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result p1
  :L1
    return p1
  :L2
  .line 1738
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ":"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " failed to execute toLowerCase(Locale.ROOT).contains(query) for query:"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "CCPCountry"
    invoke-static { p2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    return v0
.end method

.method static getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "language",
      "preferredCountries",
      "code"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/hbb20/CountryCodePicker$Language;",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;I)",
      "Lcom/hbb20/CCPCountry;"
    }
  .end annotation
  .registers 5
  .line 316
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string v0, ""
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-static { p0, p1, p2, p3 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p0
    return-object p0
.end method

.method public static getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "language",
      "preferredCountries",
      "code"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/hbb20/CountryCodePicker$Language;",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;",
      "Ljava/lang/String;",
      ")",
      "Lcom/hbb20/CCPCountry;"
    }
  .end annotation
  .registers 6
    if-eqz p2, :L1
  .line 202
    invoke-interface { p2 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 203
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/hbb20/CCPCountry;
  .line 204
    invoke-virtual { v0 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, p3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    return-object v0
  :L1
  .line 210
    invoke-static { p0, p1 }, Lcom/hbb20/CCPCountry;->getLibraryMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/util/List;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p1
    if-eqz p1, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/hbb20/CCPCountry;
  .line 211
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L2
    return-object p1
  :L3
    const/4 p0, 0
    return-object p0
.end method

.method static getCountryForCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "code"
    }
  .end annotation
  .registers 4
  .line 228
    invoke-static { }, Lcom/hbb20/CCPCountry;->getLibraryMasterCountriesEnglish()Ljava/util/List;
    move-result-object v0
  .line 230
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
  .line 231
    invoke-virtual { v1 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    return-object v1
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method static getCountryForNameCodeFromCustomMasterList(Landroid/content/Context;Ljava/util/List;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "customMasterCountriesList",
      "language",
      "nameCode"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;",
      "Lcom/hbb20/CountryCodePicker$Language;",
      "Ljava/lang/String;",
      ")",
      "Lcom/hbb20/CCPCountry;"
    }
  .end annotation
  .registers 5
    if-eqz p1, :L3
  .line 256
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 259
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p1
    if-eqz p1, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/hbb20/CCPCountry;
  .line 260
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L1
    return-object p1
  :L2
    const/4 p0, 0
    return-object p0
  :L3
  .line 257
    invoke-static { p0, p2, p3 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p0
    return-object p0
.end method

.method static getCountryForNameCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "nameCode"
    }
  .end annotation
  .registers 4
  .line 297
    invoke-static { }, Lcom/hbb20/CCPCountry;->getLibraryMasterCountriesEnglish()Ljava/util/List;
    move-result-object v0
  .line 298
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
  .line 299
    invoke-virtual { v1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, p0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L0
    return-object v1
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method public static getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "language",
      "nameCode"
    }
  .end annotation
  .registers 4
  .line 278
    invoke-static { p0, p1 }, Lcom/hbb20/CCPCountry;->getLibraryMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/util/List;
    move-result-object p0
  .line 279
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p1
    if-eqz p1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/hbb20/CCPCountry;
  .line 280
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    return-object p1
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method public static getCountryForNumber(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "language",
      "fullNumber"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 390
    invoke-static { p0, p1, v0, p2 }, Lcom/hbb20/CCPCountry;->getCountryForNumber(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p0
    return-object p0
.end method

.method static getCountryForNumber(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "language",
      "preferredCountries",
      "fullNumber"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/hbb20/CountryCodePicker$Language;",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;",
      "Ljava/lang/String;",
      ")",
      "Lcom/hbb20/CCPCountry;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 9
    const/4 v0, 0
    if-nez p3, :L0
    return-object v0
  :L0
  .line 338
    invoke-virtual { p3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p3
  .line 341
    invoke-virtual { p3 }, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :L10
    const/4 v1, 0
  .line 342
    invoke-virtual { p3, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 43
    if-ne v2, v3, :L1
    const/4 v1, 1
  :L1
    move v2, v1
  :L2
  .line 348
    invoke-virtual { p3 }, Ljava/lang/String;->length()I
    move-result v3
    if-gt v2, v3, :L10
  .line 349
    invoke-virtual { p3, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
  :L3
  .line 352
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    invoke-static { v4 }, Lcom/hbb20/CCPCountryGroup;->getCountryGroupForPhoneCode(I)Lcom/hbb20/CCPCountryGroup;
    move-result-object v4
  :L4
    goto :L6
  :L5
    move-object v4, v0
  :L6
    if-eqz v4, :L8
  .line 356
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result p2
    add-int/2addr v1, p2
  .line 358
    invoke-virtual { p3 }, Ljava/lang/String;->length()I
    move-result p2
    iget v0, v4, Lcom/hbb20/CCPCountryGroup;->areaCodeLength:I
    add-int/2addr v0, v1
    if-lt p2, v0, :L7
  .line 359
    iget p2, v4, Lcom/hbb20/CCPCountryGroup;->areaCodeLength:I
    add-int/2addr p2, v1
    invoke-virtual { p3, v1, p2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p2
  .line 360
    invoke-virtual { v4, p0, p1, p2 }, Lcom/hbb20/CCPCountryGroup;->getCountryForAreaCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p0
    return-object p0
  :L7
  .line 362
    iget-object p2, v4, Lcom/hbb20/CCPCountryGroup;->defaultNameCode:Ljava/lang/String;
    invoke-static { p0, p1, p2 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p0
    return-object p0
  :L8
  .line 365
    invoke-static { p0, p1, p2, v3 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v3
    if-eqz v3, :L9
    return-object v3
  :L9
    add-int/lit8 v2, v2, 1
    goto :L2
  :L10
    return-object v0
.end method

.method static getCustomMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker;)Ljava/util/List;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "codePicker"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/hbb20/CountryCodePicker;",
      ")",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 239
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->refreshCustomMasterList()V
  .line 240
    iget-object v0, p1, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    if-eqz v0, :L0
    iget-object v0, p1, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L0
  .line 241
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->getCustomMasterCountriesList()Ljava/util/List;
    move-result-object p0
    return-object p0
  :L0
  .line 243
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/hbb20/CCPCountry;->getLibraryMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static getDialogTitle(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "language"
    }
  .end annotation
  .registers 3
  .line 155
    sget-object v0, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
    if-eqz v0, :L0
    if-ne v0, p1, :L0
    sget-object v0, Lcom/hbb20/CCPCountry;->dialogTitle:Ljava/lang/String;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 156
    invoke-static { p0, p1 }, Lcom/hbb20/CCPCountry;->loadDataFromXML(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)V
  :L1
  .line 158
    sget-object p0, Lcom/hbb20/CCPCountry;->dialogTitle:Ljava/lang/String;
    return-object p0
.end method

.method static getFlagEmoji(Lcom/hbb20/CCPCountry;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "CCPCountry"
    }
  .end annotation
  .registers 3
  .line 899
    invoke-virtual { p0 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    const/4 v1, -1
    sparse-switch v0, :L751
    goto/16 :L500
  :L0
    const-string/jumbo v0, "zw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L1
    goto/16 :L500
  :L1
    const/16 v1, 249
    goto/16 :L500
  :L2
    const-string/jumbo v0, "zm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L3
    goto/16 :L500
  :L3
    const/16 v1, 248
    goto/16 :L500
  :L4
    const-string/jumbo v0, "za"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L5
    goto/16 :L500
  :L5
    const/16 v1, 247
    goto/16 :L500
  :L6
    const-string/jumbo v0, "yt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L7
    goto/16 :L500
  :L7
    const/16 v1, 246
    goto/16 :L500
  :L8
    const-string/jumbo v0, "ye"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L9
    goto/16 :L500
  :L9
    const/16 v1, 245
    goto/16 :L500
  :L10
    const-string/jumbo v0, "xk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L11
    goto/16 :L500
  :L11
    const/16 v1, 244
    goto/16 :L500
  :L12
    const-string/jumbo v0, "ws"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L13
    goto/16 :L500
  :L13
    const/16 v1, 243
    goto/16 :L500
  :L14
    const-string/jumbo v0, "wf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L15
    goto/16 :L500
  :L15
    const/16 v1, 242
    goto/16 :L500
  :L16
    const-string/jumbo v0, "vu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L17
    goto/16 :L500
  :L17
    const/16 v1, 241
    goto/16 :L500
  :L18
    const-string/jumbo v0, "vn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L19
    goto/16 :L500
  :L19
    const/16 v1, 240
    goto/16 :L500
  :L20
    const-string/jumbo v0, "vi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L21
    goto/16 :L500
  :L21
    const/16 v1, 239
    goto/16 :L500
  :L22
    const-string/jumbo v0, "vg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L23
    goto/16 :L500
  :L23
    const/16 v1, 238
    goto/16 :L500
  :L24
    const-string/jumbo v0, "ve"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L25
    goto/16 :L500
  :L25
    const/16 v1, 237
    goto/16 :L500
  :L26
    const-string/jumbo v0, "vc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L27
    goto/16 :L500
  :L27
    const/16 v1, 236
    goto/16 :L500
  :L28
    const-string/jumbo v0, "va"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L29
    goto/16 :L500
  :L29
    const/16 v1, 235
    goto/16 :L500
  :L30
    const-string/jumbo v0, "uz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L31
    goto/16 :L500
  :L31
    const/16 v1, 234
    goto/16 :L500
  :L32
    const-string/jumbo v0, "uy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L33
    goto/16 :L500
  :L33
    const/16 v1, 233
    goto/16 :L500
  :L34
    const-string/jumbo v0, "us"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L35
    goto/16 :L500
  :L35
    const/16 v1, 232
    goto/16 :L500
  :L36
    const-string/jumbo v0, "um"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L37
    goto/16 :L500
  :L37
    const/16 v1, 231
    goto/16 :L500
  :L38
    const-string/jumbo v0, "ug"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L39
    goto/16 :L500
  :L39
    const/16 v1, 230
    goto/16 :L500
  :L40
    const-string/jumbo v0, "ua"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L41
    goto/16 :L500
  :L41
    const/16 v1, 229
    goto/16 :L500
  :L42
    const-string/jumbo v0, "tz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L43
    goto/16 :L500
  :L43
    const/16 v1, 228
    goto/16 :L500
  :L44
    const-string/jumbo v0, "tw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L45
    goto/16 :L500
  :L45
    const/16 v1, 227
    goto/16 :L500
  :L46
    const-string/jumbo v0, "tv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L47
    goto/16 :L500
  :L47
    const/16 v1, 226
    goto/16 :L500
  :L48
    const-string/jumbo v0, "tt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L49
    goto/16 :L500
  :L49
    const/16 v1, 225
    goto/16 :L500
  :L50
    const-string/jumbo v0, "tr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L51
    goto/16 :L500
  :L51
    const/16 v1, 224
    goto/16 :L500
  :L52
    const-string/jumbo v0, "to"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L53
    goto/16 :L500
  :L53
    const/16 v1, 223
    goto/16 :L500
  :L54
    const-string/jumbo v0, "tn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L55
    goto/16 :L500
  :L55
    const/16 v1, 222
    goto/16 :L500
  :L56
    const-string/jumbo v0, "tm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L57
    goto/16 :L500
  :L57
    const/16 v1, 221
    goto/16 :L500
  :L58
    const-string/jumbo v0, "tl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L59
    goto/16 :L500
  :L59
    const/16 v1, 220
    goto/16 :L500
  :L60
    const-string/jumbo v0, "tk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L61
    goto/16 :L500
  :L61
    const/16 v1, 219
    goto/16 :L500
  :L62
    const-string/jumbo v0, "tj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L63
    goto/16 :L500
  :L63
    const/16 v1, 218
    goto/16 :L500
  :L64
    const-string/jumbo v0, "th"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L65
    goto/16 :L500
  :L65
    const/16 v1, 217
    goto/16 :L500
  :L66
    const-string/jumbo v0, "tg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L67
    goto/16 :L500
  :L67
    const/16 v1, 216
    goto/16 :L500
  :L68
    const-string/jumbo v0, "tf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L69
    goto/16 :L500
  :L69
    const/16 v1, 215
    goto/16 :L500
  :L70
    const-string v0, "td"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L71
    goto/16 :L500
  :L71
    const/16 v1, 214
    goto/16 :L500
  :L72
    const-string v0, "tc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L73
    goto/16 :L500
  :L73
    const/16 v1, 213
    goto/16 :L500
  :L74
    const-string v0, "sz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L75
    goto/16 :L500
  :L75
    const/16 v1, 212
    goto/16 :L500
  :L76
    const-string v0, "sy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L77
    goto/16 :L500
  :L77
    const/16 v1, 211
    goto/16 :L500
  :L78
    const-string v0, "sx"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L79
    goto/16 :L500
  :L79
    const/16 v1, 210
    goto/16 :L500
  :L80
    const-string v0, "sv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L81
    goto/16 :L500
  :L81
    const/16 v1, 209
    goto/16 :L500
  :L82
    const-string v0, "st"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L83
    goto/16 :L500
  :L83
    const/16 v1, 208
    goto/16 :L500
  :L84
    const-string v0, "ss"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L85
    goto/16 :L500
  :L85
    const/16 v1, 207
    goto/16 :L500
  :L86
    const-string v0, "sr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L87
    goto/16 :L500
  :L87
    const/16 v1, 206
    goto/16 :L500
  :L88
    const-string v0, "so"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L89
    goto/16 :L500
  :L89
    const/16 v1, 205
    goto/16 :L500
  :L90
    const-string v0, "sn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L91
    goto/16 :L500
  :L91
    const/16 v1, 204
    goto/16 :L500
  :L92
    const-string v0, "sm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L93
    goto/16 :L500
  :L93
    const/16 v1, 203
    goto/16 :L500
  :L94
    const-string v0, "sl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L95
    goto/16 :L500
  :L95
    const/16 v1, 202
    goto/16 :L500
  :L96
    const-string v0, "sk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L97
    goto/16 :L500
  :L97
    const/16 v1, 201
    goto/16 :L500
  :L98
    const-string v0, "sj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L99
    goto/16 :L500
  :L99
    const/16 v1, 200
    goto/16 :L500
  :L100
    const-string v0, "si"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L101
    goto/16 :L500
  :L101
    const/16 v1, 199
    goto/16 :L500
  :L102
    const-string v0, "sh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L103
    goto/16 :L500
  :L103
    const/16 v1, 198
    goto/16 :L500
  :L104
    const-string v0, "sg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L105
    goto/16 :L500
  :L105
    const/16 v1, 197
    goto/16 :L500
  :L106
    const-string v0, "se"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L107
    goto/16 :L500
  :L107
    const/16 v1, 196
    goto/16 :L500
  :L108
    const-string v0, "sd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L109
    goto/16 :L500
  :L109
    const/16 v1, 195
    goto/16 :L500
  :L110
    const-string v0, "sc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L111
    goto/16 :L500
  :L111
    const/16 v1, 194
    goto/16 :L500
  :L112
    const-string v0, "sb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L113
    goto/16 :L500
  :L113
    const/16 v1, 193
    goto/16 :L500
  :L114
    const-string v0, "sa"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L115
    goto/16 :L500
  :L115
    const/16 v1, 192
    goto/16 :L500
  :L116
    const-string v0, "rw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L117
    goto/16 :L500
  :L117
    const/16 v1, 191
    goto/16 :L500
  :L118
    const-string v0, "ru"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L119
    goto/16 :L500
  :L119
    const/16 v1, 190
    goto/16 :L500
  :L120
    const-string v0, "rs"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L121
    goto/16 :L500
  :L121
    const/16 v1, 189
    goto/16 :L500
  :L122
    const-string v0, "ro"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L123
    goto/16 :L500
  :L123
    const/16 v1, 188
    goto/16 :L500
  :L124
    const-string v0, "re"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L125
    goto/16 :L500
  :L125
    const/16 v1, 187
    goto/16 :L500
  :L126
    const-string v0, "qa"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L127
    goto/16 :L500
  :L127
    const/16 v1, 186
    goto/16 :L500
  :L128
    const-string v0, "py"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L129
    goto/16 :L500
  :L129
    const/16 v1, 185
    goto/16 :L500
  :L130
    const-string v0, "pw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L131
    goto/16 :L500
  :L131
    const/16 v1, 184
    goto/16 :L500
  :L132
    const-string v0, "pt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L133
    goto/16 :L500
  :L133
    const/16 v1, 183
    goto/16 :L500
  :L134
    const-string v0, "ps"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L135
    goto/16 :L500
  :L135
    const/16 v1, 182
    goto/16 :L500
  :L136
    const-string v0, "pr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L137
    goto/16 :L500
  :L137
    const/16 v1, 181
    goto/16 :L500
  :L138
    const-string v0, "pn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L139
    goto/16 :L500
  :L139
    const/16 v1, 180
    goto/16 :L500
  :L140
    const-string v0, "pm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L141
    goto/16 :L500
  :L141
    const/16 v1, 179
    goto/16 :L500
  :L142
    const-string v0, "pl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L143
    goto/16 :L500
  :L143
    const/16 v1, 178
    goto/16 :L500
  :L144
    const-string v0, "pk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L145
    goto/16 :L500
  :L145
    const/16 v1, 177
    goto/16 :L500
  :L146
    const-string v0, "ph"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L147
    goto/16 :L500
  :L147
    const/16 v1, 176
    goto/16 :L500
  :L148
    const-string v0, "pg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L149
    goto/16 :L500
  :L149
    const/16 v1, 175
    goto/16 :L500
  :L150
    const-string v0, "pf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L151
    goto/16 :L500
  :L151
    const/16 v1, 174
    goto/16 :L500
  :L152
    const-string v0, "pe"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L153
    goto/16 :L500
  :L153
    const/16 v1, 173
    goto/16 :L500
  :L154
    const-string v0, "pa"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L155
    goto/16 :L500
  :L155
    const/16 v1, 172
    goto/16 :L500
  :L156
    const-string v0, "om"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L157
    goto/16 :L500
  :L157
    const/16 v1, 171
    goto/16 :L500
  :L158
    const-string v0, "nz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L159
    goto/16 :L500
  :L159
    const/16 v1, 170
    goto/16 :L500
  :L160
    const-string v0, "nu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L161
    goto/16 :L500
  :L161
    const/16 v1, 169
    goto/16 :L500
  :L162
    const-string v0, "nr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L163
    goto/16 :L500
  :L163
    const/16 v1, 168
    goto/16 :L500
  :L164
    const-string v0, "np"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L165
    goto/16 :L500
  :L165
    const/16 v1, 167
    goto/16 :L500
  :L166
    const-string v0, "no"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L167
    goto/16 :L500
  :L167
    const/16 v1, 166
    goto/16 :L500
  :L168
    const-string v0, "nl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L169
    goto/16 :L500
  :L169
    const/16 v1, 165
    goto/16 :L500
  :L170
    const-string v0, "ni"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L171
    goto/16 :L500
  :L171
    const/16 v1, 164
    goto/16 :L500
  :L172
    const-string v0, "ng"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L173
    goto/16 :L500
  :L173
    const/16 v1, 163
    goto/16 :L500
  :L174
    const-string v0, "nf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L175
    goto/16 :L500
  :L175
    const/16 v1, 162
    goto/16 :L500
  :L176
    const-string v0, "ne"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L177
    goto/16 :L500
  :L177
    const/16 v1, 161
    goto/16 :L500
  :L178
    const-string v0, "nc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L179
    goto/16 :L500
  :L179
    const/16 v1, 160
    goto/16 :L500
  :L180
    const-string v0, "na"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L181
    goto/16 :L500
  :L181
    const/16 v1, 159
    goto/16 :L500
  :L182
    const-string v0, "mz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L183
    goto/16 :L500
  :L183
    const/16 v1, 158
    goto/16 :L500
  :L184
    const-string v0, "my"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L185
    goto/16 :L500
  :L185
    const/16 v1, 157
    goto/16 :L500
  :L186
    const-string v0, "mx"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L187
    goto/16 :L500
  :L187
    const/16 v1, 156
    goto/16 :L500
  :L188
    const-string v0, "mw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L189
    goto/16 :L500
  :L189
    const/16 v1, 155
    goto/16 :L500
  :L190
    const-string v0, "mv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L191
    goto/16 :L500
  :L191
    const/16 v1, 154
    goto/16 :L500
  :L192
    const-string v0, "mu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L193
    goto/16 :L500
  :L193
    const/16 v1, 153
    goto/16 :L500
  :L194
    const-string v0, "mt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L195
    goto/16 :L500
  :L195
    const/16 v1, 152
    goto/16 :L500
  :L196
    const-string v0, "ms"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L197
    goto/16 :L500
  :L197
    const/16 v1, 151
    goto/16 :L500
  :L198
    const-string v0, "mr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L199
    goto/16 :L500
  :L199
    const/16 v1, 150
    goto/16 :L500
  :L200
    const-string v0, "mq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L201
    goto/16 :L500
  :L201
    const/16 v1, 149
    goto/16 :L500
  :L202
    const-string v0, "mp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L203
    goto/16 :L500
  :L203
    const/16 v1, 148
    goto/16 :L500
  :L204
    const-string v0, "mo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L205
    goto/16 :L500
  :L205
    const/16 v1, 147
    goto/16 :L500
  :L206
    const-string v0, "mn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L207
    goto/16 :L500
  :L207
    const/16 v1, 146
    goto/16 :L500
  :L208
    const-string v0, "mm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L209
    goto/16 :L500
  :L209
    const/16 v1, 145
    goto/16 :L500
  :L210
    const-string v0, "ml"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L211
    goto/16 :L500
  :L211
    const/16 v1, 144
    goto/16 :L500
  :L212
    const-string v0, "mk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L213
    goto/16 :L500
  :L213
    const/16 v1, 143
    goto/16 :L500
  :L214
    const-string v0, "mh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L215
    goto/16 :L500
  :L215
    const/16 v1, 142
    goto/16 :L500
  :L216
    const-string v0, "mg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L217
    goto/16 :L500
  :L217
    const/16 v1, 141
    goto/16 :L500
  :L218
    const-string v0, "mf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L219
    goto/16 :L500
  :L219
    const/16 v1, 140
    goto/16 :L500
  :L220
    const-string v0, "me"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L221
    goto/16 :L500
  :L221
    const/16 v1, 139
    goto/16 :L500
  :L222
    const-string v0, "md"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L223
    goto/16 :L500
  :L223
    const/16 v1, 138
    goto/16 :L500
  :L224
    const-string v0, "mc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L225
    goto/16 :L500
  :L225
    const/16 v1, 137
    goto/16 :L500
  :L226
    const-string v0, "ma"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L227
    goto/16 :L500
  :L227
    const/16 v1, 136
    goto/16 :L500
  :L228
    const-string v0, "ly"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L229
    goto/16 :L500
  :L229
    const/16 v1, 135
    goto/16 :L500
  :L230
    const-string v0, "lv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L231
    goto/16 :L500
  :L231
    const/16 v1, 134
    goto/16 :L500
  :L232
    const-string v0, "lu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L233
    goto/16 :L500
  :L233
    const/16 v1, 133
    goto/16 :L500
  :L234
    const-string v0, "lt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L235
    goto/16 :L500
  :L235
    const/16 v1, 132
    goto/16 :L500
  :L236
    const-string v0, "ls"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L237
    goto/16 :L500
  :L237
    const/16 v1, 131
    goto/16 :L500
  :L238
    const-string v0, "lr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L239
    goto/16 :L500
  :L239
    const/16 v1, 130
    goto/16 :L500
  :L240
    const-string v0, "lk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L241
    goto/16 :L500
  :L241
    const/16 v1, 129
    goto/16 :L500
  :L242
    const-string v0, "li"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L243
    goto/16 :L500
  :L243
    const/16 v1, 128
    goto/16 :L500
  :L244
    const-string v0, "lc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L245
    goto/16 :L500
  :L245
    const/16 v1, 127
    goto/16 :L500
  :L246
    const-string v0, "lb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L247
    goto/16 :L500
  :L247
    const/16 v1, 126
    goto/16 :L500
  :L248
    const-string v0, "la"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L249
    goto/16 :L500
  :L249
    const/16 v1, 125
    goto/16 :L500
  :L250
    const-string v0, "kz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L251
    goto/16 :L500
  :L251
    const/16 v1, 124
    goto/16 :L500
  :L252
    const-string v0, "ky"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L253
    goto/16 :L500
  :L253
    const/16 v1, 123
    goto/16 :L500
  :L254
    const-string v0, "kw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L255
    goto/16 :L500
  :L255
    const/16 v1, 122
    goto/16 :L500
  :L256
    const-string v0, "kr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L257
    goto/16 :L500
  :L257
    const/16 v1, 121
    goto/16 :L500
  :L258
    const-string v0, "kp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L259
    goto/16 :L500
  :L259
    const/16 v1, 120
    goto/16 :L500
  :L260
    const-string v0, "kn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L261
    goto/16 :L500
  :L261
    const/16 v1, 119
    goto/16 :L500
  :L262
    const-string v0, "km"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L263
    goto/16 :L500
  :L263
    const/16 v1, 118
    goto/16 :L500
  :L264
    const-string v0, "ki"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L265
    goto/16 :L500
  :L265
    const/16 v1, 117
    goto/16 :L500
  :L266
    const-string v0, "kh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L267
    goto/16 :L500
  :L267
    const/16 v1, 116
    goto/16 :L500
  :L268
    const-string v0, "kg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L269
    goto/16 :L500
  :L269
    const/16 v1, 115
    goto/16 :L500
  :L270
    const-string v0, "ke"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L271
    goto/16 :L500
  :L271
    const/16 v1, 114
    goto/16 :L500
  :L272
    const-string v0, "jp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L273
    goto/16 :L500
  :L273
    const/16 v1, 113
    goto/16 :L500
  :L274
    const-string v0, "jo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L275
    goto/16 :L500
  :L275
    const/16 v1, 112
    goto/16 :L500
  :L276
    const-string v0, "jm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L277
    goto/16 :L500
  :L277
    const/16 v1, 111
    goto/16 :L500
  :L278
    const-string v0, "je"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L279
    goto/16 :L500
  :L279
    const/16 v1, 110
    goto/16 :L500
  :L280
    const-string v0, "it"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L281
    goto/16 :L500
  :L281
    const/16 v1, 109
    goto/16 :L500
  :L282
    const-string v0, "is"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L283
    goto/16 :L500
  :L283
    const/16 v1, 108
    goto/16 :L500
  :L284
    const-string v0, "ir"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L285
    goto/16 :L500
  :L285
    const/16 v1, 107
    goto/16 :L500
  :L286
    const-string v0, "iq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L287
    goto/16 :L500
  :L287
    const/16 v1, 106
    goto/16 :L500
  :L288
    const-string v0, "io"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L289
    goto/16 :L500
  :L289
    const/16 v1, 105
    goto/16 :L500
  :L290
    const-string v0, "in"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L291
    goto/16 :L500
  :L291
    const/16 v1, 104
    goto/16 :L500
  :L292
    const-string v0, "im"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L293
    goto/16 :L500
  :L293
    const/16 v1, 103
    goto/16 :L500
  :L294
    const-string v0, "il"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L295
    goto/16 :L500
  :L295
    const/16 v1, 102
    goto/16 :L500
  :L296
    const-string v0, "ie"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L297
    goto/16 :L500
  :L297
    const/16 v1, 101
    goto/16 :L500
  :L298
    const-string v0, "id"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L299
    goto/16 :L500
  :L299
    const/16 v1, 100
    goto/16 :L500
  :L300
    const-string v0, "hu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L301
    goto/16 :L500
  :L301
    const/16 v1, 99
    goto/16 :L500
  :L302
    const-string v0, "ht"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L303
    goto/16 :L500
  :L303
    const/16 v1, 98
    goto/16 :L500
  :L304
    const-string v0, "hr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L305
    goto/16 :L500
  :L305
    const/16 v1, 97
    goto/16 :L500
  :L306
    const-string v0, "hn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L307
    goto/16 :L500
  :L307
    const/16 v1, 96
    goto/16 :L500
  :L308
    const-string v0, "hm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L309
    goto/16 :L500
  :L309
    const/16 v1, 95
    goto/16 :L500
  :L310
    const-string v0, "hk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L311
    goto/16 :L500
  :L311
    const/16 v1, 94
    goto/16 :L500
  :L312
    const-string v0, "gy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L313
    goto/16 :L500
  :L313
    const/16 v1, 93
    goto/16 :L500
  :L314
    const-string v0, "gw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L315
    goto/16 :L500
  :L315
    const/16 v1, 92
    goto/16 :L500
  :L316
    const-string v0, "gu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L317
    goto/16 :L500
  :L317
    const/16 v1, 91
    goto/16 :L500
  :L318
    const-string v0, "gt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L319
    goto/16 :L500
  :L319
    const/16 v1, 90
    goto/16 :L500
  :L320
    const-string v0, "gs"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L321
    goto/16 :L500
  :L321
    const/16 v1, 89
    goto/16 :L500
  :L322
    const-string v0, "gr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L323
    goto/16 :L500
  :L323
    const/16 v1, 88
    goto/16 :L500
  :L324
    const-string v0, "gq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L325
    goto/16 :L500
  :L325
    const/16 v1, 87
    goto/16 :L500
  :L326
    const-string v0, "gp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L327
    goto/16 :L500
  :L327
    const/16 v1, 86
    goto/16 :L500
  :L328
    const-string v0, "gn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L329
    goto/16 :L500
  :L329
    const/16 v1, 85
    goto/16 :L500
  :L330
    const-string v0, "gm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L331
    goto/16 :L500
  :L331
    const/16 v1, 84
    goto/16 :L500
  :L332
    const-string v0, "gl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L333
    goto/16 :L500
  :L333
    const/16 v1, 83
    goto/16 :L500
  :L334
    const-string v0, "gi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L335
    goto/16 :L500
  :L335
    const/16 v1, 82
    goto/16 :L500
  :L336
    const-string v0, "gh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L337
    goto/16 :L500
  :L337
    const/16 v1, 81
    goto/16 :L500
  :L338
    const-string v0, "gg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L339
    goto/16 :L500
  :L339
    const/16 v1, 80
    goto/16 :L500
  :L340
    const-string v0, "gf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L341
    goto/16 :L500
  :L341
    const/16 v1, 79
    goto/16 :L500
  :L342
    const-string v0, "ge"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L343
    goto/16 :L500
  :L343
    const/16 v1, 78
    goto/16 :L500
  :L344
    const-string v0, "gd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L345
    goto/16 :L500
  :L345
    const/16 v1, 77
    goto/16 :L500
  :L346
    const-string v0, "gb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L347
    goto/16 :L500
  :L347
    const/16 v1, 76
    goto/16 :L500
  :L348
    const-string v0, "ga"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L349
    goto/16 :L500
  :L349
    const/16 v1, 75
    goto/16 :L500
  :L350
    const-string v0, "fr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L351
    goto/16 :L500
  :L351
    const/16 v1, 74
    goto/16 :L500
  :L352
    const-string v0, "fo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L353
    goto/16 :L500
  :L353
    const/16 v1, 73
    goto/16 :L500
  :L354
    const-string v0, "fm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L355
    goto/16 :L500
  :L355
    const/16 v1, 72
    goto/16 :L500
  :L356
    const-string v0, "fk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L357
    goto/16 :L500
  :L357
    const/16 v1, 71
    goto/16 :L500
  :L358
    const-string v0, "fj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L359
    goto/16 :L500
  :L359
    const/16 v1, 70
    goto/16 :L500
  :L360
    const-string v0, "fi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L361
    goto/16 :L500
  :L361
    const/16 v1, 69
    goto/16 :L500
  :L362
    const-string v0, "et"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L363
    goto/16 :L500
  :L363
    const/16 v1, 68
    goto/16 :L500
  :L364
    const-string v0, "es"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L365
    goto/16 :L500
  :L365
    const/16 v1, 67
    goto/16 :L500
  :L366
    const-string v0, "er"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L367
    goto/16 :L500
  :L367
    const/16 v1, 66
    goto/16 :L500
  :L368
    const-string v0, "eh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L369
    goto/16 :L500
  :L369
    const/16 v1, 65
    goto/16 :L500
  :L370
    const-string v0, "eg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L371
    goto/16 :L500
  :L371
    const/16 v1, 64
    goto/16 :L500
  :L372
    const-string v0, "ee"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L373
    goto/16 :L500
  :L373
    const/16 v1, 63
    goto/16 :L500
  :L374
    const-string v0, "ec"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L375
    goto/16 :L500
  :L375
    const/16 v1, 62
    goto/16 :L500
  :L376
    const-string v0, "dz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L377
    goto/16 :L500
  :L377
    const/16 v1, 61
    goto/16 :L500
  :L378
    const-string v0, "do"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L379
    goto/16 :L500
  :L379
    const/16 v1, 60
    goto/16 :L500
  :L380
    const-string v0, "dm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L381
    goto/16 :L500
  :L381
    const/16 v1, 59
    goto/16 :L500
  :L382
    const-string v0, "dk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L383
    goto/16 :L500
  :L383
    const/16 v1, 58
    goto/16 :L500
  :L384
    const-string v0, "dj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L385
    goto/16 :L500
  :L385
    const/16 v1, 57
    goto/16 :L500
  :L386
    const-string v0, "de"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L387
    goto/16 :L500
  :L387
    const/16 v1, 56
    goto/16 :L500
  :L388
    const-string v0, "cz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L389
    goto/16 :L500
  :L389
    const/16 v1, 55
    goto/16 :L500
  :L390
    const-string v0, "cy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L391
    goto/16 :L500
  :L391
    const/16 v1, 54
    goto/16 :L500
  :L392
    const-string v0, "cx"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L393
    goto/16 :L500
  :L393
    const/16 v1, 53
    goto/16 :L500
  :L394
    const-string v0, "cw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L395
    goto/16 :L500
  :L395
    const/16 v1, 52
    goto/16 :L500
  :L396
    const-string v0, "cv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L397
    goto/16 :L500
  :L397
    const/16 v1, 51
    goto/16 :L500
  :L398
    const-string v0, "cu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L399
    goto/16 :L500
  :L399
    const/16 v1, 50
    goto/16 :L500
  :L400
    const-string v0, "cr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L401
    goto/16 :L500
  :L401
    const/16 v1, 49
    goto/16 :L500
  :L402
    const-string v0, "co"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L403
    goto/16 :L500
  :L403
    const/16 v1, 48
    goto/16 :L500
  :L404
    const-string v0, "cn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L405
    goto/16 :L500
  :L405
    const/16 v1, 47
    goto/16 :L500
  :L406
    const-string v0, "cm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L407
    goto/16 :L500
  :L407
    const/16 v1, 46
    goto/16 :L500
  :L408
    const-string v0, "cl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L409
    goto/16 :L500
  :L409
    const/16 v1, 45
    goto/16 :L500
  :L410
    const-string v0, "ck"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L411
    goto/16 :L500
  :L411
    const/16 v1, 44
    goto/16 :L500
  :L412
    const-string v0, "ci"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L413
    goto/16 :L500
  :L413
    const/16 v1, 43
    goto/16 :L500
  :L414
    const-string v0, "ch"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L415
    goto/16 :L500
  :L415
    const/16 v1, 42
    goto/16 :L500
  :L416
    const-string v0, "cg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L417
    goto/16 :L500
  :L417
    const/16 v1, 41
    goto/16 :L500
  :L418
    const-string v0, "cf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L419
    goto/16 :L500
  :L419
    const/16 v1, 40
    goto/16 :L500
  :L420
    const-string v0, "cd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L421
    goto/16 :L500
  :L421
    const/16 v1, 39
    goto/16 :L500
  :L422
    const-string v0, "cc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L423
    goto/16 :L500
  :L423
    const/16 v1, 38
    goto/16 :L500
  :L424
    const-string v0, "ca"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L425
    goto/16 :L500
  :L425
    const/16 v1, 37
    goto/16 :L500
  :L426
    const-string v0, "bz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L427
    goto/16 :L500
  :L427
    const/16 v1, 36
    goto/16 :L500
  :L428
    const-string v0, "by"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L429
    goto/16 :L500
  :L429
    const/16 v1, 35
    goto/16 :L500
  :L430
    const-string v0, "bw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L431
    goto/16 :L500
  :L431
    const/16 v1, 34
    goto/16 :L500
  :L432
    const-string v0, "bv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L433
    goto/16 :L500
  :L433
    const/16 v1, 33
    goto/16 :L500
  :L434
    const-string v0, "bt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L435
    goto/16 :L500
  :L435
    const/16 v1, 32
    goto/16 :L500
  :L436
    const-string v0, "bs"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L437
    goto/16 :L500
  :L437
    const/16 v1, 31
    goto/16 :L500
  :L438
    const-string v0, "br"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L439
    goto/16 :L500
  :L439
    const/16 v1, 30
    goto/16 :L500
  :L440
    const-string v0, "bq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L441
    goto/16 :L500
  :L441
    const/16 v1, 29
    goto/16 :L500
  :L442
    const-string v0, "bo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L443
    goto/16 :L500
  :L443
    const/16 v1, 28
    goto/16 :L500
  :L444
    const-string v0, "bn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L445
    goto/16 :L500
  :L445
    const/16 v1, 27
    goto/16 :L500
  :L446
    const-string v0, "bm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L447
    goto/16 :L500
  :L447
    const/16 v1, 26
    goto/16 :L500
  :L448
    const-string v0, "bl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L449
    goto/16 :L500
  :L449
    const/16 v1, 25
    goto/16 :L500
  :L450
    const-string v0, "bj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L451
    goto/16 :L500
  :L451
    const/16 v1, 24
    goto/16 :L500
  :L452
    const-string v0, "bi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L453
    goto/16 :L500
  :L453
    const/16 v1, 23
    goto/16 :L500
  :L454
    const-string v0, "bh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L455
    goto/16 :L500
  :L455
    const/16 v1, 22
    goto/16 :L500
  :L456
    const-string v0, "bg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L457
    goto/16 :L500
  :L457
    const/16 v1, 21
    goto/16 :L500
  :L458
    const-string v0, "bf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L459
    goto/16 :L500
  :L459
    const/16 v1, 20
    goto/16 :L500
  :L460
    const-string v0, "be"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L461
    goto/16 :L500
  :L461
    const/16 v1, 19
    goto/16 :L500
  :L462
    const-string v0, "bd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L463
    goto/16 :L500
  :L463
    const/16 v1, 18
    goto/16 :L500
  :L464
    const-string v0, "bb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L465
    goto/16 :L500
  :L465
    const/16 v1, 17
    goto/16 :L500
  :L466
    const-string v0, "ba"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L467
    goto/16 :L500
  :L467
    const/16 v1, 16
    goto/16 :L500
  :L468
    const-string v0, "az"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L469
    goto/16 :L500
  :L469
    const/16 v1, 15
    goto/16 :L500
  :L470
    const-string v0, "ax"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L471
    goto/16 :L500
  :L471
    const/16 v1, 14
    goto/16 :L500
  :L472
    const-string v0, "aw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L473
    goto/16 :L500
  :L473
    const/16 v1, 13
    goto/16 :L500
  :L474
    const-string v0, "au"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L475
    goto/16 :L500
  :L475
    const/16 v1, 12
    goto/16 :L500
  :L476
    const-string v0, "at"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L477
    goto/16 :L500
  :L477
    const/16 v1, 11
    goto/16 :L500
  :L478
    const-string v0, "as"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L479
    goto/16 :L500
  :L479
    const/16 v1, 10
    goto/16 :L500
  :L480
    const-string v0, "ar"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L481
    goto/16 :L500
  :L481
    const/16 v1, 9
    goto/16 :L500
  :L482
    const-string v0, "aq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L483
    goto/16 :L500
  :L483
    const/16 v1, 8
    goto/16 :L500
  :L484
    const-string v0, "ao"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L485
    goto :L500
  :L485
    const/4 v1, 7
    goto :L500
  :L486
    const-string v0, "am"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L487
    goto :L500
  :L487
    const/4 v1, 6
    goto :L500
  :L488
    const-string v0, "al"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L489
    goto :L500
  :L489
    const/4 v1, 5
    goto :L500
  :L490
    const-string v0, "ai"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L491
    goto :L500
  :L491
    const/4 v1, 4
    goto :L500
  :L492
    const-string v0, "ag"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L493
    goto :L500
  :L493
    const/4 v1, 3
    goto :L500
  :L494
    const-string v0, "af"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L495
    goto :L500
  :L495
    const/4 v1, 2
    goto :L500
  :L496
    const-string v0, "ae"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L497
    goto :L500
  :L497
    const/4 v1, 1
    goto :L500
  :L498
    const-string v0, "ad"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L499
    goto :L500
  :L499
    const/4 v1, 0
  :L500
    packed-switch v1, :L752
  .line 1402
    const-string p0, " "
    return-object p0
  :L501
  .line 1400
    const-string/jumbo p0, "\ud83c\uddff\ud83c\uddfc"
    return-object p0
  :L502
  .line 1398
    const-string/jumbo p0, "\ud83c\uddff\ud83c\uddf2"
    return-object p0
  :L503
  .line 1396
    const-string/jumbo p0, "\ud83c\uddff\ud83c\udde6"
    return-object p0
  :L504
  .line 1394
    const-string/jumbo p0, "\ud83c\uddfe\ud83c\uddf9"
    return-object p0
  :L505
  .line 1392
    const-string/jumbo p0, "\ud83c\uddfe\ud83c\uddea"
    return-object p0
  :L506
  .line 1390
    const-string/jumbo p0, "\ud83c\uddfd\ud83c\uddf0"
    return-object p0
  :L507
  .line 1388
    const-string/jumbo p0, "\ud83c\uddfc\ud83c\uddf8"
    return-object p0
  :L508
  .line 1386
    const-string/jumbo p0, "\ud83c\uddfc\ud83c\uddeb"
    return-object p0
  :L509
  .line 1384
    const-string/jumbo p0, "\ud83c\uddfb\ud83c\uddfa"
    return-object p0
  :L510
  .line 1382
    const-string/jumbo p0, "\ud83c\uddfb\ud83c\uddf3"
    return-object p0
  :L511
  .line 1380
    const-string/jumbo p0, "\ud83c\uddfb\ud83c\uddee"
    return-object p0
  :L512
  .line 1378
    const-string/jumbo p0, "\ud83c\uddfb\ud83c\uddec"
    return-object p0
  :L513
  .line 1376
    const-string/jumbo p0, "\ud83c\uddfb\ud83c\uddea"
    return-object p0
  :L514
  .line 1374
    const-string/jumbo p0, "\ud83c\uddfb\ud83c\udde8"
    return-object p0
  :L515
  .line 1372
    const-string/jumbo p0, "\ud83c\uddfb\ud83c\udde6"
    return-object p0
  :L516
  .line 1370
    const-string/jumbo p0, "\ud83c\uddfa\ud83c\uddff"
    return-object p0
  :L517
  .line 1368
    const-string/jumbo p0, "\ud83c\uddfa\ud83c\uddfe"
    return-object p0
  :L518
  .line 1366
    const-string/jumbo p0, "\ud83c\uddfa\ud83c\uddf8"
    return-object p0
  :L519
  .line 1364
    const-string/jumbo p0, "\ud83c\uddfa\ud83c\uddf2"
    return-object p0
  :L520
  .line 1362
    const-string/jumbo p0, "\ud83c\uddfa\ud83c\uddec"
    return-object p0
  :L521
  .line 1360
    const-string/jumbo p0, "\ud83c\uddfa\ud83c\udde6"
    return-object p0
  :L522
  .line 1358
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddff"
    return-object p0
  :L523
  .line 1356
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddfc"
    return-object p0
  :L524
  .line 1354
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddfb"
    return-object p0
  :L525
  .line 1352
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddf9"
    return-object p0
  :L526
  .line 1350
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddf7"
    return-object p0
  :L527
  .line 1348
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddf4"
    return-object p0
  :L528
  .line 1346
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddf3"
    return-object p0
  :L529
  .line 1344
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddf2"
    return-object p0
  :L530
  .line 1342
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddf1"
    return-object p0
  :L531
  .line 1340
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddf0"
    return-object p0
  :L532
  .line 1338
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddef"
    return-object p0
  :L533
  .line 1336
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\udded"
    return-object p0
  :L534
  .line 1334
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddec"
    return-object p0
  :L535
  .line 1332
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\uddeb"
    return-object p0
  :L536
  .line 1330
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\udde9"
    return-object p0
  :L537
  .line 1328
    const-string/jumbo p0, "\ud83c\uddf9\ud83c\udde8"
    return-object p0
  :L538
  .line 1326
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddff"
    return-object p0
  :L539
  .line 1324
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddfe"
    return-object p0
  :L540
  .line 1322
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddfd"
    return-object p0
  :L541
  .line 1320
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddfb"
    return-object p0
  :L542
  .line 1318
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf9"
    return-object p0
  :L543
  .line 1316
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf8"
    return-object p0
  :L544
  .line 1314
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf7"
    return-object p0
  :L545
  .line 1312
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf4"
    return-object p0
  :L546
  .line 1310
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf3"
    return-object p0
  :L547
  .line 1308
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf2"
    return-object p0
  :L548
  .line 1306
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf1"
    return-object p0
  :L549
  .line 1304
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddf0"
    return-object p0
  :L550
  .line 1302
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddef"
    return-object p0
  :L551
  .line 1300
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddee"
    return-object p0
  :L552
  .line 1298
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\udded"
    return-object p0
  :L553
  .line 1296
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddec"
    return-object p0
  :L554
  .line 1294
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\uddea"
    return-object p0
  :L555
  .line 1292
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\udde9"
    return-object p0
  :L556
  .line 1290
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\udde8"
    return-object p0
  :L557
  .line 1288
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\udde7"
    return-object p0
  :L558
  .line 1286
    const-string/jumbo p0, "\ud83c\uddf8\ud83c\udde6"
    return-object p0
  :L559
  .line 1284
    const-string/jumbo p0, "\ud83c\uddf7\ud83c\uddfc"
    return-object p0
  :L560
  .line 1282
    const-string/jumbo p0, "\ud83c\uddf7\ud83c\uddfa"
    return-object p0
  :L561
  .line 1280
    const-string/jumbo p0, "\ud83c\uddf7\ud83c\uddf8"
    return-object p0
  :L562
  .line 1278
    const-string/jumbo p0, "\ud83c\uddf7\ud83c\uddf4"
    return-object p0
  :L563
  .line 1276
    const-string/jumbo p0, "\ud83c\uddf7\ud83c\uddea"
    return-object p0
  :L564
  .line 1274
    const-string/jumbo p0, "\ud83c\uddf6\ud83c\udde6"
    return-object p0
  :L565
  .line 1272
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddfe"
    return-object p0
  :L566
  .line 1270
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddfc"
    return-object p0
  :L567
  .line 1268
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddf9"
    return-object p0
  :L568
  .line 1266
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddf8"
    return-object p0
  :L569
  .line 1264
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddf7"
    return-object p0
  :L570
  .line 1262
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddf3"
    return-object p0
  :L571
  .line 1260
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddf2"
    return-object p0
  :L572
  .line 1258
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddf1"
    return-object p0
  :L573
  .line 1256
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddf0"
    return-object p0
  :L574
  .line 1254
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\udded"
    return-object p0
  :L575
  .line 1252
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddec"
    return-object p0
  :L576
  .line 1250
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddeb"
    return-object p0
  :L577
  .line 1248
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\uddea"
    return-object p0
  :L578
  .line 1246
    const-string/jumbo p0, "\ud83c\uddf5\ud83c\udde6"
    return-object p0
  :L579
  .line 1244
    const-string/jumbo p0, "\ud83c\uddf4\ud83c\uddf2"
    return-object p0
  :L580
  .line 1242
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddff"
    return-object p0
  :L581
  .line 1240
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddfa"
    return-object p0
  :L582
  .line 1238
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddf7"
    return-object p0
  :L583
  .line 1236
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddf5"
    return-object p0
  :L584
  .line 1234
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddf4"
    return-object p0
  :L585
  .line 1232
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddf1"
    return-object p0
  :L586
  .line 1230
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddee"
    return-object p0
  :L587
  .line 1228
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddec"
    return-object p0
  :L588
  .line 1226
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddeb"
    return-object p0
  :L589
  .line 1224
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\uddea"
    return-object p0
  :L590
  .line 1222
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\udde8"
    return-object p0
  :L591
  .line 1220
    const-string/jumbo p0, "\ud83c\uddf3\ud83c\udde6"
    return-object p0
  :L592
  .line 1218
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddff"
    return-object p0
  :L593
  .line 1216
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddfe"
    return-object p0
  :L594
  .line 1214
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddfd"
    return-object p0
  :L595
  .line 1212
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddfc"
    return-object p0
  :L596
  .line 1210
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddfb"
    return-object p0
  :L597
  .line 1208
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddfa"
    return-object p0
  :L598
  .line 1206
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf9"
    return-object p0
  :L599
  .line 1204
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf8"
    return-object p0
  :L600
  .line 1202
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf7"
    return-object p0
  :L601
  .line 1200
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf6"
    return-object p0
  :L602
  .line 1198
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf5"
    return-object p0
  :L603
  .line 1196
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf4"
    return-object p0
  :L604
  .line 1194
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf3"
    return-object p0
  :L605
  .line 1192
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf2"
    return-object p0
  :L606
  .line 1190
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf1"
    return-object p0
  :L607
  .line 1188
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddf0"
    return-object p0
  :L608
  .line 1186
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\udded"
    return-object p0
  :L609
  .line 1184
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddec"
    return-object p0
  :L610
  .line 1182
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddeb"
    return-object p0
  :L611
  .line 1180
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\uddea"
    return-object p0
  :L612
  .line 1178
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\udde9"
    return-object p0
  :L613
  .line 1176
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\udde8"
    return-object p0
  :L614
  .line 1174
    const-string/jumbo p0, "\ud83c\uddf2\ud83c\udde6"
    return-object p0
  :L615
  .line 1172
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddfe"
    return-object p0
  :L616
  .line 1170
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddfb"
    return-object p0
  :L617
  .line 1168
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddfa"
    return-object p0
  :L618
  .line 1166
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddf9"
    return-object p0
  :L619
  .line 1164
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddf8"
    return-object p0
  :L620
  .line 1162
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddf7"
    return-object p0
  :L621
  .line 1160
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddf0"
    return-object p0
  :L622
  .line 1158
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\uddee"
    return-object p0
  :L623
  .line 1156
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\udde8"
    return-object p0
  :L624
  .line 1154
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\udde7"
    return-object p0
  :L625
  .line 1152
    const-string/jumbo p0, "\ud83c\uddf1\ud83c\udde6"
    return-object p0
  :L626
  .line 1150
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddff"
    return-object p0
  :L627
  .line 1148
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddfe"
    return-object p0
  :L628
  .line 1146
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddfc"
    return-object p0
  :L629
  .line 1144
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddf7"
    return-object p0
  :L630
  .line 1142
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddf5"
    return-object p0
  :L631
  .line 1140
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddf3"
    return-object p0
  :L632
  .line 1138
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddf2"
    return-object p0
  :L633
  .line 1136
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddee"
    return-object p0
  :L634
  .line 1134
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\udded"
    return-object p0
  :L635
  .line 1132
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddec"
    return-object p0
  :L636
  .line 1130
    const-string/jumbo p0, "\ud83c\uddf0\ud83c\uddea"
    return-object p0
  :L637
  .line 1128
    const-string/jumbo p0, "\ud83c\uddef\ud83c\uddf5"
    return-object p0
  :L638
  .line 1126
    const-string/jumbo p0, "\ud83c\uddef\ud83c\uddf4"
    return-object p0
  :L639
  .line 1124
    const-string/jumbo p0, "\ud83c\uddef\ud83c\uddf2"
    return-object p0
  :L640
  .line 1122
    const-string/jumbo p0, "\ud83c\uddef\ud83c\uddea"
    return-object p0
  :L641
  .line 1120
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf9"
    return-object p0
  :L642
  .line 1118
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf8"
    return-object p0
  :L643
  .line 1116
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf7"
    return-object p0
  :L644
  .line 1114
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf6"
    return-object p0
  :L645
  .line 1112
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf4"
    return-object p0
  :L646
  .line 1110
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf3"
    return-object p0
  :L647
  .line 1108
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf2"
    return-object p0
  :L648
  .line 1106
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddf1"
    return-object p0
  :L649
  .line 1104
    const-string/jumbo p0, "\ud83c\uddee\ud83c\uddea"
    return-object p0
  :L650
  .line 1102
    const-string/jumbo p0, "\ud83c\uddee\ud83c\udde9"
    return-object p0
  :L651
  .line 1100
    const-string/jumbo p0, "\ud83c\udded\ud83c\uddfa"
    return-object p0
  :L652
  .line 1098
    const-string/jumbo p0, "\ud83c\udded\ud83c\uddf9"
    return-object p0
  :L653
  .line 1096
    const-string/jumbo p0, "\ud83c\udded\ud83c\uddf7"
    return-object p0
  :L654
  .line 1094
    const-string/jumbo p0, "\ud83c\udded\ud83c\uddf3"
    return-object p0
  :L655
  .line 1092
    const-string/jumbo p0, "\ud83c\udded\ud83c\uddf2"
    return-object p0
  :L656
  .line 1090
    const-string/jumbo p0, "\ud83c\udded\ud83c\uddf0"
    return-object p0
  :L657
  .line 1088
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddfe"
    return-object p0
  :L658
  .line 1086
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddfc"
    return-object p0
  :L659
  .line 1084
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddfa"
    return-object p0
  :L660
  .line 1082
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf9"
    return-object p0
  :L661
  .line 1080
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf8"
    return-object p0
  :L662
  .line 1078
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf7"
    return-object p0
  :L663
  .line 1076
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf6"
    return-object p0
  :L664
  .line 1074
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf5"
    return-object p0
  :L665
  .line 1072
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf3"
    return-object p0
  :L666
  .line 1070
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf2"
    return-object p0
  :L667
  .line 1068
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddf1"
    return-object p0
  :L668
  .line 1066
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddee"
    return-object p0
  :L669
  .line 1064
    const-string/jumbo p0, "\ud83c\uddec\ud83c\udded"
    return-object p0
  :L670
  .line 1062
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddec"
    return-object p0
  :L671
  .line 1060
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddeb"
    return-object p0
  :L672
  .line 1058
    const-string/jumbo p0, "\ud83c\uddec\ud83c\uddea"
    return-object p0
  :L673
  .line 1056
    const-string/jumbo p0, "\ud83c\uddec\ud83c\udde9"
    return-object p0
  :L674
  .line 1054
    const-string/jumbo p0, "\ud83c\uddec\ud83c\udde7"
    return-object p0
  :L675
  .line 1052
    const-string/jumbo p0, "\ud83c\uddec\ud83c\udde6"
    return-object p0
  :L676
  .line 1050
    const-string/jumbo p0, "\ud83c\uddeb\ud83c\uddf7"
    return-object p0
  :L677
  .line 1048
    const-string/jumbo p0, "\ud83c\uddeb\ud83c\uddf4"
    return-object p0
  :L678
  .line 1046
    const-string/jumbo p0, "\ud83c\uddeb\ud83c\uddf2"
    return-object p0
  :L679
  .line 1044
    const-string/jumbo p0, "\ud83c\uddeb\ud83c\uddf0"
    return-object p0
  :L680
  .line 1042
    const-string/jumbo p0, "\ud83c\uddeb\ud83c\uddef"
    return-object p0
  :L681
  .line 1040
    const-string/jumbo p0, "\ud83c\uddeb\ud83c\uddee"
    return-object p0
  :L682
  .line 1038
    const-string/jumbo p0, "\ud83c\uddea\ud83c\uddf9"
    return-object p0
  :L683
  .line 1036
    const-string/jumbo p0, "\ud83c\uddea\ud83c\uddf8"
    return-object p0
  :L684
  .line 1034
    const-string/jumbo p0, "\ud83c\uddea\ud83c\uddf7"
    return-object p0
  :L685
  .line 1032
    const-string/jumbo p0, "\ud83c\uddea\ud83c\udded"
    return-object p0
  :L686
  .line 1030
    const-string/jumbo p0, "\ud83c\uddea\ud83c\uddec"
    return-object p0
  :L687
  .line 1028
    const-string/jumbo p0, "\ud83c\uddea\ud83c\uddea"
    return-object p0
  :L688
  .line 1026
    const-string/jumbo p0, "\ud83c\uddea\ud83c\udde8"
    return-object p0
  :L689
  .line 1024
    const-string/jumbo p0, "\ud83c\udde9\ud83c\uddff"
    return-object p0
  :L690
  .line 1022
    const-string/jumbo p0, "\ud83c\udde9\ud83c\uddf4"
    return-object p0
  :L691
  .line 1020
    const-string/jumbo p0, "\ud83c\udde9\ud83c\uddf2"
    return-object p0
  :L692
  .line 1018
    const-string/jumbo p0, "\ud83c\udde9\ud83c\uddf0"
    return-object p0
  :L693
  .line 1016
    const-string/jumbo p0, "\ud83c\udde9\ud83c\uddef"
    return-object p0
  :L694
  .line 1014
    const-string/jumbo p0, "\ud83c\udde9\ud83c\uddea"
    return-object p0
  :L695
  .line 1012
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddff"
    return-object p0
  :L696
  .line 1010
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddfe"
    return-object p0
  :L697
  .line 1008
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddfd"
    return-object p0
  :L698
  .line 1006
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddfc"
    return-object p0
  :L699
  .line 1004
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddfb"
    return-object p0
  :L700
  .line 1002
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddfa"
    return-object p0
  :L701
  .line 1000
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddf7"
    return-object p0
  :L702
  .line 998
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddf4"
    return-object p0
  :L703
  .line 996
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddf3"
    return-object p0
  :L704
  .line 994
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddf2"
    return-object p0
  :L705
  .line 992
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddf1"
    return-object p0
  :L706
  .line 990
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddf0"
    return-object p0
  :L707
  .line 988
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddee"
    return-object p0
  :L708
  .line 986
    const-string/jumbo p0, "\ud83c\udde8\ud83c\udded"
    return-object p0
  :L709
  .line 984
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddec"
    return-object p0
  :L710
  .line 982
    const-string/jumbo p0, "\ud83c\udde8\ud83c\uddeb"
    return-object p0
  :L711
  .line 980
    const-string/jumbo p0, "\ud83c\udde8\ud83c\udde9"
    return-object p0
  :L712
  .line 978
    const-string/jumbo p0, "\ud83c\udde8\ud83c\udde8"
    return-object p0
  :L713
  .line 976
    const-string/jumbo p0, "\ud83c\udde8\ud83c\udde6"
    return-object p0
  :L714
  .line 974
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddff"
    return-object p0
  :L715
  .line 972
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddfe"
    return-object p0
  :L716
  .line 970
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddfc"
    return-object p0
  :L717
  .line 968
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddfb"
    return-object p0
  :L718
  .line 966
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf9"
    return-object p0
  :L719
  .line 964
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf8"
    return-object p0
  :L720
  .line 962
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf7"
    return-object p0
  :L721
  .line 960
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf6"
    return-object p0
  :L722
  .line 958
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf4"
    return-object p0
  :L723
  .line 956
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf3"
    return-object p0
  :L724
  .line 954
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf2"
    return-object p0
  :L725
  .line 952
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddf1"
    return-object p0
  :L726
  .line 950
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddef"
    return-object p0
  :L727
  .line 948
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddee"
    return-object p0
  :L728
  .line 946
    const-string/jumbo p0, "\ud83c\udde7\ud83c\udded"
    return-object p0
  :L729
  .line 944
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddec"
    return-object p0
  :L730
  .line 942
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddeb"
    return-object p0
  :L731
  .line 940
    const-string/jumbo p0, "\ud83c\udde7\ud83c\uddea"
    return-object p0
  :L732
  .line 938
    const-string/jumbo p0, "\ud83c\udde7\ud83c\udde9"
    return-object p0
  :L733
  .line 936
    const-string/jumbo p0, "\ud83c\udde7\ud83c\udde7"
    return-object p0
  :L734
  .line 934
    const-string/jumbo p0, "\ud83c\udde7\ud83c\udde6"
    return-object p0
  :L735
  .line 932
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddff"
    return-object p0
  :L736
  .line 930
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddfd"
    return-object p0
  :L737
  .line 928
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddfc"
    return-object p0
  :L738
  .line 926
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddfa"
    return-object p0
  :L739
  .line 924
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddf9"
    return-object p0
  :L740
  .line 922
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddf8"
    return-object p0
  :L741
  .line 920
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddf7"
    return-object p0
  :L742
  .line 918
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddf6"
    return-object p0
  :L743
  .line 916
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddf4"
    return-object p0
  :L744
  .line 914
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddf2"
    return-object p0
  :L745
  .line 912
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddf1"
    return-object p0
  :L746
  .line 910
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddee"
    return-object p0
  :L747
  .line 908
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddec"
    return-object p0
  :L748
  .line 906
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddeb"
    return-object p0
  :L749
  .line 904
    const-string/jumbo p0, "\ud83c\udde6\ud83c\uddea"
    return-object p0
  :L750
  .line 902
    const-string/jumbo p0, "\ud83c\udde6\ud83c\udde9"
    return-object p0
  :L751
  .sparse-switch
    3107 -> :L498
    3108 -> :L496
    3109 -> :L494
    3110 -> :L492
    3112 -> :L490
    3115 -> :L488
    3116 -> :L486
    3118 -> :L484
    3120 -> :L482
    3121 -> :L480
    3122 -> :L478
    3123 -> :L476
    3124 -> :L474
    3126 -> :L472
    3127 -> :L470
    3129 -> :L468
    3135 -> :L466
    3136 -> :L464
    3138 -> :L462
    3139 -> :L460
    3140 -> :L458
    3141 -> :L456
    3142 -> :L454
    3143 -> :L452
    3144 -> :L450
    3146 -> :L448
    3147 -> :L446
    3148 -> :L444
    3149 -> :L442
    3151 -> :L440
    3152 -> :L438
    3153 -> :L436
    3154 -> :L434
    3156 -> :L432
    3157 -> :L430
    3159 -> :L428
    3160 -> :L426
    3166 -> :L424
    3168 -> :L422
    3169 -> :L420
    3171 -> :L418
    3172 -> :L416
    3173 -> :L414
    3174 -> :L412
    3176 -> :L410
    3177 -> :L408
    3178 -> :L406
    3179 -> :L404
    3180 -> :L402
    3183 -> :L400
    3186 -> :L398
    3187 -> :L396
    3188 -> :L394
    3189 -> :L392
    3190 -> :L390
    3191 -> :L388
    3201 -> :L386
    3206 -> :L384
    3207 -> :L382
    3209 -> :L380
    3211 -> :L378
    3222 -> :L376
    3230 -> :L374
    3232 -> :L372
    3234 -> :L370
    3235 -> :L368
    3245 -> :L366
    3246 -> :L364
    3247 -> :L362
    3267 -> :L360
    3268 -> :L358
    3269 -> :L356
    3271 -> :L354
    3273 -> :L352
    3276 -> :L350
    3290 -> :L348
    3291 -> :L346
    3293 -> :L344
    3294 -> :L342
    3295 -> :L340
    3296 -> :L338
    3297 -> :L336
    3298 -> :L334
    3301 -> :L332
    3302 -> :L330
    3303 -> :L328
    3305 -> :L326
    3306 -> :L324
    3307 -> :L322
    3308 -> :L320
    3309 -> :L318
    3310 -> :L316
    3312 -> :L314
    3314 -> :L312
    3331 -> :L310
    3333 -> :L308
    3334 -> :L306
    3338 -> :L304
    3340 -> :L302
    3341 -> :L300
    3355 -> :L298
    3356 -> :L296
    3363 -> :L294
    3364 -> :L292
    3365 -> :L290
    3366 -> :L288
    3368 -> :L286
    3369 -> :L284
    3370 -> :L282
    3371 -> :L280
    3387 -> :L278
    3395 -> :L276
    3397 -> :L274
    3398 -> :L272
    3418 -> :L270
    3420 -> :L268
    3421 -> :L266
    3422 -> :L264
    3426 -> :L262
    3427 -> :L260
    3429 -> :L258
    3431 -> :L256
    3436 -> :L254
    3438 -> :L252
    3439 -> :L250
    3445 -> :L248
    3446 -> :L246
    3447 -> :L244
    3453 -> :L242
    3455 -> :L240
    3462 -> :L238
    3463 -> :L236
    3464 -> :L234
    3465 -> :L232
    3466 -> :L230
    3469 -> :L228
    3476 -> :L226
    3478 -> :L224
    3479 -> :L222
    3480 -> :L220
    3481 -> :L218
    3482 -> :L216
    3483 -> :L214
    3486 -> :L212
    3487 -> :L210
    3488 -> :L208
    3489 -> :L206
    3490 -> :L204
    3491 -> :L202
    3492 -> :L200
    3493 -> :L198
    3494 -> :L196
    3495 -> :L194
    3496 -> :L192
    3497 -> :L190
    3498 -> :L188
    3499 -> :L186
    3500 -> :L184
    3501 -> :L182
    3507 -> :L180
    3509 -> :L178
    3511 -> :L176
    3512 -> :L174
    3513 -> :L172
    3515 -> :L170
    3518 -> :L168
    3521 -> :L166
    3522 -> :L164
    3524 -> :L162
    3527 -> :L160
    3532 -> :L158
    3550 -> :L156
    3569 -> :L154
    3573 -> :L152
    3574 -> :L150
    3575 -> :L148
    3576 -> :L146
    3579 -> :L144
    3580 -> :L142
    3581 -> :L140
    3582 -> :L138
    3586 -> :L136
    3587 -> :L134
    3588 -> :L132
    3591 -> :L130
    3593 -> :L128
    3600 -> :L126
    3635 -> :L124
    3645 -> :L122
    3649 -> :L120
    3651 -> :L118
    3653 -> :L116
    3662 -> :L114
    3663 -> :L112
    3664 -> :L110
    3665 -> :L108
    3666 -> :L106
    3668 -> :L104
    3669 -> :L102
    3670 -> :L100
    3671 -> :L98
    3672 -> :L96
    3673 -> :L94
    3674 -> :L92
    3675 -> :L90
    3676 -> :L88
    3679 -> :L86
    3680 -> :L84
    3681 -> :L82
    3683 -> :L80
    3685 -> :L78
    3686 -> :L76
    3687 -> :L74
    3695 -> :L72
    3696 -> :L70
    3698 -> :L68
    3699 -> :L66
    3700 -> :L64
    3702 -> :L62
    3703 -> :L60
    3704 -> :L58
    3705 -> :L56
    3706 -> :L54
    3707 -> :L52
    3710 -> :L50
    3712 -> :L48
    3714 -> :L46
    3715 -> :L44
    3718 -> :L42
    3724 -> :L40
    3730 -> :L38
    3736 -> :L36
    3742 -> :L34
    3748 -> :L32
    3749 -> :L30
    3755 -> :L28
    3757 -> :L26
    3759 -> :L24
    3761 -> :L22
    3763 -> :L20
    3768 -> :L18
    3775 -> :L16
    3791 -> :L14
    3804 -> :L12
    3827 -> :L10
    3852 -> :L8
    3867 -> :L6
    3879 -> :L4
    3891 -> :L2
    3901 -> :L0
  .end sparse-switch
  :L752
  .packed-switch 0
    :L750
    :L749
    :L748
    :L747
    :L746
    :L745
    :L744
    :L743
    :L742
    :L741
    :L740
    :L739
    :L738
    :L737
    :L736
    :L735
    :L734
    :L733
    :L732
    :L731
    :L730
    :L729
    :L728
    :L727
    :L726
    :L725
    :L724
    :L723
    :L722
    :L721
    :L720
    :L719
    :L718
    :L717
    :L716
    :L715
    :L714
    :L713
    :L712
    :L711
    :L710
    :L709
    :L708
    :L707
    :L706
    :L705
    :L704
    :L703
    :L702
    :L701
    :L700
    :L699
    :L698
    :L697
    :L696
    :L695
    :L694
    :L693
    :L692
    :L691
    :L690
    :L689
    :L688
    :L687
    :L686
    :L685
    :L684
    :L683
    :L682
    :L681
    :L680
    :L679
    :L678
    :L677
    :L676
    :L675
    :L674
    :L673
    :L672
    :L671
    :L670
    :L669
    :L668
    :L667
    :L666
    :L665
    :L664
    :L663
    :L662
    :L661
    :L660
    :L659
    :L658
    :L657
    :L656
    :L655
    :L654
    :L653
    :L652
    :L651
    :L650
    :L649
    :L648
    :L647
    :L646
    :L645
    :L644
    :L643
    :L642
    :L641
    :L640
    :L639
    :L638
    :L637
    :L636
    :L635
    :L634
    :L633
    :L632
    :L631
    :L630
    :L629
    :L628
    :L627
    :L626
    :L625
    :L624
    :L623
    :L622
    :L621
    :L620
    :L619
    :L618
    :L617
    :L616
    :L615
    :L614
    :L613
    :L612
    :L611
    :L610
    :L609
    :L608
    :L607
    :L606
    :L605
    :L604
    :L603
    :L602
    :L601
    :L600
    :L599
    :L598
    :L597
    :L596
    :L595
    :L594
    :L593
    :L592
    :L591
    :L590
    :L589
    :L588
    :L587
    :L586
    :L585
    :L584
    :L583
    :L582
    :L581
    :L580
    :L579
    :L578
    :L577
    :L576
    :L575
    :L574
    :L573
    :L572
    :L571
    :L570
    :L569
    :L568
    :L567
    :L566
    :L565
    :L564
    :L563
    :L562
    :L561
    :L560
    :L559
    :L558
    :L557
    :L556
    :L555
    :L554
    :L553
    :L552
    :L551
    :L550
    :L549
    :L548
    :L547
    :L546
    :L545
    :L544
    :L543
    :L542
    :L541
    :L540
    :L539
    :L538
    :L537
    :L536
    :L535
    :L534
    :L533
    :L532
    :L531
    :L530
    :L529
    :L528
    :L527
    :L526
    :L525
    :L524
    :L523
    :L522
    :L521
    :L520
    :L519
    :L518
    :L517
    :L516
    :L515
    :L514
    :L513
    :L512
    :L511
    :L510
    :L509
    :L508
    :L507
    :L506
    :L505
    :L504
    :L503
    :L502
    :L501
  .end packed-switch
.end method

.method static getFlagMasterResID(Lcom/hbb20/CCPCountry;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "CCPCountry"
    }
  .end annotation
  .registers 3
  .line 400
    invoke-virtual { p0 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    const/4 v1, -1
    sparse-switch v0, :L727
    goto/16 :L484
  :L0
    const-string/jumbo v0, "zw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L1
    goto/16 :L484
  :L1
    const/16 v1, 241
    goto/16 :L484
  :L2
    const-string/jumbo v0, "zm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L3
    goto/16 :L484
  :L3
    const/16 v1, 240
    goto/16 :L484
  :L4
    const-string/jumbo v0, "za"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L5
    goto/16 :L484
  :L5
    const/16 v1, 239
    goto/16 :L484
  :L6
    const-string/jumbo v0, "yt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L7
    goto/16 :L484
  :L7
    const/16 v1, 238
    goto/16 :L484
  :L8
    const-string/jumbo v0, "ye"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L9
    goto/16 :L484
  :L9
    const/16 v1, 237
    goto/16 :L484
  :L10
    const-string/jumbo v0, "xk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L11
    goto/16 :L484
  :L11
    const/16 v1, 236
    goto/16 :L484
  :L12
    const-string/jumbo v0, "ws"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L13
    goto/16 :L484
  :L13
    const/16 v1, 235
    goto/16 :L484
  :L14
    const-string/jumbo v0, "wf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L15
    goto/16 :L484
  :L15
    const/16 v1, 234
    goto/16 :L484
  :L16
    const-string/jumbo v0, "vu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L17
    goto/16 :L484
  :L17
    const/16 v1, 233
    goto/16 :L484
  :L18
    const-string/jumbo v0, "vn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L19
    goto/16 :L484
  :L19
    const/16 v1, 232
    goto/16 :L484
  :L20
    const-string/jumbo v0, "vi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L21
    goto/16 :L484
  :L21
    const/16 v1, 231
    goto/16 :L484
  :L22
    const-string/jumbo v0, "vg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L23
    goto/16 :L484
  :L23
    const/16 v1, 230
    goto/16 :L484
  :L24
    const-string/jumbo v0, "ve"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L25
    goto/16 :L484
  :L25
    const/16 v1, 229
    goto/16 :L484
  :L26
    const-string/jumbo v0, "vc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L27
    goto/16 :L484
  :L27
    const/16 v1, 228
    goto/16 :L484
  :L28
    const-string/jumbo v0, "va"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L29
    goto/16 :L484
  :L29
    const/16 v1, 227
    goto/16 :L484
  :L30
    const-string/jumbo v0, "uz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L31
    goto/16 :L484
  :L31
    const/16 v1, 226
    goto/16 :L484
  :L32
    const-string/jumbo v0, "uy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L33
    goto/16 :L484
  :L33
    const/16 v1, 225
    goto/16 :L484
  :L34
    const-string/jumbo v0, "us"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L35
    goto/16 :L484
  :L35
    const/16 v1, 224
    goto/16 :L484
  :L36
    const-string/jumbo v0, "ug"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L37
    goto/16 :L484
  :L37
    const/16 v1, 223
    goto/16 :L484
  :L38
    const-string/jumbo v0, "ua"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L39
    goto/16 :L484
  :L39
    const/16 v1, 222
    goto/16 :L484
  :L40
    const-string/jumbo v0, "tz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L41
    goto/16 :L484
  :L41
    const/16 v1, 221
    goto/16 :L484
  :L42
    const-string/jumbo v0, "tw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L43
    goto/16 :L484
  :L43
    const/16 v1, 220
    goto/16 :L484
  :L44
    const-string/jumbo v0, "tv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L45
    goto/16 :L484
  :L45
    const/16 v1, 219
    goto/16 :L484
  :L46
    const-string/jumbo v0, "tt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L47
    goto/16 :L484
  :L47
    const/16 v1, 218
    goto/16 :L484
  :L48
    const-string/jumbo v0, "tr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L49
    goto/16 :L484
  :L49
    const/16 v1, 217
    goto/16 :L484
  :L50
    const-string/jumbo v0, "to"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L51
    goto/16 :L484
  :L51
    const/16 v1, 216
    goto/16 :L484
  :L52
    const-string/jumbo v0, "tn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L53
    goto/16 :L484
  :L53
    const/16 v1, 215
    goto/16 :L484
  :L54
    const-string/jumbo v0, "tm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L55
    goto/16 :L484
  :L55
    const/16 v1, 214
    goto/16 :L484
  :L56
    const-string/jumbo v0, "tl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L57
    goto/16 :L484
  :L57
    const/16 v1, 213
    goto/16 :L484
  :L58
    const-string/jumbo v0, "tk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L59
    goto/16 :L484
  :L59
    const/16 v1, 212
    goto/16 :L484
  :L60
    const-string/jumbo v0, "tj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L61
    goto/16 :L484
  :L61
    const/16 v1, 211
    goto/16 :L484
  :L62
    const-string/jumbo v0, "th"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L63
    goto/16 :L484
  :L63
    const/16 v1, 210
    goto/16 :L484
  :L64
    const-string/jumbo v0, "tg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L65
    goto/16 :L484
  :L65
    const/16 v1, 209
    goto/16 :L484
  :L66
    const-string v0, "td"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L67
    goto/16 :L484
  :L67
    const/16 v1, 208
    goto/16 :L484
  :L68
    const-string v0, "tc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L69
    goto/16 :L484
  :L69
    const/16 v1, 207
    goto/16 :L484
  :L70
    const-string v0, "sz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L71
    goto/16 :L484
  :L71
    const/16 v1, 206
    goto/16 :L484
  :L72
    const-string v0, "sy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L73
    goto/16 :L484
  :L73
    const/16 v1, 205
    goto/16 :L484
  :L74
    const-string v0, "sx"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L75
    goto/16 :L484
  :L75
    const/16 v1, 204
    goto/16 :L484
  :L76
    const-string v0, "sv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L77
    goto/16 :L484
  :L77
    const/16 v1, 203
    goto/16 :L484
  :L78
    const-string v0, "st"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L79
    goto/16 :L484
  :L79
    const/16 v1, 202
    goto/16 :L484
  :L80
    const-string v0, "ss"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L81
    goto/16 :L484
  :L81
    const/16 v1, 201
    goto/16 :L484
  :L82
    const-string v0, "sr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L83
    goto/16 :L484
  :L83
    const/16 v1, 200
    goto/16 :L484
  :L84
    const-string v0, "so"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L85
    goto/16 :L484
  :L85
    const/16 v1, 199
    goto/16 :L484
  :L86
    const-string v0, "sn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L87
    goto/16 :L484
  :L87
    const/16 v1, 198
    goto/16 :L484
  :L88
    const-string v0, "sm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L89
    goto/16 :L484
  :L89
    const/16 v1, 197
    goto/16 :L484
  :L90
    const-string v0, "sl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L91
    goto/16 :L484
  :L91
    const/16 v1, 196
    goto/16 :L484
  :L92
    const-string v0, "sk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L93
    goto/16 :L484
  :L93
    const/16 v1, 195
    goto/16 :L484
  :L94
    const-string v0, "si"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L95
    goto/16 :L484
  :L95
    const/16 v1, 194
    goto/16 :L484
  :L96
    const-string v0, "sh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L97
    goto/16 :L484
  :L97
    const/16 v1, 193
    goto/16 :L484
  :L98
    const-string v0, "sg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L99
    goto/16 :L484
  :L99
    const/16 v1, 192
    goto/16 :L484
  :L100
    const-string v0, "se"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L101
    goto/16 :L484
  :L101
    const/16 v1, 191
    goto/16 :L484
  :L102
    const-string v0, "sd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L103
    goto/16 :L484
  :L103
    const/16 v1, 190
    goto/16 :L484
  :L104
    const-string v0, "sc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L105
    goto/16 :L484
  :L105
    const/16 v1, 189
    goto/16 :L484
  :L106
    const-string v0, "sb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L107
    goto/16 :L484
  :L107
    const/16 v1, 188
    goto/16 :L484
  :L108
    const-string v0, "sa"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L109
    goto/16 :L484
  :L109
    const/16 v1, 187
    goto/16 :L484
  :L110
    const-string v0, "rw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L111
    goto/16 :L484
  :L111
    const/16 v1, 186
    goto/16 :L484
  :L112
    const-string v0, "ru"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L113
    goto/16 :L484
  :L113
    const/16 v1, 185
    goto/16 :L484
  :L114
    const-string v0, "rs"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L115
    goto/16 :L484
  :L115
    const/16 v1, 184
    goto/16 :L484
  :L116
    const-string v0, "ro"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L117
    goto/16 :L484
  :L117
    const/16 v1, 183
    goto/16 :L484
  :L118
    const-string v0, "re"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L119
    goto/16 :L484
  :L119
    const/16 v1, 182
    goto/16 :L484
  :L120
    const-string v0, "qa"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L121
    goto/16 :L484
  :L121
    const/16 v1, 181
    goto/16 :L484
  :L122
    const-string v0, "py"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L123
    goto/16 :L484
  :L123
    const/16 v1, 180
    goto/16 :L484
  :L124
    const-string v0, "pw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L125
    goto/16 :L484
  :L125
    const/16 v1, 179
    goto/16 :L484
  :L126
    const-string v0, "pt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L127
    goto/16 :L484
  :L127
    const/16 v1, 178
    goto/16 :L484
  :L128
    const-string v0, "ps"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L129
    goto/16 :L484
  :L129
    const/16 v1, 177
    goto/16 :L484
  :L130
    const-string v0, "pr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L131
    goto/16 :L484
  :L131
    const/16 v1, 176
    goto/16 :L484
  :L132
    const-string v0, "pn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L133
    goto/16 :L484
  :L133
    const/16 v1, 175
    goto/16 :L484
  :L134
    const-string v0, "pm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L135
    goto/16 :L484
  :L135
    const/16 v1, 174
    goto/16 :L484
  :L136
    const-string v0, "pl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L137
    goto/16 :L484
  :L137
    const/16 v1, 173
    goto/16 :L484
  :L138
    const-string v0, "pk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L139
    goto/16 :L484
  :L139
    const/16 v1, 172
    goto/16 :L484
  :L140
    const-string v0, "ph"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L141
    goto/16 :L484
  :L141
    const/16 v1, 171
    goto/16 :L484
  :L142
    const-string v0, "pg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L143
    goto/16 :L484
  :L143
    const/16 v1, 170
    goto/16 :L484
  :L144
    const-string v0, "pf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L145
    goto/16 :L484
  :L145
    const/16 v1, 169
    goto/16 :L484
  :L146
    const-string v0, "pe"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L147
    goto/16 :L484
  :L147
    const/16 v1, 168
    goto/16 :L484
  :L148
    const-string v0, "pa"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L149
    goto/16 :L484
  :L149
    const/16 v1, 167
    goto/16 :L484
  :L150
    const-string v0, "om"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L151
    goto/16 :L484
  :L151
    const/16 v1, 166
    goto/16 :L484
  :L152
    const-string v0, "nz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L153
    goto/16 :L484
  :L153
    const/16 v1, 165
    goto/16 :L484
  :L154
    const-string v0, "nu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L155
    goto/16 :L484
  :L155
    const/16 v1, 164
    goto/16 :L484
  :L156
    const-string v0, "nr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L157
    goto/16 :L484
  :L157
    const/16 v1, 163
    goto/16 :L484
  :L158
    const-string v0, "np"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L159
    goto/16 :L484
  :L159
    const/16 v1, 162
    goto/16 :L484
  :L160
    const-string v0, "no"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L161
    goto/16 :L484
  :L161
    const/16 v1, 161
    goto/16 :L484
  :L162
    const-string v0, "nl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L163
    goto/16 :L484
  :L163
    const/16 v1, 160
    goto/16 :L484
  :L164
    const-string v0, "ni"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L165
    goto/16 :L484
  :L165
    const/16 v1, 159
    goto/16 :L484
  :L166
    const-string v0, "ng"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L167
    goto/16 :L484
  :L167
    const/16 v1, 158
    goto/16 :L484
  :L168
    const-string v0, "nf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L169
    goto/16 :L484
  :L169
    const/16 v1, 157
    goto/16 :L484
  :L170
    const-string v0, "ne"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L171
    goto/16 :L484
  :L171
    const/16 v1, 156
    goto/16 :L484
  :L172
    const-string v0, "nc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L173
    goto/16 :L484
  :L173
    const/16 v1, 155
    goto/16 :L484
  :L174
    const-string v0, "na"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L175
    goto/16 :L484
  :L175
    const/16 v1, 154
    goto/16 :L484
  :L176
    const-string v0, "mz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L177
    goto/16 :L484
  :L177
    const/16 v1, 153
    goto/16 :L484
  :L178
    const-string v0, "my"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L179
    goto/16 :L484
  :L179
    const/16 v1, 152
    goto/16 :L484
  :L180
    const-string v0, "mx"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L181
    goto/16 :L484
  :L181
    const/16 v1, 151
    goto/16 :L484
  :L182
    const-string v0, "mw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L183
    goto/16 :L484
  :L183
    const/16 v1, 150
    goto/16 :L484
  :L184
    const-string v0, "mv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L185
    goto/16 :L484
  :L185
    const/16 v1, 149
    goto/16 :L484
  :L186
    const-string v0, "mu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L187
    goto/16 :L484
  :L187
    const/16 v1, 148
    goto/16 :L484
  :L188
    const-string v0, "mt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L189
    goto/16 :L484
  :L189
    const/16 v1, 147
    goto/16 :L484
  :L190
    const-string v0, "ms"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L191
    goto/16 :L484
  :L191
    const/16 v1, 146
    goto/16 :L484
  :L192
    const-string v0, "mr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L193
    goto/16 :L484
  :L193
    const/16 v1, 145
    goto/16 :L484
  :L194
    const-string v0, "mq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L195
    goto/16 :L484
  :L195
    const/16 v1, 144
    goto/16 :L484
  :L196
    const-string v0, "mp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L197
    goto/16 :L484
  :L197
    const/16 v1, 143
    goto/16 :L484
  :L198
    const-string v0, "mo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L199
    goto/16 :L484
  :L199
    const/16 v1, 142
    goto/16 :L484
  :L200
    const-string v0, "mn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L201
    goto/16 :L484
  :L201
    const/16 v1, 141
    goto/16 :L484
  :L202
    const-string v0, "mm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L203
    goto/16 :L484
  :L203
    const/16 v1, 140
    goto/16 :L484
  :L204
    const-string v0, "ml"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L205
    goto/16 :L484
  :L205
    const/16 v1, 139
    goto/16 :L484
  :L206
    const-string v0, "mk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L207
    goto/16 :L484
  :L207
    const/16 v1, 138
    goto/16 :L484
  :L208
    const-string v0, "mh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L209
    goto/16 :L484
  :L209
    const/16 v1, 137
    goto/16 :L484
  :L210
    const-string v0, "mg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L211
    goto/16 :L484
  :L211
    const/16 v1, 136
    goto/16 :L484
  :L212
    const-string v0, "mf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L213
    goto/16 :L484
  :L213
    const/16 v1, 135
    goto/16 :L484
  :L214
    const-string v0, "me"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L215
    goto/16 :L484
  :L215
    const/16 v1, 134
    goto/16 :L484
  :L216
    const-string v0, "md"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L217
    goto/16 :L484
  :L217
    const/16 v1, 133
    goto/16 :L484
  :L218
    const-string v0, "mc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L219
    goto/16 :L484
  :L219
    const/16 v1, 132
    goto/16 :L484
  :L220
    const-string v0, "ma"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L221
    goto/16 :L484
  :L221
    const/16 v1, 131
    goto/16 :L484
  :L222
    const-string v0, "ly"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L223
    goto/16 :L484
  :L223
    const/16 v1, 130
    goto/16 :L484
  :L224
    const-string v0, "lv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L225
    goto/16 :L484
  :L225
    const/16 v1, 129
    goto/16 :L484
  :L226
    const-string v0, "lu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L227
    goto/16 :L484
  :L227
    const/16 v1, 128
    goto/16 :L484
  :L228
    const-string v0, "lt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L229
    goto/16 :L484
  :L229
    const/16 v1, 127
    goto/16 :L484
  :L230
    const-string v0, "ls"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L231
    goto/16 :L484
  :L231
    const/16 v1, 126
    goto/16 :L484
  :L232
    const-string v0, "lr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L233
    goto/16 :L484
  :L233
    const/16 v1, 125
    goto/16 :L484
  :L234
    const-string v0, "lk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L235
    goto/16 :L484
  :L235
    const/16 v1, 124
    goto/16 :L484
  :L236
    const-string v0, "li"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L237
    goto/16 :L484
  :L237
    const/16 v1, 123
    goto/16 :L484
  :L238
    const-string v0, "lc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L239
    goto/16 :L484
  :L239
    const/16 v1, 122
    goto/16 :L484
  :L240
    const-string v0, "lb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L241
    goto/16 :L484
  :L241
    const/16 v1, 121
    goto/16 :L484
  :L242
    const-string v0, "la"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L243
    goto/16 :L484
  :L243
    const/16 v1, 120
    goto/16 :L484
  :L244
    const-string v0, "kz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L245
    goto/16 :L484
  :L245
    const/16 v1, 119
    goto/16 :L484
  :L246
    const-string v0, "ky"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L247
    goto/16 :L484
  :L247
    const/16 v1, 118
    goto/16 :L484
  :L248
    const-string v0, "kw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L249
    goto/16 :L484
  :L249
    const/16 v1, 117
    goto/16 :L484
  :L250
    const-string v0, "kr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L251
    goto/16 :L484
  :L251
    const/16 v1, 116
    goto/16 :L484
  :L252
    const-string v0, "kp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L253
    goto/16 :L484
  :L253
    const/16 v1, 115
    goto/16 :L484
  :L254
    const-string v0, "kn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L255
    goto/16 :L484
  :L255
    const/16 v1, 114
    goto/16 :L484
  :L256
    const-string v0, "km"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L257
    goto/16 :L484
  :L257
    const/16 v1, 113
    goto/16 :L484
  :L258
    const-string v0, "ki"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L259
    goto/16 :L484
  :L259
    const/16 v1, 112
    goto/16 :L484
  :L260
    const-string v0, "kh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L261
    goto/16 :L484
  :L261
    const/16 v1, 111
    goto/16 :L484
  :L262
    const-string v0, "kg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L263
    goto/16 :L484
  :L263
    const/16 v1, 110
    goto/16 :L484
  :L264
    const-string v0, "ke"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L265
    goto/16 :L484
  :L265
    const/16 v1, 109
    goto/16 :L484
  :L266
    const-string v0, "jp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L267
    goto/16 :L484
  :L267
    const/16 v1, 108
    goto/16 :L484
  :L268
    const-string v0, "jo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L269
    goto/16 :L484
  :L269
    const/16 v1, 107
    goto/16 :L484
  :L270
    const-string v0, "jm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L271
    goto/16 :L484
  :L271
    const/16 v1, 106
    goto/16 :L484
  :L272
    const-string v0, "je"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L273
    goto/16 :L484
  :L273
    const/16 v1, 105
    goto/16 :L484
  :L274
    const-string v0, "it"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L275
    goto/16 :L484
  :L275
    const/16 v1, 104
    goto/16 :L484
  :L276
    const-string v0, "is"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L277
    goto/16 :L484
  :L277
    const/16 v1, 103
    goto/16 :L484
  :L278
    const-string v0, "ir"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L279
    goto/16 :L484
  :L279
    const/16 v1, 102
    goto/16 :L484
  :L280
    const-string v0, "iq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L281
    goto/16 :L484
  :L281
    const/16 v1, 101
    goto/16 :L484
  :L282
    const-string v0, "io"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L283
    goto/16 :L484
  :L283
    const/16 v1, 100
    goto/16 :L484
  :L284
    const-string v0, "in"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L285
    goto/16 :L484
  :L285
    const/16 v1, 99
    goto/16 :L484
  :L286
    const-string v0, "im"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L287
    goto/16 :L484
  :L287
    const/16 v1, 98
    goto/16 :L484
  :L288
    const-string v0, "il"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L289
    goto/16 :L484
  :L289
    const/16 v1, 97
    goto/16 :L484
  :L290
    const-string v0, "ie"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L291
    goto/16 :L484
  :L291
    const/16 v1, 96
    goto/16 :L484
  :L292
    const-string v0, "id"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L293
    goto/16 :L484
  :L293
    const/16 v1, 95
    goto/16 :L484
  :L294
    const-string v0, "hu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L295
    goto/16 :L484
  :L295
    const/16 v1, 94
    goto/16 :L484
  :L296
    const-string v0, "ht"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L297
    goto/16 :L484
  :L297
    const/16 v1, 93
    goto/16 :L484
  :L298
    const-string v0, "hr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L299
    goto/16 :L484
  :L299
    const/16 v1, 92
    goto/16 :L484
  :L300
    const-string v0, "hn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L301
    goto/16 :L484
  :L301
    const/16 v1, 91
    goto/16 :L484
  :L302
    const-string v0, "hk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L303
    goto/16 :L484
  :L303
    const/16 v1, 90
    goto/16 :L484
  :L304
    const-string v0, "gy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L305
    goto/16 :L484
  :L305
    const/16 v1, 89
    goto/16 :L484
  :L306
    const-string v0, "gw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L307
    goto/16 :L484
  :L307
    const/16 v1, 88
    goto/16 :L484
  :L308
    const-string v0, "gu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L309
    goto/16 :L484
  :L309
    const/16 v1, 87
    goto/16 :L484
  :L310
    const-string v0, "gt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L311
    goto/16 :L484
  :L311
    const/16 v1, 86
    goto/16 :L484
  :L312
    const-string v0, "gr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L313
    goto/16 :L484
  :L313
    const/16 v1, 85
    goto/16 :L484
  :L314
    const-string v0, "gq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L315
    goto/16 :L484
  :L315
    const/16 v1, 84
    goto/16 :L484
  :L316
    const-string v0, "gp"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L317
    goto/16 :L484
  :L317
    const/16 v1, 83
    goto/16 :L484
  :L318
    const-string v0, "gn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L319
    goto/16 :L484
  :L319
    const/16 v1, 82
    goto/16 :L484
  :L320
    const-string v0, "gm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L321
    goto/16 :L484
  :L321
    const/16 v1, 81
    goto/16 :L484
  :L322
    const-string v0, "gl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L323
    goto/16 :L484
  :L323
    const/16 v1, 80
    goto/16 :L484
  :L324
    const-string v0, "gi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L325
    goto/16 :L484
  :L325
    const/16 v1, 79
    goto/16 :L484
  :L326
    const-string v0, "gh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L327
    goto/16 :L484
  :L327
    const/16 v1, 78
    goto/16 :L484
  :L328
    const-string v0, "gg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L329
    goto/16 :L484
  :L329
    const/16 v1, 77
    goto/16 :L484
  :L330
    const-string v0, "gf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L331
    goto/16 :L484
  :L331
    const/16 v1, 76
    goto/16 :L484
  :L332
    const-string v0, "ge"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L333
    goto/16 :L484
  :L333
    const/16 v1, 75
    goto/16 :L484
  :L334
    const-string v0, "gd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L335
    goto/16 :L484
  :L335
    const/16 v1, 74
    goto/16 :L484
  :L336
    const-string v0, "gb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L337
    goto/16 :L484
  :L337
    const/16 v1, 73
    goto/16 :L484
  :L338
    const-string v0, "ga"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L339
    goto/16 :L484
  :L339
    const/16 v1, 72
    goto/16 :L484
  :L340
    const-string v0, "fr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L341
    goto/16 :L484
  :L341
    const/16 v1, 71
    goto/16 :L484
  :L342
    const-string v0, "fo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L343
    goto/16 :L484
  :L343
    const/16 v1, 70
    goto/16 :L484
  :L344
    const-string v0, "fm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L345
    goto/16 :L484
  :L345
    const/16 v1, 69
    goto/16 :L484
  :L346
    const-string v0, "fk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L347
    goto/16 :L484
  :L347
    const/16 v1, 68
    goto/16 :L484
  :L348
    const-string v0, "fj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L349
    goto/16 :L484
  :L349
    const/16 v1, 67
    goto/16 :L484
  :L350
    const-string v0, "fi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L351
    goto/16 :L484
  :L351
    const/16 v1, 66
    goto/16 :L484
  :L352
    const-string v0, "et"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L353
    goto/16 :L484
  :L353
    const/16 v1, 65
    goto/16 :L484
  :L354
    const-string v0, "es"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L355
    goto/16 :L484
  :L355
    const/16 v1, 64
    goto/16 :L484
  :L356
    const-string v0, "er"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L357
    goto/16 :L484
  :L357
    const/16 v1, 63
    goto/16 :L484
  :L358
    const-string v0, "eg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L359
    goto/16 :L484
  :L359
    const/16 v1, 62
    goto/16 :L484
  :L360
    const-string v0, "ee"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L361
    goto/16 :L484
  :L361
    const/16 v1, 61
    goto/16 :L484
  :L362
    const-string v0, "ec"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L363
    goto/16 :L484
  :L363
    const/16 v1, 60
    goto/16 :L484
  :L364
    const-string v0, "dz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L365
    goto/16 :L484
  :L365
    const/16 v1, 59
    goto/16 :L484
  :L366
    const-string v0, "do"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L367
    goto/16 :L484
  :L367
    const/16 v1, 58
    goto/16 :L484
  :L368
    const-string v0, "dm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L369
    goto/16 :L484
  :L369
    const/16 v1, 57
    goto/16 :L484
  :L370
    const-string v0, "dk"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L371
    goto/16 :L484
  :L371
    const/16 v1, 56
    goto/16 :L484
  :L372
    const-string v0, "dj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L373
    goto/16 :L484
  :L373
    const/16 v1, 55
    goto/16 :L484
  :L374
    const-string v0, "de"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L375
    goto/16 :L484
  :L375
    const/16 v1, 54
    goto/16 :L484
  :L376
    const-string v0, "cz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L377
    goto/16 :L484
  :L377
    const/16 v1, 53
    goto/16 :L484
  :L378
    const-string v0, "cy"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L379
    goto/16 :L484
  :L379
    const/16 v1, 52
    goto/16 :L484
  :L380
    const-string v0, "cx"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L381
    goto/16 :L484
  :L381
    const/16 v1, 51
    goto/16 :L484
  :L382
    const-string v0, "cw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L383
    goto/16 :L484
  :L383
    const/16 v1, 50
    goto/16 :L484
  :L384
    const-string v0, "cv"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L385
    goto/16 :L484
  :L385
    const/16 v1, 49
    goto/16 :L484
  :L386
    const-string v0, "cu"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L387
    goto/16 :L484
  :L387
    const/16 v1, 48
    goto/16 :L484
  :L388
    const-string v0, "cr"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L389
    goto/16 :L484
  :L389
    const/16 v1, 47
    goto/16 :L484
  :L390
    const-string v0, "co"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L391
    goto/16 :L484
  :L391
    const/16 v1, 46
    goto/16 :L484
  :L392
    const-string v0, "cn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L393
    goto/16 :L484
  :L393
    const/16 v1, 45
    goto/16 :L484
  :L394
    const-string v0, "cm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L395
    goto/16 :L484
  :L395
    const/16 v1, 44
    goto/16 :L484
  :L396
    const-string v0, "cl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L397
    goto/16 :L484
  :L397
    const/16 v1, 43
    goto/16 :L484
  :L398
    const-string v0, "ck"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L399
    goto/16 :L484
  :L399
    const/16 v1, 42
    goto/16 :L484
  :L400
    const-string v0, "ci"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L401
    goto/16 :L484
  :L401
    const/16 v1, 41
    goto/16 :L484
  :L402
    const-string v0, "ch"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L403
    goto/16 :L484
  :L403
    const/16 v1, 40
    goto/16 :L484
  :L404
    const-string v0, "cg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L405
    goto/16 :L484
  :L405
    const/16 v1, 39
    goto/16 :L484
  :L406
    const-string v0, "cf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L407
    goto/16 :L484
  :L407
    const/16 v1, 38
    goto/16 :L484
  :L408
    const-string v0, "cd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L409
    goto/16 :L484
  :L409
    const/16 v1, 37
    goto/16 :L484
  :L410
    const-string v0, "cc"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L411
    goto/16 :L484
  :L411
    const/16 v1, 36
    goto/16 :L484
  :L412
    const-string v0, "ca"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L413
    goto/16 :L484
  :L413
    const/16 v1, 35
    goto/16 :L484
  :L414
    const-string v0, "bz"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L415
    goto/16 :L484
  :L415
    const/16 v1, 34
    goto/16 :L484
  :L416
    const-string v0, "by"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L417
    goto/16 :L484
  :L417
    const/16 v1, 33
    goto/16 :L484
  :L418
    const-string v0, "bw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L419
    goto/16 :L484
  :L419
    const/16 v1, 32
    goto/16 :L484
  :L420
    const-string v0, "bt"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L421
    goto/16 :L484
  :L421
    const/16 v1, 31
    goto/16 :L484
  :L422
    const-string v0, "bs"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L423
    goto/16 :L484
  :L423
    const/16 v1, 30
    goto/16 :L484
  :L424
    const-string v0, "br"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L425
    goto/16 :L484
  :L425
    const/16 v1, 29
    goto/16 :L484
  :L426
    const-string v0, "bo"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L427
    goto/16 :L484
  :L427
    const/16 v1, 28
    goto/16 :L484
  :L428
    const-string v0, "bn"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L429
    goto/16 :L484
  :L429
    const/16 v1, 27
    goto/16 :L484
  :L430
    const-string v0, "bm"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L431
    goto/16 :L484
  :L431
    const/16 v1, 26
    goto/16 :L484
  :L432
    const-string v0, "bl"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L433
    goto/16 :L484
  :L433
    const/16 v1, 25
    goto/16 :L484
  :L434
    const-string v0, "bj"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L435
    goto/16 :L484
  :L435
    const/16 v1, 24
    goto/16 :L484
  :L436
    const-string v0, "bi"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L437
    goto/16 :L484
  :L437
    const/16 v1, 23
    goto/16 :L484
  :L438
    const-string v0, "bh"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L439
    goto/16 :L484
  :L439
    const/16 v1, 22
    goto/16 :L484
  :L440
    const-string v0, "bg"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L441
    goto/16 :L484
  :L441
    const/16 v1, 21
    goto/16 :L484
  :L442
    const-string v0, "bf"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L443
    goto/16 :L484
  :L443
    const/16 v1, 20
    goto/16 :L484
  :L444
    const-string v0, "be"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L445
    goto/16 :L484
  :L445
    const/16 v1, 19
    goto/16 :L484
  :L446
    const-string v0, "bd"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L447
    goto/16 :L484
  :L447
    const/16 v1, 18
    goto/16 :L484
  :L448
    const-string v0, "bb"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L449
    goto/16 :L484
  :L449
    const/16 v1, 17
    goto/16 :L484
  :L450
    const-string v0, "ba"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L451
    goto/16 :L484
  :L451
    const/16 v1, 16
    goto/16 :L484
  :L452
    const-string v0, "az"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L453
    goto/16 :L484
  :L453
    const/16 v1, 15
    goto/16 :L484
  :L454
    const-string v0, "ax"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L455
    goto/16 :L484
  :L455
    const/16 v1, 14
    goto/16 :L484
  :L456
    const-string v0, "aw"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L457
    goto/16 :L484
  :L457
    const/16 v1, 13
    goto/16 :L484
  :L458
    const-string v0, "au"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L459
    goto/16 :L484
  :L459
    const/16 v1, 12
    goto/16 :L484
  :L460
    const-string v0, "at"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L461
    goto/16 :L484
  :L461
    const/16 v1, 11
    goto/16 :L484
  :L462
    const-string v0, "as"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L463
    goto/16 :L484
  :L463
    const/16 v1, 10
    goto/16 :L484
  :L464
    const-string v0, "ar"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L465
    goto/16 :L484
  :L465
    const/16 v1, 9
    goto/16 :L484
  :L466
    const-string v0, "aq"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L467
    goto/16 :L484
  :L467
    const/16 v1, 8
    goto/16 :L484
  :L468
    const-string v0, "ao"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L469
    goto :L484
  :L469
    const/4 v1, 7
    goto :L484
  :L470
    const-string v0, "am"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L471
    goto :L484
  :L471
    const/4 v1, 6
    goto :L484
  :L472
    const-string v0, "al"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L473
    goto :L484
  :L473
    const/4 v1, 5
    goto :L484
  :L474
    const-string v0, "ai"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L475
    goto :L484
  :L475
    const/4 v1, 4
    goto :L484
  :L476
    const-string v0, "ag"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L477
    goto :L484
  :L477
    const/4 v1, 3
    goto :L484
  :L478
    const-string v0, "af"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L479
    goto :L484
  :L479
    const/4 v1, 2
    goto :L484
  :L480
    const-string v0, "ae"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L481
    goto :L484
  :L481
    const/4 v1, 1
    goto :L484
  :L482
    const-string v0, "ad"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L483
    goto :L484
  :L483
    const/4 v1, 0
  :L484
    packed-switch v1, :L728
  .line 887
    sget p0, Lcom/hbb20/R$drawable;->flag_transparent:I
    return p0
  :L485
  .line 885
    sget p0, Lcom/hbb20/R$drawable;->flag_zimbabwe:I
    return p0
  :L486
  .line 883
    sget p0, Lcom/hbb20/R$drawable;->flag_zambia:I
    return p0
  :L487
  .line 881
    sget p0, Lcom/hbb20/R$drawable;->flag_south_africa:I
    return p0
  :L488
  .line 879
    sget p0, Lcom/hbb20/R$drawable;->flag_martinique:I
    return p0
  :L489
  .line 877
    sget p0, Lcom/hbb20/R$drawable;->flag_yemen:I
    return p0
  :L490
  .line 875
    sget p0, Lcom/hbb20/R$drawable;->flag_kosovo:I
    return p0
  :L491
  .line 873
    sget p0, Lcom/hbb20/R$drawable;->flag_samoa:I
    return p0
  :L492
  .line 871
    sget p0, Lcom/hbb20/R$drawable;->flag_wallis_and_futuna:I
    return p0
  :L493
  .line 869
    sget p0, Lcom/hbb20/R$drawable;->flag_vanuatu:I
    return p0
  :L494
  .line 867
    sget p0, Lcom/hbb20/R$drawable;->flag_vietnam:I
    return p0
  :L495
  .line 865
    sget p0, Lcom/hbb20/R$drawable;->flag_us_virgin_islands:I
    return p0
  :L496
  .line 863
    sget p0, Lcom/hbb20/R$drawable;->flag_british_virgin_islands:I
    return p0
  :L497
  .line 861
    sget p0, Lcom/hbb20/R$drawable;->flag_venezuela:I
    return p0
  :L498
  .line 859
    sget p0, Lcom/hbb20/R$drawable;->flag_saint_vicent_and_the_grenadines:I
    return p0
  :L499
  .line 857
    sget p0, Lcom/hbb20/R$drawable;->flag_vatican_city:I
    return p0
  :L500
  .line 855
    sget p0, Lcom/hbb20/R$drawable;->flag_uzbekistan:I
    return p0
  :L501
  .line 853
    sget p0, Lcom/hbb20/R$drawable;->flag_uruguay:I
    return p0
  :L502
  .line 851
    sget p0, Lcom/hbb20/R$drawable;->flag_united_states_of_america:I
    return p0
  :L503
  .line 849
    sget p0, Lcom/hbb20/R$drawable;->flag_uganda:I
    return p0
  :L504
  .line 847
    sget p0, Lcom/hbb20/R$drawable;->flag_ukraine:I
    return p0
  :L505
  .line 845
    sget p0, Lcom/hbb20/R$drawable;->flag_tanzania:I
    return p0
  :L506
  .line 843
    sget p0, Lcom/hbb20/R$drawable;->flag_taiwan:I
    return p0
  :L507
  .line 841
    sget p0, Lcom/hbb20/R$drawable;->flag_tuvalu:I
    return p0
  :L508
  .line 839
    sget p0, Lcom/hbb20/R$drawable;->flag_trinidad_and_tobago:I
    return p0
  :L509
  .line 837
    sget p0, Lcom/hbb20/R$drawable;->flag_turkey:I
    return p0
  :L510
  .line 835
    sget p0, Lcom/hbb20/R$drawable;->flag_tonga:I
    return p0
  :L511
  .line 833
    sget p0, Lcom/hbb20/R$drawable;->flag_tunisia:I
    return p0
  :L512
  .line 831
    sget p0, Lcom/hbb20/R$drawable;->flag_turkmenistan:I
    return p0
  :L513
  .line 829
    sget p0, Lcom/hbb20/R$drawable;->flag_timor_leste:I
    return p0
  :L514
  .line 827
    sget p0, Lcom/hbb20/R$drawable;->flag_tokelau:I
    return p0
  :L515
  .line 825
    sget p0, Lcom/hbb20/R$drawable;->flag_tajikistan:I
    return p0
  :L516
  .line 823
    sget p0, Lcom/hbb20/R$drawable;->flag_thailand:I
    return p0
  :L517
  .line 821
    sget p0, Lcom/hbb20/R$drawable;->flag_togo:I
    return p0
  :L518
  .line 819
    sget p0, Lcom/hbb20/R$drawable;->flag_chad:I
    return p0
  :L519
  .line 817
    sget p0, Lcom/hbb20/R$drawable;->flag_turks_and_caicos_islands:I
    return p0
  :L520
  .line 815
    sget p0, Lcom/hbb20/R$drawable;->flag_swaziland:I
    return p0
  :L521
  .line 813
    sget p0, Lcom/hbb20/R$drawable;->flag_syria:I
    return p0
  :L522
  .line 811
    sget p0, Lcom/hbb20/R$drawable;->flag_sint_maarten:I
    return p0
  :L523
  .line 809
    sget p0, Lcom/hbb20/R$drawable;->flag_el_salvador:I
    return p0
  :L524
  .line 807
    sget p0, Lcom/hbb20/R$drawable;->flag_sao_tome_and_principe:I
    return p0
  :L525
  .line 805
    sget p0, Lcom/hbb20/R$drawable;->flag_south_sudan:I
    return p0
  :L526
  .line 803
    sget p0, Lcom/hbb20/R$drawable;->flag_suriname:I
    return p0
  :L527
  .line 801
    sget p0, Lcom/hbb20/R$drawable;->flag_somalia:I
    return p0
  :L528
  .line 799
    sget p0, Lcom/hbb20/R$drawable;->flag_senegal:I
    return p0
  :L529
  .line 797
    sget p0, Lcom/hbb20/R$drawable;->flag_san_marino:I
    return p0
  :L530
  .line 795
    sget p0, Lcom/hbb20/R$drawable;->flag_sierra_leone:I
    return p0
  :L531
  .line 793
    sget p0, Lcom/hbb20/R$drawable;->flag_slovakia:I
    return p0
  :L532
  .line 791
    sget p0, Lcom/hbb20/R$drawable;->flag_slovenia:I
    return p0
  :L533
  .line 789
    sget p0, Lcom/hbb20/R$drawable;->flag_saint_helena:I
    return p0
  :L534
  .line 787
    sget p0, Lcom/hbb20/R$drawable;->flag_singapore:I
    return p0
  :L535
  .line 785
    sget p0, Lcom/hbb20/R$drawable;->flag_sweden:I
    return p0
  :L536
  .line 783
    sget p0, Lcom/hbb20/R$drawable;->flag_sudan:I
    return p0
  :L537
  .line 781
    sget p0, Lcom/hbb20/R$drawable;->flag_seychelles:I
    return p0
  :L538
  .line 779
    sget p0, Lcom/hbb20/R$drawable;->flag_soloman_islands:I
    return p0
  :L539
  .line 777
    sget p0, Lcom/hbb20/R$drawable;->flag_saudi_arabia:I
    return p0
  :L540
  .line 775
    sget p0, Lcom/hbb20/R$drawable;->flag_rwanda:I
    return p0
  :L541
  .line 773
    sget p0, Lcom/hbb20/R$drawable;->flag_russian_federation:I
    return p0
  :L542
  .line 771
    sget p0, Lcom/hbb20/R$drawable;->flag_serbia:I
    return p0
  :L543
  .line 769
    sget p0, Lcom/hbb20/R$drawable;->flag_romania:I
    return p0
  :L544
  .line 767
    sget p0, Lcom/hbb20/R$drawable;->flag_martinique:I
    return p0
  :L545
  .line 765
    sget p0, Lcom/hbb20/R$drawable;->flag_qatar:I
    return p0
  :L546
  .line 763
    sget p0, Lcom/hbb20/R$drawable;->flag_paraguay:I
    return p0
  :L547
  .line 761
    sget p0, Lcom/hbb20/R$drawable;->flag_palau:I
    return p0
  :L548
  .line 759
    sget p0, Lcom/hbb20/R$drawable;->flag_portugal:I
    return p0
  :L549
  .line 757
    sget p0, Lcom/hbb20/R$drawable;->flag_palestine:I
    return p0
  :L550
  .line 755
    sget p0, Lcom/hbb20/R$drawable;->flag_puerto_rico:I
    return p0
  :L551
  .line 753
    sget p0, Lcom/hbb20/R$drawable;->flag_pitcairn_islands:I
    return p0
  :L552
  .line 751
    sget p0, Lcom/hbb20/R$drawable;->flag_saint_pierre:I
    return p0
  :L553
  .line 749
    sget p0, Lcom/hbb20/R$drawable;->flag_poland:I
    return p0
  :L554
  .line 747
    sget p0, Lcom/hbb20/R$drawable;->flag_pakistan:I
    return p0
  :L555
  .line 745
    sget p0, Lcom/hbb20/R$drawable;->flag_philippines:I
    return p0
  :L556
  .line 743
    sget p0, Lcom/hbb20/R$drawable;->flag_papua_new_guinea:I
    return p0
  :L557
  .line 741
    sget p0, Lcom/hbb20/R$drawable;->flag_french_polynesia:I
    return p0
  :L558
  .line 739
    sget p0, Lcom/hbb20/R$drawable;->flag_peru:I
    return p0
  :L559
  .line 737
    sget p0, Lcom/hbb20/R$drawable;->flag_panama:I
    return p0
  :L560
  .line 735
    sget p0, Lcom/hbb20/R$drawable;->flag_oman:I
    return p0
  :L561
  .line 733
    sget p0, Lcom/hbb20/R$drawable;->flag_new_zealand:I
    return p0
  :L562
  .line 731
    sget p0, Lcom/hbb20/R$drawable;->flag_niue:I
    return p0
  :L563
  .line 729
    sget p0, Lcom/hbb20/R$drawable;->flag_nauru:I
    return p0
  :L564
  .line 727
    sget p0, Lcom/hbb20/R$drawable;->flag_nepal:I
    return p0
  :L565
  .line 725
    sget p0, Lcom/hbb20/R$drawable;->flag_norway:I
    return p0
  :L566
  .line 723
    sget p0, Lcom/hbb20/R$drawable;->flag_netherlands:I
    return p0
  :L567
  .line 721
    sget p0, Lcom/hbb20/R$drawable;->flag_nicaragua:I
    return p0
  :L568
  .line 719
    sget p0, Lcom/hbb20/R$drawable;->flag_nigeria:I
    return p0
  :L569
  .line 717
    sget p0, Lcom/hbb20/R$drawable;->flag_norfolk_island:I
    return p0
  :L570
  .line 715
    sget p0, Lcom/hbb20/R$drawable;->flag_niger:I
    return p0
  :L571
  .line 713
    sget p0, Lcom/hbb20/R$drawable;->flag_new_caledonia:I
    return p0
  :L572
  .line 711
    sget p0, Lcom/hbb20/R$drawable;->flag_namibia:I
    return p0
  :L573
  .line 709
    sget p0, Lcom/hbb20/R$drawable;->flag_mozambique:I
    return p0
  :L574
  .line 707
    sget p0, Lcom/hbb20/R$drawable;->flag_malaysia:I
    return p0
  :L575
  .line 705
    sget p0, Lcom/hbb20/R$drawable;->flag_mexico:I
    return p0
  :L576
  .line 703
    sget p0, Lcom/hbb20/R$drawable;->flag_malawi:I
    return p0
  :L577
  .line 701
    sget p0, Lcom/hbb20/R$drawable;->flag_maldives:I
    return p0
  :L578
  .line 699
    sget p0, Lcom/hbb20/R$drawable;->flag_mauritius:I
    return p0
  :L579
  .line 697
    sget p0, Lcom/hbb20/R$drawable;->flag_malta:I
    return p0
  :L580
  .line 695
    sget p0, Lcom/hbb20/R$drawable;->flag_montserrat:I
    return p0
  :L581
  .line 693
    sget p0, Lcom/hbb20/R$drawable;->flag_mauritania:I
    return p0
  :L582
  .line 691
    sget p0, Lcom/hbb20/R$drawable;->flag_martinique:I
    return p0
  :L583
  .line 689
    sget p0, Lcom/hbb20/R$drawable;->flag_northern_mariana_islands:I
    return p0
  :L584
  .line 687
    sget p0, Lcom/hbb20/R$drawable;->flag_macao:I
    return p0
  :L585
  .line 685
    sget p0, Lcom/hbb20/R$drawable;->flag_mongolia:I
    return p0
  :L586
  .line 683
    sget p0, Lcom/hbb20/R$drawable;->flag_myanmar:I
    return p0
  :L587
  .line 681
    sget p0, Lcom/hbb20/R$drawable;->flag_mali:I
    return p0
  :L588
  .line 679
    sget p0, Lcom/hbb20/R$drawable;->flag_macedonia:I
    return p0
  :L589
  .line 677
    sget p0, Lcom/hbb20/R$drawable;->flag_marshall_islands:I
    return p0
  :L590
  .line 675
    sget p0, Lcom/hbb20/R$drawable;->flag_madagascar:I
    return p0
  :L591
  .line 673
    sget p0, Lcom/hbb20/R$drawable;->flag_saint_martin:I
    return p0
  :L592
  .line 671
    sget p0, Lcom/hbb20/R$drawable;->flag_of_montenegro:I
    return p0
  :L593
  .line 669
    sget p0, Lcom/hbb20/R$drawable;->flag_moldova:I
    return p0
  :L594
  .line 667
    sget p0, Lcom/hbb20/R$drawable;->flag_monaco:I
    return p0
  :L595
  .line 665
    sget p0, Lcom/hbb20/R$drawable;->flag_morocco:I
    return p0
  :L596
  .line 663
    sget p0, Lcom/hbb20/R$drawable;->flag_libya:I
    return p0
  :L597
  .line 661
    sget p0, Lcom/hbb20/R$drawable;->flag_latvia:I
    return p0
  :L598
  .line 659
    sget p0, Lcom/hbb20/R$drawable;->flag_luxembourg:I
    return p0
  :L599
  .line 657
    sget p0, Lcom/hbb20/R$drawable;->flag_lithuania:I
    return p0
  :L600
  .line 655
    sget p0, Lcom/hbb20/R$drawable;->flag_lesotho:I
    return p0
  :L601
  .line 653
    sget p0, Lcom/hbb20/R$drawable;->flag_liberia:I
    return p0
  :L602
  .line 651
    sget p0, Lcom/hbb20/R$drawable;->flag_sri_lanka:I
    return p0
  :L603
  .line 649
    sget p0, Lcom/hbb20/R$drawable;->flag_liechtenstein:I
    return p0
  :L604
  .line 647
    sget p0, Lcom/hbb20/R$drawable;->flag_saint_lucia:I
    return p0
  :L605
  .line 645
    sget p0, Lcom/hbb20/R$drawable;->flag_lebanon:I
    return p0
  :L606
  .line 643
    sget p0, Lcom/hbb20/R$drawable;->flag_laos:I
    return p0
  :L607
  .line 641
    sget p0, Lcom/hbb20/R$drawable;->flag_kazakhstan:I
    return p0
  :L608
  .line 639
    sget p0, Lcom/hbb20/R$drawable;->flag_cayman_islands:I
    return p0
  :L609
  .line 637
    sget p0, Lcom/hbb20/R$drawable;->flag_kuwait:I
    return p0
  :L610
  .line 635
    sget p0, Lcom/hbb20/R$drawable;->flag_south_korea:I
    return p0
  :L611
  .line 633
    sget p0, Lcom/hbb20/R$drawable;->flag_north_korea:I
    return p0
  :L612
  .line 631
    sget p0, Lcom/hbb20/R$drawable;->flag_saint_kitts_and_nevis:I
    return p0
  :L613
  .line 629
    sget p0, Lcom/hbb20/R$drawable;->flag_comoros:I
    return p0
  :L614
  .line 627
    sget p0, Lcom/hbb20/R$drawable;->flag_kiribati:I
    return p0
  :L615
  .line 625
    sget p0, Lcom/hbb20/R$drawable;->flag_cambodia:I
    return p0
  :L616
  .line 623
    sget p0, Lcom/hbb20/R$drawable;->flag_kyrgyzstan:I
    return p0
  :L617
  .line 621
    sget p0, Lcom/hbb20/R$drawable;->flag_kenya:I
    return p0
  :L618
  .line 619
    sget p0, Lcom/hbb20/R$drawable;->flag_japan:I
    return p0
  :L619
  .line 617
    sget p0, Lcom/hbb20/R$drawable;->flag_jordan:I
    return p0
  :L620
  .line 615
    sget p0, Lcom/hbb20/R$drawable;->flag_jamaica:I
    return p0
  :L621
  .line 613
    sget p0, Lcom/hbb20/R$drawable;->flag_jersey:I
    return p0
  :L622
  .line 611
    sget p0, Lcom/hbb20/R$drawable;->flag_italy:I
    return p0
  :L623
  .line 601
    sget p0, Lcom/hbb20/R$drawable;->flag_iceland:I
    return p0
  :L624
  .line 609
    sget p0, Lcom/hbb20/R$drawable;->flag_iran:I
    return p0
  :L625
  .line 607
    sget p0, Lcom/hbb20/R$drawable;->flag_iraq_new:I
    return p0
  :L626
  .line 605
    sget p0, Lcom/hbb20/R$drawable;->flag_british_indian_ocean_territory:I
    return p0
  :L627
  .line 603
    sget p0, Lcom/hbb20/R$drawable;->flag_india:I
    return p0
  :L628
  .line 599
    sget p0, Lcom/hbb20/R$drawable;->flag_isleof_man:I
    return p0
  :L629
  .line 597
    sget p0, Lcom/hbb20/R$drawable;->flag_israel:I
    return p0
  :L630
  .line 595
    sget p0, Lcom/hbb20/R$drawable;->flag_ireland:I
    return p0
  :L631
  .line 593
    sget p0, Lcom/hbb20/R$drawable;->flag_indonesia:I
    return p0
  :L632
  .line 591
    sget p0, Lcom/hbb20/R$drawable;->flag_hungary:I
    return p0
  :L633
  .line 589
    sget p0, Lcom/hbb20/R$drawable;->flag_haiti:I
    return p0
  :L634
  .line 587
    sget p0, Lcom/hbb20/R$drawable;->flag_croatia:I
    return p0
  :L635
  .line 585
    sget p0, Lcom/hbb20/R$drawable;->flag_honduras:I
    return p0
  :L636
  .line 583
    sget p0, Lcom/hbb20/R$drawable;->flag_hong_kong:I
    return p0
  :L637
  .line 581
    sget p0, Lcom/hbb20/R$drawable;->flag_guyana:I
    return p0
  :L638
  .line 579
    sget p0, Lcom/hbb20/R$drawable;->flag_guinea_bissau:I
    return p0
  :L639
  .line 577
    sget p0, Lcom/hbb20/R$drawable;->flag_guam:I
    return p0
  :L640
  .line 575
    sget p0, Lcom/hbb20/R$drawable;->flag_guatemala:I
    return p0
  :L641
  .line 573
    sget p0, Lcom/hbb20/R$drawable;->flag_greece:I
    return p0
  :L642
  .line 571
    sget p0, Lcom/hbb20/R$drawable;->flag_equatorial_guinea:I
    return p0
  :L643
  .line 569
    sget p0, Lcom/hbb20/R$drawable;->flag_guadeloupe:I
    return p0
  :L644
  .line 567
    sget p0, Lcom/hbb20/R$drawable;->flag_guinea:I
    return p0
  :L645
  .line 565
    sget p0, Lcom/hbb20/R$drawable;->flag_gambia:I
    return p0
  :L646
  .line 563
    sget p0, Lcom/hbb20/R$drawable;->flag_greenland:I
    return p0
  :L647
  .line 561
    sget p0, Lcom/hbb20/R$drawable;->flag_gibraltar:I
    return p0
  :L648
  .line 559
    sget p0, Lcom/hbb20/R$drawable;->flag_ghana:I
    return p0
  :L649
  .line 557
    sget p0, Lcom/hbb20/R$drawable;->flag_guernsey:I
    return p0
  :L650
  .line 555
    sget p0, Lcom/hbb20/R$drawable;->flag_guyane:I
    return p0
  :L651
  .line 553
    sget p0, Lcom/hbb20/R$drawable;->flag_georgia:I
    return p0
  :L652
  .line 551
    sget p0, Lcom/hbb20/R$drawable;->flag_grenada:I
    return p0
  :L653
  .line 549
    sget p0, Lcom/hbb20/R$drawable;->flag_united_kingdom:I
    return p0
  :L654
  .line 547
    sget p0, Lcom/hbb20/R$drawable;->flag_gabon:I
    return p0
  :L655
  .line 545
    sget p0, Lcom/hbb20/R$drawable;->flag_france:I
    return p0
  :L656
  .line 543
    sget p0, Lcom/hbb20/R$drawable;->flag_faroe_islands:I
    return p0
  :L657
  .line 541
    sget p0, Lcom/hbb20/R$drawable;->flag_micronesia:I
    return p0
  :L658
  .line 539
    sget p0, Lcom/hbb20/R$drawable;->flag_falkland_islands:I
    return p0
  :L659
  .line 537
    sget p0, Lcom/hbb20/R$drawable;->flag_fiji:I
    return p0
  :L660
  .line 535
    sget p0, Lcom/hbb20/R$drawable;->flag_finland:I
    return p0
  :L661
  .line 533
    sget p0, Lcom/hbb20/R$drawable;->flag_ethiopia:I
    return p0
  :L662
  .line 531
    sget p0, Lcom/hbb20/R$drawable;->flag_spain:I
    return p0
  :L663
  .line 529
    sget p0, Lcom/hbb20/R$drawable;->flag_eritrea:I
    return p0
  :L664
  .line 527
    sget p0, Lcom/hbb20/R$drawable;->flag_egypt:I
    return p0
  :L665
  .line 525
    sget p0, Lcom/hbb20/R$drawable;->flag_estonia:I
    return p0
  :L666
  .line 523
    sget p0, Lcom/hbb20/R$drawable;->flag_ecuador:I
    return p0
  :L667
  .line 521
    sget p0, Lcom/hbb20/R$drawable;->flag_algeria:I
    return p0
  :L668
  .line 519
    sget p0, Lcom/hbb20/R$drawable;->flag_dominican_republic:I
    return p0
  :L669
  .line 517
    sget p0, Lcom/hbb20/R$drawable;->flag_dominica:I
    return p0
  :L670
  .line 515
    sget p0, Lcom/hbb20/R$drawable;->flag_denmark:I
    return p0
  :L671
  .line 513
    sget p0, Lcom/hbb20/R$drawable;->flag_djibouti:I
    return p0
  :L672
  .line 511
    sget p0, Lcom/hbb20/R$drawable;->flag_germany:I
    return p0
  :L673
  .line 509
    sget p0, Lcom/hbb20/R$drawable;->flag_czech_republic:I
    return p0
  :L674
  .line 507
    sget p0, Lcom/hbb20/R$drawable;->flag_cyprus:I
    return p0
  :L675
  .line 505
    sget p0, Lcom/hbb20/R$drawable;->flag_christmas_island:I
    return p0
  :L676
  .line 503
    sget p0, Lcom/hbb20/R$drawable;->flag_curacao:I
    return p0
  :L677
  .line 501
    sget p0, Lcom/hbb20/R$drawable;->flag_cape_verde:I
    return p0
  :L678
  .line 499
    sget p0, Lcom/hbb20/R$drawable;->flag_cuba:I
    return p0
  :L679
  .line 497
    sget p0, Lcom/hbb20/R$drawable;->flag_costa_rica:I
    return p0
  :L680
  .line 495
    sget p0, Lcom/hbb20/R$drawable;->flag_colombia:I
    return p0
  :L681
  .line 493
    sget p0, Lcom/hbb20/R$drawable;->flag_china:I
    return p0
  :L682
  .line 491
    sget p0, Lcom/hbb20/R$drawable;->flag_cameroon:I
    return p0
  :L683
  .line 489
    sget p0, Lcom/hbb20/R$drawable;->flag_chile:I
    return p0
  :L684
  .line 487
    sget p0, Lcom/hbb20/R$drawable;->flag_cook_islands:I
    return p0
  :L685
  .line 485
    sget p0, Lcom/hbb20/R$drawable;->flag_cote_divoire:I
    return p0
  :L686
  .line 483
    sget p0, Lcom/hbb20/R$drawable;->flag_switzerland:I
    return p0
  :L687
  .line 481
    sget p0, Lcom/hbb20/R$drawable;->flag_republic_of_the_congo:I
    return p0
  :L688
  .line 479
    sget p0, Lcom/hbb20/R$drawable;->flag_central_african_republic:I
    return p0
  :L689
  .line 477
    sget p0, Lcom/hbb20/R$drawable;->flag_democratic_republic_of_the_congo:I
    return p0
  :L690
  .line 475
    sget p0, Lcom/hbb20/R$drawable;->flag_cocos:I
    return p0
  :L691
  .line 473
    sget p0, Lcom/hbb20/R$drawable;->flag_canada:I
    return p0
  :L692
  .line 471
    sget p0, Lcom/hbb20/R$drawable;->flag_belize:I
    return p0
  :L693
  .line 469
    sget p0, Lcom/hbb20/R$drawable;->flag_belarus:I
    return p0
  :L694
  .line 467
    sget p0, Lcom/hbb20/R$drawable;->flag_botswana:I
    return p0
  :L695
  .line 465
    sget p0, Lcom/hbb20/R$drawable;->flag_bhutan:I
    return p0
  :L696
  .line 463
    sget p0, Lcom/hbb20/R$drawable;->flag_bahamas:I
    return p0
  :L697
  .line 461
    sget p0, Lcom/hbb20/R$drawable;->flag_brazil:I
    return p0
  :L698
  .line 459
    sget p0, Lcom/hbb20/R$drawable;->flag_bolivia:I
    return p0
  :L699
  .line 457
    sget p0, Lcom/hbb20/R$drawable;->flag_brunei:I
    return p0
  :L700
  .line 455
    sget p0, Lcom/hbb20/R$drawable;->flag_bermuda:I
    return p0
  :L701
  .line 453
    sget p0, Lcom/hbb20/R$drawable;->flag_saint_barthelemy:I
    return p0
  :L702
  .line 451
    sget p0, Lcom/hbb20/R$drawable;->flag_benin:I
    return p0
  :L703
  .line 449
    sget p0, Lcom/hbb20/R$drawable;->flag_burundi:I
    return p0
  :L704
  .line 447
    sget p0, Lcom/hbb20/R$drawable;->flag_bahrain:I
    return p0
  :L705
  .line 445
    sget p0, Lcom/hbb20/R$drawable;->flag_bulgaria:I
    return p0
  :L706
  .line 443
    sget p0, Lcom/hbb20/R$drawable;->flag_burkina_faso:I
    return p0
  :L707
  .line 441
    sget p0, Lcom/hbb20/R$drawable;->flag_belgium:I
    return p0
  :L708
  .line 439
    sget p0, Lcom/hbb20/R$drawable;->flag_bangladesh:I
    return p0
  :L709
  .line 437
    sget p0, Lcom/hbb20/R$drawable;->flag_barbados:I
    return p0
  :L710
  .line 435
    sget p0, Lcom/hbb20/R$drawable;->flag_bosnia:I
    return p0
  :L711
  .line 433
    sget p0, Lcom/hbb20/R$drawable;->flag_azerbaijan:I
    return p0
  :L712
  .line 431
    sget p0, Lcom/hbb20/R$drawable;->flag_aland:I
    return p0
  :L713
  .line 429
    sget p0, Lcom/hbb20/R$drawable;->flag_aruba:I
    return p0
  :L714
  .line 427
    sget p0, Lcom/hbb20/R$drawable;->flag_australia:I
    return p0
  :L715
  .line 425
    sget p0, Lcom/hbb20/R$drawable;->flag_austria:I
    return p0
  :L716
  .line 423
    sget p0, Lcom/hbb20/R$drawable;->flag_american_samoa:I
    return p0
  :L717
  .line 421
    sget p0, Lcom/hbb20/R$drawable;->flag_argentina:I
    return p0
  :L718
  .line 419
    sget p0, Lcom/hbb20/R$drawable;->flag_antarctica:I
    return p0
  :L719
  .line 417
    sget p0, Lcom/hbb20/R$drawable;->flag_angola:I
    return p0
  :L720
  .line 415
    sget p0, Lcom/hbb20/R$drawable;->flag_armenia:I
    return p0
  :L721
  .line 413
    sget p0, Lcom/hbb20/R$drawable;->flag_albania:I
    return p0
  :L722
  .line 411
    sget p0, Lcom/hbb20/R$drawable;->flag_anguilla:I
    return p0
  :L723
  .line 409
    sget p0, Lcom/hbb20/R$drawable;->flag_antigua_and_barbuda:I
    return p0
  :L724
  .line 407
    sget p0, Lcom/hbb20/R$drawable;->flag_afghanistan:I
    return p0
  :L725
  .line 405
    sget p0, Lcom/hbb20/R$drawable;->flag_uae:I
    return p0
  :L726
  .line 403
    sget p0, Lcom/hbb20/R$drawable;->flag_andorra:I
    return p0
  :L727
  .sparse-switch
    3107 -> :L482
    3108 -> :L480
    3109 -> :L478
    3110 -> :L476
    3112 -> :L474
    3115 -> :L472
    3116 -> :L470
    3118 -> :L468
    3120 -> :L466
    3121 -> :L464
    3122 -> :L462
    3123 -> :L460
    3124 -> :L458
    3126 -> :L456
    3127 -> :L454
    3129 -> :L452
    3135 -> :L450
    3136 -> :L448
    3138 -> :L446
    3139 -> :L444
    3140 -> :L442
    3141 -> :L440
    3142 -> :L438
    3143 -> :L436
    3144 -> :L434
    3146 -> :L432
    3147 -> :L430
    3148 -> :L428
    3149 -> :L426
    3152 -> :L424
    3153 -> :L422
    3154 -> :L420
    3157 -> :L418
    3159 -> :L416
    3160 -> :L414
    3166 -> :L412
    3168 -> :L410
    3169 -> :L408
    3171 -> :L406
    3172 -> :L404
    3173 -> :L402
    3174 -> :L400
    3176 -> :L398
    3177 -> :L396
    3178 -> :L394
    3179 -> :L392
    3180 -> :L390
    3183 -> :L388
    3186 -> :L386
    3187 -> :L384
    3188 -> :L382
    3189 -> :L380
    3190 -> :L378
    3191 -> :L376
    3201 -> :L374
    3206 -> :L372
    3207 -> :L370
    3209 -> :L368
    3211 -> :L366
    3222 -> :L364
    3230 -> :L362
    3232 -> :L360
    3234 -> :L358
    3245 -> :L356
    3246 -> :L354
    3247 -> :L352
    3267 -> :L350
    3268 -> :L348
    3269 -> :L346
    3271 -> :L344
    3273 -> :L342
    3276 -> :L340
    3290 -> :L338
    3291 -> :L336
    3293 -> :L334
    3294 -> :L332
    3295 -> :L330
    3296 -> :L328
    3297 -> :L326
    3298 -> :L324
    3301 -> :L322
    3302 -> :L320
    3303 -> :L318
    3305 -> :L316
    3306 -> :L314
    3307 -> :L312
    3309 -> :L310
    3310 -> :L308
    3312 -> :L306
    3314 -> :L304
    3331 -> :L302
    3334 -> :L300
    3338 -> :L298
    3340 -> :L296
    3341 -> :L294
    3355 -> :L292
    3356 -> :L290
    3363 -> :L288
    3364 -> :L286
    3365 -> :L284
    3366 -> :L282
    3368 -> :L280
    3369 -> :L278
    3370 -> :L276
    3371 -> :L274
    3387 -> :L272
    3395 -> :L270
    3397 -> :L268
    3398 -> :L266
    3418 -> :L264
    3420 -> :L262
    3421 -> :L260
    3422 -> :L258
    3426 -> :L256
    3427 -> :L254
    3429 -> :L252
    3431 -> :L250
    3436 -> :L248
    3438 -> :L246
    3439 -> :L244
    3445 -> :L242
    3446 -> :L240
    3447 -> :L238
    3453 -> :L236
    3455 -> :L234
    3462 -> :L232
    3463 -> :L230
    3464 -> :L228
    3465 -> :L226
    3466 -> :L224
    3469 -> :L222
    3476 -> :L220
    3478 -> :L218
    3479 -> :L216
    3480 -> :L214
    3481 -> :L212
    3482 -> :L210
    3483 -> :L208
    3486 -> :L206
    3487 -> :L204
    3488 -> :L202
    3489 -> :L200
    3490 -> :L198
    3491 -> :L196
    3492 -> :L194
    3493 -> :L192
    3494 -> :L190
    3495 -> :L188
    3496 -> :L186
    3497 -> :L184
    3498 -> :L182
    3499 -> :L180
    3500 -> :L178
    3501 -> :L176
    3507 -> :L174
    3509 -> :L172
    3511 -> :L170
    3512 -> :L168
    3513 -> :L166
    3515 -> :L164
    3518 -> :L162
    3521 -> :L160
    3522 -> :L158
    3524 -> :L156
    3527 -> :L154
    3532 -> :L152
    3550 -> :L150
    3569 -> :L148
    3573 -> :L146
    3574 -> :L144
    3575 -> :L142
    3576 -> :L140
    3579 -> :L138
    3580 -> :L136
    3581 -> :L134
    3582 -> :L132
    3586 -> :L130
    3587 -> :L128
    3588 -> :L126
    3591 -> :L124
    3593 -> :L122
    3600 -> :L120
    3635 -> :L118
    3645 -> :L116
    3649 -> :L114
    3651 -> :L112
    3653 -> :L110
    3662 -> :L108
    3663 -> :L106
    3664 -> :L104
    3665 -> :L102
    3666 -> :L100
    3668 -> :L98
    3669 -> :L96
    3670 -> :L94
    3672 -> :L92
    3673 -> :L90
    3674 -> :L88
    3675 -> :L86
    3676 -> :L84
    3679 -> :L82
    3680 -> :L80
    3681 -> :L78
    3683 -> :L76
    3685 -> :L74
    3686 -> :L72
    3687 -> :L70
    3695 -> :L68
    3696 -> :L66
    3699 -> :L64
    3700 -> :L62
    3702 -> :L60
    3703 -> :L58
    3704 -> :L56
    3705 -> :L54
    3706 -> :L52
    3707 -> :L50
    3710 -> :L48
    3712 -> :L46
    3714 -> :L44
    3715 -> :L42
    3718 -> :L40
    3724 -> :L38
    3730 -> :L36
    3742 -> :L34
    3748 -> :L32
    3749 -> :L30
    3755 -> :L28
    3757 -> :L26
    3759 -> :L24
    3761 -> :L22
    3763 -> :L20
    3768 -> :L18
    3775 -> :L16
    3791 -> :L14
    3804 -> :L12
    3827 -> :L10
    3852 -> :L8
    3867 -> :L6
    3879 -> :L4
    3891 -> :L2
    3901 -> :L0
  .end sparse-switch
  :L728
  .packed-switch 0
    :L726
    :L725
    :L724
    :L723
    :L722
    :L721
    :L720
    :L719
    :L718
    :L717
    :L716
    :L715
    :L714
    :L713
    :L712
    :L711
    :L710
    :L709
    :L708
    :L707
    :L706
    :L705
    :L704
    :L703
    :L702
    :L701
    :L700
    :L699
    :L698
    :L697
    :L696
    :L695
    :L694
    :L693
    :L692
    :L691
    :L690
    :L689
    :L688
    :L687
    :L686
    :L685
    :L684
    :L683
    :L682
    :L681
    :L680
    :L679
    :L678
    :L677
    :L676
    :L675
    :L674
    :L673
    :L672
    :L671
    :L670
    :L669
    :L668
    :L667
    :L666
    :L665
    :L664
    :L663
    :L662
    :L661
    :L660
    :L659
    :L658
    :L657
    :L656
    :L655
    :L654
    :L653
    :L652
    :L651
    :L650
    :L649
    :L648
    :L647
    :L646
    :L645
    :L644
    :L643
    :L642
    :L641
    :L640
    :L639
    :L638
    :L637
    :L636
    :L635
    :L634
    :L633
    :L632
    :L631
    :L630
    :L629
    :L628
    :L627
    :L626
    :L625
    :L624
    :L623
    :L622
    :L621
    :L620
    :L619
    :L618
    :L617
    :L616
    :L615
    :L614
    :L613
    :L612
    :L611
    :L610
    :L609
    :L608
    :L607
    :L606
    :L605
    :L604
    :L603
    :L602
    :L601
    :L600
    :L599
    :L598
    :L597
    :L596
    :L595
    :L594
    :L593
    :L592
    :L591
    :L590
    :L589
    :L588
    :L587
    :L586
    :L585
    :L584
    :L583
    :L582
    :L581
    :L580
    :L579
    :L578
    :L577
    :L576
    :L575
    :L574
    :L573
    :L572
    :L571
    :L570
    :L569
    :L568
    :L567
    :L566
    :L565
    :L564
    :L563
    :L562
    :L561
    :L560
    :L559
    :L558
    :L557
    :L556
    :L555
    :L554
    :L553
    :L552
    :L551
    :L550
    :L549
    :L548
    :L547
    :L546
    :L545
    :L544
    :L543
    :L542
    :L541
    :L540
    :L539
    :L538
    :L537
    :L536
    :L535
    :L534
    :L533
    :L532
    :L531
    :L530
    :L529
    :L528
    :L527
    :L526
    :L525
    :L524
    :L523
    :L522
    :L521
    :L520
    :L519
    :L518
    :L517
    :L516
    :L515
    :L514
    :L513
    :L512
    :L511
    :L510
    :L509
    :L508
    :L507
    :L506
    :L505
    :L504
    :L503
    :L502
    :L501
    :L500
    :L499
    :L498
    :L497
    :L496
    :L495
    :L494
    :L493
    :L492
    :L491
    :L490
    :L489
    :L488
    :L487
    :L486
    :L485
  .end packed-switch
.end method

.method public static getLibraryMasterCountriesEnglish()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
  .registers 11
  .line 1420
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 1421
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Andorra"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ad"
    const-string v5, "376"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1422
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "United Arab Emirates (UAE)"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ae"
    const-string v5, "971"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1423
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Afghanistan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "af"
    const-string v5, "93"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1424
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Antigua and Barbuda"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ag"
    const-string v5, "1"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1425
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Anguilla"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ai"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1426
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Albania"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "al"
    const-string v6, "355"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1427
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Armenia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "am"
    const-string v6, "374"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1428
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Angola"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ao"
    const-string v6, "244"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1429
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Antarctica"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "aq"
    const-string v6, "672"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1430
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Argentina"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ar"
    const-string v7, "54"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1431
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "American Samoa"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "as"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1432
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Austria"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "at"
    const-string v7, "43"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1433
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Australia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "au"
    const-string v7, "61"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1434
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Aruba"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "aw"
    const-string v8, "297"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1435
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string/jumbo v2, "\u00c5land Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ax"
    const-string v8, "358"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1436
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Azerbaijan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "az"
    const-string v9, "994"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1437
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bosnia And Herzegovina"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ba"
    const-string v9, "387"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1438
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Barbados"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bb"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1439
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bangladesh"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bd"
    const-string v9, "880"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1440
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Belgium"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "be"
    const-string v9, "32"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1441
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Burkina Faso"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bf"
    const-string v9, "226"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1442
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bulgaria"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bg"
    const-string v9, "359"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1443
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bahrain"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bh"
    const-string v9, "973"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1444
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Burundi"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bi"
    const-string v9, "257"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1445
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Benin"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bj"
    const-string v9, "229"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1446
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saint Barth\u00e9lemy"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bl"
    const-string v9, "590"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1447
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bermuda"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bm"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1448
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Brunei Darussalam"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bn"
    const-string v10, "673"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1449
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bolivia, Plurinational State Of"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bo"
    const-string v10, "591"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1450
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Brazil"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "br"
    const-string v10, "55"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1451
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bahamas"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bs"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1452
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Bhutan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bt"
    const-string v10, "975"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1453
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Botswana"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bw"
    const-string v10, "267"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1454
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Belarus"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "by"
    const-string v10, "375"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1455
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Belize"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "bz"
    const-string v10, "501"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1456
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Canada"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ca"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1457
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cocos (keeling) Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cc"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1458
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Congo, The Democratic Republic Of The"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cd"
    const-string v10, "243"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1459
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Central African Republic"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cf"
    const-string v10, "236"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1460
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Congo"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cg"
    const-string v10, "242"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1461
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Switzerland"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ch"
    const-string v10, "41"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1462
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "C\u00f4te D'ivoire"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ci"
    const-string v10, "225"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1463
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cook Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ck"
    const-string v10, "682"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1464
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Chile"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cl"
    const-string v10, "56"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1465
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cameroon"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cm"
    const-string v10, "237"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1466
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "China"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cn"
    const-string v10, "86"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1467
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Colombia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "co"
    const-string v10, "57"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1468
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Costa Rica"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cr"
    const-string v10, "506"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1469
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cuba"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cu"
    const-string v10, "53"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1470
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cape Verde"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cv"
    const-string v10, "238"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1471
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cura\u00e7ao"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cw"
    const-string v10, "599"
    invoke-direct { v1, v4, v10, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1472
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Christmas Island"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cx"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1473
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cyprus"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cy"
    const-string v7, "357"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1474
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Czech Republic"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "cz"
    const-string v7, "420"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1475
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Germany"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "de"
    const-string v7, "49"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1476
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Djibouti"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "dj"
    const-string v7, "253"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1477
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Denmark"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "dk"
    const-string v7, "45"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1478
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Dominica"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "dm"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1479
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Dominican Republic"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "do"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1480
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Algeria"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "dz"
    const-string v7, "213"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1481
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Ecuador"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ec"
    const-string v7, "593"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1482
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Estonia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ee"
    const-string v7, "372"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1483
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Egypt"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "eg"
    const-string v7, "20"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1484
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Eritrea"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "er"
    const-string v7, "291"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1485
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Spain"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "es"
    const-string v7, "34"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1486
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Ethiopia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "et"
    const-string v7, "251"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1487
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Finland"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "fi"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1488
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Fiji"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "fj"
    const-string v7, "679"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1489
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Falkland Islands (malvinas)"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "fk"
    const-string v7, "500"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1490
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Micronesia, Federated States Of"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "fm"
    const-string v7, "691"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1491
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Faroe Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "fo"
    const-string v7, "298"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1492
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "France"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "fr"
    const-string v7, "33"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1493
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Gabon"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ga"
    const-string v7, "241"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1494
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "United Kingdom"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gb"
    const-string v7, "44"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1495
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Grenada"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gd"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1496
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Georgia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ge"
    const-string v8, "995"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1497
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "French Guyana"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gf"
    const-string v8, "594"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1498
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Ghana"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gh"
    const-string v8, "233"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1499
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Gibraltar"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gi"
    const-string v8, "350"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1500
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Greenland"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gl"
    const-string v8, "299"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1501
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Gambia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gm"
    const-string v8, "220"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1502
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Guinea"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gn"
    const-string v8, "224"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1503
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Guadeloupe"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gp"
    const-string v8, "450"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1504
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Equatorial Guinea"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gq"
    const-string v8, "240"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1505
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Greece"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gr"
    const-string v8, "30"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1506
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Guatemala"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gt"
    const-string v8, "502"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1507
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Guam"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gu"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1508
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Guinea-bissau"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gw"
    const-string v8, "245"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1509
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Guyana"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "gy"
    const-string v8, "592"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1510
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Hong Kong"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "hk"
    const-string v8, "852"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1511
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Honduras"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "hn"
    const-string v8, "504"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1512
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Croatia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "hr"
    const-string v8, "385"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1513
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Haiti"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ht"
    const-string v8, "509"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1514
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Hungary"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "hu"
    const-string v8, "36"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1515
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Indonesia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "id"
    const-string v8, "62"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1516
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Ireland"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ie"
    const-string v8, "353"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1517
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Israel"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "il"
    const-string v8, "972"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1518
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Isle Of Man"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "im"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1519
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Iceland"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "is"
    const-string v8, "354"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1520
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "India"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "in"
    const-string v8, "91"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1521
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "British Indian Ocean Territory"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "io"
    const-string v8, "246"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1522
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Iraq"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "iq"
    const-string v8, "964"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1523
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Iran, Islamic Republic Of"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ir"
    const-string v8, "98"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1524
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Italy"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "it"
    const-string v8, "39"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1525
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Jersey "
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "je"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1526
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Jamaica"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "jm"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1527
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Jordan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "jo"
    const-string v7, "962"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1528
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Japan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "jp"
    const-string v7, "81"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1529
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Kenya"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ke"
    const-string v7, "254"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1530
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Kyrgyzstan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "kg"
    const-string v7, "996"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1531
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cambodia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "kh"
    const-string v7, "855"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1532
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Kiribati"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ki"
    const-string v7, "686"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1533
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Comoros"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "km"
    const-string v7, "269"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1534
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saint Kitts and Nevis"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "kn"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1535
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "North Korea"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "kp"
    const-string v7, "850"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1536
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "South Korea"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "kr"
    const-string v7, "82"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1537
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Kuwait"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "kw"
    const-string v7, "965"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1538
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Cayman Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ky"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1539
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Kazakhstan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "kz"
    const-string v7, "7"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1540
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Lao People's Democratic Republic"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "la"
    const-string v8, "856"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1541
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Lebanon"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "lb"
    const-string v8, "961"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1542
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saint Lucia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "lc"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1543
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Liechtenstein"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "li"
    const-string v8, "423"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1544
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Sri Lanka"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "lk"
    const-string v8, "94"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1545
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Liberia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "lr"
    const-string v8, "231"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1546
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Lesotho"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ls"
    const-string v8, "266"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1547
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Lithuania"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "lt"
    const-string v8, "370"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1548
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Luxembourg"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "lu"
    const-string v8, "352"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1549
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Latvia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "lv"
    const-string v8, "371"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1550
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Libya"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ly"
    const-string v8, "218"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1551
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Morocco"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ma"
    const-string v8, "212"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1552
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Monaco"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mc"
    const-string v8, "377"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1553
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Moldova, Republic Of"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "md"
    const-string v8, "373"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1554
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Montenegro"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "me"
    const-string v8, "382"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1555
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saint Martin"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mf"
    invoke-direct { v1, v4, v9, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1556
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Madagascar"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mg"
    const-string v8, "261"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1557
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Marshall Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mh"
    const-string v8, "692"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1558
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Macedonia (FYROM)"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mk"
    const-string v8, "389"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1559
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Mali"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ml"
    const-string v8, "223"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1560
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Myanmar"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mm"
    const-string v8, "95"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1561
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Mongolia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mn"
    const-string v8, "976"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1562
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Macau"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mo"
    const-string v8, "853"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1563
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Northern Mariana Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mp"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1564
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Martinique"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mq"
    const-string v8, "596"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1565
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Mauritania"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mr"
    const-string v8, "222"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1566
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Montserrat"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ms"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1567
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Malta"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mt"
    const-string v8, "356"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1568
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Mauritius"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mu"
    const-string v8, "230"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1569
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Maldives"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mv"
    const-string v8, "960"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1570
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Malawi"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mw"
    const-string v8, "265"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1571
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Mexico"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mx"
    const-string v8, "52"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1572
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Malaysia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "my"
    const-string v8, "60"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1573
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Mozambique"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "mz"
    const-string v8, "258"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1574
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Namibia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "na"
    const-string v8, "264"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1575
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "New Caledonia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "nc"
    const-string v8, "687"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1576
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Niger"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ne"
    const-string v8, "227"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1577
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Norfolk Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "nf"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1578
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Nigeria"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ng"
    const-string v6, "234"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1579
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Nicaragua"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ni"
    const-string v6, "505"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1580
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Netherlands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "nl"
    const-string v6, "31"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1581
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Norway"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "no"
    const-string v6, "47"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1582
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Nepal"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "np"
    const-string v6, "977"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1583
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Nauru"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "nr"
    const-string v6, "674"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1584
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Niue"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "nu"
    const-string v6, "683"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1585
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "New Zealand"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "nz"
    const-string v6, "64"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1586
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Oman"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "om"
    const-string v6, "968"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1587
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Panama"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pa"
    const-string v6, "507"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1588
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Peru"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pe"
    const-string v6, "51"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1589
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "French Polynesia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pf"
    const-string v6, "689"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1590
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Papua New Guinea"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pg"
    const-string v6, "675"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1591
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Philippines"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ph"
    const-string v6, "63"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1592
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Pakistan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pk"
    const-string v6, "92"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1593
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Poland"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pl"
    const-string v6, "48"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1594
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saint Pierre And Miquelon"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pm"
    const-string v6, "508"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1595
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Pitcairn Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pn"
    const-string v6, "870"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1596
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Puerto Rico"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pr"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1597
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Palestine"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ps"
    const-string v6, "970"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1598
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Portugal"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pt"
    const-string v6, "351"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1599
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Palau"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "pw"
    const-string v6, "680"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1600
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Paraguay"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "py"
    const-string v6, "595"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1601
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Qatar"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "qa"
    const-string v6, "974"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1602
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "R\u00e9union"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "re"
    const-string v6, "262"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1603
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Romania"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ro"
    const-string v8, "40"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1604
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Serbia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "rs"
    const-string v8, "381"
    invoke-direct { v1, v4, v8, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1605
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Russian Federation"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ru"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1606
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Rwanda"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "rw"
    const-string v7, "250"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1607
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saudi Arabia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sa"
    const-string v7, "966"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1608
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Solomon Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sb"
    const-string v7, "677"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1609
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Seychelles"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sc"
    const-string v7, "248"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1610
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Sudan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sd"
    const-string v7, "249"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1611
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Sweden"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "se"
    const-string v7, "46"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1612
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Singapore"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sg"
    const-string v7, "65"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1613
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saint Helena, Ascension And Tristan Da Cunha"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sh"
    const-string v7, "290"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1614
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Slovenia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "si"
    const-string v7, "386"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1615
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Slovakia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sk"
    const-string v7, "421"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1616
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Sierra Leone"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sl"
    const-string v7, "232"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1617
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "San Marino"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sm"
    const-string v7, "378"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1618
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Senegal"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sn"
    const-string v7, "221"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1619
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Somalia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "so"
    const-string v7, "252"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1620
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Suriname"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sr"
    const-string v7, "597"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1621
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "South Sudan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "ss"
    const-string v7, "211"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1622
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Sao Tome And Principe"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "st"
    const-string v7, "239"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1623
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "El Salvador"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sv"
    const-string v7, "503"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1624
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Sint Maarten"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sx"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1625
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Syrian Arab Republic"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sy"
    const-string v7, "963"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1626
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Swaziland"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "sz"
    const-string v7, "268"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1627
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Turks and Caicos Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "tc"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1628
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Chad"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string v4, "td"
    const-string v7, "235"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1629
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Togo"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tg"
    const-string v7, "228"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1630
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Thailand"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "th"
    const-string v7, "66"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1631
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Tajikistan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tj"
    const-string v7, "992"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1632
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Tokelau"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tk"
    const-string v7, "690"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1633
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Timor-leste"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tl"
    const-string v7, "670"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1634
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Turkmenistan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tm"
    const-string v7, "993"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1635
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Tunisia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tn"
    const-string v7, "216"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1636
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Tonga"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "to"
    const-string v7, "676"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1637
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Turkey"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tr"
    const-string v7, "90"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1638
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Trinidad &amp; Tobago"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tt"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1639
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Tuvalu"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tv"
    const-string v7, "688"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1640
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Taiwan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tw"
    const-string v7, "886"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1641
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Tanzania, United Republic Of"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "tz"
    const-string v7, "255"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1642
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Ukraine"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "ua"
    const-string v7, "380"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1643
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Uganda"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "ug"
    const-string v7, "256"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1644
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "United States"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "us"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1645
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Uruguay"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "uy"
    const-string v7, "598"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1646
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Uzbekistan"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "uz"
    const-string v7, "998"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1647
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Holy See (vatican City State)"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "va"
    const-string v7, "379"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1648
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Saint Vincent &amp; The Grenadines"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "vc"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1649
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Venezuela, Bolivarian Republic Of"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "ve"
    const-string v7, "58"
    invoke-direct { v1, v4, v7, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1650
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "British Virgin Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "vg"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1651
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "US Virgin Islands"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "vi"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1652
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Vietnam"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "vn"
    const-string v5, "84"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1653
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Vanuatu"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "vu"
    const-string v5, "678"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1654
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Wallis And Futuna"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "wf"
    const-string v5, "681"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1655
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Samoa"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "ws"
    const-string v5, "685"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1656
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Kosovo"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "xk"
    const-string v5, "383"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1657
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Yemen"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "ye"
    const-string v5, "967"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1658
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Mayotte"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "yt"
    invoke-direct { v1, v4, v6, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1659
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "South Africa"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "za"
    const-string v5, "27"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1660
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Zambia"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "zm"
    const-string v5, "260"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1661
    new-instance v1, Lcom/hbb20/CCPCountry;
    const-string v2, "Zimbabwe"
    sget v3, Lcom/hbb20/CCPCountry;->DEFAULT_FLAG_RES:I
    const-string/jumbo v4, "zw"
    const-string v5, "263"
    invoke-direct { v1, v4, v5, v2, v3 }, Lcom/hbb20/CCPCountry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method public static getLibraryMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/util/List;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "language"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/hbb20/CountryCodePicker$Language;",
      ")",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 1413
    sget-object v0, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
    if-eqz v0, :L0
    if-ne p1, v0, :L0
    sget-object v0, Lcom/hbb20/CCPCountry;->loadedLibraryMaterList:Ljava/util/List;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 1414
    invoke-static { p0, p1 }, Lcom/hbb20/CCPCountry;->loadDataFromXML(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)V
  :L1
  .line 1416
    sget-object p0, Lcom/hbb20/CCPCountry;->loadedLibraryMaterList:Ljava/util/List;
    return-object p0
.end method

.method static getLoadedLibraryMasterListLanguage()Lcom/hbb20/CountryCodePicker$Language;
  .registers 1
  .line 72
    sget-object v0, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
    return-object v0
.end method

.method public static getLoadedLibraryMaterList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
  .registers 1
  .line 80
    sget-object v0, Lcom/hbb20/CCPCountry;->loadedLibraryMaterList:Ljava/util/List;
    return-object v0
.end method

.method public static getNoResultFoundAckMessage(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "language"
    }
  .end annotation
  .registers 3
  .line 169
    sget-object v0, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
    if-eqz v0, :L0
    if-ne v0, p1, :L0
    sget-object v0, Lcom/hbb20/CCPCountry;->noResultFoundAckMessage:Ljava/lang/String;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 170
    invoke-static { p0, p1 }, Lcom/hbb20/CCPCountry;->loadDataFromXML(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)V
  :L1
  .line 172
    sget-object p0, Lcom/hbb20/CCPCountry;->noResultFoundAckMessage:Ljava/lang/String;
    return-object p0
.end method

.method public static getSearchHintMessage(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "language"
    }
  .end annotation
  .registers 3
  .line 162
    sget-object v0, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
    if-eqz v0, :L0
    if-ne v0, p1, :L0
    sget-object v0, Lcom/hbb20/CCPCountry;->searchHintMessage:Ljava/lang/String;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 163
    invoke-static { p0, p1 }, Lcom/hbb20/CCPCountry;->loadDataFromXML(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)V
  :L1
  .line 165
    sget-object p0, Lcom/hbb20/CCPCountry;->searchHintMessage:Ljava/lang/String;
    return-object p0
.end method

.method static loadDataFromXML(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "language"
    }
  .end annotation
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L0 .. :L1 } :L21
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L19
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L17
  .catchall { :L0 .. :L1 } :L16
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L3 .. :L6 } :L15
  .catch Ljava/io/IOException; { :L3 .. :L6 } :L14
  .catch Ljava/lang/Exception; { :L3 .. :L6 } :L13
  .catchall { :L3 .. :L6 } :L16
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L7 .. :L12 } :L15
  .catch Ljava/io/IOException; { :L7 .. :L12 } :L14
  .catch Ljava/lang/Exception; { :L7 .. :L12 } :L13
  .catchall { :L7 .. :L12 } :L16
  .registers 10
    const-string v0, "ccp_"
  .line 94
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 95
    const-string v2, ""
  :L0
  .line 97
    invoke-static { }, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;
    move-result-object v3
  .line 98
    invoke-virtual { v3 }, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;
    move-result-object v3
  .line 99
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 100
    invoke-virtual { p1 }, Lcom/hbb20/CountryCodePicker$Language;->toString()Ljava/lang/String;
    move-result-object v0
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { v0, v7 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v6, "raw"
  .line 101
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p0
  .line 100
    invoke-virtual { v5, v0, v6, p0 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
  .line 99
    invoke-virtual { v4, p0 }, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object p0
  .line 102
    const-string v0, "UTF-8"
    invoke-interface { v3, p0, v0 }, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V
  .line 103
    invoke-interface { v3 }, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I
    move-result p0
  :L1
    move-object v0, v2
    move-object v4, v0
  :L2
    const/4 v5, 1
    if-eq p0, v5, :L11
  :L3
  .line 105
    invoke-interface { v3 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v5
    const/4 v6, 3
    if-eq p0, v6, :L4
    goto :L10
  :L4
  .line 110
    const-string p0, "country"
    invoke-virtual { v5, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    const/4 v6, 0
    if-eqz p0, :L5
  .line 111
    new-instance p0, Lcom/hbb20/CCPCountry;
    invoke-direct { p0 }, Lcom/hbb20/CCPCountry;-><init>()V
  .line 112
    const-string v5, "name_code"
    invoke-interface { v3, v6, v5 }, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p0, v5 }, Lcom/hbb20/CCPCountry;->setNameCode(Ljava/lang/String;)V
  .line 113
    const-string v5, "phone_code"
    invoke-interface { v3, v6, v5 }, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p0, v5 }, Lcom/hbb20/CCPCountry;->setPhoneCode(Ljava/lang/String;)V
  .line 114
    const-string v5, "english_name"
    invoke-interface { v3, v6, v5 }, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p0, v5 }, Lcom/hbb20/CCPCountry;->setEnglishName(Ljava/lang/String;)V
  .line 115
    const-string v5, "name"
    invoke-interface { v3, v6, v5 }, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p0, v5 }, Lcom/hbb20/CCPCountry;->setName(Ljava/lang/String;)V
  .line 116
    invoke-interface { v1, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L10
  :L5
  .line 117
    const-string p0, "ccp_dialog_title"
    invoke-virtual { v5, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
  :L6
    const-string/jumbo v7, "translation"
    if-eqz p0, :L8
  :L7
  .line 118
    invoke-interface { v3, v6, v7 }, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    move-object v2, p0
    goto :L10
  :L8
  .line 119
    const-string p0, "ccp_dialog_search_hint_message"
    invoke-virtual { v5, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L9
  .line 120
    invoke-interface { v3, v6, v7 }, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    move-object v0, p0
    goto :L10
  :L9
  .line 121
    const-string p0, "ccp_dialog_no_result_ack_message"
    invoke-virtual { v5, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L10
  .line 122
    invoke-interface { v3, v6, v7 }, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    move-object v4, p0
  :L10
  .line 126
    invoke-interface { v3 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-result p0
    goto :L2
  :L11
  .line 128
    sput-object p1, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
  :L12
    goto :L23
  :L13
    move-exception p0
    goto :L18
  :L14
    move-exception p0
    goto :L20
  :L15
    move-exception p0
    goto :L22
  :L16
    move-exception p0
  .line 137
    throw p0
  :L17
    move-exception p0
    move-object v0, v2
    move-object v4, v0
  :L18
  .line 134
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    goto :L23
  :L19
    move-exception p0
    move-object v0, v2
    move-object v4, v0
  :L20
  .line 132
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    goto :L23
  :L21
    move-exception p0
    move-object v0, v2
    move-object v4, v0
  :L22
  .line 130
    invoke-virtual { p0 }, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
  :L23
  .line 140
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result p0
    if-nez p0, :L24
  .line 141
    sget-object p0, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    sput-object p0, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
  .line 142
    invoke-static { }, Lcom/hbb20/CCPCountry;->getLibraryMasterCountriesEnglish()Ljava/util/List;
    move-result-object v1
  :L24
  .line 145
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result p0
    if-lez p0, :L25
    goto :L26
  :L25
    const-string v2, "Select a country"
  :L26
    sput-object v2, Lcom/hbb20/CCPCountry;->dialogTitle:Ljava/lang/String;
  .line 146
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result p0
    if-lez p0, :L27
    goto :L28
  :L27
    const-string v0, "Search..."
  :L28
    sput-object v0, Lcom/hbb20/CCPCountry;->searchHintMessage:Ljava/lang/String;
  .line 147
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result p0
    if-lez p0, :L29
    goto :L30
  :L29
    const-string v4, "Results not found"
  :L30
    sput-object v4, Lcom/hbb20/CCPCountry;->noResultFoundAckMessage:Ljava/lang/String;
  .line 148
    sput-object v1, Lcom/hbb20/CCPCountry;->loadedLibraryMaterList:Ljava/util/List;
  .line 151
    invoke-static { v1 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
    return-void
.end method

.method public static setDialogTitle(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogTitle"
    }
  .end annotation
  .registers 1
  .line 176
    sput-object p0, Lcom/hbb20/CCPCountry;->dialogTitle:Ljava/lang/String;
    return-void
.end method

.method static setLoadedLibraryMasterListLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "loadedLibraryMasterListLanguage"
    }
  .end annotation
  .registers 1
  .line 76
    sput-object p0, Lcom/hbb20/CCPCountry;->loadedLibraryMasterListLanguage:Lcom/hbb20/CountryCodePicker$Language;
    return-void
.end method

.method static setLoadedLibraryMaterList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "loadedLibraryMaterList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;)V"
    }
  .end annotation
  .registers 1
  .line 84
    sput-object p0, Lcom/hbb20/CCPCountry;->loadedLibraryMaterList:Ljava/util/List;
    return-void
.end method

.method public static setNoResultFoundAckMessage(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "noResultFoundAckMessage"
    }
  .end annotation
  .registers 1
  .line 184
    sput-object p0, Lcom/hbb20/CCPCountry;->noResultFoundAckMessage:Ljava/lang/String;
    return-void
.end method

.method public static setSearchHintMessage(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "searchHintMessage"
    }
  .end annotation
  .registers 1
  .line 180
    sput-object p0, Lcom/hbb20/CCPCountry;->searchHintMessage:Ljava/lang/String;
    return-void
.end method

.method public compareTo(Lcom/hbb20/CCPCountry;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "o"
    }
  .end annotation
  .registers 4
  .line 1747
    invoke-static { }, Ljava/text/Collator;->getInstance()Ljava/text/Collator;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CCPCountry;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I
    move-result p1
    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "o"
    }
  .end annotation
  .registers 2
  .line 24
    check-cast p1, Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CCPCountry;->compareTo(Lcom/hbb20/CCPCountry;)I
    move-result p1
    return p1
.end method

.method public getEnglishName()Ljava/lang/String;
  .registers 2
  .line 1666
    iget-object v0, p0, Lcom/hbb20/CCPCountry;->englishName:Ljava/lang/String;
    return-object v0
.end method

.method public getFlagID()I
  .registers 3
  .line 1674
    iget v0, p0, Lcom/hbb20/CCPCountry;->flagResID:I
    const/16 v1, -99
    if-ne v0, v1, :L0
  .line 1675
    invoke-static { p0 }, Lcom/hbb20/CCPCountry;->getFlagMasterResID(Lcom/hbb20/CCPCountry;)I
    move-result v0
    iput v0, p0, Lcom/hbb20/CCPCountry;->flagResID:I
  :L0
  .line 1677
    iget v0, p0, Lcom/hbb20/CCPCountry;->flagResID:I
    return v0
.end method

.method public getName()Ljava/lang/String;
  .registers 2
  .line 1697
    iget-object v0, p0, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
    return-object v0
.end method

.method public getNameCode()Ljava/lang/String;
  .registers 2
  .line 1681
    iget-object v0, p0, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    return-object v0
.end method

.method public getPhoneCode()Ljava/lang/String;
  .registers 2
  .line 1689
    iget-object v0, p0, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
    return-object v0
.end method

.method isEligibleForQuery(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "query"
    }
  .end annotation
  .registers 4
  .line 1723
    invoke-virtual { p1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p1
  .line 1724
    const-string v0, "Name"
    invoke-virtual { p0 }, Lcom/hbb20/CCPCountry;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v0, v1, p1 }, Lcom/hbb20/CCPCountry;->containsQueryWord(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "NameCode"
  .line 1725
    invoke-virtual { p0 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v0, v1, p1 }, Lcom/hbb20/CCPCountry;->containsQueryWord(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "PhoneCode"
  .line 1726
    invoke-virtual { p0 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v0, v1, p1 }, Lcom/hbb20/CCPCountry;->containsQueryWord(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "EnglishName"
  .line 1727
    invoke-virtual { p0 }, Lcom/hbb20/CCPCountry;->getEnglishName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0, v0, v1, p1 }, Lcom/hbb20/CCPCountry;->containsQueryWord(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method

.method public log()V
  .catch Ljava/lang/NullPointerException; { :L0 .. :L1 } :L2
  .registers 5
  .line 1706
    const-string v0, ":"
  .line 0
    const-string v1, "Country->"
  :L0
  .line 1706
    sget-object v2, Lcom/hbb20/CCPCountry;->TAG:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, p0, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L1
    return-void
  :L2
  .line 1708
    sget-object v0, Lcom/hbb20/CCPCountry;->TAG:Ljava/lang/String;
    const-string v1, "Null"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method logString()Ljava/lang/String;
  .registers 3
  .line 1713
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " +"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public setEnglishName(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "englishName"
    }
  .end annotation
  .registers 2
  .line 1670
    iput-object p1, p0, Lcom/hbb20/CCPCountry;->englishName:Ljava/lang/String;
    return-void
.end method

.method public setName(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 1701
    iput-object p1, p0, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
    return-void
.end method

.method public setNameCode(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "nameCode"
    }
  .end annotation
  .registers 2
  .line 1685
    iput-object p1, p0, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    return-void
.end method

.method public setPhoneCode(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "phoneCode"
    }
  .end annotation
  .registers 2
  .line 1693
    iput-object p1, p0, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
    return-void
.end method
