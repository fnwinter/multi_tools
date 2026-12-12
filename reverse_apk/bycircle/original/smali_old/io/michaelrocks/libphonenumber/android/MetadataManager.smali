.class final Lio/michaelrocks/libphonenumber/android/MetadataManager;
.super Ljava/lang/Object;
.source "MetadataManager.java"

.field final static ALTERNATE_FORMATS_FILE_PREFIX:Ljava/lang/String; = "/io/michaelrocks/libphonenumber/android/data/PhoneNumberAlternateFormatsProto"

.field final static MULTI_FILE_PHONE_NUMBER_METADATA_FILE_PREFIX:Ljava/lang/String; = "/io/michaelrocks/libphonenumber/android/data/PhoneNumberMetadataProto"

.field final static SHORT_NUMBER_METADATA_FILE_PREFIX:Ljava/lang/String; = "/io/michaelrocks/libphonenumber/android/data/ShortNumberMetadataProto"

.field private final static logger:Ljava/util/logging/Logger;

.field private final alternateFormatsCountryCodes:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final alternateFormatsMap:Ljava/util/concurrent/ConcurrentHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/ConcurrentHashMap<",
      "Ljava/lang/Integer;",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;"
    }
  .end annotation
.end field

.field private final metadataLoader:Lio/michaelrocks/libphonenumber/android/MetadataLoader;

.field private final shortNumberMetadataMap:Ljava/util/concurrent/ConcurrentHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/ConcurrentHashMap<",
      "Ljava/lang/String;",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;"
    }
  .end annotation
.end field

.field private final shortNumberMetadataRegionCodes:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 47
    const-class v0, Lio/michaelrocks/libphonenumber/android/MetadataManager;
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->logger:Ljava/util/logging/Logger;
    return-void
.end method

.method constructor <init>(Lio/michaelrocks/libphonenumber/android/MetadataLoader;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "metadataLoader"
    }
  .end annotation
  .registers 3
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->alternateFormatsMap:Ljava/util/concurrent/ConcurrentHashMap;
  .line 57
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->shortNumberMetadataMap:Ljava/util/concurrent/ConcurrentHashMap;
  .line 63
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/AlternateFormatsCountryCodeSet;->getCountryCodeSet()Ljava/util/Set;
    move-result-object v0
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->alternateFormatsCountryCodes:Ljava/util/Set;
  .line 68
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/ShortNumbersRegionCodeSet;->getRegionCodeSet()Ljava/util/Set;
    move-result-object v0
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->shortNumberMetadataRegionCodes:Ljava/util/Set;
  .line 71
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->metadataLoader:Lio/michaelrocks/libphonenumber/android/MetadataLoader;
    return-void
.end method

.method private static getMetadataFromSingleFileName(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/MetadataLoader;)Ljava/util/List;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "fileName",
      "metadataLoader"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lio/michaelrocks/libphonenumber/android/MetadataLoader;",
      ")",
      "Ljava/util/List<",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 119
    invoke-interface { p1, p0 }, Lio/michaelrocks/libphonenumber/android/MetadataLoader;->loadMetadata(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p1
    if-eqz p1, :L1
  .line 124
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->loadMetadataAndCloseInput(Ljava/io/InputStream;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;
    move-result-object p1
  .line 125
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->getMetadataList()Ljava/util/List;
    move-result-object p1
  .line 126
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    if-eqz v0, :L0
    return-object p1
  :L0
  .line 128
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "empty metadata: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 122
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "missing metadata: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private static loadMetadataAndCloseInput(Ljava/io/InputStream;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "source"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L11
  .catchall { :L0 .. :L1 } :L10
  .catchall { :L1 .. :L2 } :L9
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L7
  .catchall { :L2 .. :L3 } :L9
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L5
  .catchall { :L8 .. :L9 } :L9
  .catchall { :L12 .. :L13 } :L10
  .catch Ljava/io/IOException; { :L14 .. :L16 } :L17
  .registers 6
  .line 140
    const-string v0, "error closing input stream (ignored)"
    const-string v1, "cannot load/parse metadata"
    const/4 v2, 0
  :L0
  .line 143
    new-instance v3, Ljava/io/ObjectInputStream;
    invoke-direct { v3, p0 }, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
  .line 147
    new-instance v2, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;
    invoke-direct { v2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;-><init>()V
  :L2
  .line 149
    invoke-virtual { v2, v3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->readExternal(Ljava/io/ObjectInput;)V
  :L3
  .line 158
    invoke-virtual { v3 }, Ljava/io/ObjectInputStream;->close()V
  :L4
    goto :L6
  :L5
    move-exception p0
  .line 163
    sget-object v1, Lio/michaelrocks/libphonenumber/android/MetadataManager;->logger:Ljava/util/logging/Logger;
    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    invoke-virtual { v1, v3, v0, p0 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V
  :L6
    return-object v2
  :L7
    move-exception v2
  :L8
  .line 151
    new-instance v4, Ljava/lang/RuntimeException;
    invoke-direct { v4, v1, v2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v4
  :L9
    move-exception v1
    move-object v2, v3
    goto :L13
  :L10
    move-exception v1
    goto :L13
  :L11
    move-exception v3
  :L12
  .line 145
    new-instance v4, Ljava/lang/RuntimeException;
    invoke-direct { v4, v1, v3 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v4
  :L13
    if-eqz v2, :L15
  :L14
  .line 158
    invoke-virtual { v2 }, Ljava/io/ObjectInputStream;->close()V
    goto :L18
  :L15
  .line 160
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L16
    goto :L18
  :L17
    move-exception p0
  .line 163
    sget-object v2, Lio/michaelrocks/libphonenumber/android/MetadataManager;->logger:Ljava/util/logging/Logger;
    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    invoke-virtual { v2, v3, v0, p0 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V
  :L18
  .line 165
    throw v1
.end method

.method getAlternateFormatsForCountry(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "countryCallingCode",
      "filePrefix"
    }
  .end annotation
  .registers 5
  .line 75
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->alternateFormatsCountryCodes:Ljava/util/Set;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 78
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->alternateFormatsMap:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual { p0, p1, v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->getMetadataFromMultiFilePrefix(Ljava/lang/Object;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method

.method getMetadataFromMultiFilePrefix(Ljava/lang/Object;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "key",
      "map",
      "filePrefix"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;",
      "Ljava/util/concurrent/ConcurrentHashMap<",
      "TT;",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;",
      "Ljava/lang/String;",
      ")",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;"
    }
  .end annotation
  .registers 9
  .line 102
    invoke-virtual { p2, p1 }, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 107
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string v0, "_"
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
  .line 108
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->metadataLoader:Lio/michaelrocks/libphonenumber/android/MetadataLoader;
    invoke-static { p3, v0 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->getMetadataFromSingleFileName(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/MetadataLoader;)Ljava/util/List;
    move-result-object v0
  .line 109
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 1
    if-le v1, v2, :L1
  .line 110
    sget-object v1, Lio/michaelrocks/libphonenumber/android/MetadataManager;->logger:Ljava/util/logging/Logger;
    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "more than one metadata in file "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { v1, v2, p3 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  :L1
    const/4 p3, 0
  .line 112
    invoke-interface { v0, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .line 113
    invoke-virtual { p2, p1, p3 }, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    if-eqz p1, :L2
    move-object p3, p1
  :L2
    return-object p3
.end method

.method getShortNumberMetadataForRegion(Ljava/lang/String;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "regionCode",
      "filePrefix"
    }
  .end annotation
  .registers 4
  .line 82
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->shortNumberMetadataRegionCodes:Ljava/util/Set;
    invoke-interface { v0, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 85
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->shortNumberMetadataMap:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual { p0, p1, v0, p2 }, Lio/michaelrocks/libphonenumber/android/MetadataManager;->getMetadataFromMultiFilePrefix(Ljava/lang/Object;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method

.method getSupportedShortNumberRegions()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 89
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/MetadataManager;->shortNumberMetadataRegionCodes:Ljava/util/Set;
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
