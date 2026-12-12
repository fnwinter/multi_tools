.class public Lcom/luck/picture/lib/language/LocaleTransform;
.super Ljava/lang/Object;
.source "LocaleTransform.java"

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getLanguage(I)Ljava/util/Locale;
  .registers 3
    packed-switch p0, :L13
  .line 54
    sget-object p0, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;
    return-object p0
  :L0
  .line 51
    new-instance p0, Ljava/util/Locale;
    const-string v0, "kk"
    const-string v1, "rKZ"
    invoke-direct { p0, v0, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object p0
  :L1
  .line 48
    new-instance p0, Ljava/util/Locale;
    const-string v0, "cs"
    const-string v1, "rCZ"
    invoke-direct { p0, v0, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object p0
  :L2
  .line 45
    new-instance p0, Ljava/util/Locale;
    const-string v0, "ru"
    const-string v1, "rRU"
    invoke-direct { p0, v0, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object p0
  :L3
  .line 42
    new-instance p0, Ljava/util/Locale;
    const-string v0, "ar"
    const-string v1, "AE"
    invoke-direct { p0, v0, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object p0
  :L4
  .line 39
    new-instance p0, Ljava/util/Locale;
    const-string v0, "pt"
    const-string v1, "PT"
    invoke-direct { p0, v0, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object p0
  :L5
  .line 36
    new-instance p0, Ljava/util/Locale;
    const-string v0, "es"
    const-string v1, "ES"
    invoke-direct { p0, v0, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object p0
  :L6
  .line 33
    new-instance p0, Ljava/util/Locale;
    const-string/jumbo v0, "vi"
    invoke-direct { p0, v0 }, Ljava/util/Locale;-><init>(Ljava/lang/String;)V
    return-object p0
  :L7
  .line 30
    sget-object p0, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;
    return-object p0
  :L8
  .line 27
    sget-object p0, Ljava/util/Locale;->FRANCE:Ljava/util/Locale;
    return-object p0
  :L9
  .line 24
    sget-object p0, Ljava/util/Locale;->GERMANY:Ljava/util/Locale;
    return-object p0
  :L10
  .line 21
    sget-object p0, Ljava/util/Locale;->KOREA:Ljava/util/Locale;
    return-object p0
  :L11
  .line 15
    sget-object p0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    return-object p0
  :L12
  .line 18
    sget-object p0, Ljava/util/Locale;->TRADITIONAL_CHINESE:Ljava/util/Locale;
    return-object p0
  :L13
  .packed-switch 1
    :L12
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method
