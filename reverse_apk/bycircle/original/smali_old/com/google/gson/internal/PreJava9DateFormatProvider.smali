.class public Lcom/google/gson/internal/PreJava9DateFormatProvider;
.super Ljava/lang/Object;
.source "PreJava9DateFormatProvider.java"

.method private constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static getDatePartOfDateTimePattern(I)Ljava/lang/String;
  .registers 4
    if-eqz p0, :L3
    const/4 v0, 1
    if-eq p0, v0, :L2
    const/4 v0, 2
    if-eq p0, v0, :L1
    const/4 v0, 3
    if-ne p0, v0, :L0
  .line 39
    const-string p0, "M/d/yy"
    return-object p0
  :L0
  .line 47
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unknown DateFormat style: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 41
    const-string p0, "MMM d, yyyy"
    return-object p0
  :L2
  .line 43
    const-string p0, "MMMM d, yyyy"
    return-object p0
  :L3
  .line 45
    const-string p0, "EEEE, MMMM d, yyyy"
    return-object p0
.end method

.method private static getTimePartOfDateTimePattern(I)Ljava/lang/String;
  .registers 4
    if-eqz p0, :L2
    const/4 v0, 1
    if-eq p0, v0, :L2
    const/4 v0, 2
    if-eq p0, v0, :L1
    const/4 v0, 3
    if-ne p0, v0, :L0
  .line 54
    const-string p0, "h:mm a"
    return-object p0
  :L0
  .line 61
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unknown DateFormat style: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 56
    const-string p0, "h:mm:ss a"
    return-object p0
  :L2
  .line 59
    const-string p0, "h:mm:ss a z"
    return-object p0
.end method

.method public static getUsDateTimeFormat(II)Ljava/text/DateFormat;
  .registers 3
  .line 31
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 32
    invoke-static { p0 }, Lcom/google/gson/internal/PreJava9DateFormatProvider;->getDatePartOfDateTimePattern(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, " "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-static { p1 }, Lcom/google/gson/internal/PreJava9DateFormatProvider;->getTimePartOfDateTimePattern(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  .line 33
    new-instance p1, Ljava/text/SimpleDateFormat;
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-direct { p1, p0, v0 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    return-object p1
.end method
