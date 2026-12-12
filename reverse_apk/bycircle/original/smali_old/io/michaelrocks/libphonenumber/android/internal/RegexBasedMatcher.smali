.class public final Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;
.super Ljava/lang/Object;
.implements Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
.source "RegexBasedMatcher.java"

.field private final regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;

.method private constructor <init>()V
  .registers 3
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    new-instance v0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    const/16 v1, 100
    invoke-direct { v0, v1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;-><init>(I)V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    return-void
.end method

.method public static create()Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
  .registers 1
  .line 31
    new-instance v0, Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;-><init>()V
    return-object v0
.end method

.method private static match(Ljava/lang/CharSequence;Ljava/util/regex/Pattern;Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "pattern",
      "allowPrefixMatch"
    }
  .end annotation
  .registers 3
  .line 51
    invoke-virtual { p1, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  .line 52
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result p1
    if-nez p1, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 55
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    if-eqz p0, :L1
    const/4 p2, 1
  :L1
    return p2
.end method

.method public matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "numberDesc",
      "allowPrefixMatch"
    }
  .end annotation
  .registers 5
  .line 41
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getNationalNumberPattern()Ljava/lang/String;
    move-result-object p2
  .line 44
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 47
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    invoke-virtual { v0, p2 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object p2
    invoke-static { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;->match(Ljava/lang/CharSequence;Ljava/util/regex/Pattern;Z)Z
    move-result p1
    return p1
.end method
