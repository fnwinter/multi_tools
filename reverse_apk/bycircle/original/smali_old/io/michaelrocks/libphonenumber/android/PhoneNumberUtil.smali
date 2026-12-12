.class public Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
.super Ljava/lang/Object;
.source "PhoneNumberUtil.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;,
    Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;,
    Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;,
    Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;,
    Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
  }
.end annotation

.field private final static ALL_PLUS_NUMBER_GROUPING_SYMBOLS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Character;",
      "Ljava/lang/Character;",
      ">;"
    }
  .end annotation
.end field

.field private final static ALPHA_MAPPINGS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Character;",
      "Ljava/lang/Character;",
      ">;"
    }
  .end annotation
.end field

.field private final static ALPHA_PHONE_MAPPINGS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Character;",
      "Ljava/lang/Character;",
      ">;"
    }
  .end annotation
.end field

.field private final static CAPTURING_DIGIT_PATTERN:Ljava/util/regex/Pattern;

.field private final static CAPTURING_EXTN_DIGITS:Ljava/lang/String; = "(\\p{Nd}{1,7})"

.field private final static CC_STRING:Ljava/lang/String; = "$CC"

.field private final static COLOMBIA_MOBILE_TO_FIXED_LINE_PREFIX:Ljava/lang/String; = "3"

.field private final static DEFAULT_EXTN_PREFIX:Ljava/lang/String; = " ext. "

.field private final static DIALLABLE_CHAR_MAPPINGS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Character;",
      "Ljava/lang/Character;",
      ">;"
    }
  .end annotation
.end field

.field private final static DIGITS:Ljava/lang/String; = "\\p{Nd}"

.field private final static EXTN_PATTERN:Ljava/util/regex/Pattern;

.field final static EXTN_PATTERNS_FOR_MATCHING:Ljava/lang/String;

.field private final static EXTN_PATTERNS_FOR_PARSING:Ljava/lang/String;

.field private final static FG_STRING:Ljava/lang/String; = "$FG"

.field private final static FIRST_GROUP_ONLY_PREFIX_PATTERN:Ljava/util/regex/Pattern;

.field private final static FIRST_GROUP_PATTERN:Ljava/util/regex/Pattern;

.field private final static GEO_MOBILE_COUNTRIES:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static GEO_MOBILE_COUNTRIES_WITHOUT_MOBILE_AREA_CODES:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final static MAX_INPUT_STRING_LENGTH:I = 250

.field final static MAX_LENGTH_COUNTRY_CODE:I = 3

.field final static MAX_LENGTH_FOR_NSN:I = 17

.field private final static MIN_LENGTH_FOR_NSN:I = 2

.field private final static MOBILE_TOKEN_MAPPINGS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final static NANPA_COUNTRY_CODE:I = 1

.field final static NON_DIGITS_PATTERN:Ljava/util/regex/Pattern;

.field private final static NP_STRING:Ljava/lang/String; = "$NP"

.field final static PLUS_CHARS:Ljava/lang/String; = "+\uff0b"

.field final static PLUS_CHARS_PATTERN:Ljava/util/regex/Pattern;

.field final static PLUS_SIGN:C = '+'

.field final static REGEX_FLAGS:I = 66

.field public final static REGION_CODE_FOR_NON_GEO_ENTITY:Ljava/lang/String; = "001"

.field private final static RFC3966_EXTN_PREFIX:Ljava/lang/String; = ";ext="

.field private final static RFC3966_ISDN_SUBADDRESS:Ljava/lang/String; = ";isub="

.field private final static RFC3966_PHONE_CONTEXT:Ljava/lang/String; = ";phone-context="

.field private final static RFC3966_PREFIX:Ljava/lang/String; = "tel:"

.field private final static SECOND_NUMBER_START:Ljava/lang/String; = "[\\\\/] *x"

.field final static SECOND_NUMBER_START_PATTERN:Ljava/util/regex/Pattern;

.field private final static SEPARATOR_PATTERN:Ljava/util/regex/Pattern;

.field private final static SINGLE_INTERNATIONAL_PREFIX:Ljava/util/regex/Pattern;

.field private final static STAR_SIGN:C = '*'

.field private final static UNKNOWN_REGION:Ljava/lang/String; = "ZZ"

.field private final static UNWANTED_END_CHARS:Ljava/lang/String; = "[[\\P{N}&&\\P{L}]&&[^#]]+$"

.field final static UNWANTED_END_CHAR_PATTERN:Ljava/util/regex/Pattern;

.field private final static VALID_ALPHA:Ljava/lang/String;

.field private final static VALID_ALPHA_PHONE_PATTERN:Ljava/util/regex/Pattern;

.field private final static VALID_PHONE_NUMBER:Ljava/lang/String;

.field private final static VALID_PHONE_NUMBER_PATTERN:Ljava/util/regex/Pattern;

.field final static VALID_PUNCTUATION:Ljava/lang/String; = "-x\u2010-\u2015\u2212\u30fc\uff0d-\uff0f \u00a0\u00ad\u200b\u2060\u3000()\uff08\uff09\uff3b\uff3d.\\[\\]/~\u2053\u223c\uff5e"

.field private final static VALID_START_CHAR:Ljava/lang/String; = "[+\uff0b\\p{Nd}]"

.field private final static VALID_START_CHAR_PATTERN:Ljava/util/regex/Pattern;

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

.field private final countryCodesForNonGeographicalRegion:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;

.field private final metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;

.field private final nanpaRegions:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;

.field private volatile shortNumberInfo:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;

.field private final supportedRegions:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 13
  .line 59
    const-class v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
  .line 126
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    const/16 v1, 54
  .line 127
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
  .line 152
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
  .line 127
    const-string v3, "9"
    invoke-virtual { v0, v2, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 128
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->MOBILE_TOKEN_MAPPINGS:Ljava/util/Map;
  .line 130
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    const/16 v3, 86
  .line 131
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 133
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object v4
    sput-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->GEO_MOBILE_COUNTRIES_WITHOUT_MOBILE_AREA_CODES:Ljava/util/Set;
  .line 135
    new-instance v4, Ljava/util/HashSet;
    invoke-direct { v4 }, Ljava/util/HashSet;-><init>()V
    const/16 v5, 52
  .line 150
    invoke-static { v5 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v6
  .line 136
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 137
    invoke-virtual { v4, v2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const/16 v2, 55
  .line 153
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v5
  .line 138
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v4, v2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const/16 v2, 62
  .line 139
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v4, v2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  .line 140
    invoke-virtual { v4, v0 }, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z
  .line 141
    invoke-static { v4 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->GEO_MOBILE_COUNTRIES:Ljava/util/Set;
  .line 145
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    const/16 v2, 48
  .line 146
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v0, v2, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 49
  .line 147
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v0, v2, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 50
  .line 148
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v0, v2, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v4, 51
  .line 149
    invoke-static { v4 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v4
    invoke-virtual { v0, v4, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 150
    invoke-virtual { v0, v6, v6 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v7, 53
  .line 151
    invoke-static { v7 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v7
    invoke-virtual { v0, v7, v7 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 152
    invoke-virtual { v0, v1, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 153
    invoke-virtual { v0, v5, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v8, 56
  .line 154
    invoke-static { v8 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v8
    invoke-virtual { v0, v8, v8 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v9, 57
  .line 155
    invoke-static { v9 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v9
    invoke-virtual { v0, v9, v9 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 157
    new-instance v10, Ljava/util/HashMap;
    const/16 v11, 40
    invoke-direct { v10, v11 }, Ljava/util/HashMap;-><init>(I)V
    const/16 v11, 65
  .line 158
    invoke-static { v11 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v11
    invoke-virtual { v10, v11, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v11, 66
  .line 159
    invoke-static { v11 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v12
    invoke-virtual { v10, v12, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v12, 67
  .line 160
    invoke-static { v12 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v12
    invoke-virtual { v10, v12, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 68
  .line 161
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 69
  .line 162
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 70
  .line 163
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 71
  .line 164
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v6 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 72
  .line 165
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v6 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 73
  .line 166
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v6 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 74
  .line 167
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v7 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 75
  .line 168
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v7 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 76
  .line 169
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v7 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 77
  .line 170
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 78
  .line 171
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v2, 79
  .line 172
    invoke-static { v2 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v2
    invoke-virtual { v10, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 80
  .line 173
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 81
  .line 174
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 82
  .line 175
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 83
  .line 176
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 84
  .line 177
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v8 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 85
  .line 178
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v8 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 179
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v8 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 87
  .line 180
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v9 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 88
  .line 181
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v9 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 89
  .line 182
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v9 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 90
  .line 183
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-virtual { v10, v1, v9 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 184
    invoke-static { v10 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->ALPHA_MAPPINGS:Ljava/util/Map;
  .line 186
    new-instance v2, Ljava/util/HashMap;
    const/16 v3, 100
    invoke-direct { v2, v3 }, Ljava/util/HashMap;-><init>(I)V
  .line 187
    invoke-virtual { v2, v1 }, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
  .line 188
    invoke-virtual { v2, v0 }, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
  .line 189
    invoke-static { v2 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v2
    sput-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->ALPHA_PHONE_MAPPINGS:Ljava/util/Map;
  .line 191
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
  .line 192
    invoke-virtual { v2, v0 }, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    const/16 v3, 43
  .line 193
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v3, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v3, 42
  .line 194
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v3, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v3, 35
  .line 195
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v3, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 196
    invoke-static { v2 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v2
    sput-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->DIALLABLE_CHAR_MAPPINGS:Ljava/util/Map;
  .line 198
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
  .line 200
    invoke-interface { v1 }, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Character;
    invoke-virtual { v3 }, Ljava/lang/Character;->charValue()C
    move-result v3
  .line 201
    invoke-static { v3 }, Ljava/lang/Character;->toLowerCase(C)C
    move-result v4
    invoke-static { v4 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v4
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v5
    invoke-virtual { v2, v4, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 202
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v4
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v4, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L1
  .line 204
    invoke-virtual { v2, v0 }, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    const/16 v0, 45
  .line 206
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const v1, 65293
  .line 207
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8208
  .line 208
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8209
  .line 209
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8210
  .line 210
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8211
  .line 211
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8212
  .line 212
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8213
  .line 213
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8722
  .line 214
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v0
    invoke-virtual { v2, v1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v0, 47
  .line 215
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const v1, 65295
  .line 216
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v0
    invoke-virtual { v2, v1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v0, 32
  .line 217
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 12288
  .line 218
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8288
  .line 219
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v0
    invoke-virtual { v2, v1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v0, 46
  .line 220
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const v1, 65294
  .line 221
    invoke-static { v1 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v1
    invoke-static { v0 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v0
    invoke-virtual { v2, v1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 222
    invoke-static { v2 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->ALL_PLUS_NUMBER_GROUPING_SYMBOLS:Ljava/util/Map;
  .line 231
    const-string v0, "[\\d]+(?:[~\u2053\u223c\uff5e][\\d]+)?"
  .line 232
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->SINGLE_INTERNATIONAL_PREFIX:Ljava/util/regex/Pattern;
  .line 245
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->ALPHA_MAPPINGS:Ljava/util/Map;
  .line 246
    invoke-interface { v1 }, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->toArray()[Ljava/lang/Object;
    move-result-object v2
    invoke-static { v2 }, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "[, \\[\\]]"
    const-string v4, ""
    invoke-virtual { v2, v3, v4 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 247
    invoke-interface { v1 }, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->toArray()[Ljava/lang/Object;
    move-result-object v1
    invoke-static { v1 }, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 248
    invoke-virtual { v1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, v3, v4 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_ALPHA:Ljava/lang/String;
  .line 250
    const-string v1, "[+\uff0b]+"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->PLUS_CHARS_PATTERN:Ljava/util/regex/Pattern;
  .line 251
    const-string v1, "[-x\u2010-\u2015\u2212\u30fc\uff0d-\uff0f \u00a0\u00ad\u200b\u2060\u3000()\uff08\uff09\uff3b\uff3d.\\[\\]/~\u2053\u223c\uff5e]+"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->SEPARATOR_PATTERN:Ljava/util/regex/Pattern;
  .line 252
    const-string v1, "(\\p{Nd})"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->CAPTURING_DIGIT_PATTERN:Ljava/util/regex/Pattern;
  .line 261
    const-string v1, "[+\uff0b\\p{Nd}]"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_START_CHAR_PATTERN:Ljava/util/regex/Pattern;
  .line 269
    const-string v1, "[\\\\/] *x"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->SECOND_NUMBER_START_PATTERN:Ljava/util/regex/Pattern;
  .line 275
    const-string v1, "[[\\P{N}&&\\P{L}]&&[^#]]+$"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->UNWANTED_END_CHAR_PATTERN:Ljava/util/regex/Pattern;
  .line 279
    const-string v1, "(?:.*?[A-Za-z]){3}.*"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_ALPHA_PHONE_PATTERN:Ljava/util/regex/Pattern;
  .line 297
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "\\p{Nd}{2}|[+\uff0b]*+(?:[-x\u2010-\u2015\u2212\u30fc\uff0d-\uff0f \u00a0\u00ad\u200b\u2060\u3000()\uff08\uff09\uff3b\uff3d.\\[\\]/~\u2053\u223c\uff5e*]*\\p{Nd}){3,}[-x\u2010-\u2015\u2212\u30fc\uff0d-\uff0f \u00a0\u00ad\u200b\u2060\u3000()\uff08\uff09\uff3b\uff3d.\\[\\]/~\u2053\u223c\uff5e*"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\\p{Nd}]*"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_PHONE_NUMBER:Ljava/lang/String;
  .line 322
    const-string v1, ",;x\uff58#\uff03~\uff5e"
  .line 324
    invoke-static { v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->createExtnPattern(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->EXTN_PATTERNS_FOR_PARSING:Ljava/lang/String;
  .line 325
    const-string/jumbo v2, "x\uff58#\uff03~\uff5e"
    invoke-static { v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->createExtnPattern(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    sput-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->EXTN_PATTERNS_FOR_MATCHING:Ljava/lang/String;
  .line 352
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "(?:"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, ")$"
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 353
    invoke-static { v2, v11 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    move-result-object v2
    sput-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->EXTN_PATTERN:Ljava/util/regex/Pattern;
  .line 357
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")?"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 358
    invoke-static { v0, v11 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_PHONE_NUMBER_PATTERN:Ljava/util/regex/Pattern;
  .line 360
    const-string v0, "(\\D+)"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->NON_DIGITS_PATTERN:Ljava/util/regex/Pattern;
  .line 366
    const-string v0, "(\\$\\d)"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->FIRST_GROUP_PATTERN:Ljava/util/regex/Pattern;
  .line 376
    const-string v0, "\\(?\\$1\\)?"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->FIRST_GROUP_ONLY_PREFIX_PATTERN:Ljava/util/regex/Pattern;
    return-void
.end method

.method constructor <init>(Lio/michaelrocks/libphonenumber/android/MetadataSource;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "metadataSource",
      "countryCallingCodeToRegionCodeMap"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/michaelrocks/libphonenumber/android/MetadataSource;",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 8
  .line 634
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 608
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;->create()Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    move-result-object v0
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
  .line 613
    new-instance v0, Ljava/util/HashSet;
    const/16 v1, 35
    invoke-direct { v0, v1 }, Ljava/util/HashSet;-><init>(I)V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->nanpaRegions:Ljava/util/Set;
  .line 618
    new-instance v0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    const/16 v1, 100
    invoke-direct { v0, v1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;-><init>(I)V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
  .line 623
    new-instance v0, Ljava/util/HashSet;
    const/16 v1, 320
    invoke-direct { v0, v1 }, Ljava/util/HashSet;-><init>(I)V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->supportedRegions:Ljava/util/Set;
  .line 627
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCodesForNonGeographicalRegion:Ljava/util/Set;
  .line 635
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
  .line 636
    iput-object p2, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
  .line 637
    invoke-interface { p2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    const/4 v1, 1
    const-string v2, "001"
    if-eqz v0, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 638
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
  .line 641
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v4
    if-ne v4, v1, :L1
    const/4 v1, 0
    invoke-interface { v3, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 643
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCodesForNonGeographicalRegion:Ljava/util/Set;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 646
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->supportedRegions:Ljava/util/Set;
    invoke-interface { v0, v3 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    goto :L0
  :L2
  .line 652
    iget-object p1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->supportedRegions:Ljava/util/Set;
    invoke-interface { p1, v2 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L3
  .line 653
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v0, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    const-string v2, "invalid metadata (country calling code was mapped to the non-geo entity as well as specific region(s))"
    invoke-virtual { p1, v0, v2 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  :L3
  .line 656
    iget-object p1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->nanpaRegions:Ljava/util/Set;
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { p2, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/util/Collection;
    invoke-interface { p1, p2 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    return-void
.end method

.method private buildNationalNumberForParsing(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "numberToParse",
      "nationalNumber"
    }
  .end annotation
  .registers 7
  .line 3281
    const-string v0, ";phone-context="
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v1
    if-ltz v1, :L4
  .line 3283
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/2addr v0, v1
  .line 3286
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-ge v0, v2, :L1
  .line 3287
    invoke-virtual { p1, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 43
    if-ne v2, v3, :L1
    const/16 v2, 59
  .line 3291
    invoke-virtual { p1, v2, v0 }, Ljava/lang/String;->indexOf(II)I
    move-result v2
    if-lez v2, :L0
  .line 3293
    invoke-virtual { p1, v0, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L1
  :L0
  .line 3295
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 3303
    const-string v0, "tel:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v2
    if-ltz v2, :L2
  .line 3305
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/2addr v2, v0
    goto :L3
  :L2
    const/4 v2, 0
  :L3
  .line 3306
    invoke-virtual { p1, v2, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L5
  :L4
  .line 3310
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->extractPossibleNumber(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  :L5
  .line 3315
    const-string p1, ";isub="
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I
    move-result p1
    if-lez p1, :L6
  .line 3317
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    invoke-virtual { p2, p1, v0 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
  :L6
    return-void
.end method

.method private checkRegionForParsing(Ljava/lang/CharSequence;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "numberToParse",
      "defaultRegion"
    }
  .end annotation
  .registers 3
  .line 3001
    invoke-direct { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result p2
    if-nez p2, :L1
    if-eqz p1, :L0
  .line 3003
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p2
    if-eqz p2, :L0
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->PLUS_CHARS_PATTERN:Ljava/util/regex/Pattern;
  .line 3004
    invoke-virtual { p2, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result p1
    if-nez p1, :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method

.method public static convertAlphaCharactersInNumber(Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 3
  .line 795
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->ALPHA_PHONE_MAPPINGS:Ljava/util/Map;
    const/4 v1, 0
    invoke-static { p0, v0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeHelper(Ljava/lang/CharSequence;Ljava/util/Map;Z)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static copyCoreFieldsOnly(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "phoneNumberIn"
    }
  .end annotation
  .registers 4
  .line 3331
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
  .line 3332
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCode(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 3333
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setNationalNumber(J)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 3334
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :L0
  .line 3335
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setExtension(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L0
  .line 3337
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->isItalianLeadingZero()Z
    move-result v1
    if-eqz v1, :L1
    const/4 v1, 1
  .line 3338
    invoke-virtual { v0, v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setItalianLeadingZero(Z)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 3340
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNumberOfLeadingZeros()I
    move-result p0
    invoke-virtual { v0, p0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setNumberOfLeadingZeros(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L1
    return-object v0
.end method

.method private static createExtnPattern(Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "singleExtnSymbols"
    }
  .end annotation
  .registers 3
  .line 343
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, ";ext=(\\p{Nd}{1,7})|[ \u00a0\\t,]*(?:e?xt(?:ensi(?:o\u0301?|\u00f3))?n?|\uff45?\uff58\uff54\uff4e?|\u0434\u043e\u0431|["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, "]|int|anexo|\uff49\uff4e\uff54)[:\\.\uff0e]?[ \u00a0\\t,-]*(\\p{Nd}{1,7})#?|[- ]+(\\p{Nd}{1,5})#"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static createInstance(Landroid/content/Context;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
  .line 1113
    new-instance v0, Lio/michaelrocks/libphonenumber/android/AssetsMetadataLoader;
    invoke-virtual { p0 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object p0
    invoke-direct { v0, p0 }, Lio/michaelrocks/libphonenumber/android/AssetsMetadataLoader;-><init>(Landroid/content/res/AssetManager;)V
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->createInstance(Lio/michaelrocks/libphonenumber/android/MetadataLoader;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object p0
    return-object p0
  :L0
  .line 1111
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "context could not be null."
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static createInstance(Lio/michaelrocks/libphonenumber/android/MetadataLoader;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "metadataLoader"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
  .line 1152
    new-instance v0, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;
    invoke-direct { v0, p0 }, Lio/michaelrocks/libphonenumber/android/MultiFileMetadataSourceImpl;-><init>(Lio/michaelrocks/libphonenumber/android/MetadataLoader;)V
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->createInstance(Lio/michaelrocks/libphonenumber/android/MetadataSource;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object p0
    return-object p0
  :L0
  .line 1150
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "metadataLoader could not be null."
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static createInstance(Lio/michaelrocks/libphonenumber/android/MetadataSource;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "metadataSource"
    }
  .end annotation
  .registers 3
    if-eqz p0, :L0
  .line 1132
    new-instance v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
  .line 1133
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/CountryCodeToRegionCodeMap;->getCountryCodeToRegionCodeMap()Ljava/util/Map;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;-><init>(Lio/michaelrocks/libphonenumber/android/MetadataSource;Ljava/util/Map;)V
    return-object v0
  :L0
  .line 1130
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "metadataSource could not be null."
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static descHasData(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "desc"
    }
  .end annotation
  .registers 2
  .line 1039
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result v0
    if-nez v0, :L1
  .line 1040
    invoke-static { p0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->descHasPossibleNumberData(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-nez v0, :L1
  .line 1041
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasNationalNumberPattern()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method private static descHasPossibleNumberData(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "desc"
    }
  .end annotation
  .registers 4
  .line 1024
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthCount()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLength(I)I
    move-result p0
    const/4 v2, -1
    if-eq p0, v2, :L0
    goto :L1
  :L0
    move v1, v0
  :L1
    return v1
.end method

.method static extractPossibleNumber(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 4
  .line 690
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_START_CHAR_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 691
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v1
    if-eqz v1, :L2
  .line 692
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    invoke-interface { p0, v0, v1 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object p0
  .line 694
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->UNWANTED_END_CHAR_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 695
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
  .line 696
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
    invoke-interface { p0, v2, v0 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object p0
  :L0
  .line 699
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->SECOND_NUMBER_START_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 700
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v1
    if-eqz v1, :L1
  .line 701
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
    invoke-interface { p0, v2, v0 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object p0
  :L1
    return-object p0
  :L2
  .line 705
    const-string p0, ""
    return-object p0
.end method

.method private formatNsn(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "metadata",
      "numberFormat"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 1871
    invoke-direct { p0, p1, p2, p3, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsn(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private formatNsn(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "number",
      "metadata",
      "numberFormat",
      "carrierCode"
    }
  .end annotation
  .registers 6
  .line 1882
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->intlNumberFormats()Ljava/util/List;
    move-result-object v0
  .line 1886
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    if-ne p3, v0, :L0
    goto :L1
  :L0
  .line 1888
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->intlNumberFormats()Ljava/util/List;
    move-result-object p2
    goto :L2
  :L1
  .line 1887
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->numberFormats()Ljava/util/List;
    move-result-object p2
  :L2
  .line 1889
    invoke-virtual { p0, p2, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->chooseFormattingPatternForNumber(Ljava/util/List;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    move-result-object p2
    if-nez p2, :L3
    goto :L4
  :L3
  .line 1892
    invoke-direct { p0, p1, p2, p3, p4 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsnUsingPattern(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
  :L4
    return-object p1
.end method

.method private formatNsnUsingPattern(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "nationalNumber",
      "formattingPattern",
      "numberFormat",
      "carrierCode"
    }
  .end annotation
  .registers 8
  .line 1924
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getFormat()Ljava/lang/String;
    move-result-object v0
  .line 1925
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
  .line 1926
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getPattern()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
  .line 1928
    sget-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    if-ne p3, v1, :L0
    if-eqz p4, :L0
  .line 1929
    invoke-interface { p4 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    if-lez v1, :L0
  .line 1930
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getDomesticCarrierCodeFormattingRule()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :L0
  .line 1932
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getDomesticCarrierCodeFormattingRule()Ljava/lang/String;
    move-result-object p2
  .line 1933
    const-string v1, "$CC"
    invoke-virtual { p2, v1, p4 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p2
  .line 1936
    sget-object p4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->FIRST_GROUP_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { p4, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p4
  .line 1937
    invoke-virtual { p4, p2 }, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  .line 1938
    invoke-virtual { p1, p2 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    goto :L2
  :L0
  .line 1941
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getNationalPrefixFormattingRule()Ljava/lang/String;
    move-result-object p2
  .line 1942
    sget-object p4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    if-ne p3, p4, :L1
    if-eqz p2, :L1
  .line 1944
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result p4
    if-lez p4, :L1
  .line 1945
    sget-object p4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->FIRST_GROUP_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { p4, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p4
  .line 1947
    invoke-virtual { p4, p2 }, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    goto :L2
  :L1
  .line 1949
    invoke-virtual { p1, v0 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  :L2
  .line 1952
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->RFC3966:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    if-ne p3, p2, :L4
  .line 1954
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->SEPARATOR_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { p2, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p2
  .line 1955
    invoke-virtual { p2 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result p3
    if-eqz p3, :L3
  .line 1956
    const-string p1, ""
    invoke-virtual { p2, p1 }, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  :L3
  .line 1959
    invoke-virtual { p2, p1 }, Ljava/util/regex/Matcher;->reset(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
    const-string p2, "-"
    invoke-virtual { p1, p2 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  :L4
    return-object p1
.end method

.method static formattingRuleHasFirstGroupOnly(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "nationalPrefixFormattingRule"
    }
  .end annotation
  .registers 2
  .line 1160
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->FIRST_GROUP_ONLY_PREFIX_PATTERN:Ljava/util/regex/Pattern;
  .line 1161
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method private getCountryCodeForValidRegion(Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 5
  .line 2404
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-eqz v0, :L0
  .line 2408
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getCountryCode()I
    move-result p1
    return p1
  :L0
  .line 2406
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid region code: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static getCountryMobileToken(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .registers 3
  .line 950
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->MOBILE_TOKEN_MAPPINGS:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 951
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
    return-object p0
  :L0
  .line 953
    const-string p0, ""
    return-object p0
.end method

.method private getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "countryCallingCode",
      "regionCode"
    }
  .end annotation
  .registers 4
  .line 1363
    const-string v0, "001"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1364
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForNonGeographicalRegion(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    goto :L1
  :L0
  .line 1365
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
  :L1
    return-object p1
.end method

.method private getNumberTypeHelper(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "nationalNumber",
      "metadata"
    }
  .end annotation
  .registers 4
  .line 2188
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-nez v0, :L0
  .line 2189
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L0
  .line 2192
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPremiumRate()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L1
  .line 2193
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->PREMIUM_RATE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L1
  .line 2195
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getTollFree()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L2
  .line 2196
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->TOLL_FREE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L2
  .line 2198
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getSharedCost()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L3
  .line 2199
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->SHARED_COST:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L3
  .line 2201
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getVoip()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L4
  .line 2202
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->VOIP:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L4
  .line 2204
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPersonalNumber()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L5
  .line 2205
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->PERSONAL_NUMBER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L5
  .line 2207
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPager()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L6
  .line 2208
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->PAGER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L6
  .line 2210
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getUan()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L7
  .line 2211
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UAN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L7
  .line 2213
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getVoicemail()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L8
  .line 2214
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->VOICEMAIL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L8
  .line 2217
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getFixedLine()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v0
    if-eqz v0, :L11
  .line 2219
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getSameMobileAndFixedLinePattern()Z
    move-result v0
    if-eqz v0, :L9
  .line 2220
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L9
  .line 2221
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getMobile()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p1
    if-eqz p1, :L10
  .line 2222
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L10
  .line 2224
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L11
  .line 2228
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getSameMobileAndFixedLinePattern()Z
    move-result v0
    if-nez v0, :L12
  .line 2229
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getMobile()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p1
    if-eqz p1, :L12
  .line 2230
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L12
  .line 2232
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
.end method

.method private getRegionCodeForNumberFromRegionList(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/util/List;)Ljava/lang/String;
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
  .line 2336
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 2337
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 2340
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v1
  .line 2341
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->hasLeadingDigits()Z
    move-result v2
    if-eqz v2, :L1
  .line 2342
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getLeadingDigits()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
  .line 2343
    invoke-virtual { v1, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result v1
    if-eqz v1, :L0
    return-object v0
  :L1
  .line 2346
    invoke-direct { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberTypeHelper(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object v1
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-eq v1, v2, :L0
    return-object v0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method private getSupportedTypesForMetadata(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "metadata"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;",
      ")",
      "Ljava/util/Set<",
      "Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;",
      ">;"
    }
  .end annotation
  .registers 8
  .line 1049
    new-instance v0, Ljava/util/TreeSet;
    invoke-direct { v0 }, Ljava/util/TreeSet;-><init>()V
  .line 1050
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->values()[Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L3
    aget-object v4, v1, v3
  .line 1051
    sget-object v5, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-eq v4, v5, :L2
    sget-object v5, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-ne v4, v5, :L1
    goto :L2
  :L1
  .line 1056
    invoke-virtual { p0, p1, v4 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v5
    invoke-static { v5 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->descHasData(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v5
    if-eqz v5, :L2
  .line 1057
    invoke-interface { v0, v4 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
  .line 1060
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method private hasFormattingPatternForNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 4
  .line 1699
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 1700
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v1
  .line 1702
    invoke-direct { p0, v0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 1706
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 1708
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->numberFormats()Ljava/util/List;
    move-result-object v0
    invoke-virtual { p0, v0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->chooseFormattingPatternForNumber(Ljava/util/List;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    move-result-object p1
    if-eqz p1, :L1
    const/4 v1, 1
  :L1
    return v1
.end method

.method private hasValidCountryCallingCode(I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .registers 3
  .line 1195
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method private isNationalNumberSuffixOfTheOther(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "firstNumber",
      "secondNumber"
    }
  .end annotation
  .registers 5
  .line 3407
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p1
  .line 3408
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p2
  .line 3410
    invoke-virtual { p1, p2 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 3411
    invoke-virtual { p2, p1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method private isValidRegionCode(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
  .line 1188
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->supportedRegions:Ljava/util/Set;
    invoke-interface { v0, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method static isViablePhoneNumber(Ljava/lang/CharSequence;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 3
  .line 721
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    const/4 v1, 2
    if-ge v0, v1, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 724
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_PHONE_NUMBER_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  .line 725
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    return p0
.end method

.method private maybeAppendFormattedExtension(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "number",
      "metadata",
      "numberFormat",
      "formattedNumber"
    }
  .end annotation
  .registers 6
  .line 2130
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasExtension()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :L2
  .line 2131
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->RFC3966:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    if-ne p3, v0, :L0
  .line 2132
    const-string p2, ";ext="
    invoke-virtual { p4, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L2
  :L0
  .line 2134
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->hasPreferredExtnPrefix()Z
    move-result p3
    if-eqz p3, :L1
  .line 2135
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPreferredExtnPrefix()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p4, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L2
  :L1
  .line 2137
    const-string p2, " ext. "
    invoke-virtual { p4, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
    return-void
.end method

.method static normalize(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 5
  .line 745
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_ALPHA_PHONE_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 746
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
  .line 747
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->ALPHA_PHONE_MAPPINGS:Ljava/util/Map;
    const/4 v3, 1
    invoke-static { p0, v2, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeHelper(Ljava/lang/CharSequence;Ljava/util/Map;Z)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v1, v0, v2 }, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;
    goto :L1
  :L0
  .line 749
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    invoke-static { p0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v1, v0, v2 }, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;
  :L1
    return-object p0
.end method

.method public static normalizeDiallableCharsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 3
  .line 787
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->DIALLABLE_CHAR_MAPPINGS:Ljava/util/Map;
    const/4 v1, 1
    invoke-static { p0, v0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeHelper(Ljava/lang/CharSequence;Ljava/util/Map;Z)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static normalizeDigits(Ljava/lang/CharSequence;Z)Ljava/lang/StringBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "keepNonDigits"
    }
  .end annotation
  .registers 7
  .line 766
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v1, 0
  :L0
  .line 767
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-ge v1, v2, :L3
  .line 768
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    const/16 v3, 10
  .line 769
    invoke-static { v2, v3 }, Ljava/lang/Character;->digit(CI)I
    move-result v3
    const/4 v4, -1
    if-eq v3, v4, :L1
  .line 771
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto :L2
  :L1
    if-eqz p1, :L2
  .line 773
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return-object v0
.end method

.method public static normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 762
    invoke-static { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigits(Ljava/lang/CharSequence;Z)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static normalizeHelper(Ljava/lang/CharSequence;Ljava/util/Map;Z)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "normalizationReplacements",
      "removeNonMatches"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/util/Map<",
      "Ljava/lang/Character;",
      "Ljava/lang/Character;",
      ">;Z)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 7
  .line 971
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v1, 0
  :L0
  .line 972
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-ge v1, v2, :L3
  .line 973
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
  .line 974
    invoke-static { v2 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v3
    invoke-static { v3 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v3
    invoke-interface { p1, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Character;
    if-eqz v3, :L1
  .line 976
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    goto :L2
  :L1
    if-nez p2, :L2
  .line 978
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
  .line 982
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private parseHelper(Ljava/lang/CharSequence;Ljava/lang/String;ZZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "numberToParse",
      "defaultRegion",
      "keepRawInput",
      "checkRegion",
      "phoneNumber"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lio/michaelrocks/libphonenumber/android/NumberParseException;
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L4 .. :L5 } :L6
  .registers 14
    if-eqz p1, :L20
  .line 3167
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    const/16 v1, 250
    if-gt v0, v1, :L19
  .line 3172
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 3173
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
  .line 3174
    invoke-direct { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->buildNationalNumberForParsing(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 3176
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isViablePhoneNumber(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L18
    if-eqz p4, :L1
  .line 3183
    invoke-direct { p0, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->checkRegionForParsing(Ljava/lang/CharSequence;Ljava/lang/String;)Z
    move-result p4
    if-eqz p4, :L0
    goto :L1
  :L0
  .line 3184
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "Missing or invalid default region."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L1
    if-eqz p3, :L2
  .line 3189
    invoke-virtual { p5, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setRawInput(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L2
  .line 3193
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeStripExtension(Ljava/lang/StringBuilder;)Ljava/lang/String;
    move-result-object p1
  .line 3194
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p4
    if-lez p4, :L3
  .line 3195
    invoke-virtual { p5, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setExtension(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L3
  .line 3198
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
  .line 3201
    new-instance p4, Ljava/lang/StringBuilder;
    invoke-direct { p4 }, Ljava/lang/StringBuilder;-><init>()V
    move-object v2, p0
    move-object v3, v0
    move-object v4, p1
    move-object v5, p4
    move v6, p3
    move-object v7, p5
  :L4
  .line 3207
    invoke-virtual/range { v2 .. v7 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeExtractCountryCode(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Ljava/lang/StringBuilder;ZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)I
    move-result v1
  :L5
    goto :L7
  :L6
    move-exception v1
  .line 3210
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->PLUS_CHARS_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v2, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v2
  .line 3211
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->getErrorType()Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    move-result-object v3
    sget-object v4, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    if-ne v3, v4, :L17
  .line 3212
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result v3
    if-eqz v3, :L17
  .line 3214
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->end()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;
    move-result-object v2
    move-object v1, p0
    move-object v3, p1
    move-object v4, p4
    move v5, p3
    move-object v6, p5
    invoke-virtual/range { v1 .. v6 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeExtractCountryCode(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Ljava/lang/StringBuilder;ZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)I
    move-result v1
    if-eqz v1, :L16
  :L7
    if-eqz v1, :L8
  .line 3226
    invoke-virtual { p0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v0
  .line 3227
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L10
  .line 3229
    invoke-direct { p0, v1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    goto :L10
  :L8
  .line 3234
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalize(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    if-eqz p2, :L9
  .line 3236
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getCountryCode()I
    move-result p2
  .line 3237
    invoke-virtual { p5, p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCode(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    goto :L10
  :L9
    if-eqz p3, :L10
  .line 3239
    invoke-virtual { p5 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->clearCountryCodeSource()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L10
  .line 3242
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    const-string v0, "The string supplied is too short to be a phone number."
    const/4 v1, 2
    if-lt p2, v1, :L15
    if-eqz p1, :L12
  .line 3247
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 3248
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V
  .line 3249
    invoke-virtual { p0, v2, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeStripNationalPrefixAndCarrierCode(Ljava/lang/StringBuilder;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Ljava/lang/StringBuilder;)Z
  .line 3253
    invoke-direct { p0, v2, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p1
  .line 3254
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->TOO_SHORT:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-eq p1, v3, :L12
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE_LOCAL_ONLY:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-eq p1, v3, :L12
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->INVALID_LENGTH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-eq p1, v3, :L12
    if-eqz p3, :L11
  .line 3258
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result p1
    if-lez p1, :L11
  .line 3259
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p5, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setPreferredDomesticCarrierCode(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L11
    move-object p4, v2
  :L12
  .line 3263
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->length()I
    move-result p1
    if-lt p1, v1, :L14
    const/16 p2, 17
    if-gt p1, p2, :L13
  .line 3272
    invoke-static { p4, p5 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->setItalianLeadingZerosForPhoneNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .line 3273
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide p1
    invoke-virtual { p5, p1, p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setNationalNumber(J)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    return-void
  :L13
  .line 3269
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->TOO_LONG:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "The string supplied is too long to be a phone number."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L14
  .line 3265
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->TOO_SHORT_NSN:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    invoke-direct { p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L15
  .line 3243
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->TOO_SHORT_NSN:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    invoke-direct { p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L16
  .line 3218
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "Could not interpret numbers after plus-sign."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L17
  .line 3222
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->getErrorType()Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    move-result-object p2
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->getMessage()Ljava/lang/String;
    move-result-object p3
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L18
  .line 3177
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->NOT_A_NUMBER:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "The string supplied did not seem to be a phone number."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L19
  .line 3168
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->TOO_LONG:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "The string supplied was too long to parse."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L20
  .line 3165
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->NOT_A_NUMBER:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "The phone number supplied was null."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
.end method

.method private parsePrefixAsIdd(Ljava/util/regex/Pattern;Ljava/lang/StringBuilder;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "iddPattern",
      "number"
    }
  .end annotation
  .registers 7
  .line 2854
    invoke-virtual { p1, p2 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
  .line 2855
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L1
  .line 2856
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->end()I
    move-result p1
  .line 2859
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->CAPTURING_DIGIT_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 2860
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L0
  .line 2861
    invoke-virtual { v0, v3 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
  .line 2862
    const-string v2, "0"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return v1
  :L0
  .line 2866
    invoke-virtual { p2, v1, p1 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    return v3
  :L1
    return v1
.end method

.method private prefixNumberWithCountryCallingCode(ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "countryCallingCode",
      "numberFormat",
      "formattedNumber"
    }
  .end annotation
  .registers 7
  .line 1852
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$2;->$SwitchMap$io$michaelrocks$libphonenumber$android$PhoneNumberUtil$PhoneNumberFormat:[I
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->ordinal()I
    move-result p2
    aget p2, v0, p2
    const/4 v0, 1
    const/16 v1, 43
    const/4 v2, 0
    if-eq p2, v0, :L2
    const/4 v0, 2
    if-eq p2, v0, :L1
    const/4 v0, 3
    if-eq p2, v0, :L0
    return-void
  :L0
  .line 1860
    const-string p2, "-"
    invoke-virtual { p3, v2, p2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v2, p1 }, Ljava/lang/StringBuilder;->insert(II)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2, v1 }, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "tel:"
  .line 1861
    invoke-virtual { p1, v2, p2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L1
  .line 1857
    const-string p2, " "
    invoke-virtual { p3, v2, p2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v2, p1 }, Ljava/lang/StringBuilder;->insert(II)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2, v1 }, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;
    return-void
  :L2
  .line 1854
    invoke-virtual { p3, v2, p1 }, Ljava/lang/StringBuilder;->insert(II)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2, v1 }, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;
    return-void
.end method

.method private rawInputContainsNationalPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "rawInput",
      "nationalPrefix",
      "regionCode"
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L0 .. :L1 } :L2
  .registers 6
  .line 1682
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
  .line 1683
    invoke-virtual { p1, p2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L2
  :L0
  .line 1690
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result p2
    invoke-virtual { p1, p2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
  .line 1689
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result p1
  :L1
    return p1
  :L2
    return v1
.end method

.method static setItalianLeadingZerosForPhoneNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "nationalNumber",
      "phoneNumber"
    }
  .end annotation
  .registers 6
  .line 3137
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    const/4 v1, 1
    if-le v0, v1, :L2
    const/4 v0, 0
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v0
    const/16 v2, 48
    if-ne v0, v2, :L2
  .line 3138
    invoke-virtual { p1, v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setItalianLeadingZero(Z)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move v0, v1
  :L0
  .line 3142
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    sub-int/2addr v3, v1
    if-ge v0, v3, :L1
  .line 3143
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    if-ne v3, v2, :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    if-eq v0, v1, :L2
  .line 3147
    invoke-virtual { p1, v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setNumberOfLeadingZeros(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L2
    return-void
.end method

.method private testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "metadata"
    }
  .end annotation
  .registers 4
  .line 2516
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    invoke-direct { p0, p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p1
    return-object p1
.end method

.method private testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "metadata",
      "type"
    }
  .end annotation
  .registers 7
  .line 2525
    invoke-virtual { p0, p2, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
  .line 2532
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
  .line 2533
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v1
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v1
    goto :L1
  :L0
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v1
  :L1
  .line 2535
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthLocalOnlyList()Ljava/util/List;
    move-result-object v0
  .line 2537
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-ne p3, v2, :L7
  .line 2538
    sget-object p3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    invoke-virtual { p0, p2, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p3
    invoke-static { p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->descHasPossibleNumberData(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p3
    if-nez p3, :L2
  .line 2541
    sget-object p3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    invoke-direct { p0, p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p1
    return-object p1
  :L2
  .line 2543
    sget-object p3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    invoke-virtual { p0, p2, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p3
  .line 2544
    invoke-static { p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->descHasPossibleNumberData(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result v2
    if-eqz v2, :L7
  .line 2546
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 2550
    invoke-virtual { p3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-nez v1, :L3
  .line 2551
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object p2
    goto :L4
  :L3
  .line 2552
    invoke-virtual { p3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object p2
  :L4
  .line 2550
    invoke-interface { v2, p2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 2555
    invoke-static { v2 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 2557
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result p2
    if-eqz p2, :L5
  .line 2558
    invoke-virtual { p3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthLocalOnlyList()Ljava/util/List;
    move-result-object v0
    goto :L6
  :L5
  .line 2560
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 2561
    invoke-virtual { p3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthLocalOnlyList()Ljava/util/List;
    move-result-object p3
    invoke-interface { p2, p3 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 2562
    invoke-static { p2 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
    move-object v0, p2
  :L6
    move-object v1, v2
  :L7
    const/4 p2, 0
  .line 2570
    invoke-interface { v1, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/lang/Integer;
    invoke-virtual { p3 }, Ljava/lang/Integer;->intValue()I
    move-result p3
    const/4 v2, -1
    if-ne p3, v2, :L8
  .line 2571
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->INVALID_LENGTH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    return-object p1
  :L8
  .line 2574
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p1
  .line 2577
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-interface { v0, p3 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p3
    if-eqz p3, :L9
  .line 2578
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE_LOCAL_ONLY:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    return-object p1
  :L9
  .line 2581
    invoke-interface { v1, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/Integer;
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    if-ne p2, p1, :L10
  .line 2583
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    return-object p1
  :L10
    if-le p2, p1, :L11
  .line 2585
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->TOO_SHORT:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    return-object p1
  :L11
  .line 2586
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result p2
    const/4 p3, 1
    sub-int/2addr p2, p3
    invoke-interface { v1, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/Integer;
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    if-ge p2, p1, :L12
  .line 2587
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->TOO_LONG:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    return-object p1
  :L12
  .line 2590
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result p2
    invoke-interface { v1, p3, p2 }, Ljava/util/List;->subList(II)Ljava/util/List;
    move-result-object p2
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { p2, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L13
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    goto :L14
  :L13
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->INVALID_LENGTH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
  :L14
    return-object p1
.end method

.method public canBeInternationallyDialled(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 4
  .line 3509
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    const/4 v1, 1
    if-nez v0, :L0
    return v1
  :L0
  .line 3515
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 3516
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getNoInternationalDialling()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
    move-result p1
    xor-int/2addr p1, v1
    return p1
.end method

.method chooseFormattingPatternForNumber(Ljava/util/List;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "availableFormats",
      "nationalNumber"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;",
      ">;",
      "Ljava/lang/String;",
      ")",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;"
    }
  .end annotation
  .registers 6
  .line 1897
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .line 1898
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPatternSize()I
    move-result v1
    if-eqz v1, :L1
  .line 1899
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    add-int/lit8 v1, v1, -1
  .line 1901
    invoke-virtual { v0, v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getLeadingDigitsPattern(I)Ljava/lang/String;
    move-result-object v1
  .line 1899
    invoke-virtual { v2, v1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
  .line 1901
    invoke-virtual { v1, p2 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result v1
    if-eqz v1, :L0
  :L1
  .line 1902
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getPattern()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    invoke-virtual { v1, p2 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
  .line 1903
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v1
    if-eqz v1, :L0
    return-object v0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method extractCountryCode(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "fullNumber",
      "nationalNumber"
    }
  .end annotation
  .registers 9
  .line 2733
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v0
    const/16 v2, 48
    if-ne v0, v2, :L0
    goto :L3
  :L0
  .line 2738
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    const/4 v2, 1
  :L1
    const/4 v3, 3
    if-gt v2, v3, :L3
    if-gt v2, v0, :L3
  .line 2740
    invoke-virtual { p1, v1, v2 }, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
  .line 2741
    iget-object v4, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface { v4, v5 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L2
  .line 2742
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return v3
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    return v1
.end method

.method public findNumbers(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/Iterable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "text",
      "defaultRegion"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/String;",
      ")",
      "Ljava/lang/Iterable<",
      "Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;",
      ">;"
    }
  .end annotation
  .registers 9
  .line 3103
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;->VALID:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;
    const-wide v4, 9223372036854775807L
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    invoke-virtual/range { v0 .. v5 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->findNumbers(Ljava/lang/CharSequence;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;J)Ljava/lang/Iterable;
    move-result-object p1
    return-object p1
.end method

.method public findNumbers(Ljava/lang/CharSequence;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;J)Ljava/lang/Iterable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16,
      16
    }
    names = {
      "text",
      "defaultRegion",
      "leniency",
      "maxTries"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/String;",
      "Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;",
      "J)",
      "Ljava/lang/Iterable<",
      "Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;",
      ">;"
    }
  .end annotation
  .registers 14
  .line 3123
    new-instance v7, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$1;
    move-object v0, v7
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-wide v5, p4
    invoke-direct/range { v0 .. v6 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$1;-><init>(Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;Ljava/lang/CharSequence;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$Leniency;J)V
    return-object v7
.end method

.method public format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "numberFormat"
    }
  .end annotation
  .registers 7
  .line 1213
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-nez v0, :L0
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasRawInput()Z
    move-result v0
    if-eqz v0, :L0
  .line 1219
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getRawInput()Ljava/lang/String;
    move-result-object v0
  .line 1220
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :L0
    return-object v0
  :L0
  .line 1224
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 20
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 1225
    invoke-virtual { p0, p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1226
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "numberFormat",
      "formattedNumber"
    }
  .end annotation
  .registers 7
    const/4 v0, 0
  .line 1236
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 1237
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 1238
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v1
  .line 1240
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->E164:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    if-ne p2, v2, :L0
  .line 1243
    invoke-virtual { p3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1244
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->E164:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, v0, p1, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->prefixNumberWithCountryCallingCode(ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
    return-void
  :L0
  .line 1248
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasValidCountryCallingCode(I)Z
    move-result v2
    if-nez v2, :L1
  .line 1249
    invoke-virtual { p3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L1
  .line 1255
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v2
  .line 1259
    invoke-direct { p0, v0, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v2
  .line 1260
    invoke-direct { p0, v1, v2, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsn(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1261
    invoke-direct { p0, p1, v2, p2, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeAppendFormattedExtension(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1262
    invoke-direct { p0, v0, p2, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->prefixNumberWithCountryCallingCode(ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
    return-void
.end method

.method public formatByPattern(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "numberFormat",
      "userDefinedFormats"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;",
      "Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;",
      "Ljava/util/List<",
      "Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 11
  .line 1279
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 1280
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v1
  .line 1281
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasValidCountryCallingCode(I)Z
    move-result v2
    if-nez v2, :L0
    return-object v1
  :L0
  .line 1287
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v2
  .line 1290
    invoke-direct { p0, v0, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v2
  .line 1292
    new-instance v3, Ljava/lang/StringBuilder;
    const/16 v4, 20
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 1295
    invoke-virtual { p0, p3, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->chooseFormattingPatternForNumber(Ljava/util/List;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    move-result-object p3
    if-nez p3, :L1
  .line 1298
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L4
  :L1
  .line 1300
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->newBuilder()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
    move-result-object v4
  .line 1304
    invoke-virtual { v4, p3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
  .line 1305
    invoke-virtual { p3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getNationalPrefixFormattingRule()Ljava/lang/String;
    move-result-object p3
  .line 1306
    invoke-virtual { p3 }, Ljava/lang/String;->length()I
    move-result v5
    if-lez v5, :L3
  .line 1307
    invoke-virtual { v2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getNationalPrefix()Ljava/lang/String;
    move-result-object v5
  .line 1308
    invoke-virtual { v5 }, Ljava/lang/String;->length()I
    move-result v6
    if-lez v6, :L2
  .line 1310
    const-string v6, "$NP"
  .line 1311
    invoke-virtual { p3, v6, v5 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p3
  .line 1312
    const-string v5, "$FG"
    const-string v6, "$1"
    invoke-virtual { p3, v5, v6 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p3
  .line 1313
    invoke-virtual { v4, p3 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setNationalPrefixFormattingRule(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    goto :L3
  :L2
  .line 1316
    invoke-virtual { v4 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->clearNationalPrefixFormattingRule()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L3
  .line 1320
    invoke-virtual { p0, v1, v4, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsnUsingPattern(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p3
  .line 1319
    invoke-virtual { v3, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
  .line 1322
    invoke-direct { p0, p1, v2, p2, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeAppendFormattedExtension(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1323
    invoke-direct { p0, v0, p2, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->prefixNumberWithCountryCallingCode(ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1324
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public formatInOriginalFormat(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionCallingFrom"
    }
  .end annotation
  .registers 8
  .line 1584
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasRawInput()Z
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasFormattingPatternForNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v0
    if-nez v0, :L0
  .line 1587
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getRawInput()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 1589
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasCountryCodeSource()Z
    move-result v0
    if-nez v0, :L1
  .line 1590
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
  .line 1593
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$2;->$SwitchMap$io$michaelrocks$libphonenumber$android$Phonenumber$PhoneNumber$CountryCodeSource:[I
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCodeSource()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
    move-result-object v1
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L9
    const/4 v2, 2
    if-eq v0, v2, :L8
    const/4 p2, 3
    if-eq v0, p2, :L7
  .line 1606
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result p2
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object p2
  .line 1609
    invoke-virtual { p0, p2, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNddPrefixForRegion(Ljava/lang/String;Z)Ljava/lang/String;
    move-result-object v0
  .line 1610
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object v2
    if-eqz v0, :L10
  .line 1611
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    if-nez v3, :L2
    goto :L10
  :L2
  .line 1619
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getRawInput()Ljava/lang/String;
    move-result-object v3
  .line 1618
    invoke-direct { p0, v3, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->rawInputContainsNationalPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    goto :L10
  :L3
  .line 1626
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
  .line 1627
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v0
  .line 1629
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->numberFormats()Ljava/util/List;
    move-result-object p2
    invoke-virtual { p0, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->chooseFormattingPatternForNumber(Ljava/util/List;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    move-result-object p2
    if-nez p2, :L4
    goto :L10
  :L4
  .line 1641
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->getNationalPrefixFormattingRule()Ljava/lang/String;
    move-result-object v0
  .line 1643
    const-string v3, "$1"
    invoke-virtual { v0, v3 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v3
    if-gtz v3, :L5
    goto :L10
  :L5
    const/4 v4, 0
  .line 1649
    invoke-virtual { v0, v4, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  .line 1650
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
  .line 1651
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L6
    goto :L10
  :L6
  .line 1657
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->newBuilder()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
    move-result-object v0
  .line 1658
    invoke-virtual { v0, p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
  .line 1659
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->clearNationalPrefixFormattingRule()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .line 1660
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2, v1 }, Ljava/util/ArrayList;-><init>(I)V
  .line 1661
    invoke-interface { p2, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1662
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatByPattern(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/util/List;)Ljava/lang/String;
    move-result-object v2
    goto :L10
  :L7
  .line 1601
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p2, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    goto :L10
  :L8
  .line 1598
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatOutOfCountryCallingNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L10
  :L9
  .line 1595
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object v2
  :L10
  .line 1665
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getRawInput()Ljava/lang/String;
    move-result-object p1
    if-eqz v2, :L11
  .line 1668
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p2
    if-lez p2, :L11
  .line 1669
    invoke-static { v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDiallableCharsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p2
  .line 1670
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDiallableCharsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
  .line 1671
    invoke-virtual { p2, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L11
    move-object v2, p1
  :L11
    return-object v2
.end method

.method public formatNationalNumberWithCarrierCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "carrierCode"
    }
  .end annotation
  .registers 8
  .line 1339
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 1340
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v1
  .line 1341
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasValidCountryCallingCode(I)Z
    move-result v2
    if-nez v2, :L0
    return-object v1
  :L0
  .line 1348
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v2
  .line 1350
    invoke-direct { p0, v0, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v2
  .line 1352
    new-instance v3, Ljava/lang/StringBuilder;
    const/16 v4, 20
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 1353
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, v1, v2, v4, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsn(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1355
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, p1, v2, p2, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeAppendFormattedExtension(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1356
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, v0, p1, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->prefixNumberWithCountryCallingCode(ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1358
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public formatNationalNumberWithPreferredCarrierCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "fallbackCarrierCode"
    }
  .end annotation
  .registers 4
  .line 1391
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getPreferredDomesticCarrierCode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :L0
  .line 1392
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getPreferredDomesticCarrierCode()Ljava/lang/String;
    move-result-object p2
  :L0
  .line 1387
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNationalNumberWithCarrierCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method formatNsnUsingPattern(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "nationalNumber",
      "formattingPattern",
      "numberFormat"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 1915
    invoke-direct { p0, p1, p2, p3, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsnUsingPattern(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public formatNumberForMobileDialing(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;Z)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "regionCallingFrom",
      "withFormatting"
    }
  .end annotation
  .registers 12
  .line 1410
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 1411
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasValidCountryCallingCode(I)Z
    move-result v1
    const-string v2, ""
    if-nez v1, :L1
  .line 1412
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasRawInput()Z
    move-result p2
    if-eqz p2, :L0
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getRawInput()Ljava/lang/String;
    move-result-object v2
  :L0
    return-object v2
  :L1
  .line 1417
    new-instance v1, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
    invoke-virtual { v1, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->clearExtension()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
  .line 1418
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v1
  .line 1419
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberType(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object v3
  .line 1420
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    const/4 v5, 0
    const/4 v6, 1
    if-eq v3, v4, :L2
    move v4, v6
    goto :L3
  :L2
    move v4, v5
  :L3
  .line 1421
    invoke-virtual { p2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L14
  .line 1422
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-eq v3, v4, :L4
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-eq v3, v4, :L4
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-ne v3, v4, :L5
  :L4
    move v5, v6
  :L5
  .line 1426
    const-string v4, "CO"
    invoke-virtual { v1, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L7
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-ne v3, v4, :L7
  .line 1427
    const-string p2, "3"
  .line 1428
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNationalNumberWithCarrierCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
  :L6
    move-object v2, p1
    goto/16 :L17
  :L7
  .line 1429
    const-string v3, "BR"
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L8
    if-eqz v5, :L8
  .line 1433
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getPreferredDomesticCarrierCode()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result p2
    if-lez p2, :L17
  .line 1434
    invoke-virtual { p0, p1, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNationalNumberWithPreferredCarrierCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
    goto/16 :L17
  :L8
    if-ne v0, v6, :L10
  .line 1443
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
  .line 1444
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->canBeInternationallyDialled(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v0
    if-eqz v0, :L9
  .line 1445
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p2
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->TOO_SHORT:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-eq p2, v0, :L9
  .line 1447
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    goto :L6
  :L9
  .line 1449
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    goto :L6
  :L10
  .line 1455
    const-string p2, "001"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L12
    const-string p2, "MX"
  .line 1469
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L11
    const-string p2, "CL"
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L11
    const-string p2, "UZ"
  .line 1470
    invoke-virtual { v1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L13
  :L11
    if-eqz v5, :L13
  :L12
  .line 1471
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->canBeInternationallyDialled(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result p2
    if-eqz p2, :L13
  .line 1472
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    goto :L6
  :L13
  .line 1474
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    goto :L6
  :L14
    if-eqz v4, :L17
  .line 1477
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->canBeInternationallyDialled(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result p2
    if-eqz p2, :L17
    if-eqz p3, :L15
  .line 1481
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    goto :L16
  :L15
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->E164:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
  .line 1482
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
  :L16
    return-object p1
  :L17
    if-eqz p3, :L18
    goto :L19
  :L18
  .line 1485
    invoke-static { v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDiallableCharsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
  :L19
    return-object v2
.end method

.method public formatOutOfCountryCallingNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionCallingFrom"
    }
  .end annotation
  .registers 8
  .line 1507
    invoke-direct { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
  .line 1508
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Trying to format number from invalid region "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v2, ". International formatting applied."
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v0, v1, p2 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  .line 1512
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 1514
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 1515
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v1
  .line 1516
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasValidCountryCallingCode(I)Z
    move-result v2
    if-nez v2, :L1
    return-object v1
  :L1
    const/4 v2, 1
  .line 1519
    const-string v3, " "
    if-ne v0, v2, :L2
  .line 1520
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNANPACountry(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L3
  .line 1523
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L2
  .line 1525
    invoke-direct { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getCountryCodeForValidRegion(Ljava/lang/String;)I
    move-result v2
    if-ne v0, v2, :L3
  .line 1532
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L3
  .line 1535
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
  .line 1536
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getInternationalPrefix()Ljava/lang/String;
    move-result-object v2
  .line 1541
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->SINGLE_INTERNATIONAL_PREFIX:Ljava/util/regex/Pattern;
    invoke-virtual { v4, v2 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v4
    if-eqz v4, :L4
    goto :L6
  :L4
  .line 1543
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->hasPreferredInternationalPrefix()Z
    move-result v2
    if-eqz v2, :L5
  .line 1545
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPreferredInternationalPrefix()Ljava/lang/String;
    move-result-object v2
    goto :L6
  :L5
  .line 1543
    const-string v2, ""
  :L6
  .line 1548
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object p2
  .line 1551
    invoke-direct { p0, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p2
  .line 1552
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
  .line 1553
    invoke-direct { p0, v1, p2, v4 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsn(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object v1
  .line 1554
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 1555
    sget-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, p1, p2, v1, v4 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeAppendFormattedExtension(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1557
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result p1
    if-lez p1, :L7
    const/4 p1, 0
  .line 1558
    invoke-virtual { v4, p1, v3 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1, v0 }, Ljava/lang/StringBuilder;->insert(II)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1, v3 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 1559
    invoke-virtual { p2, p1, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    goto :L8
  :L7
  .line 1561
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, v0, p1, v4 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->prefixNumberWithCountryCallingCode(ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  :L8
  .line 1565
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public formatOutOfCountryKeepingAlphaChars(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "regionCallingFrom"
    }
  .end annotation
  .registers 10
  .line 1738
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getRawInput()Ljava/lang/String;
    move-result-object v0
  .line 1741
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :L0
  .line 1742
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatOutOfCountryCallingNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 1744
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v1
  .line 1745
    invoke-direct { p0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasValidCountryCallingCode(I)Z
    move-result v2
    if-nez v2, :L1
    return-object v0
  :L1
  .line 1752
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->ALL_PLUS_NUMBER_GROUPING_SYMBOLS:Ljava/util/Map;
    const/4 v3, 1
    invoke-static { v0, v2, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeHelper(Ljava/lang/CharSequence;Ljava/util/Map;Z)Ljava/lang/String;
    move-result-object v0
  .line 1757
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v2
  .line 1758
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v4
    const/4 v5, 3
    const/4 v6, 0
    if-le v4, v5, :L2
  .line 1759
    invoke-virtual { v2, v6, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v4
    const/4 v5, -1
    if-eq v4, v5, :L2
  .line 1761
    invoke-virtual { v0, v4 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
  :L2
  .line 1764
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v4
  .line 1765
    const-string v5, " "
    if-ne v1, v3, :L3
  .line 1766
    invoke-virtual { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNANPACountry(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L5
  .line 1767
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L3
    if-eqz v4, :L5
  .line 1770
    invoke-direct { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getCountryCodeForValidRegion(Ljava/lang/String;)I
    move-result v3
    if-ne v1, v3, :L5
  .line 1772
    invoke-virtual { v4 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->numberFormats()Ljava/util/List;
    move-result-object p1
    invoke-virtual { p0, p1, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->chooseFormattingPatternForNumber(Ljava/util/List;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    move-result-object p1
    if-nez p1, :L4
    return-object v0
  :L4
  .line 1778
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->newBuilder()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
    move-result-object p2
  .line 1779
    invoke-virtual { p2, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
  .line 1781
    const-string p1, "(\\d+)(.*)"
    invoke-virtual { p2, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setPattern(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .line 1783
    const-string p1, "$1$2"
    invoke-virtual { p2, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;->setFormat(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .line 1789
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, v0, p2, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->formatNsnUsingPattern(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L5
    if-eqz v4, :L7
  .line 1796
    invoke-virtual { v4 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getInternationalPrefix()Ljava/lang/String;
    move-result-object v2
  .line 1797
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->SINGLE_INTERNATIONAL_PREFIX:Ljava/util/regex/Pattern;
  .line 1798
    invoke-virtual { v3, v2 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v3
    if-eqz v3, :L6
    goto :L8
  :L6
  .line 1800
    invoke-virtual { v4 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPreferredInternationalPrefix()Ljava/lang/String;
    move-result-object v2
    goto :L8
  :L7
  .line 1795
    const-string v2, ""
  :L8
  .line 1802
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 1803
    invoke-virtual { p0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v0
  .line 1805
    invoke-direct { p0, v1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
  .line 1806
    sget-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, p1, v0, v4, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeAppendFormattedExtension(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  .line 1808
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result p1
    if-lez p1, :L9
  .line 1809
    invoke-virtual { v3, v6, v5 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v6, v1 }, Ljava/lang/StringBuilder;->insert(II)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v6, v5 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 1810
    invoke-virtual { p1, v6, v2 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    goto :L11
  :L9
  .line 1814
    invoke-direct { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L10
  .line 1815
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v0, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v4, "Trying to format number from invalid region "
    invoke-direct { v2, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v2, ". International formatting applied."
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, v0, p2 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  :L10
  .line 1820
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-direct { p0, v1, p1, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->prefixNumberWithCountryCallingCode(ILio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;Ljava/lang/StringBuilder;)V
  :L11
  .line 1824
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getAsYouTypeFormatter(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 3
  .line 2725
    new-instance v0, Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    invoke-direct { v0, p0, p1 }, Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;-><init>(Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;Ljava/lang/String;)V
    return-object v0
.end method

.method public getCountryCodeForRegion(Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 6
  .line 2385
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
  .line 2386
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid or missing region code ("
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    if-nez p1, :L0
    const-string p1, "null"
  :L0
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, ") provided."
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    const/4 p1, 0
    return p1
  :L1
  .line 2392
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getCountryCodeForValidRegion(Ljava/lang/String;)I
    move-result p1
    return p1
.end method

.method public getExampleNumber(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 3
  .line 1973
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getExampleNumberForType(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
    return-object p1
.end method

.method public getExampleNumberForNonGeoEntity(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L1 .. :L2 } :L3
  .registers 6
  .line 2099
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForNonGeographicalRegion(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-eqz v0, :L4
    const/4 v1, 7
  .line 2105
    new-array v1, v1, [Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    const/4 v2, 0
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getMobile()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 1
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getTollFree()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 2
  .line 2106
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getSharedCost()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 3
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getVoip()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 4
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getVoicemail()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 5
  .line 2107
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getUan()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v3
    aput-object v3, v1, v2
    const/4 v2, 6
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPremiumRate()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
    aput-object v0, v1, v2
  .line 2105
    invoke-static { v1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    if-eqz v1, :L0
  :L1
  .line 2109
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result v2
    if-eqz v2, :L0
  .line 2110
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "+"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getExampleNumber()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "ZZ"
    invoke-virtual { p0, v1, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
  :L2
    return-object p1
  :L3
    move-exception v1
  .line 2113
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v3, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v3, v1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    goto :L0
  :L4
  .line 2117
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid or unknown country calling code provided: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  :L5
    const/4 p1, 0
    return-object p1
.end method

.method public getExampleNumberForType(Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "type"
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L3 .. :L4 } :L5
  .registers 7
  .line 2068
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getSupportedRegions()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 2069
    invoke-virtual { p0, v1, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getExampleNumberForType(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v1
    if-eqz v1, :L0
    return-object v1
  :L1
  .line 2075
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getSupportedGlobalNetworkCallingCodes()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
  .line 2077
    invoke-virtual { p0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForNonGeographicalRegion(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v2
  .line 2076
    invoke-virtual { p0, v2, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v2
  :L3
  .line 2079
    invoke-virtual { v2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result v3
    if-eqz v3, :L2
  .line 2080
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "+"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getExampleNumber()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "ZZ"
    invoke-virtual { p0, v1, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
  :L4
    return-object p1
  :L5
    move-exception v1
  .line 2083
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v3, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v3, v1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    goto :L2
  :L6
    const/4 p1, 0
    return-object p1
.end method

.method public getExampleNumberForType(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "regionCode",
      "type"
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L1 .. :L2 } :L3
  .registers 7
  .line 2044
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
  .line 2045
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v0, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid or unknown region code provided: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, v0, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    return-object v1
  :L0
  .line 2048
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    invoke-virtual { p0, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p2
  :L1
  .line 2050
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result v0
    if-eqz v0, :L4
  .line 2051
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getExampleNumber()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p2, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
  :L2
    return-object p1
  :L3
    move-exception p1
  .line 2054
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v0, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, v0, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  :L4
    return-object v1
.end method

.method public getInvalidExampleNumber(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L3 .. :L4 } :L5
  .registers 7
  .line 1988
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
  .line 1989
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Invalid or unknown region code provided: "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v2, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    return-object v1
  :L0
  .line 1996
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    invoke-virtual { p0, v0, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v0
  .line 1998
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->hasExampleNumber()Z
    move-result v2
    if-nez v2, :L1
    return-object v1
  :L1
  .line 2002
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getExampleNumber()Ljava/lang/String;
    move-result-object v0
  .line 2014
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -1
  :L2
    const/4 v3, 2
    if-lt v2, v3, :L6
    const/4 v3, 0
  .line 2017
    invoke-virtual { v0, v3, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
  :L3
  .line 2019
    invoke-virtual { p0, v3, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v3
  .line 2020
    invoke-virtual { p0, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v4
  :L4
    if-nez v4, :L5
    return-object v3
  :L5
    add-int/lit8 v2, v2, -1
    goto :L2
  :L6
    return-object v1
.end method

.method public getLengthOfGeographicalAreaCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 7
  .line 840
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 846
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->hasNationalPrefix()Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->isItalianLeadingZero()Z
    move-result v0
    if-nez v0, :L1
    return v1
  :L1
  .line 850
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberType(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object v0
  .line 851
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v2
  .line 852
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-ne v0, v3, :L2
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->GEO_MOBILE_COUNTRIES_WITHOUT_MOBILE_AREA_CODES:Ljava/util/Set;
  .line 856
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { v3, v4 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
    return v1
  :L2
  .line 860
    invoke-virtual { p0, v0, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberGeographical(Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;I)Z
    move-result v0
    if-nez v0, :L3
    return v1
  :L3
  .line 864
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getLengthOfNationalDestinationCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)I
    move-result p1
    return p1
.end method

.method public getLengthOfNationalDestinationCode(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 7
  .line 907
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasExtension()Z
    move-result v0
    if-eqz v0, :L0
  .line 910
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
  .line 911
    invoke-virtual { v0, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 912
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->clearExtension()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    goto :L1
  :L0
    move-object v0, p1
  :L1
  .line 917
    sget-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { p0, v0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object v0
  .line 919
    sget-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->NON_DIGITS_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v1, v0 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v0
  .line 923
    array-length v1, v0
    const/4 v2, 3
    if-gt v1, v2, :L2
    const/4 p1, 0
    return p1
  :L2
  .line 927
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberType(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object v1
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    const/4 v4, 2
    if-ne v1, v3, :L3
  .line 933
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result p1
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getCountryMobileToken(I)Ljava/lang/String;
    move-result-object p1
  .line 934
    const-string v1, ""
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L3
  .line 935
    aget-object p1, v0, v4
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    aget-object v0, v0, v2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/2addr p1, v0
    return p1
  :L3
  .line 938
    aget-object p1, v0, v4
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    return p1
.end method

.method getMetadataForNonGeographicalRegion(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .registers 4
  .line 2247
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 2250
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v0, p1 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getMetadataForNonGeographicalRegion(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method

.method getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 3
  .line 2240
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 2243
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-interface { v0, p1 }, Lio/michaelrocks/libphonenumber/android/MetadataSource;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
    return-object p1
.end method

.method getMetadataSource()Lio/michaelrocks/libphonenumber/android/MetadataSource;
  .registers 2
  .line 660
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    return-object v0
.end method

.method public getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 5
  .line 1836
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 1837
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->isItalianLeadingZero()Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNumberOfLeadingZeros()I
    move-result v1
    if-lez v1, :L0
  .line 1838
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNumberOfLeadingZeros()I
    move-result v1
    new-array v1, v1, [C
    const/16 v2, 48
  .line 1839
    invoke-static { v1, v2 }, Ljava/util/Arrays;->fill([CC)V
  .line 1840
    new-instance v2, Ljava/lang/String;
    invoke-direct { v2, v1 }, Ljava/lang/String;-><init>([C)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
  .line 1842
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
  .line 1843
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getNddPrefixForRegion(Ljava/lang/String;Z)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "regionCode",
      "stripNonDigits"
    }
  .end annotation
  .registers 7
  .line 2426
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L1
  .line 2428
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v0, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid or missing region code ("
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    if-nez p1, :L0
    const-string p1, "null"
  :L0
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, ") provided."
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, v0, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    return-object v1
  :L1
  .line 2434
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getNationalPrefix()Ljava/lang/String;
    move-result-object p1
  .line 2436
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L2
    return-object v1
  :L2
    if-eqz p2, :L3
  .line 2442
    const-string/jumbo p2, "~"
    const-string v0, ""
    invoke-virtual { p1, p2, v0 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p1
  :L3
    return-object p1
.end method

.method getNumberDescByType(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "metadata",
      "type"
    }
  .end annotation
  .registers 4
  .line 2144
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$2;->$SwitchMap$io$michaelrocks$libphonenumber$android$PhoneNumberUtil$PhoneNumberType:[I
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->ordinal()I
    move-result p2
    aget p2, v0, p2
    packed-switch p2, :L10
  .line 2167
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L0
  .line 2165
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getVoicemail()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L1
  .line 2163
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getUan()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L2
  .line 2161
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPager()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L3
  .line 2159
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPersonalNumber()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L4
  .line 2157
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getVoip()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L5
  .line 2155
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getSharedCost()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L6
  .line 2153
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getFixedLine()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L7
  .line 2150
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getMobile()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L8
  .line 2148
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getTollFree()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L9
  .line 2146
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getPremiumRate()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object p1
    return-object p1
  :L10
  .packed-switch 1
    :L9
    :L8
    :L7
    :L6
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public getNumberType(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 4
  .line 2178
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v0
  .line 2179
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v1
    invoke-direct { p0, v1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-nez v0, :L0
  .line 2181
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object p1
  :L0
  .line 2183
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 2184
    invoke-direct { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberTypeHelper(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object p1
    return-object p1
.end method

.method public getRegionCodeForCountryCode(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCallingCode"
    }
  .end annotation
  .registers 3
  .line 2362
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/List;
    if-nez p1, :L0
  .line 2363
    const-string p1, "ZZ"
    goto :L1
  :L0
    const/4 v0, 0
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
  :L1
    return-object p1
.end method

.method public getRegionCodeForNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 6
  .line 2321
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 2322
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    if-nez v1, :L0
  .line 2324
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v1, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Missing/invalid country_code ("
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ")"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    const/4 p1, 0
    return-object p1
  :L0
  .line 2327
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v2, 1
    if-ne v0, v2, :L1
    const/4 p1, 0
  .line 2328
    invoke-interface { v1, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
  :L1
  .line 2330
    invoke-direct { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForNumberFromRegionList(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getRegionCodesForCountryCode(I)Ljava/util/List;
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
  .line 2372
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/List;
    if-nez p1, :L0
  .line 2373
    new-instance p1, Ljava/util/ArrayList;
    const/4 v0, 0
    invoke-direct { p1, v0 }, Ljava/util/ArrayList;-><init>(I)V
  :L0
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method public getShortNumberInfo()Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
  .catchall { :L0 .. :L3 } :L2
  .registers 4
  .line 664
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->shortNumberInfo:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    if-nez v0, :L4
  .line 665
    monitor-enter p0
  :L0
  .line 666
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->shortNumberInfo:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    if-nez v0, :L1
  .line 667
    new-instance v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->metadataSource:Lio/michaelrocks/libphonenumber/android/MetadataSource;
    invoke-static { }, Lio/michaelrocks/libphonenumber/android/internal/RegexBasedMatcher;->create()Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;-><init>(Lio/michaelrocks/libphonenumber/android/MetadataSource;Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;)V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->shortNumberInfo:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
  :L1
  .line 669
    monitor-exit p0
    goto :L4
  :L2
    move-exception v0
    monitor-exit p0
  :L3
    throw v0
  :L4
  .line 671
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->shortNumberInfo:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    return-object v0
.end method

.method public getSupportedCallingCodes()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1015
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCallingCodeToRegionCodeMap:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method

.method public getSupportedGlobalNetworkCallingCodes()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1002
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->countryCodesForNonGeographicalRegion:Ljava/util/Set;
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method

.method public getSupportedRegions()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 992
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->supportedRegions:Ljava/util/Set;
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method

.method public getSupportedTypesForNonGeoEntity(I)Ljava/util/Set;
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
      "Ljava/util/Set<",
      "Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 1089
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForNonGeographicalRegion(I)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-nez v0, :L0
  .line 1091
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Unknown country calling code for a non-geographical entity provided: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  .line 1093
    new-instance p1, Ljava/util/TreeSet;
    invoke-direct { p1 }, Ljava/util/TreeSet;-><init>()V
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    return-object p1
  :L0
  .line 1095
    invoke-direct { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getSupportedTypesForMetadata(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method public getSupportedTypesForRegion(Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 1071
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidRegionCode(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
  .line 1072
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid or unknown region code provided: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
  .line 1073
    new-instance p1, Ljava/util/TreeSet;
    invoke-direct { p1 }, Ljava/util/TreeSet;-><init>()V
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    return-object p1
  :L0
  .line 1075
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
  .line 1076
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getSupportedTypesForMetadata(Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method public isAlphaNumber(Ljava/lang/CharSequence;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 3
  .line 2467
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isViablePhoneNumber(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 2471
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V
  .line 2472
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeStripExtension(Ljava/lang/StringBuilder;)Ljava/lang/String;
  .line 2473
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->VALID_ALPHA_PHONE_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { p1, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p1
    return p1
.end method

.method public isMobileNumberPortableRegion(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 6
  .line 3527
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegion(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v0
    if-nez v0, :L0
  .line 3529
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->logger:Ljava/util/logging/Logger;
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid or unknown region code provided: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V
    const/4 p1, 0
    return p1
  :L0
  .line 3532
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->isMobileNumberPortableRegion()Z
    move-result p1
    return p1
.end method

.method public isNANPACountry(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "regionCode"
    }
  .end annotation
  .registers 3
  .line 2453
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->nanpaRegions:Ljava/util/Set;
    invoke-interface { v0, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public isNumberGeographical(Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "phoneNumberType",
      "countryCallingCode"
    }
  .end annotation
  .registers 4
  .line 1178
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-eq p1, v0, :L1
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-eq p1, v0, :L1
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->GEO_MOBILE_COUNTRIES:Ljava/util/Set;
  .line 1180
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { v0, p2 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L0
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-ne p1, p2, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public isNumberGeographical(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "phoneNumber"
    }
  .end annotation
  .registers 3
  .line 1170
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberType(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object v0
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result p1
    invoke-virtual { p0, v0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberGeographical(Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;I)Z
    move-result p1
    return p1
.end method

.method public isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "firstNumberIn",
      "secondNumberIn"
    }
  .end annotation
  .registers 6
  .line 3368
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->copyCoreFieldsOnly(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
  .line 3369
    invoke-static { p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->copyCoreFieldsOnly(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p2
  .line 3371
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasExtension()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->hasExtension()Z
    move-result v0
    if-eqz v0, :L0
  .line 3372
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getExtension()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 3373
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NO_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
  :L0
  .line 3375
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 3376
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v1
    if-eqz v0, :L3
    if-eqz v1, :L3
  .line 3379
    invoke-virtual { p1, p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->exactlySameAs(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v2
    if-eqz v2, :L1
  .line 3380
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->EXACT_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
  :L1
    if-ne v0, v1, :L2
  .line 3382
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNationalNumberSuffixOfTheOther(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result p1
    if-eqz p1, :L2
  .line 3386
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->SHORT_NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
  :L2
  .line 3389
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NO_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
  :L3
  .line 3393
    invoke-virtual { p1, v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCode(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 3395
    invoke-virtual { p1, p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->exactlySameAs(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v0
    if-eqz v0, :L4
  .line 3396
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
  :L4
  .line 3398
    invoke-direct { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNationalNumberSuffixOfTheOther(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result p1
    if-eqz p1, :L5
  .line 3399
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->SHORT_NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
  :L5
  .line 3401
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NO_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
.end method

.method public isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "firstNumber",
      "secondNumber"
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L0 .. :L1 } :L2
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L3 .. :L6 } :L7
  .registers 10
  .line 3467
    const-string v0, "ZZ"
  :L0
    invoke-virtual { p0, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v1
  .line 3468
    invoke-virtual { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v1
  .line 3470
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->getErrorType()Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    move-result-object v1
    sget-object v2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    if-ne v1, v2, :L7
  .line 3474
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v1
    invoke-virtual { p0, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v1
  :L3
  .line 3476
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
  .line 3477
    invoke-virtual { p0, p2, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p2
  .line 3478
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    move-result-object p1
  .line 3479
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->EXACT_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    if-ne p1, p2, :L4
  .line 3480
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  :L4
    return-object p1
  :L5
  .line 3486
    new-instance v6, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v6 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
    const/4 v3, 0
    const/4 v4, 0
    const/4 v2, 0
    move-object v0, p0
    move-object v1, p2
    move-object v5, v6
  .line 3487
    invoke-direct/range { v0 .. v5 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parseHelper(Ljava/lang/CharSequence;Ljava/lang/String;ZZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .line 3488
    invoke-virtual { p0, p1, v6 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    move-result-object p1
  :L6
    return-object p1
  :L7
  .line 3496
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NOT_A_NUMBER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
.end method

.method public isNumberMatch(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "firstNumber",
      "secondNumber"
    }
  .end annotation
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L0 .. :L1 } :L2
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L3 .. :L4 } :L5
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L6 .. :L7 } :L8
  .registers 12
  .line 3427
    const-string v0, "ZZ"
  :L0
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v1
  .line 3428
    invoke-virtual { p0, v1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v1
  .line 3430
    invoke-virtual { v1 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->getErrorType()Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    move-result-object v1
    sget-object v2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    if-ne v1, v2, :L8
  :L3
  .line 3432
    invoke-virtual { p0, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v0
  .line 3433
    invoke-virtual { p0, v0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    move-result-object p1
  :L4
    return-object p1
  :L5
    move-exception v0
  .line 3435
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;->getErrorType()Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    move-result-object v0
    sget-object v1, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    if-ne v0, v1, :L8
  :L6
  .line 3437
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
  .line 3438
    new-instance v8, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v8 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
    const/4 v5, 0
    const/4 v6, 0
    const/4 v4, 0
    move-object v2, p0
    move-object v3, p1
    move-object v7, v0
  .line 3439
    invoke-direct/range { v2 .. v7 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parseHelper(Ljava/lang/CharSequence;Ljava/lang/String;ZZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
    const/4 v4, 0
    const/4 v5, 0
    const/4 v3, 0
    move-object v1, p0
    move-object v2, p2
    move-object v6, v8
  .line 3440
    invoke-direct/range { v1 .. v6 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parseHelper(Ljava/lang/CharSequence;Ljava/lang/String;ZZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .line 3441
    invoke-virtual { p0, v0, v8 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isNumberMatch(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    move-result-object p1
  :L7
    return-object p1
  :L8
  .line 3450
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NOT_A_NUMBER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p1
.end method

.method isNumberMatchingDesc(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "nationalNumber",
      "numberDesc"
    }
  .end annotation
  .registers 7
  .line 2257
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
  .line 2258
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;->getPossibleLengthList()Ljava/util/List;
    move-result-object v1
  .line 2259
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 0
    if-lez v2, :L0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    return v3
  :L0
  .line 2262
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    invoke-interface { v0, p1, p2, v3 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result p1
    return p1
.end method

.method public isPossibleNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 3
  .line 2488
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isPossibleNumberWithReason(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p1
  .line 2489
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-eq p1, v0, :L1
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE_LOCAL_ONLY:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public isPossibleNumber(Ljava/lang/CharSequence;Ljava/lang/String;)Z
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
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 2685
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isPossibleNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result p1
  :L1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public isPossibleNumberForType(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "type"
    }
  .end annotation
  .registers 3
  .line 2506
    invoke-virtual { p0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isPossibleNumberForTypeWithReason(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p1
  .line 2507
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-eq p1, p2, :L1
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE_LOCAL_ONLY:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-ne p1, p2, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public isPossibleNumberForTypeWithReason(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "type"
    }
  .end annotation
  .registers 5
  .line 2647
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v0
  .line 2648
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result p1
  .line 2655
    invoke-direct { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->hasValidCountryCallingCode(I)Z
    move-result v1
    if-nez v1, :L0
  .line 2656
    sget-object p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    return-object p1
  :L0
  .line 2658
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForCountryCode(I)Ljava/lang/String;
    move-result-object v1
  .line 2660
    invoke-direct { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object p1
  .line 2661
    invoke-direct { p0, v0, p1, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p1
    return-object p1
.end method

.method public isPossibleNumberWithReason(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 3
  .line 2616
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isPossibleNumberForTypeWithReason(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p1
    return-object p1
.end method

.method public isValidNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 3
  .line 2277
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getRegionCodeForNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object v0
  .line 2278
    invoke-virtual { p0, p1, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidNumberForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public isValidNumberForRegion(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/String;)Z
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
  .registers 7
  .line 2298
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getCountryCode()I
    move-result v0
  .line 2299
    invoke-direct { p0, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getMetadataForRegionOrCallingCode(ILjava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    move-result-object v1
    const/4 v2, 0
    if-eqz v1, :L1
  .line 2300
    const-string v3, "001"
  .line 2301
    invoke-virtual { v3, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
  .line 2302
    invoke-direct { p0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getCountryCodeForValidRegion(Ljava/lang/String;)I
    move-result p2
    if-eq v0, p2, :L0
    goto :L1
  :L0
  .line 2307
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNationalSignificantNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    move-result-object p1
  .line 2308
    invoke-direct { p0, p1, v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getNumberTypeHelper(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object p1
    sget-object p2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    if-eq p1, p2, :L1
    const/4 v2, 1
  :L1
    return v2
.end method

.method maybeExtractCountryCode(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Ljava/lang/StringBuilder;ZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "number",
      "defaultRegionMetadata",
      "nationalNumber",
      "keepRawInput",
      "phoneNumber"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lio/michaelrocks/libphonenumber/android/NumberParseException;
    }
  .end annotation
  .registers 11
  .line 2785
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2788
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V
    if-eqz p2, :L1
  .line 2792
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getInternationalPrefix()Ljava/lang/String;
    move-result-object p1
    goto :L2
  :L1
  .line 2791
    const-string p1, "NonMatch"
  :L2
  .line 2796
    invoke-virtual { p0, v0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeStripInternationalPrefixAndNormalize(Ljava/lang/StringBuilder;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
    move-result-object p1
    if-eqz p4, :L3
  .line 2798
    invoke-virtual { p5, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCodeSource(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L3
  .line 2800
    sget-object v2, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;->FROM_DEFAULT_COUNTRY:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
    if-eq p1, v2, :L6
  .line 2801
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result p1
    const/4 p2, 2
    if-le p1, p2, :L5
  .line 2806
    invoke-virtual { p0, v0, p3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->extractCountryCode(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;)I
    move-result p1
    if-eqz p1, :L4
  .line 2808
    invoke-virtual { p5, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCode(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    return p1
  :L4
  .line 2814
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->INVALID_COUNTRY_CODE:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "Country calling code supplied was not recognised."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L5
  .line 2802
    new-instance p1, Lio/michaelrocks/libphonenumber/android/NumberParseException;
    sget-object p2, Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;->TOO_SHORT_AFTER_IDD:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    const-string p3, "Phone number had an IDD, but after this was not long enough to be a viable phone number."
    invoke-direct { p1, p2, p3 }, Lio/michaelrocks/libphonenumber/android/NumberParseException;-><init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
    throw p1
  :L6
    if-eqz p2, :L10
  .line 2820
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getCountryCode()I
    move-result p1
  .line 2821
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
  .line 2822
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 2823
    invoke-virtual { v3, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L10
  .line 2824
    new-instance v4, Ljava/lang/StringBuilder;
  .line 2825
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v2
    invoke-virtual { v3, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    invoke-direct { v4, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 2826
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v2
    const/4 v3, 0
  .line 2827
    invoke-virtual { p0, v4, p2, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->maybeStripNationalPrefixAndCarrierCode(Ljava/lang/StringBuilder;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Ljava/lang/StringBuilder;)Z
  .line 2832
    iget-object v3, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    invoke-interface { v3, v0, v2, v1 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result v3
    if-nez v3, :L7
    iget-object v3, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
  .line 2833
    invoke-interface { v3, v4, v2, v1 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result v2
    if-nez v2, :L8
  :L7
  .line 2834
    invoke-direct { p0, v0, p2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->testNumberLength(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object p2
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->TOO_LONG:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-ne p2, v0, :L10
  :L8
  .line 2835
    invoke-virtual { p3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
    if-eqz p4, :L9
  .line 2837
    sget-object p2, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;->FROM_NUMBER_WITHOUT_PLUS_SIGN:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
    invoke-virtual { p5, p2 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCodeSource(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  :L9
  .line 2839
    invoke-virtual { p5, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCode(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    return p1
  :L10
  .line 2845
    invoke-virtual { p5, v1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setCountryCode(I)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    return v1
.end method

.method maybeStripExtension(Ljava/lang/StringBuilder;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 6
  .line 2977
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->EXTN_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 2980
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v1
    if-eqz v1, :L2
    const/4 v1, 0
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->start()I
    move-result v2
    invoke-virtual { p1, v1, v2 }, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isViablePhoneNumber(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L2
  .line 2982
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->groupCount()I
    move-result v1
    const/4 v2, 1
  :L0
    if-gt v2, v1, :L2
  .line 2983
    invoke-virtual { v0, v2 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L1
  .line 2986
    invoke-virtual { v0, v2 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
  .line 2987
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->start()I
    move-result v0
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    invoke-virtual { p1, v0, v2 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    return-object v1
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 2992
    const-string p1, ""
    return-object p1
.end method

.method maybeStripInternationalPrefixAndNormalize(Ljava/lang/StringBuilder;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "number",
      "possibleIddPrefix"
    }
  .end annotation
  .registers 5
  .line 2888
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-nez v0, :L0
  .line 2889
    sget-object p1, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;->FROM_DEFAULT_COUNTRY:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
    return-object p1
  :L0
  .line 2892
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->PLUS_CHARS_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
  .line 2893
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result v1
    if-eqz v1, :L1
    const/4 p2, 0
  .line 2894
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->end()I
    move-result v0
    invoke-virtual { p1, p2, v0 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
  .line 2896
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalize(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
  .line 2897
    sget-object p1, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;->FROM_NUMBER_WITH_PLUS_SIGN:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
    return-object p1
  :L1
  .line 2900
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    invoke-virtual { v0, p2 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object p2
  .line 2901
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalize(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
  .line 2902
    invoke-direct { p0, p2, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parsePrefixAsIdd(Ljava/util/regex/Pattern;Ljava/lang/StringBuilder;)Z
    move-result p1
    if-eqz p1, :L2
    sget-object p1, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;->FROM_NUMBER_WITH_IDD:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
    goto :L3
  :L2
    sget-object p1, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;->FROM_DEFAULT_COUNTRY:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber$CountryCodeSource;
  :L3
    return-object p1
.end method

.method maybeStripNationalPrefixAndCarrierCode(Ljava/lang/StringBuilder;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;Ljava/lang/StringBuilder;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "number",
      "metadata",
      "carrierCode"
    }
  .end annotation
  .registers 12
  .line 2919
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
  .line 2920
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getNationalPrefixForParsing()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    if-eqz v0, :L7
  .line 2921
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v3
    if-nez v3, :L0
    goto/16 :L7
  :L0
  .line 2926
    iget-object v3, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->regexCache:Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
    invoke-virtual { v3, v1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache;->getPatternForRegex(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
  .line 2927
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->lookingAt()Z
    move-result v3
    if-eqz v3, :L7
  .line 2928
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getGeneralDesc()Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;
    move-result-object v3
  .line 2930
    iget-object v4, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    invoke-interface { v4, p1, v3, v2 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result v4
  .line 2934
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->groupCount()I
    move-result v5
  .line 2935
    invoke-virtual { p2 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;->getNationalPrefixTransformRule()Ljava/lang/String;
    move-result-object p2
    const/4 v6, 1
    if-eqz p2, :L4
  .line 2936
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v7
    if-eqz v7, :L4
  .line 2937
    invoke-virtual { v1, v5 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v7
    if-nez v7, :L1
    goto :L4
  :L1
  .line 2952
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V
  .line 2953
    invoke-virtual { v1, p2 }, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v7, v2, v0, p2 }, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;
    if-eqz v4, :L2
  .line 2954
    iget-object p2, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
  .line 2955
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p2, v0, v3, v2 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result p2
    if-nez p2, :L2
    return v2
  :L2
    if-eqz p3, :L3
    if-le v5, v6, :L3
  .line 2959
    invoke-virtual { v1, v6 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
  .line 2961
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p1, v2, p2, p3 }, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;
    return v6
  :L4
    if-eqz v4, :L5
  .line 2939
    iget-object p2, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->matcherApi:Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
  .line 2941
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->end()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;
    move-result-object v0
  .line 2940
    invoke-interface { p2, v0, v3, v2 }, Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;->matchNationalNumber(Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneNumberDesc;Z)Z
    move-result p2
    if-nez p2, :L5
    return v2
  :L5
    if-eqz p3, :L6
    if-lez v5, :L6
  .line 2944
    invoke-virtual { v1, v5 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p2
    if-eqz p2, :L6
  .line 2945
    invoke-virtual { v1, v6 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L6
  .line 2947
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->end()I
    move-result p2
    invoke-virtual { p1, v2, p2 }, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    return v6
  :L7
    return v2
.end method

.method public parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "numberToParse",
      "defaultRegion"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lio/michaelrocks/libphonenumber/android/NumberParseException;
    }
  .end annotation
  .registers 4
  .line 3046
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
  .line 3047
    invoke-virtual { p0, p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
    return-object v0
.end method

.method public parse(Ljava/lang/CharSequence;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "numberToParse",
      "defaultRegion",
      "phoneNumber"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lio/michaelrocks/libphonenumber/android/NumberParseException;
    }
  .end annotation
  .registers 10
    const/4 v3, 0
    const/4 v4, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v5, p3
  .line 3057
    invoke-direct/range { v0 .. v5 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parseHelper(Ljava/lang/CharSequence;Ljava/lang/String;ZZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
    return-void
.end method

.method public parseAndKeepRawInput(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "numberToParse",
      "defaultRegion"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lio/michaelrocks/libphonenumber/android/NumberParseException;
    }
  .end annotation
  .registers 4
  .line 3076
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
  .line 3077
    invoke-virtual { p0, p1, p2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parseAndKeepRawInput(Ljava/lang/CharSequence;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
    return-object v0
.end method

.method public parseAndKeepRawInput(Ljava/lang/CharSequence;Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "numberToParse",
      "defaultRegion",
      "phoneNumber"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lio/michaelrocks/libphonenumber/android/NumberParseException;
    }
  .end annotation
  .registers 10
    const/4 v3, 1
    const/4 v4, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v5, p3
  .line 3088
    invoke-direct/range { v0 .. v5 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parseHelper(Ljava/lang/CharSequence;Ljava/lang/String;ZZLio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
    return-void
.end method

.method public truncateTooLongNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 8
  .line 2699
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
  .line 2702
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;-><init>()V
  .line 2703
    invoke-virtual { v0, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->mergeFrom(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 2704
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v2
  :L1
    const-wide/16 v4, 10
  .line 2706
    div-long/2addr v2, v4
  .line 2707
    invoke-virtual { v0, v2, v3 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setNationalNumber(J)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 2708
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isPossibleNumberWithReason(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    move-result-object v4
    sget-object v5, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;->TOO_SHORT:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    if-eq v4, v5, :L3
    const-wide/16 v4, 0
    cmp-long v4, v2, v4
    if-nez v4, :L2
    goto :L3
  :L2
  .line 2712
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v4
    if-eqz v4, :L1
  .line 2713
    invoke-virtual { p1, v2, v3 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->setNationalNumber(J)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    return v1
  :L3
    const/4 p1, 0
    return p1
.end method
