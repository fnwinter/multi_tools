.class final enum Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency$1;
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
  .line 481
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
  .registers 5
  .line 488
    invoke-virtual { p3, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isPossibleNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result p1
    return p1
.end method
