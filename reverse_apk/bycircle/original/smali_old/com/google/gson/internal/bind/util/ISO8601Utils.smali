.class public Lcom/google/gson/internal/bind/util/ISO8601Utils;
.super Ljava/lang/Object;
.source "ISO8601Utils.java"

.field private final static TIMEZONE_UTC:Ljava/util/TimeZone;

.field private final static UTC_ID:Ljava/lang/String; = "UTC"

.method static constructor <clinit>()V
  .registers 1
  .line 53
    const-string v0, "UTC"
    invoke-static { v0 }, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    move-result-object v0
    sput-object v0, Lcom/google/gson/internal/bind/util/ISO8601Utils;->TIMEZONE_UTC:Ljava/util/TimeZone;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static checkOffset(Ljava/lang/String;IC)Z
  .registers 4
  .line 319
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-ge p1, v0, :L0
    invoke-virtual { p0, p1 }, Ljava/lang/String;->charAt(I)C
    move-result p0
    if-ne p0, p2, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static format(Ljava/util/Date;)Ljava/lang/String;
  .registers 3
    const/4 v0, 0
  .line 68
    sget-object v1, Lcom/google/gson/internal/bind/util/ISO8601Utils;->TIMEZONE_UTC:Ljava/util/TimeZone;
    invoke-static { p0, v0, v1 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->format(Ljava/util/Date;ZLjava/util/TimeZone;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static format(Ljava/util/Date;Z)Ljava/lang/String;
  .registers 3
  .line 79
    sget-object v0, Lcom/google/gson/internal/bind/util/ISO8601Utils;->TIMEZONE_UTC:Ljava/util/TimeZone;
    invoke-static { p0, p1, v0 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->format(Ljava/util/Date;ZLjava/util/TimeZone;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static format(Ljava/util/Date;ZLjava/util/TimeZone;)Ljava/lang/String;
  .registers 11
  .line 91
    new-instance v0, Ljava/util/GregorianCalendar;
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-direct { v0, p2, v1 }, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V
  .line 92
    invoke-virtual { v0, p0 }, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
  .line 95
    const-string/jumbo p0, "yyyy-MM-ddThh:mm:ss"
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p0
    if-eqz p1, :L0
  .line 96
    const-string v1, ".sss"
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    add-int/2addr p0, v1
  .line 97
    invoke-virtual { p2 }, Ljava/util/TimeZone;->getRawOffset()I
    move-result v1
    if-nez v1, :L2
    const-string v1, "Z"
    goto :L3
  :L2
    const-string v1, "+hh:mm"
  :L3
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/2addr p0, v1
  .line 98
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, p0 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 p0, 1
  .line 100
    invoke-virtual { v0, p0 }, Ljava/util/Calendar;->get(I)I
    move-result v2
    const-string/jumbo v3, "yyyy"
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v3
    invoke-static { v1, v2, v3 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
    const/16 v2, 45
  .line 101
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/4 v3, 2
  .line 102
    invoke-virtual { v0, v3 }, Ljava/util/Calendar;->get(I)I
    move-result v3
    add-int/2addr v3, p0
    const-string p0, "MM"
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p0
    invoke-static { v1, v3, p0 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
  .line 103
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/4 p0, 5
  .line 104
    invoke-virtual { v0, p0 }, Ljava/util/Calendar;->get(I)I
    move-result p0
    const-string v3, "dd"
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v3
    invoke-static { v1, p0, v3 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
    const/16 p0, 84
  .line 105
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/16 p0, 11
  .line 106
    invoke-virtual { v0, p0 }, Ljava/util/Calendar;->get(I)I
    move-result p0
    const-string v3, "hh"
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v4
    invoke-static { v1, p0, v4 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
    const/16 p0, 58
  .line 107
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/16 v4, 12
  .line 108
    invoke-virtual { v0, v4 }, Ljava/util/Calendar;->get(I)I
    move-result v4
    const-string v5, "mm"
    invoke-virtual { v5 }, Ljava/lang/String;->length()I
    move-result v6
    invoke-static { v1, v4, v6 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
  .line 109
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/16 v4, 13
  .line 110
    invoke-virtual { v0, v4 }, Ljava/util/Calendar;->get(I)I
    move-result v4
    const-string v6, "ss"
    invoke-virtual { v6 }, Ljava/lang/String;->length()I
    move-result v6
    invoke-static { v1, v4, v6 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
    if-eqz p1, :L4
    const/16 p1, 46
  .line 112
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/16 p1, 14
  .line 113
    invoke-virtual { v0, p1 }, Ljava/util/Calendar;->get(I)I
    move-result p1
    const-string v4, "sss"
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v4
    invoke-static { v1, p1, v4 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
  :L4
  .line 116
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTimeInMillis()J
    move-result-wide v6
    invoke-virtual { p2, v6, v7 }, Ljava/util/TimeZone;->getOffset(J)I
    move-result p1
    if-eqz p1, :L7
    const p2, 60000
  .line 118
    div-int p2, p1, p2
    div-int/lit8 v0, p2, 60
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
  .line 119
    rem-int/lit8 p2, p2, 60
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    if-gez p1, :L5
    goto :L6
  :L5
    const/16 v2, 43
  :L6
  .line 120
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 121
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result p1
    invoke-static { v1, v0, p1 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
  .line 122
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 123
    invoke-virtual { v5 }, Ljava/lang/String;->length()I
    move-result p0
    invoke-static { v1, p2, p0 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->padInt(Ljava/lang/StringBuilder;II)V
    goto :L8
  :L7
    const/16 p0, 90
  .line 125
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L8
  .line 128
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static indexOfNonDigit(Ljava/lang/String;I)I
  .registers 4
  :L0
  .line 377
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-ge p1, v0, :L3
  .line 378
    invoke-virtual { p0, p1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    const/16 v1, 48
    if-lt v0, v1, :L2
    const/16 v1, 57
    if-le v0, v1, :L1
    goto :L2
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    return p1
  :L3
  .line 383
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p0
    return p0
.end method

.method private static padInt(Ljava/lang/StringBuilder;II)V
  .registers 4
  .line 366
    invoke-static { p1 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object p1
  .line 367
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr p2, v0
  :L0
    if-lez p2, :L1
    const/16 v0, 48
  .line 368
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 p2, p2, -1
    goto :L0
  :L1
  .line 370
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
.end method

.method public static parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/text/ParseException;
    }
  .end annotation
  .catch Ljava/lang/IndexOutOfBoundsException; { :L0 .. :L25 } :L26
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L25 } :L25
  .registers 21
    move-object/from16 v1, p0
    move-object/from16 v2, p1
    const-string v0, "Mismatching time zone indicator: "
    const-string v3, "GMT"
    const-string v4, "Invalid time zone indicator '"
  :L0
  .line 149
    invoke-virtual/range { p1 .. p1 }, Ljava/text/ParsePosition;->getIndex()I
    move-result v5
    add-int/lit8 v6, v5, 4
  .line 152
    invoke-static { v1, v5, v6 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parseInt(Ljava/lang/String;II)I
    move-result v7
    const/16 v8, 45
  .line 153
    invoke-static { v1, v6, v8 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->checkOffset(Ljava/lang/String;IC)Z
    move-result v9
    const/4 v10, 5
    if-eqz v9, :L1
    add-int/lit8 v6, v5, 5
  :L1
    add-int/lit8 v5, v6, 2
  .line 158
    invoke-static { v1, v6, v5 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parseInt(Ljava/lang/String;II)I
    move-result v9
  .line 159
    invoke-static { v1, v5, v8 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->checkOffset(Ljava/lang/String;IC)Z
    move-result v11
    if-eqz v11, :L2
    add-int/lit8 v5, v6, 3
  :L2
    add-int/lit8 v6, v5, 2
  .line 164
    invoke-static { v1, v5, v6 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parseInt(Ljava/lang/String;II)I
    move-result v11
    const/16 v12, 84
  .line 175
    invoke-static { v1, v6, v12 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->checkOffset(Ljava/lang/String;IC)Z
    move-result v12
    const/4 v13, 1
    const/4 v14, 0
    if-nez v12, :L3
  .line 177
    invoke-virtual/range { p0 .. p0 }, Ljava/lang/String;->length()I
    move-result v15
    if-gt v15, v6, :L3
  .line 178
    new-instance v0, Ljava/util/GregorianCalendar;
    sub-int/2addr v9, v13
    invoke-direct { v0, v7, v9, v11 }, Ljava/util/GregorianCalendar;-><init>(III)V
  .line 179
    invoke-virtual { v0, v14 }, Ljava/util/Calendar;->setLenient(Z)V
  .line 181
    invoke-virtual { v2, v6 }, Ljava/text/ParsePosition;->setIndex(I)V
  .line 182
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTime()Ljava/util/Date;
    move-result-object v0
    return-object v0
  :L3
    const/16 v15, 43
    const/16 v14, 90
    if-eqz v12, :L12
    add-int/lit8 v6, v5, 3
    add-int/lit8 v12, v5, 5
  .line 188
    invoke-static { v1, v6, v12 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parseInt(Ljava/lang/String;II)I
    move-result v6
    const/16 v10, 58
  .line 189
    invoke-static { v1, v12, v10 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->checkOffset(Ljava/lang/String;IC)Z
    move-result v16
    if-eqz v16, :L4
    add-int/lit8 v12, v5, 6
  :L4
    add-int/lit8 v5, v12, 2
  .line 193
    invoke-static { v1, v12, v5 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parseInt(Ljava/lang/String;II)I
    move-result v16
  .line 194
    invoke-static { v1, v5, v10 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->checkOffset(Ljava/lang/String;IC)Z
    move-result v10
    if-eqz v10, :L5
    add-int/lit8 v12, v12, 3
    move v5, v12
  :L5
  .line 198
    invoke-virtual/range { p0 .. p0 }, Ljava/lang/String;->length()I
    move-result v10
    if-le v10, v5, :L11
  .line 199
    invoke-virtual { v1, v5 }, Ljava/lang/String;->charAt(I)C
    move-result v10
    if-eq v10, v14, :L11
    if-eq v10, v15, :L11
    if-eq v10, v8, :L11
    add-int/lit8 v10, v5, 2
  .line 201
    invoke-static { v1, v5, v10 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parseInt(Ljava/lang/String;II)I
    move-result v12
    const/16 v8, 59
    if-le v12, v8, :L6
    const/16 v8, 63
    if-ge v12, v8, :L6
    const/16 v12, 59
  :L6
    const/16 v8, 46
  .line 206
    invoke-static { v1, v10, v8 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->checkOffset(Ljava/lang/String;IC)Z
    move-result v8
    if-eqz v8, :L10
    add-int/lit8 v8, v5, 3
    add-int/lit8 v10, v5, 4
  .line 208
    invoke-static { v1, v10 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->indexOfNonDigit(Ljava/lang/String;I)I
    move-result v10
    add-int/lit8 v5, v5, 6
  .line 209
    invoke-static { v10, v5 }, Ljava/lang/Math;->min(II)I
    move-result v5
  .line 210
    invoke-static { v1, v8, v5 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parseInt(Ljava/lang/String;II)I
    move-result v17
    sub-int/2addr v5, v8
    if-eq v5, v13, :L8
    const/4 v8, 2
    if-eq v5, v8, :L7
    goto :L9
  :L7
    mul-int/lit8 v17, v17, 10
    goto :L9
  :L8
    mul-int/lit8 v17, v17, 100
  :L9
    move v5, v6
    move v6, v10
    move/from16 v8, v16
    move/from16 v10, v17
    goto :L13
  :L10
    move v5, v6
    move v6, v10
    move/from16 v8, v16
    const/4 v10, 0
    goto :L13
  :L11
    move/from16 v8, v16
    const/4 v10, 0
    const/4 v12, 0
    move/from16 v18, v6
    move v6, v5
    move/from16 v5, v18
    goto :L13
  :L12
    const/4 v5, 0
    const/4 v8, 0
    const/4 v10, 0
    const/4 v12, 0
  :L13
  .line 229
    invoke-virtual/range { p0 .. p0 }, Ljava/lang/String;->length()I
    move-result v15
    if-le v15, v6, :L24
  .line 234
    invoke-virtual { v1, v6 }, Ljava/lang/String;->charAt(I)C
    move-result v15
    if-ne v15, v14, :L14
  .line 237
    sget-object v0, Lcom/google/gson/internal/bind/util/ISO8601Utils;->TIMEZONE_UTC:Ljava/util/TimeZone;
    add-int/2addr v6, v13
    goto/16 :L23
  :L14
    const/16 v14, 43
    if-eq v15, v14, :L16
    const/16 v14, 45
    if-ne v15, v14, :L15
    goto :L16
  :L15
  .line 278
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v15 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "'"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v0, v3 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
  :L16
  .line 240
    invoke-virtual { v1, v6 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
  .line 244
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v14
    const/4 v15, 5
    if-lt v14, v15, :L17
    goto :L18
  :L17
    new-instance v14, Ljava/lang/StringBuilder;
    invoke-direct { v14 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v14, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v14, "00"
    invoke-virtual { v4, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  :L18
  .line 246
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v14
    add-int/2addr v6, v14
  .line 248
    const-string v14, "+0000"
    invoke-virtual { v4, v14 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    if-nez v14, :L22
    const-string v14, "+00:00"
    invoke-virtual { v4, v14 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v14
    if-eqz v14, :L19
    goto :L22
  :L19
  .line 255
    new-instance v14, Ljava/lang/StringBuilder;
    invoke-direct { v14, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v14, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 258
    invoke-static { v3 }, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    move-result-object v4
  .line 260
    invoke-virtual { v4 }, Ljava/util/TimeZone;->getID()Ljava/lang/String;
    move-result-object v14
  .line 261
    invoke-virtual { v14, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v15
    if-nez v15, :L21
  .line 267
    const-string v15, ":"
    const-string v13, ""
    invoke-virtual { v14, v15, v13 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v13
  .line 268
    invoke-virtual { v13, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :L20
    goto :L21
  :L20
  .line 269
    new-instance v5, Ljava/lang/IndexOutOfBoundsException;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " given, resolves to "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 273
    invoke-virtual { v4 }, Ljava/util/TimeZone;->getID()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v5, v0 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v5
  :L21
    move-object v0, v4
    goto :L23
  :L22
  .line 249
    sget-object v0, Lcom/google/gson/internal/bind/util/ISO8601Utils;->TIMEZONE_UTC:Ljava/util/TimeZone;
  :L23
  .line 282
    new-instance v3, Ljava/util/GregorianCalendar;
    invoke-direct { v3, v0 }, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V
    const/4 v0, 0
  .line 283
    invoke-virtual { v3, v0 }, Ljava/util/Calendar;->setLenient(Z)V
    const/4 v0, 1
  .line 284
    invoke-virtual { v3, v0, v7 }, Ljava/util/Calendar;->set(II)V
    sub-int/2addr v9, v0
    const/4 v0, 2
  .line 285
    invoke-virtual { v3, v0, v9 }, Ljava/util/Calendar;->set(II)V
    const/4 v0, 5
  .line 286
    invoke-virtual { v3, v0, v11 }, Ljava/util/Calendar;->set(II)V
    const/16 v0, 11
  .line 287
    invoke-virtual { v3, v0, v5 }, Ljava/util/Calendar;->set(II)V
    const/16 v0, 12
  .line 288
    invoke-virtual { v3, v0, v8 }, Ljava/util/Calendar;->set(II)V
    const/16 v0, 13
  .line 289
    invoke-virtual { v3, v0, v12 }, Ljava/util/Calendar;->set(II)V
    const/16 v0, 14
  .line 290
    invoke-virtual { v3, v0, v10 }, Ljava/util/Calendar;->set(II)V
  .line 292
    invoke-virtual { v2, v6 }, Ljava/text/ParsePosition;->setIndex(I)V
  .line 293
    invoke-virtual { v3 }, Ljava/util/Calendar;->getTime()Ljava/util/Date;
    move-result-object v0
    return-object v0
  :L24
  .line 230
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v3, "No time zone indicator"
    invoke-direct { v0, v3 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L25
    move-exception v0
    goto :L27
  :L26
    move-exception v0
  :L27
    if-nez v1, :L28
    const/4 v1, 0
    goto :L29
  :L28
  .line 299
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "\""
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v3, 34
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L29
  .line 300
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L30
  .line 301
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-eqz v4, :L31
  :L30
  .line 302
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "("
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ")"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  :L31
  .line 304
    new-instance v4, Ljava/text/ParseException;
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Failed to parse date ["
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v5, "]: "
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 305
    invoke-virtual/range { p1 .. p1 }, Ljava/text/ParsePosition;->getIndex()I
    move-result v2
    invoke-direct { v4, v1, v2 }, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V
  .line 306
    invoke-virtual { v4, v0 }, Ljava/text/ParseException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .line 307
    throw v4
.end method

.method private static parseInt(Ljava/lang/String;II)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/NumberFormatException;
    }
  .end annotation
  .registers 8
    if-ltz p1, :L5
  .line 333
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-gt p2, v0, :L5
    if-gt p1, p2, :L5
  .line 340
    const-string v0, "Invalid number: "
    const/16 v1, 10
    if-ge p1, p2, :L1
    add-int/lit8 v2, p1, 1
  .line 341
    invoke-virtual { p0, p1 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    invoke-static { v3, v1 }, Ljava/lang/Character;->digit(CI)I
    move-result v3
    if-ltz v3, :L0
    neg-int v3, v3
    goto :L2
  :L0
  .line 343
    new-instance v1, Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1, p2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v1, p0 }, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
    const/4 v3, 0
    move v2, p1
  :L2
    if-ge v2, p2, :L4
    add-int/lit8 v4, v2, 1
  .line 348
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    invoke-static { v2, v1 }, Ljava/lang/Character;->digit(CI)I
    move-result v2
    if-ltz v2, :L3
    mul-int/lit8 v3, v3, 10
    sub-int/2addr v3, v2
    move v2, v4
    goto :L2
  :L3
  .line 350
    new-instance v1, Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1, p2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v1, p0 }, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V
    throw v1
  :L4
    neg-int p0, v3
    return p0
  :L5
  .line 334
    new-instance p1, Ljava/lang/NumberFormatException;
    invoke-direct { p1, p0 }, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
