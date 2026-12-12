.class public final Lcom/blankj/utilcode/util/RegexUtils;
.super Ljava/lang/Object;
.source "RegexUtils.java"

.field private final static CITY_MAP:Landroidx/collection/SimpleArrayMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/SimpleArrayMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 23
    new-instance v0, Landroidx/collection/SimpleArrayMap;
    invoke-direct { v0 }, Landroidx/collection/SimpleArrayMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/RegexUtils;->CITY_MAP:Landroidx/collection/SimpleArrayMap;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static extractEmailProvider(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 51
    const-string v0, "@"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static extractEmailUsername(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 61
    const-string v0, "@"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getMatches(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/CharSequence;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
  .line 306
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p0
    return-object p0
  :L0
  .line 307
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 308
    invoke-static { p0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object p0
  .line 309
    invoke-virtual { p0, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  :L1
  .line 310
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result p1
    if-eqz p1, :L2
  .line 311
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->group()Ljava/lang/String;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
    return-object v0
.end method

.method public static getReplaceAll(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 3
    if-nez p0, :L0
  .line 360
    const-string p0, ""
    return-object p0
  :L0
  .line 361
    invoke-static { p1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getReplaceFirst(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 3
    if-nez p0, :L0
  .line 342
    const-string p0, ""
    return-object p0
  :L0
  .line 343
    invoke-static { p1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/util/regex/Matcher;->replaceFirst(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getSplits(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
  .line 324
    new-array p0, p0, [Ljava/lang/String;
    return-object p0
  :L0
  .line 325
    invoke-virtual { p0, p1 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static isDate(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 274
    const-string v0, "^(?:(?!0000)[0-9]{4}-(?:(?:0[1-9]|1[0-2])-(?:0[1-9]|1[0-9]|2[0-8])|(?:0[13-9]|1[0-2])-(?:29|30)|(?:0[13578]|1[02])-31)|(?:[0-9]{2}(?:0[48]|[2468][048]|[13579][26])|(?:0[48]|[2468][048]|[13579][26])00)-02-29)$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isEmail(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 231
    const-string v0, "^\\w+([-+.]\\w+)*@\\w+([-.]\\w+)*\\.\\w+([-.]\\w+)*$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isFromAnyOfEmailProviders(Ljava/lang/String;[Ljava/lang/String;)Z
  .registers 2
  .line 84
    invoke-static { p0 }, Lcom/blankj/utilcode/util/RegexUtils;->extractEmailProvider(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static isFromEmailProvider(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 2
  .line 73
    invoke-static { p0 }, Lcom/blankj/utilcode/util/RegexUtils;->extractEmailProvider(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isIDCard15(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 144
    const-string v0, "^[1-9]\\d{7}((0\\d)|(1[0-2]))(([0|1|2]\\d)|3[0-1])\\d{3}$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isIDCard18(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 154
    const-string v0, "^[1-9]\\d{5}[1-9]\\d{3}((0\\d)|(1[0-2]))(([0|1|2]\\d)|3[0-1])\\d{3}([0-9Xx])$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isIDCard18Exact(Ljava/lang/CharSequence;)Z
  .registers 10
  .line 164
    invoke-static { p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isIDCard18(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L3
    const/16 v0, 17
  .line 165
    new-array v2, v0, [I
    fill-array-data v2, :L4
    const/16 v3, 11
  .line 166
    new-array v4, v3, [C
    fill-array-data v4, :L5
  .line 167
    sget-object v5, Lcom/blankj/utilcode/util/RegexUtils;->CITY_MAP:Landroidx/collection/SimpleArrayMap;
    invoke-virtual { v5 }, Landroidx/collection/SimpleArrayMap;->isEmpty()Z
    move-result v6
    if-eqz v6, :L0
  .line 168
    const-string v6, "11"
    const-string/jumbo v7, "\u5317\u4eac"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 169
    const-string v6, "12"
    const-string/jumbo v7, "\u5929\u6d25"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 170
    const-string v6, "13"
    const-string/jumbo v7, "\u6cb3\u5317"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 171
    const-string v6, "14"
    const-string/jumbo v7, "\u5c71\u897f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 172
    const-string v6, "15"
    const-string/jumbo v7, "\u5185\u8499\u53e4"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 174
    const-string v6, "21"
    const-string/jumbo v7, "\u8fbd\u5b81"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 175
    const-string v6, "22"
    const-string/jumbo v7, "\u5409\u6797"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 176
    const-string v6, "23"
    const-string/jumbo v7, "\u9ed1\u9f99\u6c5f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 178
    const-string v6, "31"
    const-string/jumbo v7, "\u4e0a\u6d77"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 179
    const-string v6, "32"
    const-string/jumbo v7, "\u6c5f\u82cf"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 180
    const-string v6, "33"
    const-string/jumbo v7, "\u6d59\u6c5f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 181
    const-string v6, "34"
    const-string/jumbo v7, "\u5b89\u5fbd"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 182
    const-string v6, "35"
    const-string/jumbo v7, "\u798f\u5efa"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 183
    const-string v6, "36"
    const-string/jumbo v7, "\u6c5f\u897f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 184
    const-string v6, "37"
    const-string/jumbo v7, "\u5c71\u4e1c"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 186
    const-string v6, "41"
    const-string/jumbo v7, "\u6cb3\u5357"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 187
    const-string v6, "42"
    const-string/jumbo v7, "\u6e56\u5317"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 188
    const-string v6, "43"
    const-string/jumbo v7, "\u6e56\u5357"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 189
    const-string v6, "44"
    const-string/jumbo v7, "\u5e7f\u4e1c"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 190
    const-string v6, "45"
    const-string/jumbo v7, "\u5e7f\u897f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 191
    const-string v6, "46"
    const-string/jumbo v7, "\u6d77\u5357"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 193
    const-string v6, "50"
    const-string/jumbo v7, "\u91cd\u5e86"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 194
    const-string v6, "51"
    const-string/jumbo v7, "\u56db\u5ddd"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 195
    const-string v6, "52"
    const-string/jumbo v7, "\u8d35\u5dde"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 196
    const-string v6, "53"
    const-string/jumbo v7, "\u4e91\u5357"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 197
    const-string v6, "54"
    const-string/jumbo v7, "\u897f\u85cf"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 199
    const-string v6, "61"
    const-string/jumbo v7, "\u9655\u897f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 200
    const-string v6, "62"
    const-string/jumbo v7, "\u7518\u8083"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 201
    const-string v6, "63"
    const-string/jumbo v7, "\u9752\u6d77"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 202
    const-string v6, "64"
    const-string/jumbo v7, "\u5b81\u590f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 203
    const-string v6, "65"
    const-string/jumbo v7, "\u65b0\u7586"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 205
    const-string v6, "71"
    const-string/jumbo v7, "\u53f0\u6e7e\u8001"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 206
    const-string v6, "81"
    const-string/jumbo v7, "\u9999\u6e2f"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 207
    const-string v6, "82"
    const-string/jumbo v7, "\u6fb3\u95e8"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 208
    const-string v6, "83"
    const-string/jumbo v7, "\u53f0\u6e7e\u65b0"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 209
    const-string v6, "91"
    const-string/jumbo v7, "\u56fd\u5916"
    invoke-virtual { v5, v6, v7 }, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    const/4 v6, 2
  .line 211
    invoke-interface { p0, v1, v6 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    if-eqz v5, :L3
    move v5, v1
    move v6, v5
  :L1
    if-ge v5, v0, :L2
  .line 214
    invoke-interface { p0, v5 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v7
    add-int/lit8 v7, v7, -48
    aget v8, v2, v5
    mul-int/2addr v7, v8
    add-int/2addr v6, v7
    add-int/lit8 v5, v5, 1
    goto :L1
  :L2
  .line 216
    rem-int/2addr v6, v3
  .line 217
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p0
  .line 218
    aget-char v0, v4, v6
    if-ne p0, v0, :L3
    const/4 p0, 1
    return p0
  :L3
    return v1
  :L4
  .array-data 4
    7t 0t 0t 0t
    9t 0t 0t 0t
    10t 0t 0t 0t
    5t 0t 0t 0t
    8t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
    6t 0t 0t 0t
    3t 0t 0t 0t
    7t 0t 0t 0t
    9t 0t 0t 0t
    10t 0t 0t 0t
    5t 0t 0t 0t
    8t 0t 0t 0t
    4t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L5
  .array-data 2
    49t 0t
    48t 0t
    88t 0t
    57t 0t
    56t 0t
    55t 0t
    54t 0t
    53t 0t
    52t 0t
    51t 0t
    50t 0t
  .end array-data
.end method

.method public static isIP(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 284
    const-string v0, "((2[0-4]\\d|25[0-5]|[01]?\\d\\d?)\\.){3}(2[0-4]\\d|25[0-5]|[01]?\\d\\d?)"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
  .registers 3
    if-eqz p1, :L0
  .line 295
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-lez v0, :L0
    invoke-static { p0, p1 }, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static isMobileExact(Ljava/lang/CharSequence;)Z
  .registers 2
    const/4 v0, 0
  .line 98
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMobileExact(Ljava/lang/CharSequence;Ljava/util/List;)Z
    move-result p0
    return p0
.end method

.method public static isMobileExact(Ljava/lang/CharSequence;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)Z"
    }
  .end annotation
  .registers 8
  .line 109
    const-string v0, "^((13[0-9])|(14[579])|(15[0-35-9])|(16[2567])|(17[0-35-8])|(18[0-9])|(19[0-35-9]))\\d{8}$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
    const/4 v0, 0
    if-nez p1, :L1
    return v0
  :L1
    if-eqz p0, :L7
  .line 112
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    const/16 v3, 11
    if-eq v2, v3, :L2
    goto :L7
  :L2
  .line 113
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
  .line 114
    invoke-virtual { p0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v2
    array-length v3, v2
    move v4, v0
  :L3
    if-ge v4, v3, :L5
    aget-char v5, v2, v4
  .line 115
    invoke-static { v5 }, Ljava/lang/Character;->isDigit(C)Z
    move-result v5
    if-nez v5, :L4
    return v0
  :L4
    add-int/lit8 v4, v4, 1
    goto :L3
  :L5
  .line 119
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L6
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L7
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 120
    invoke-virtual { p0, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L6
    return v1
  :L7
    return v0
.end method

.method public static isMobileSimple(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 40
    const-string v0, "^[1]\\d{10}$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isTel(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 134
    const-string v0, "^0\\d{2,3}[- ]?\\d{7,8}$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isURL(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 241
    const-string v0, "[a-zA-z]+://[^\\s]*"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isUsername(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 264
    const-string v0, "^[\\w\\u4e00-\\u9fa5]{6,20}(?<!_)$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method public static isZh(Ljava/lang/CharSequence;)Z
  .registers 2
  .line 251
    const-string v0, "^[\\u4e00-\\u9fa5]+$"
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/RegexUtils;->isMatch(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method
