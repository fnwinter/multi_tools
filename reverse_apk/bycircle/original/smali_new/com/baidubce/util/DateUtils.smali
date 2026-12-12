.class public Lcom/baidubce/util/DateUtils;
.super Ljava/lang/Object;
.source "DateUtils.java"

.field private static DATA_TIME_AlternateIso8601_FORMAT:Ljava/lang/String; = "yyyy-MM-dd'T'HH:mm:ss'Z'"

.field private static DATA_TIME_Rfc822_FORMAT:Ljava/lang/String; = "EEE, dd MMM yyyy HH:mm:ss 'GMT'"

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static alternateIso8601DateFormat(Ljava/util/Date;)Ljava/lang/String;
  .registers 6
  .line 60
    new-instance v0, Ljava/text/SimpleDateFormat;
    sget-object v1, Lcom/baidubce/util/DateUtils;->DATA_TIME_AlternateIso8601_FORMAT:Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-direct { v0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
  .line 62
    invoke-virtual { p0 }, Ljava/util/Date;->getTime()J
    move-result-wide v1
    const-wide/32 v3, 28800000
    sub-long/2addr v1, v3
    invoke-static { v1, v2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static parseAlternateIso8601Date(Ljava/lang/String;)Ljava/util/Date;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/text/ParseException;
    }
  .end annotation
  .registers 3
  .line 33
    new-instance v0, Ljava/text/SimpleDateFormat;
    sget-object v1, Lcom/baidubce/util/DateUtils;->DATA_TIME_AlternateIso8601_FORMAT:Ljava/lang/String;
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
  .line 34
    const-string v1, "UTC"
    invoke-static { v1 }, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V
  .line 35
    invoke-virtual { v0, p0 }, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p0
    return-object p0
.end method

.method public static parseRfc822Date(Ljava/lang/String;)Ljava/util/Date;
  .catch Ljava/text/ParseException; { :L0 .. :L1 } :L2
  .registers 4
  .line 18
    new-instance v0, Ljava/text/SimpleDateFormat;
    sget-object v1, Lcom/baidubce/util/DateUtils;->DATA_TIME_Rfc822_FORMAT:Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-direct { v0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
  .line 19
    const-string v1, "GMT"
    invoke-static { v1 }, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V
  .line 20
    new-instance v1, Ljava/util/Date;
    invoke-direct { v1 }, Ljava/util/Date;-><init>()V
  :L0
  .line 22
    invoke-virtual { v0, p0 }, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 26
    invoke-virtual { p0 }, Ljava/text/ParseException;->printStackTrace()V
    const/4 p0, 0
    return-object p0
.end method

.method public static rfc822DateFormat()Ljava/lang/String;
  .registers 1
  .line 41
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0 }, Ljava/util/Date;-><init>()V
  .line 42
    invoke-static { v0 }, Lcom/baidubce/util/DateUtils;->rfc822DateFormat(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static rfc822DateFormat(Ljava/util/Date;)Ljava/lang/String;
  .registers 4
  .line 47
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v0
  .line 48
    invoke-virtual { v0, p0 }, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    const/16 p0, 10
  .line 49
    invoke-virtual { v0, p0 }, Ljava/util/Calendar;->get(I)I
    move-result v1
    add-int/lit8 v1, v1, -8
    invoke-virtual { v0, p0, v1 }, Ljava/util/Calendar;->set(II)V
  .line 51
    new-instance p0, Ljava/text/SimpleDateFormat;
    sget-object v1, Lcom/baidubce/util/DateUtils;->DATA_TIME_Rfc822_FORMAT:Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-direct { p0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
  .line 53
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTime()Ljava/util/Date;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
