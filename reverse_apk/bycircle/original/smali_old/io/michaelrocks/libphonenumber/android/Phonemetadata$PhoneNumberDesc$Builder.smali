.class public final Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc$Builder;
.super Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
.source "Phonemetadata.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 205
    invoke-direct { p0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;-><init>()V
    return-void
.end method

.method public build()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
  .registers 1
    return-object p0
.end method

.method public mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc$Builder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .registers 5
  .line 211
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasNationalNumberPattern()Z
    move-result v0
    if-eqz v0, :L0
  .line 212
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getNationalNumberPattern()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc$Builder;->setNationalNumberPattern(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
  :L0
    const/4 v0, 0
    move v1, v0
  :L1
  .line 214
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthCount()I
    move-result v2
    if-ge v1, v2, :L2
  .line 215
    invoke-virtual { p1, v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLength(I)I
    move-result v2
    invoke-virtual { p0, v2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc$Builder;->addPossibleLength(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 217
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthLocalOnlyCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 218
    invoke-virtual { p1, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthLocalOnly(I)I
    move-result v1
    invoke-virtual { p0, v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc$Builder;->addPossibleLengthLocalOnly(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 220
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result v0
    if-eqz v0, :L4
  .line 221
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getExampleNumber()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc$Builder;->setExampleNumber(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
  :L4
    return-object p0
.end method
