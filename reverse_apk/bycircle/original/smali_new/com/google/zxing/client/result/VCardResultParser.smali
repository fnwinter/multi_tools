.class public final Lcom/google/zxing/client/result/VCardResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "VCardResultParser.java"

.field private final static BEGIN_VCARD:Ljava/util/regex/Pattern;

.field private final static COMMA:Ljava/util/regex/Pattern;

.field private final static CR_LF_SPACE_TAB:Ljava/util/regex/Pattern;

.field private final static EQUALS:Ljava/util/regex/Pattern;

.field private final static NEWLINE_ESCAPE:Ljava/util/regex/Pattern;

.field private final static SEMICOLON:Ljava/util/regex/Pattern;

.field private final static SEMICOLON_OR_COMMA:Ljava/util/regex/Pattern;

.field private final static UNESCAPED_SEMICOLONS:Ljava/util/regex/Pattern;

.field private final static VCARD_ESCAPES:Ljava/util/regex/Pattern;

.field private final static VCARD_LIKE_DATE:Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
  .registers 2
  .line 39
    const-string v0, "BEGIN:VCARD"
    const/4 v1, 2
    invoke-static { v0, v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->BEGIN_VCARD:Ljava/util/regex/Pattern;
  .line 40
    const-string v0, "\\d{4}-?\\d{2}-?\\d{2}"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->VCARD_LIKE_DATE:Ljava/util/regex/Pattern;
  .line 41
    const-string v0, "\r\n[ \t]"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->CR_LF_SPACE_TAB:Ljava/util/regex/Pattern;
  .line 42
    const-string v0, "\\\\[nN]"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->NEWLINE_ESCAPE:Ljava/util/regex/Pattern;
  .line 43
    const-string v0, "\\\\([,;\\\\])"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->VCARD_ESCAPES:Ljava/util/regex/Pattern;
  .line 44
    const-string v0, "="
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->EQUALS:Ljava/util/regex/Pattern;
  .line 45
    const-string v0, ";"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->SEMICOLON:Ljava/util/regex/Pattern;
  .line 46
    const-string v0, "(?<!\\\\);+"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->UNESCAPED_SEMICOLONS:Ljava/util/regex/Pattern;
  .line 47
    const-string v0, ","
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->COMMA:Ljava/util/regex/Pattern;
  .line 48
    const-string v0, "[;,]"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/google/zxing/client/result/VCardResultParser;->SEMICOLON_OR_COMMA:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 37
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method private static decodeQuotedPrintable(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
  .registers 10
  .line 224
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
  .line 225
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 226
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v2 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/4 v3, 0
  :L0
    if-ge v3, v0, :L3
  .line 228
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    const/16 v5, 10
    if-eq v4, v5, :L2
    const/16 v6, 13
    if-eq v4, v6, :L2
    const/16 v7, 61
    if-eq v4, v7, :L1
  .line 248
    invoke-static { v2, p1, v1 }, Lcom/google/zxing/client/result/VCardResultParser;->maybeAppendFragment(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 249
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L2
  :L1
    add-int/lit8 v4, v0, -2
    if-ge v3, v4, :L2
    add-int/lit8 v4, v3, 1
  .line 235
    invoke-interface { p0, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    if-eq v4, v6, :L2
    if-eq v4, v5, :L2
    add-int/lit8 v3, v3, 2
  .line 237
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v5
  .line 238
    invoke-static { v4 }, Lcom/google/zxing/client/result/VCardResultParser;->parseHexDigit(C)I
    move-result v4
  .line 239
    invoke-static { v5 }, Lcom/google/zxing/client/result/VCardResultParser;->parseHexDigit(C)I
    move-result v5
    if-ltz v4, :L2
    if-ltz v5, :L2
    shl-int/lit8 v4, v4, 4
    add-int/2addr v4, v5
  .line 241
    invoke-virtual { v2, v4 }, Ljava/io/ByteArrayOutputStream;->write(I)V
  :L2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
  .line 252
    invoke-static { v2, p1, v1 }, Lcom/google/zxing/client/result/VCardResultParser;->maybeAppendFragment(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 253
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static formatNames(Ljava/lang/Iterable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 9
    if-eqz p0, :L3
  .line 342
    invoke-interface { p0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    const/4 v1, 0
  .line 343
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    const/4 v3, 5
  .line 344
    new-array v3, v3, [Ljava/lang/String;
    move v4, v1
    move v5, v4
  :L1
    const/4 v6, 4
    if-ge v4, v6, :L2
    const/16 v7, 59
  .line 348
    invoke-virtual { v2, v7, v5 }, Ljava/lang/String;->indexOf(II)I
    move-result v7
    if-ltz v7, :L2
  .line 349
    invoke-virtual { v2, v5, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5
    aput-object v5, v3, v4
    add-int/lit8 v4, v4, 1
    add-int/lit8 v5, v7, 1
    goto :L1
  :L2
  .line 353
    invoke-virtual { v2, v5 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    aput-object v2, v3, v4
  .line 354
    new-instance v2, Ljava/lang/StringBuilder;
    const/16 v4, 100
    invoke-direct { v2, v4 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v4, 3
  .line 355
    invoke-static { v3, v4, v2 }, Lcom/google/zxing/client/result/VCardResultParser;->maybeAppendComponent([Ljava/lang/String;ILjava/lang/StringBuilder;)V
    const/4 v4, 1
  .line 356
    invoke-static { v3, v4, v2 }, Lcom/google/zxing/client/result/VCardResultParser;->maybeAppendComponent([Ljava/lang/String;ILjava/lang/StringBuilder;)V
    const/4 v4, 2
  .line 357
    invoke-static { v3, v4, v2 }, Lcom/google/zxing/client/result/VCardResultParser;->maybeAppendComponent([Ljava/lang/String;ILjava/lang/StringBuilder;)V
  .line 358
    invoke-static { v3, v1, v2 }, Lcom/google/zxing/client/result/VCardResultParser;->maybeAppendComponent([Ljava/lang/String;ILjava/lang/StringBuilder;)V
  .line 359
    invoke-static { v3, v6, v2 }, Lcom/google/zxing/client/result/VCardResultParser;->maybeAppendComponent([Ljava/lang/String;ILjava/lang/StringBuilder;)V
  .line 360
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L3
    return-void
.end method

.method private static isLikeVCardDate(Ljava/lang/CharSequence;)Z
  .registers 2
    if-eqz p0, :L1
  .line 331
    sget-object v0, Lcom/google/zxing/client/result/VCardResultParser;->VCARD_LIKE_DATE:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method

.method static matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/String;",
      "ZZ)",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 280
    invoke-static { p0, p1, p2, p3 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object p0
    if-eqz p0, :L1
  .line 281
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    invoke-interface { p0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/util/List;
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method static matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/String;",
      "ZZ)",
      "Ljava/util/List<",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
  .catch Ljava/lang/IllegalArgumentException; { :L25 .. :L26 } :L26
  .registers 21
    move-object/from16 v0, p1
  .line 109
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    const/4 v3, 0
    move v4, v3
    const/4 v5, 0
  :L0
    if-ge v4, v1, :L31
  .line 115
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "(?:^|\n)"
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    move-object/from16 v7, p0
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v8, "(?:;([^:]*))?:"
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const/4 v8, 2
    invoke-static { v6, v8 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;
    move-result-object v6
  .line 116
    invoke-virtual { v6, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v6
    if-lez v4, :L1
    add-int/lit8 v4, v4, -1
  :L1
  .line 120
    invoke-virtual { v6, v4 }, Ljava/util/regex/Matcher;->find(I)Z
    move-result v4
    if-nez v4, :L2
    goto/16 :L31
  :L2
  .line 123
    invoke-virtual { v6, v3 }, Ljava/util/regex/Matcher;->end(I)I
    move-result v4
    const/4 v9, 1
  .line 125
    invoke-virtual { v6, v9 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :L9
  .line 131
    sget-object v10, Lcom/google/zxing/client/result/VCardResultParser;->SEMICOLON:Ljava/util/regex/Pattern;
    invoke-virtual { v10, v6 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v6
    array-length v10, v6
    move v11, v3
    move v13, v11
    const/4 v12, 0
    const/4 v14, 0
    const/4 v15, 0
  :L3
    if-ge v11, v10, :L8
    aget-object v2, v6, v11
    if-nez v12, :L4
  .line 133
    new-instance v12, Ljava/util/ArrayList;
    invoke-direct { v12, v9 }, Ljava/util/ArrayList;-><init>(I)V
  :L4
  .line 135
    invoke-interface { v12, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move/from16 v16, v3
  .line 136
    sget-object v3, Lcom/google/zxing/client/result/VCardResultParser;->EQUALS:Ljava/util/regex/Pattern;
    invoke-virtual { v3, v2, v8 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;I)[Ljava/lang/String;
    move-result-object v2
  .line 137
    array-length v3, v2
    if-le v3, v9, :L7
  .line 138
    aget-object v3, v2, v16
  .line 139
    aget-object v2, v2, v9
  .line 140
    const-string v8, "ENCODING"
    invoke-virtual { v8, v3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L5
    const-string v8, "QUOTED-PRINTABLE"
    invoke-virtual { v8, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L5
    move v13, v9
    goto :L7
  :L5
  .line 142
    const-string v8, "CHARSET"
    invoke-virtual { v8, v3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L6
    move-object v14, v2
    goto :L7
  :L6
  .line 144
    const-string v8, "VALUE"
    invoke-virtual { v8, v3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L7
    move-object v15, v2
  :L7
    add-int/lit8 v11, v11, 1
    move/from16 v3, v16
    const/4 v8, 2
    goto :L3
  :L8
    move/from16 v16, v3
    goto :L10
  :L9
    move/from16 v16, v3
    move/from16 v13, v16
    const/4 v12, 0
    const/4 v14, 0
    const/4 v15, 0
  :L10
    move v2, v4
  :L11
    const/16 v3, 10
  .line 153
    invoke-virtual { v0, v3, v2 }, Ljava/lang/String;->indexOf(II)I
    move-result v2
    if-ltz v2, :L17
  .line 154
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    sub-int/2addr v3, v9
    if-ge v2, v3, :L13
    add-int/lit8 v3, v2, 1
  .line 155
    invoke-virtual { v0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    const/16 v8, 32
    if-eq v6, v8, :L12
  .line 156
    invoke-virtual { v0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v6, 9
    if-ne v3, v6, :L13
  :L12
    add-int/lit8 v2, v2, 2
    goto :L11
  :L13
    if-eqz v13, :L17
    const/16 v3, 61
    if-lt v2, v9, :L15
    add-int/lit8 v6, v2, -1
  .line 159
    invoke-virtual { v0, v6 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    if-eq v6, v3, :L14
    goto :L15
  :L14
    const/4 v6, 2
    goto :L16
  :L15
    const/4 v6, 2
    if-lt v2, v6, :L17
    add-int/lit8 v8, v2, -2
  .line 160
    invoke-virtual { v0, v8 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    if-ne v8, v3, :L17
  :L16
    add-int/lit8 v2, v2, 1
    goto :L11
  :L17
    if-gez v2, :L18
    move v2, v1
    move/from16 v4, v16
    goto/16 :L30
  :L18
    if-le v2, v4, :L28
    if-nez v5, :L19
  .line 173
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3, v9 }, Ljava/util/ArrayList;-><init>(I)V
    move-object v5, v3
  :L19
    if-lt v2, v9, :L20
    add-int/lit8 v3, v2, -1
  .line 175
    invoke-virtual { v0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v6, 13
    if-ne v3, v6, :L20
    add-int/lit8 v2, v2, -1
  :L20
  .line 178
    invoke-virtual { v0, v4, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    if-eqz p2, :L21
  .line 180
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
  :L21
  .line 182
    const-string v4, "\n"
    if-eqz v13, :L22
  .line 183
    invoke-static { v3, v14 }, Lcom/google/zxing/client/result/VCardResultParser;->decodeQuotedPrintable(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    if-eqz p3, :L24
  .line 185
    sget-object v6, Lcom/google/zxing/client/result/VCardResultParser;->UNESCAPED_SEMICOLONS:Ljava/util/regex/Pattern;
    invoke-virtual { v6, v3 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v3
    invoke-virtual { v3, v4 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    goto :L24
  :L22
    if-eqz p3, :L23
  .line 189
    sget-object v6, Lcom/google/zxing/client/result/VCardResultParser;->UNESCAPED_SEMICOLONS:Ljava/util/regex/Pattern;
    invoke-virtual { v6, v3 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v3
    invoke-virtual { v3, v4 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
  :L23
  .line 191
    sget-object v6, Lcom/google/zxing/client/result/VCardResultParser;->CR_LF_SPACE_TAB:Ljava/util/regex/Pattern;
    invoke-virtual { v6, v3 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v3
    const-string v6, ""
    invoke-virtual { v3, v6 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
  .line 192
    sget-object v6, Lcom/google/zxing/client/result/VCardResultParser;->NEWLINE_ESCAPE:Ljava/util/regex/Pattern;
    invoke-virtual { v6, v3 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v3
    invoke-virtual { v3, v4 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
  .line 193
    sget-object v4, Lcom/google/zxing/client/result/VCardResultParser;->VCARD_ESCAPES:Ljava/util/regex/Pattern;
    invoke-virtual { v4, v3 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v3
    const-string v4, "$1"
    invoke-virtual { v3, v4 }, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
  :L24
  .line 196
    const-string/jumbo v4, "uri"
    invoke-virtual { v4, v15 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L26
  :L25
  .line 200
    invoke-static { v3 }, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/net/URI;->getSchemeSpecificPart()Ljava/lang/String;
    move-result-object v3
  :L26
    if-nez v12, :L27
  .line 206
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4, v9 }, Ljava/util/ArrayList;-><init>(I)V
  .line 207
    invoke-interface { v4, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 208
    invoke-interface { v5, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L28
  :L27
    move/from16 v4, v16
  .line 210
    invoke-interface { v12, v4, v3 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 211
    invoke-interface { v5, v12 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L29
  :L28
    move/from16 v4, v16
  :L29
    add-int/lit8 v2, v2, 1
  :L30
    move v3, v4
    move v4, v2
    goto/16 :L0
  :L31
    return-object v5
.end method

.method private static maybeAppendComponent([Ljava/lang/String;ILjava/lang/StringBuilder;)V
  .registers 4
  .line 366
    aget-object v0, p0, p1
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 367
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L0
    const/16 v0, 32
  .line 368
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L0
  .line 370
    aget-object p0, p0, p1
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
    return-void
.end method

.method private static maybeAppendFragment(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 5
  .line 259
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v0
    if-lez v0, :L4
  .line 260
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v0
    if-nez p1, :L0
  .line 263
    new-instance p1, Ljava/lang/String;
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-direct { p1, v0, v1 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    goto :L3
  :L0
  .line 266
    new-instance v1, Ljava/lang/String;
    invoke-direct { v1, v0, p1 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
  :L1
    move-object p1, v1
    goto :L3
  :L2
  .line 268
    new-instance p1, Ljava/lang/String;
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-direct { p1, v0, v1 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
  :L3
  .line 271
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->reset()V
  .line 272
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
    return-void
.end method

.method private static toPrimaryValue(Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L1
  .line 285
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    invoke-interface { p0, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method private static toPrimaryValues(Ljava/util/Collection;)[Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)[",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 4
    if-eqz p0, :L3
  .line 289
    invoke-interface { p0 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L3
  :L0
  .line 292
    new-instance v0, Ljava/util/ArrayList;
    invoke-interface { p0 }, Ljava/util/Collection;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
  .line 293
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    const/4 v2, 0
  .line 294
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    if-eqz v1, :L1
  .line 295
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L1
  .line 296
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 299
    sget-object p0, Lcom/google/zxing/client/result/VCardResultParser;->EMPTY_STR_ARRAY:[Ljava/lang/String;
    invoke-interface { v0, p0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
    return-object p0
  :L3
    const/4 p0, 0
    return-object p0
.end method

.method private static toTypes(Ljava/util/Collection;)[Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)[",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 10
    const/4 v0, 0
    if-eqz p0, :L8
  .line 303
    invoke-interface { p0 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
    goto :L8
  :L0
  .line 306
    new-instance v1, Ljava/util/ArrayList;
    invoke-interface { p0 }, Ljava/util/Collection;->size()I
    move-result v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 307
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L7
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    const/4 v3, 0
  .line 308
    invoke-interface { v2, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    if-eqz v4, :L1
  .line 309
    invoke-virtual { v4 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :L1
    const/4 v4, 1
  :L2
  .line 311
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v5
    if-ge v4, v5, :L5
  .line 312
    invoke-interface { v2, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    const/16 v6, 61
  .line 313
    invoke-virtual { v5, v6 }, Ljava/lang/String;->indexOf(I)I
    move-result v6
    if-gez v6, :L3
    goto :L6
  :L3
  .line 319
    const-string v7, "TYPE"
    invoke-virtual { v5, v3, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L4
    add-int/lit8 v6, v6, 1
  .line 320
    invoke-virtual { v5, v6 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v5
    goto :L6
  :L4
    add-int/lit8 v4, v4, 1
    goto :L2
  :L5
    move-object v5, v0
  :L6
  .line 324
    invoke-interface { v1, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L7
  .line 327
    sget-object p0, Lcom/google/zxing/client/result/VCardResultParser;->EMPTY_STR_ARRAY:[Ljava/lang/String;
    invoke-interface { v1, p0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Ljava/lang/String;
    return-object p0
  :L8
    return-object v0
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/AddressBookParsedResult;
  .registers 25
  .line 55
    invoke-static/range { p1 .. p1 }, Lcom/google/zxing/client/result/VCardResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object v0
  .line 56
    sget-object v1, Lcom/google/zxing/client/result/VCardResultParser;->BEGIN_VCARD:Ljava/util/regex/Pattern;
    invoke-virtual { v1, v0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
  .line 57
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    const/4 v3, 0
    if-eqz v2, :L9
    invoke-virtual { v1 }, Ljava/util/regex/Matcher;->start()I
    move-result v1
    if-eqz v1, :L0
    goto/16 :L9
  :L0
  .line 60
    const-string v1, "FN"
    const/4 v2, 1
    const/4 v4, 0
    invoke-static { v1, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v1
    if-nez v1, :L1
  .line 63
    const-string v1, "N"
    invoke-static { v1, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v1
  .line 64
    invoke-static { v1 }, Lcom/google/zxing/client/result/VCardResultParser;->formatNames(Ljava/lang/Iterable;)V
  :L1
  .line 66
    const-string v5, "NICKNAME"
    invoke-static { v5, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v5
    if-nez v5, :L2
    move-object v8, v3
    goto :L3
  :L2
  .line 67
    sget-object v6, Lcom/google/zxing/client/result/VCardResultParser;->COMMA:Ljava/util/regex/Pattern;
    invoke-interface { v5, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-virtual { v6, v5 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v5
    move-object v8, v5
  :L3
  .line 68
    const-string v5, "TEL"
    invoke-static { v5, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v5
  .line 69
    const-string v6, "EMAIL"
    invoke-static { v6, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v6
  .line 70
    const-string v7, "NOTE"
    invoke-static { v7, v0, v4, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v7
  .line 71
    const-string v9, "ADR"
    invoke-static { v9, v0, v2, v2 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v9
  .line 72
    const-string v10, "ORG"
    invoke-static { v10, v0, v2, v2 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v10
  .line 73
    const-string v11, "BDAY"
    invoke-static { v11, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v11
    if-eqz v11, :L4
  .line 74
    invoke-interface { v11, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v12
    check-cast v12, Ljava/lang/CharSequence;
    invoke-static { v12 }, Lcom/google/zxing/client/result/VCardResultParser;->isLikeVCardDate(Ljava/lang/CharSequence;)Z
    move-result v12
    if-nez v12, :L4
    move-object v11, v3
  :L4
  .line 77
    const-string v12, "TITLE"
    invoke-static { v12, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v12
  .line 78
    const-string v13, "URL"
    invoke-static { v13, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v13
  .line 79
    const-string v14, "IMPP"
    invoke-static { v14, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v14
  .line 80
    const-string v15, "GEO"
    invoke-static { v15, v0, v2, v4 }, Lcom/google/zxing/client/result/VCardResultParser;->matchSingleVCardPrefixedField(Ljava/lang/CharSequence;Ljava/lang/String;ZZ)Ljava/util/List;
    move-result-object v0
    if-nez v0, :L5
    move-object v0, v3
    goto :L6
  :L5
  .line 81
    sget-object v2, Lcom/google/zxing/client/result/VCardResultParser;->SEMICOLON_OR_COMMA:Ljava/util/regex/Pattern;
    invoke-interface { v0, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v2, v0 }, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;
    move-result-object v0
  :L6
    if-eqz v0, :L7
  .line 82
    array-length v2, v0
    const/4 v4, 2
    if-eq v2, v4, :L7
    move-object/from16 v22, v3
    goto :L8
  :L7
    move-object/from16 v22, v0
  :L8
    move-object v0, v6
  .line 85
    new-instance v6, Lcom/google/zxing/client/result/AddressBookParsedResult;
    invoke-static { v1 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValues(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v1
    move-object v2, v10
  .line 88
    invoke-static { v5 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValues(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v10
  .line 89
    invoke-static { v5 }, Lcom/google/zxing/client/result/VCardResultParser;->toTypes(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v3
    move-object v4, v12
  .line 90
    invoke-static { v0 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValues(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v12
  .line 91
    invoke-static { v0 }, Lcom/google/zxing/client/result/VCardResultParser;->toTypes(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v0
  .line 92
    invoke-static { v14 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValue(Ljava/util/List;)Ljava/lang/String;
    move-result-object v14
  .line 93
    invoke-static { v7 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValue(Ljava/util/List;)Ljava/lang/String;
    move-result-object v15
  .line 94
    invoke-static { v9 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValues(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v16
  .line 95
    invoke-static { v9 }, Lcom/google/zxing/client/result/VCardResultParser;->toTypes(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v17
  .line 96
    invoke-static { v2 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValue(Ljava/util/List;)Ljava/lang/String;
    move-result-object v18
  .line 97
    invoke-static { v11 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValue(Ljava/util/List;)Ljava/lang/String;
    move-result-object v19
  .line 98
    invoke-static { v4 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValue(Ljava/util/List;)Ljava/lang/String;
    move-result-object v20
  .line 99
    invoke-static { v13 }, Lcom/google/zxing/client/result/VCardResultParser;->toPrimaryValues(Ljava/util/Collection;)[Ljava/lang/String;
    move-result-object v21
    const/4 v9, 0
    move-object v13, v0
    move-object v7, v1
    move-object v11, v3
    invoke-direct/range { v6 .. v22 }, Lcom/google/zxing/client/result/AddressBookParsedResult;-><init>([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    return-object v6
  :L9
    return-object v3
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 37
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/VCardResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/AddressBookParsedResult;
    move-result-object p1
    return-object p1
.end method
