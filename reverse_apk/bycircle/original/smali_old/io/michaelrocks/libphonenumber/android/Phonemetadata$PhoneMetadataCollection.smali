.class public Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;
.super Ljava/lang/Object;
.implements Ljava/io/Externalizable;
.source "Phonemetadata.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/Phonemetadata;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "PhoneMetadataCollection"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection$Builder;
  }
.end annotation

.field private final static serialVersionUID:J = 1L

.field private metadata_:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 1122
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1139
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->metadata_:Ljava/util/List;
    return-void
.end method

.method public static newBuilder()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection$Builder;
  .registers 1
  .line 1135
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection$Builder;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection$Builder;-><init>()V
    return-object v0
.end method

.method public addMetadata(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
  .line 1148
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
  .line 1150
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->metadata_:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public clear()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;
  .registers 2
  .line 1172
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->metadata_:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-object p0
.end method

.method public getMetadataCount()I
  .registers 2
  .line 1144
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->metadata_:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getMetadataList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1142
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->metadata_:Ljava/util/List;
    return-object v0
.end method

.method public readExternal(Ljava/io/ObjectInput;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "objectInput"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 1163
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readInt()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 1165
    new-instance v2, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    invoke-direct { v2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;-><init>()V
  .line 1166
    invoke-virtual { v2, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->readExternal(Ljava/io/ObjectInput;)V
  .line 1167
    iget-object v3, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->metadata_:Ljava/util/List;
    invoke-interface { v3, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public writeExternal(Ljava/io/ObjectOutput;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "objectOutput"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 1155
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->getMetadataCount()I
    move-result v0
  .line 1156
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeInt(I)V
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 1158
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadataCollection;->metadata_:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    invoke-virtual { v2, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->writeExternal(Ljava/io/ObjectOutput;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method
