.class final enum Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency$3;
.super Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;
.source "PhoneNumberUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16392
  name = null
.end annotation

.method constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "$enum$name",
      "$enum$ordinal"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 523
    invoke-direct { p0, p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;-><init>(Ljava/lang/String;ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$1;)V
    return-void
.end method

.method verify(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;Lio/michaelrocks/libphonenumber/android/PhoneNumberMatcher;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "number",
      "candidate",
      "util",
      "matcher"
    }
  .end annotation
  .registers 7
  .line 530
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 531
    invoke-virtual { p3, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v1
    if-eqz v1, :L1
  .line 532
    invoke-static { p1, v0, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatcher;->containsOnlyValidXChars(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;)Z
    move-result v1
    if-eqz v1, :L1
  .line 533
    invoke-static { p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatcher;->containsMoreThanOneSlashInNationalNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 534
    invoke-static { p1, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatcher;->isNationalPrefixPresentIfRequired(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;)Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 537
    new-instance v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency$3$1;
    invoke-direct { v0, p0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency$3$1;-><init>(Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency$3;)V
    invoke-virtual { p4, p1, p2, p3, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatcher;->checkNumberGroupingIsValid(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;Lio/michaelrocks/libphonenumber/android/PhoneNumberMatcher$NumberGroupingChecker;)Z
    move-result p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method
