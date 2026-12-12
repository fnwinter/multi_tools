.class public Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
.super Ljava/lang/Object;
.source "ShortNumberInfo.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  }
.end annotation

.field private final static REGIONS_WHERE_EMERGENCY_NUMBERS_MUST_BE_EXACT:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final static logger:Ljava/util/logging/Logger;

.field private final countryCallingCodeToRegionCodeMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
.end field

.field private final matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;

.field private final metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;

.method static constructor <clinit>()V
  .registers 2
  .line 44
    const-class v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->logger:Ljava/util/logging/Logger;
  .line 48
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    sput-object v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->REGIONS_WHERE_EMERGENCY_NUMBERS_MUST_BE_EXACT:Ljava/util/Set;
  .line 51
    const-string v1, "BR"
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 52
    const-string v1, "CL"
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 53
    const-string v1, "NI"
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method constructor <init>(Lio/michaelrocks/libphonenumber/android/MetadataSource;Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "metadataSource",
      "matcherApi"
    }
  .end annotation
  .registers 3
  .line 77
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 78
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
  .line 79
    iput-object p2, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
  .line 82
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/CountryCodeToRegionCodeMap;->getCountryCodeToRegionCodeMap()Ljava/util/Map;
    move-result-object p1
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    return-void
.end method

.method private static getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 4
  .line 535
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 536
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->isItalianLeadingZero()Z
    move-result v1
    if-eqz v1, :L0
  .line 537
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNumberOfLeadingZeros()I
    move-result v1
    new-array v1, v1, [C
    const/16 v2, 48
  .line 538
    invoke-static { v1, v2 }, Ljava/util/Arrays;->fill([CC)V
  .line 539
    new-instance v2, Ljava/lang/String;
    invoke-direct { v2, v1 }, Ljava/lang/String;-><init>([C)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
  .line 541
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
  .line 542
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private getRegionCodeForShortNumberFromRegionList(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionCodes"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 6
  .line 317
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 319
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v2, 1
    if-ne v0, v2, :L1
    const/4 p1, 0
  .line 320
    invoke-interface { p2, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
  :L1
  .line 322
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 323
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 324
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v2, v0 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v2
    if-eqz v2, :L2
  .line 326
    invoke-virtual { v2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getShortCode()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v2
    invoke-direct { p0, p1, v2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v2
    if-eqz v2, :L2
    return-object v0
  :L3
    return-object v1
.end method

.method private getRegionCodesForCountryCode(I)Ljava/util/List;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 91
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/List;
    if-nez p1, :L0
  .line 92
    new-instance p1, Ljava/util/ArrayList;
    const/4 v0, 0
    invoke-direct { p1, v0 }, Ljava/util/ArrayList;-><init>(I)V
  :L0
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method private matchesEmergencyNumberHelper(Ljava/lang/CharSequence;Ljava/lang/String;Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "regionCode",
      "allowPrefixMatch"
    }
  .end annotation
  .registers 7
  .line 433
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->extractPossibleNumber(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
  .line 434
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->PLUS_CHARS_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 440
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-eqz v0, :L3
  .line 441
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->hasEmergency()Z
    move-result v2
    if-nez v2, :L1
    goto :L3
  :L1
  .line 445
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
    if-eqz p3, :L2
  .line 446
    sget-object p3, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->REGIONS_WHERE_EMERGENCY_NUMBERS_MUST_BE_EXACT:Ljava/util/Set;
  .line 447
    invoke-interface { p3, p2 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L2
    const/4 v1, 1
  :L2
  .line 448
    iget-object p2, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getEmergency()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p3
    invoke-interface { p2, p1, p3, v1 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result p1
    return p1
  :L3
    return v1
.end method

.method private matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "numberDesc"
    }
  .end annotation
  .registers 6
  .line 549
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthCount()I
    move-result v0
    const/4 v1, 0
    if-lez v0, :L0
  .line 550
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v0
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    return v1
  :L0
  .line 553
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    invoke-interface { v0, p1, p2, v1 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result p1
    return p1
.end method

.method private regionDialingFromMatchesNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionDialingFrom"
    }
  .end annotation
  .registers 3
  .line 102
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result p1
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getRegionCodesForCountryCode(I)Ljava/util/List;
    move-result-object p1
  .line 103
    invoke-interface { p1, p2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public connectsToEmergencyNumber(Ljava/lang/String;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionCode"
    }
  .end annotation
  .registers 4
    const/4 v0, 1
  .line 412
    invoke-direct { p0, p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesEmergencyNumberHelper(Ljava/lang/CharSequence;Ljava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method getExampleShortNumber(Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 4
  .line 351
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v0, p1 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
  .line 352
    const-string v0, ""
    if-nez p1, :L0
    return-object v0
  :L0
  .line 355
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getShortCode()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
  .line 356
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result v1
    if-eqz v1, :L1
  .line 357
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getExampleNumber()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
    return-object v0
.end method

.method getExampleShortNumberForCost(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "regionCode",
      "cost"
    }
  .end annotation
  .registers 5
  .line 372
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v0, p1 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
  .line 373
    const-string v0, ""
    if-nez p1, :L0
    return-object v0
  :L0
  .line 377
    sget-object v1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$1;->$SwitchMap$io$michaelrocks$libphonenumber$android$ShortNumberInfo$ShortNumberCost:[I
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->ordinal()I
    move-result p2
    aget p2, v1, p2
    const/4 v1, 1
    if-eq p2, v1, :L3
    const/4 v1, 3
    if-eq p2, v1, :L2
    const/4 v1, 4
    if-eq p2, v1, :L1
    const/4 p1, 0
    goto :L4
  :L1
  .line 379
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getTollFree()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    goto :L4
  :L2
  .line 382
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getStandardRate()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    goto :L4
  :L3
  .line 385
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPremiumRate()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
  :L4
    if-eqz p1, :L5
  .line 391
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result p2
    if-eqz p2, :L5
  .line 392
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getExampleNumber()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L5
    return-object v0
.end method

.method public getExpectedCost(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 10
  .line 281
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getRegionCodesForCountryCode(I)Ljava/util/List;
    move-result-object v0
  .line 282
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-nez v1, :L0
  .line 283
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L0
  .line 285
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 1
    if-ne v1, v2, :L1
    const/4 v1, 0
  .line 286
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getExpectedCostForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    move-result-object p1
    return-object p1
  :L1
  .line 288
    sget-object v1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->TOLL_FREE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .line 289
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
  .line 290
    invoke-virtual { p0, p1, v3 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getExpectedCostForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    move-result-object v3
  .line 291
    sget-object v4, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$1;->$SwitchMap$io$michaelrocks$libphonenumber$android$ShortNumberInfo$ShortNumberCost:[I
    invoke-virtual { v3 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->ordinal()I
    move-result v5
    aget v4, v4, v5
    if-eq v4, v2, :L5
    const/4 v5, 2
    if-eq v4, v5, :L4
    const/4 v5, 3
    if-eq v4, v5, :L3
    const/4 v5, 4
    if-eq v4, v5, :L2
  .line 306
    sget-object v4, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->logger:Ljava/util/logging/Logger;
    sget-object v5, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "Unrecognised cost for region: "
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v4, v5, v3 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    goto :L2
  :L3
  .line 298
    sget-object v3, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    if-eq v1, v3, :L2
  .line 299
    sget-object v1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->STANDARD_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    goto :L2
  :L4
  .line 295
    sget-object v1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    goto :L2
  :L5
  .line 293
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->PREMIUM_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L6
    return-object v1
.end method

.method public getExpectedCostForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionDialingFrom"
    }
  .end annotation
  .registers 6
  .line 222
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->regionDialingFromMatchesNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
  .line 223
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L0
  .line 226
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-nez v0, :L1
  .line 229
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L1
  .line 232
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 237
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v1
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v1
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
  .line 238
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L2
  .line 243
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPremiumRate()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v1
    invoke-direct { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v1
    if-eqz v1, :L3
  .line 244
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->PREMIUM_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L3
  .line 246
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getStandardRate()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v1
    invoke-direct { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v1
    if-eqz v1, :L4
  .line 247
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->STANDARD_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L4
  .line 249
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getTollFree()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L5
  .line 250
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->TOLL_FREE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L5
  .line 252
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->isEmergencyNumber(Ljava/lang/CharSequence;Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L6
  .line 254
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->TOLL_FREE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
  :L6
  .line 256
    sget-object p1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p1
.end method

.method getSupportedRegions()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 339
    invoke-static { }, Ljava/util/Collections;->emptySet()Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method

.method public isCarrierSpecific(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 4
  .line 464
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getRegionCodesForCountryCode(I)Ljava/util/List;
    move-result-object v0
  .line 465
    invoke-direct { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getRegionCodeForShortNumberFromRegionList(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/util/List;)Ljava/lang/String;
    move-result-object v0
  .line 466
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 467
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v1, v0 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-eqz v0, :L0
  .line 470
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getCarrierSpecific()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
  .line 469
    invoke-direct { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public isCarrierSpecificForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionDialingFrom"
    }
  .end annotation
  .registers 5
  .line 487
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->regionDialingFromMatchesNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 490
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 491
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
  .line 492
    invoke-interface { v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
    if-eqz p2, :L1
  .line 495
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getCarrierSpecific()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
  .line 494
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 v1, 1
  :L1
    return v1
.end method

.method public isEmergencyNumber(Ljava/lang/CharSequence;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionCode"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 428
    invoke-direct { p0, p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesEmergencyNumberHelper(Ljava/lang/CharSequence;Ljava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public isPossibleShortNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 5
  .line 137
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getRegionCodesForCountryCode(I)Ljava/util/List;
    move-result-object v0
  .line 138
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
  .line 139
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 140
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v2, v1 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v1
    if-nez v1, :L1
    goto :L0
  :L1
  .line 144
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v1
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public isPossibleShortNumberForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionDialingFrom"
    }
  .end annotation
  .registers 5
  .line 115
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->regionDialingFromMatchesNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 118
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
  .line 119
    invoke-interface { v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
    if-nez p2, :L1
    return v1
  :L1
  .line 123
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
  .line 124
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object p2
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { p2, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public isSmsServiceForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionDialingFrom"
    }
  .end annotation
  .registers 5
  .line 512
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->regionDialingFromMatchesNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 515
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
  .line 516
    invoke-interface { v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
    if-eqz p2, :L1
  .line 518
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 519
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getSmsServices()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
  .line 518
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 v1, 1
  :L1
    return v1
.end method

.method public isValidShortNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 5
  .line 188
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getRegionCodesForCountryCode(I)Ljava/util/List;
    move-result-object v0
  .line 189
    invoke-direct { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getRegionCodeForShortNumberFromRegionList(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/util/List;)Ljava/lang/String;
    move-result-object v1
  .line 190
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v2, 1
    if-le v0, v2, :L0
    if-eqz v1, :L0
    return v2
  :L0
  .line 195
    invoke-virtual { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->isValidShortNumberForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public isValidShortNumberForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionDialingFrom"
    }
  .end annotation
  .registers 5
  .line 161
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->regionDialingFromMatchesNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 164
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
  .line 165
    invoke-interface { v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
    if-nez p2, :L1
    return v1
  :L1
  .line 169
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 170
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
  .line 171
    invoke-direct { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-nez v0, :L2
    return v1
  :L2
  .line 174
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getShortCode()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
  .line 175
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;->matchesPossibleNumberAndNationalNumber(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p1
    return p1
.end method
