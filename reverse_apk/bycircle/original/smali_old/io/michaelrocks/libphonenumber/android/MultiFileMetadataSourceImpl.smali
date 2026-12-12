.class final Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;
.super Ljava/lang/Object;
.implements Lio/michaelrocks/libphonenumber/android/MetadataSource;
.source "MultiFileMetadataSourceImpl.java"

.field private final alternateFormatsFilePrefix:Ljava/lang/String;

.field private final geographicalRegions:Ljava/util/concurrent/ConcurrentHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/ConcurrentHashMap<",
      "Ljava/lang/String;",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;"
    }
  .end annotation
.end field

.field private final metadataManager:Lio/michaelrocks/libphonenumber/android/MetadataManager;

.field private final nonGeographicalRegions:Ljava/util/concurrent/ConcurrentHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/ConcurrentHashMap<",
      "Ljava/lang/Integer;",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;"
    }
  .end annotation
.end field

.field private final phoneNumberMetadataFilePrefix:Ljava/lang/String;

.field private final shortNumberFilePrefix:Ljava/lang/String;

.method constructor <init>(Lio/michaelrocks/libphonenumber/android/MetadataLoader;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "metadataLoader"
    }
  .end annotation
  .registers 5
  .line 66
    const-string v0, "/io/michaelrocks/libphonenumber/android/data/PhoneNumberAlternateFormatsProto"
    const-string v1, "/io/michaelrocks/libphonenumber/android/data/ShortNumberMetadataProto"
    const-string v2, "/io/michaelrocks/libphonenumber/android/data/PhoneNumberMetadataProto"
    invoke-direct { p0, v2, v0, v1, p1 }, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/MetadataLoader;)V
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/MetadataLoader;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "phoneNumberMetadataFilePrefix",
      "alternateFormatsFilePrefix",
      "shortNumberFilePrefix",
      "metadataLoader"
    }
  .end annotation
  .registers 6
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 44
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->geographicalRegions:Ljava/util/concurrent/ConcurrentHashMap;
  .line 53
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->nonGeographicalRegions:Ljava/util/concurrent/ConcurrentHashMap;
  .line 58
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->phoneNumberMetadataFilePrefix:Ljava/lang/String;
  .line 59
    iput-object p2, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->alternateFormatsFilePrefix:Ljava/lang/String;
  .line 60
    iput-object p3, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->shortNumberFilePrefix:Ljava/lang/String;
  .line 61
    new-instance p1, Lio/michaelrocks/libphonenumber/android/MetadataManager;
    invoke-direct { p1, p4 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;-><init>(Lio/michaelrocks/libphonenumber/android/MetadataLoader;)V
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->metadataManager:Lio/michaelrocks/libphonenumber/android/MetadataManager;
    return-void
.end method

.method private isNonGeographical(I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .registers 5
  .line 100
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/CountryCodeToRegionCodeMap;->getCountryCodeToRegionCodeMap()Ljava/util/Map;
    move-result-object v0
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/List;
  .line 101
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-ne v0, v2, :L0
    const-string v0, "001"
  .line 102
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    move v1, v2
  :L0
    return v1
.end method

.method public getAlternateFormatsForCountry(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .registers 4
  .line 88
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->metadataManager:Lio/michaelrocks/libphonenumber/android/MetadataManager;
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->alternateFormatsFilePrefix:Ljava/lang/String;
    invoke-virtual { v0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->getAlternateFormatsForCountry(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method

.method public getMetadataForNonGeographicalRegion(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .registers 5
  .line 78
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->isNonGeographical(I)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 82
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->metadataManager:Lio/michaelrocks/libphonenumber/android/MetadataManager;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->nonGeographicalRegions:Ljava/util/concurrent/ConcurrentHashMap;
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->phoneNumberMetadataFilePrefix:Ljava/lang/String;
    invoke-virtual { v0, p1, v1, v2 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->getMetadataFromMultiFilePrefix(Ljava/lang/Object;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method

.method public getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 5
  .line 72
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->metadataManager:Lio/michaelrocks/libphonenumber/android/MetadataManager;
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->geographicalRegions:Ljava/util/concurrent/ConcurrentHashMap;
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->phoneNumberMetadataFilePrefix:Ljava/lang/String;
    invoke-virtual { v0, p1, v1, v2 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->getMetadataFromMultiFilePrefix(Ljava/lang/Object;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method

.method public getShortNumberMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 4
  .line 93
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->metadataManager:Lio/michaelrocks/libphonenumber/android/MetadataManager;
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;->shortNumberFilePrefix:Ljava/lang/String;
    invoke-virtual { v0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->getShortNumberMetadataForRegion(Ljava/lang/String;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method
