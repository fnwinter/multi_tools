.class public abstract Lcom/google/zxing/client/result/ResultParser;
.super Ljava/lang/Object;
.source "ResultParser.java"

.field private final static AMPERSAND:Ljava/util/regex/Pattern;

.field private final static BYTE_ORDER_MARK:Ljava/lang/String; = "\ufeff"

.field private final static DIGITS:Ljava/util/regex/Pattern;

.field final static EMPTY_STR_ARRAY:[Ljava/lang/String;

.field private final static EQUALS:Ljava/util/regex/Pattern;

.field private final static PARSERS:[Lcom/google/zxing/client/result/ResultParser;

.method static constructor <clinit>()V
  .registers 4
    const/16 v0, 20
  .line 42
    new-array v0, v0, [Lcom/google/zxing/client/result/ResultParser;
    new-instance v1, Lcom/google/zxing/client/result/BookmarkDoCoMoResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/BookmarkDoCoMoResultParser;-><init>()V
    const/4 v2, 0
    aput-object v1, v0, v2
    new-instance v1, Lcom/google/zxing/client/result/AddressBookDoCoMoResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/AddressBookDoCoMoResultParser;-><init>()V
    const/4 v3, 1
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/EmailDoCoMoResultParser;-><init>()V
    const/4 v3, 2
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/AddressBookAUResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/AddressBookAUResultParser;-><init>()V
    const/4 v3, 3
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/VCardResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/VCardResultParser;-><init>()V
    const/4 v3, 4
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/BizcardResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/BizcardResultParser;-><init>()V
    const/4 v3, 5
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/VEventResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/VEventResultParser;-><init>()V
    const/4 v3, 6
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/EmailAddressResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/EmailAddressResultParser;-><init>()V
    const/4 v3, 7
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/SMTPResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/SMTPResultParser;-><init>()V
    const/16 v3, 8
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/TelResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/TelResultParser;-><init>()V
    const/16 v3, 9
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/SMSMMSResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/SMSMMSResultParser;-><init>()V
    const/16 v3, 10
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/SMSTOMMSTOResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/SMSTOMMSTOResultParser;-><init>()V
    const/16 v3, 11
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/GeoResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/GeoResultParser;-><init>()V
    const/16 v3, 12
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/WifiResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/WifiResultParser;-><init>()V
    const/16 v3, 13
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/URLTOResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/URLTOResultParser;-><init>()V
    const/16 v3, 14
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/URIResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/URIResultParser;-><init>()V
    const/16 v3, 15
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/ISBNResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/ISBNResultParser;-><init>()V
    const/16 v3, 16
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/ProductResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/ProductResultParser;-><init>()V
    const/16 v3, 17
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/ExpandedProductResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/ExpandedProductResultParser;-><init>()V
    const/16 v3, 18
    aput-object v1, v0, v3
    new-instance v1, Lcom/google/zxing/client/result/VINResultParser;
    invoke-direct { v1 }, Lcom/google/zxing/client/result/VINResultParser;-><init>()V
    const/16 v3, 19
    aput-object v1, v0, v3
    sput-object v0, Lcom/google/zxing/client/result/ResultParser;->PARSERS:[Lcom/google/zxing/client/result/ResultParser;
  .line 65
    const-string v0, "\\d+"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/ResultParser;->DIGITS:Ljava/util/regex/Pattern;
  .line 66
    const-string v0, "&"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/ResultParser;->AMPERSAND:Ljava/util/regex/Pattern;
  .line 67
    const-string v0, "="
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/ResultParser;->EQUALS:Ljava/util/regex/Pattern;
  .line 70
    new-array v0, v2, [Ljava/lang/String;
    sput-object v0, Lcom/google/zxing/client/result/ResultParser;->EMPTY_STR_ARRAY:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static appendKeyValue(Ljava/lang/CharSequence;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L1 } :L1
  .registers 4
  .line 179
    sget-object v0, Lcom/google/zxing/client/result/ResultParser;->EQUALS:Ljava/util/regex/Pattern;
    const/4 v1, 2
    invoke-virtual { v0, p0, v1 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;I)[Ljava/lang/String;
    move-result-object p0
  .line 180
    array-length v0, p0
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 181
    aget-object v0, p0, v0
    const/4 v1, 1
  .line 182
    aget-object p0, p0, v1
  :L0
  .line 184
    invoke-static { p0 }, Lcom/google/zxing/client/result/ResultParser;->urlDecode(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 185
    invoke-interface { p1, v0, p0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
.end method

.method private static countPrecedingBackslashes(Ljava/lang/CharSequence;I)I
  .registers 5
    add-int/lit8 p1, p1, -1
    const/4 v0, 0
  :L0
    if-ltz p1, :L1
  .line 247
    invoke-interface { p0, p1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    const/16 v2, 92
    if-ne v1, v2, :L1
    add-int/lit8 v0, v0, 1
    add-int/lit8 p1, p1, -1
    goto :L0
  :L1
    return v0
.end method

.method protected static getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
  .registers 2
  .line 83
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p0
  .line 84
    const-string/jumbo v0, "\ufeff"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
  .line 85
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  :L0
    return-object p0
.end method

.method protected static isStringOfDigits(Ljava/lang/CharSequence;I)Z
  .registers 3
    if-eqz p0, :L0
    if-lez p1, :L0
  .line 155
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-ne p1, v0, :L0
    sget-object p1, Lcom/google/zxing/client/result/ResultParser;->DIGITS:Ljava/util/regex/Pattern;
    invoke-virtual { p1, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method protected static isSubstringOfDigits(Ljava/lang/CharSequence;II)Z
  .registers 5
    const/4 v0, 0
    if-eqz p0, :L1
    if-gtz p2, :L0
    goto :L1
  :L0
    add-int/2addr p2, p1
  .line 163
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    if-lt v1, p2, :L1
    sget-object v1, Lcom/google/zxing/client/result/ResultParser;->DIGITS:Ljava/util/regex/Pattern;
    invoke-interface { p0, p1, p2 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    if-eqz p0, :L1
    const/4 v0, 1
  :L1
    return v0
.end method

.method static matchPrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)[Ljava/lang/String;
  .registers 12
  .line 203
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 0
    move-object v4, v1
    move v3, v2
  :L0
    if-ge v3, v0, :L10
  .line 205
    invoke-virtual { p1, p0, v3 }, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I
    move-result v3
    if-gez v3, :L1
    goto :L10
  :L1
  .line 209
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v5
    add-int/2addr v3, v5
    const/4 v5, 1
    move v6, v5
    move-object v5, v4
    move v4, v3
  :L2
    if-eqz v6, :L9
  .line 213
    invoke-virtual { p1, p2, v4 }, Ljava/lang/String;->indexOf(II)I
    move-result v4
    if-gez v4, :L4
  .line 216
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v4
  :L3
    move v6, v2
    goto :L2
  :L4
  .line 218
    invoke-static { p1, v4 }, Lcom/google/zxing/client/result/ResultParser;->countPrecedingBackslashes(Ljava/lang/CharSequence;I)I
    move-result v7
    rem-int/lit8 v7, v7, 2
    if-eqz v7, :L5
    add-int/lit8 v4, v4, 1
    goto :L2
  :L5
    if-nez v5, :L6
  .line 224
    new-instance v5, Ljava/util/ArrayList;
    const/4 v6, 3
    invoke-direct { v5, v6 }, Ljava/util/ArrayList;-><init>(I)V
  :L6
  .line 226
    invoke-virtual { p1, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6 }, Lcom/google/zxing/client/result/ResultParser;->unescapeBackslash(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    if-eqz p3, :L7
  .line 228
    invoke-virtual { v6 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
  :L7
  .line 230
    invoke-virtual { v6 }, Ljava/lang/String;->isEmpty()Z
    move-result v7
    if-nez v7, :L8
  .line 231
    invoke-interface { v5, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L8
    add-int/lit8 v4, v4, 1
    goto :L3
  :L9
    move v3, v4
    move-object v4, v5
    goto :L0
  :L10
    if-eqz v4, :L12
  .line 238
    invoke-interface { v4 }, Ljava/util/List;->isEmpty()Z
    move-result p0
    if-eqz p0, :L11
    goto :L12
  :L11
  .line 241
    sget-object p0, Lcom/google/zxing/client/result/ResultParser;->EMPTY_STR_ARRAY:[Ljava/lang/String;
    invoke-interface { v4, p0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
    return-object p0
  :L12
    return-object v1
.end method

.method static matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
  .registers 4
  .line 257
    invoke-static { p0, p1, p2, p3 }, Lcom/google/zxing/client/result/ResultParser;->matchPrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)[Ljava/lang/String;
    move-result-object p0
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    const/4 p1, 0
  .line 258
    aget-object p0, p0, p1
  :L1
    return-object p0
.end method

.method protected static maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .registers 3
    if-eqz p0, :L0
    const/16 v0, 10
  .line 102
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 103
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
    return-void
.end method

.method protected static maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .registers 6
    if-eqz p0, :L1
  .line 109
    array-length v0, p0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
    aget-object v2, p0, v1
    const/16 v3, 10
  .line 110
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 111
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method protected static maybeWrap(Ljava/lang/String;)[Ljava/lang/String;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    const/4 v0, 1
  .line 117
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p0, v0, v1
    move-object p0, v0
  :L1
    return-object p0
.end method

.method protected static parseHexDigit(C)I
  .registers 3
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v1, 57
    if-gt p0, v1, :L0
    sub-int/2addr p0, v0
    return p0
  :L0
    const/16 v0, 97
    if-lt p0, v0, :L1
    const/16 v0, 102
    if-gt p0, v0, :L1
    add-int/lit8 p0, p0, -87
    return p0
  :L1
    const/16 v0, 65
    if-lt p0, v0, :L2
    const/16 v0, 70
    if-gt p0, v0, :L2
    add-int/lit8 p0, p0, -55
    return p0
  :L2
    const/4 p0, -1
    return p0
.end method

.method static parseNameValuePairs(Ljava/lang/String;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 5
    const/16 v0, 63
  .line 167
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v0
    if-gez v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 171
    new-instance v1, Ljava/util/HashMap;
    const/4 v2, 3
    invoke-direct { v1, v2 }, Ljava/util/HashMap;-><init>(I)V
  .line 172
    sget-object v2, Lcom/google/zxing/client/result/ResultParser;->AMPERSAND:Ljava/util/regex/Pattern;
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object p0
    array-length v0, p0
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L2
    aget-object v3, p0, v2
  .line 173
    invoke-static { v3, v1 }, Lcom/google/zxing/client/result/ResultParser;->appendKeyValue(Ljava/lang/CharSequence;Ljava/util/Map;)V
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v1
.end method

.method public static parseResult(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 5
  .line 91
    sget-object v0, Lcom/google/zxing/client/result/ResultParser;->PARSERS:[Lcom/google/zxing/client/result/ResultParser;
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-object v3, v0, v2
  .line 92
    invoke-virtual { v3, p0 }, Lcom/google/zxing/client/result/ResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
    move-result-object v3
    if-eqz v3, :L1
    return-object v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 97
    new-instance v0, Lcom/google/zxing/client/result/TextParsedResult;
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p0
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/google/zxing/client/result/TextParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method

.method protected static unescapeBackslash(Ljava/lang/String;)Ljava/lang/String;
  .registers 8
    const/16 v0, 92
  .line 121
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v1
    if-gez v1, :L0
    return-object p0
  :L0
  .line 125
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
  .line 126
    new-instance v3, Ljava/lang/StringBuilder;
    add-int/lit8 v4, v2, -1
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 127
    invoke-virtual { p0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v4
    const/4 v5, 0
    invoke-virtual { v3, v4, v5, v1 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    move v4, v5
  :L1
    if-ge v1, v2, :L5
  .line 130
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    if-nez v4, :L3
    if-eq v6, v0, :L2
    goto :L3
  :L2
    const/4 v4, 1
    goto :L4
  :L3
  .line 132
    invoke-virtual { v3, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move v4, v5
  :L4
    add-int/lit8 v1, v1, 1
    goto :L1
  :L5
  .line 138
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static urlDecode(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 194
    const-string v0, "UTF-8"
    invoke-static { p0, v0 }, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 196
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public abstract parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
.end method
