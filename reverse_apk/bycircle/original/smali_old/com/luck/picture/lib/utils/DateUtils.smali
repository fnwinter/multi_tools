.class public Lcom/luck/picture/lib/utils/DateUtils;
.super Ljava/lang/Object;
.source "DateUtils.java"

.field private final static SDF:Ljava/text/SimpleDateFormat;

.field private final static SDF_YEAR:Ljava/text/SimpleDateFormat;

.field private final static SF:Ljava/text/SimpleDateFormat;

.method static constructor <clinit>()V
  .registers 2
  .line 21
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyyMMddHHmmssSSS"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/luck/picture/lib/utils/DateUtils;->SF:Ljava/text/SimpleDateFormat;
  .line 23
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy-MM"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/luck/picture/lib/utils/DateUtils;->SDF:Ljava/text/SimpleDateFormat;
  .line 26
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/luck/picture/lib/utils/DateUtils;->SDF_YEAR:Ljava/text/SimpleDateFormat;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static cdTime(JJ)Ljava/lang/String;
  .registers 5
    sub-long/2addr p2, p0
    const-wide/16 p0, 1000
    cmp-long v0, p2, p0
    if-lez v0, :L0
  .line 142
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    div-long/2addr p2, p0
    invoke-virtual { v0, p2, p3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string/jumbo p1, "\u79d2"
    goto :L1
  :L0
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p2, p3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string/jumbo p1, "\u6beb\u79d2"
  :L1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static dateDiffer(J)I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 84
    invoke-static { }, Lcom/luck/picture/lib/utils/DateUtils;->getCurrentTimeMillis()J
    move-result-wide v0
    sub-long/2addr v0, p0
  .line 86
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(J)J
    move-result-wide p0
  :L1
    long-to-int p0, p0
    return p0
  :L2
    move-exception p0
  .line 88
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p0, -1
    return p0
.end method

.method public static formatDurationTime(J)Ljava/lang/String;
  .registers 11
    const-wide/16 v0, 0
    cmp-long v2, p0, v0
    if-gez v2, :L0
  .line 100
    const-string v2, "-"
    goto :L1
  :L0
    const-string v2, ""
  :L1
  .line 101
    invoke-static { p0, p1 }, Ljava/lang/Math;->abs(J)J
    move-result-wide p0
    const-wide/16 v3, 1000
  .line 102
    div-long/2addr p0, v3
    const-wide/16 v3, 60
  .line 103
    rem-long v5, p0, v3
  .line 104
    div-long v7, p0, v3
    rem-long/2addr v7, v3
    const-wide/16 v3, 3600
  .line 105
    div-long/2addr p0, v3
    cmp-long v0, p0, v0
    if-lez v0, :L2
  .line 107
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    invoke-static { p0, p1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
    invoke-static { v7, v8 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
    filled-new-array { v2, p0, p1, v1 }, [Ljava/lang/Object;
    move-result-object p0
    const-string p1, "%s%d:%02d:%02d"
    invoke-static { v0, p1, p0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    goto :L3
  :L2
  .line 108
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object p0
    invoke-static { v7, v8 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    filled-new-array { v2, p1, v0 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v0, "%s%02d:%02d"
    invoke-static { p0, v0, p1 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  :L3
    return-object p0
.end method

.method public static getCreateFileName()Ljava/lang/String;
  .registers 3
  .line 129
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 130
    sget-object v2, Lcom/luck/picture/lib/utils/DateUtils;->SF:Ljava/text/SimpleDateFormat;
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getCreateFileName(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 119
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 120
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    sget-object v2, Lcom/luck/picture/lib/utils/DateUtils;->SF:Ljava/text/SimpleDateFormat;
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getCurrentTimeMillis()J
  .registers 3
  .line 29
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  .line 30
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    const/16 v2, 10
    if-le v1, v2, :L0
    const/4 v1, 0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  :L0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toLong(Ljava/lang/Object;)J
    move-result-wide v0
    return-wide v0
.end method

.method public static getDataFormat(Landroid/content/Context;J)Ljava/lang/String;
  .registers 5
  .line 35
    invoke-static { p1, p2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 10
    if-le v0, v1, :L0
    goto :L1
  :L0
    const-wide/16 v0, 1000
    mul-long/2addr p1, v0
  :L1
  .line 36
    invoke-static { p1, p2 }, Lcom/luck/picture/lib/utils/DateUtils;->isThisWeek(J)Z
    move-result v0
    if-eqz v0, :L2
  .line 37
    sget p1, Lcom/luck/picture/lib/R$string;->ps_current_week:I
    invoke-virtual { p0, p1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 38
    invoke-static { p1, p2 }, Lcom/luck/picture/lib/utils/DateUtils;->isThisMonth(J)Z
    move-result v0
    if-eqz v0, :L3
  .line 39
    sget p1, Lcom/luck/picture/lib/R$string;->ps_current_month:I
    invoke-virtual { p0, p1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 41
    sget-object p0, Lcom/luck/picture/lib/utils/DateUtils;->SDF:Ljava/text/SimpleDateFormat;
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getYearDataFormat(J)Ljava/lang/String;
  .registers 4
  .line 46
    invoke-static { p0, p1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 10
    if-le v0, v1, :L0
    goto :L1
  :L0
    const-wide/16 v0, 1000
    mul-long/2addr p0, v0
  :L1
  .line 47
    sget-object v0, Lcom/luck/picture/lib/utils/DateUtils;->SDF_YEAR:Ljava/text/SimpleDateFormat;
    invoke-static { p0, p1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static isThisMonth(J)Z
  .registers 3
  .line 59
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0, p0, p1 }, Ljava/util/Date;-><init>(J)V
  .line 60
    sget-object p0, Lcom/luck/picture/lib/utils/DateUtils;->SDF:Ljava/text/SimpleDateFormat;
    invoke-virtual { p0, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object p1
  .line 61
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
    invoke-virtual { p0, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object p0
  .line 62
    invoke-virtual { p1, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method private static isThisWeek(J)Z
  .registers 6
  .line 51
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v0
    const/4 v1, 3
  .line 52
    invoke-virtual { v0, v1 }, Ljava/util/Calendar;->get(I)I
    move-result v2
  .line 53
    new-instance v3, Ljava/util/Date;
    invoke-direct { v3, p0, p1 }, Ljava/util/Date;-><init>(J)V
    invoke-virtual { v0, v3 }, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
  .line 54
    invoke-virtual { v0, v1 }, Ljava/util/Calendar;->get(I)I
    move-result p0
    if-ne p0, v2, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static millisecondToSecond(J)J
  .registers 4
    const-wide/16 v0, 1000
  .line 73
    div-long/2addr p0, v0
    mul-long/2addr p0, v0
    return-wide p0
.end method
