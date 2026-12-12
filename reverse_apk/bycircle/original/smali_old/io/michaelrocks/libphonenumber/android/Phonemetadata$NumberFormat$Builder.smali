.class public final Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
.super Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
.source "Phonemetadata.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 46
    invoke-direct { p0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;-><init>()V
    return-void
.end method

.method public build()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .registers 1
    return-object p0
.end method

.method public mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .registers 4
  .line 52
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasPattern()Z
    move-result v0
    if-eqz v0, :L0
  .line 53
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getPattern()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setPattern(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L0
  .line 55
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasFormat()Z
    move-result v0
    if-eqz v0, :L1
  .line 56
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getFormat()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setFormat(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L1
    const/4 v0, 0
  :L2
  .line 58
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPatternSize()I
    move-result v1
    if-ge v0, v1, :L3
  .line 59
    invoke-virtual { p1, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getLeadingDigitsPattern(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->addLeadingDigitsPattern(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 61
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixFormattingRule()Z
    move-result v0
    if-eqz v0, :L4
  .line 62
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getNationalPrefixFormattingRule()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setNationalPrefixFormattingRule(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L4
  .line 64
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasDomesticCarrierCodeFormattingRule()Z
    move-result v0
    if-eqz v0, :L5
  .line 65
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getDomesticCarrierCodeFormattingRule()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setDomesticCarrierCodeFormattingRule(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L5
  .line 67
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixOptionalWhenFormatting()Z
    move-result v0
    if-eqz v0, :L6
  .line 68
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getNationalPrefixOptionalWhenFormatting()Z
    move-result p1
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setNationalPrefixOptionalWhenFormatting(Z)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L6
    return-object p0
.end method
