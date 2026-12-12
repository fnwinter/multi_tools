.class public Lcom/luck/picture/lib/language/PictureLanguageUtils;
.super Ljava/lang/Object;
.source "PictureLanguageUtils.java"

.field private final static KEY_LOCALE:Ljava/lang/String; = "KEY_LOCALE"

.field private final static VALUE_FOLLOW_SYSTEM:Ljava/lang/String; = "VALUE_FOLLOW_SYSTEM"

.method private constructor <init>()V
  .registers 3
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static applyLanguage(Landroid/content/Context;Ljava/util/Locale;)V
  .registers 3
    const/4 v0, 0
  .line 52
    invoke-static { p0, p1, v0 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->applyLanguage(Landroid/content/Context;Ljava/util/Locale;Z)V
    return-void
.end method

.method private static applyLanguage(Landroid/content/Context;Ljava/util/Locale;Z)V
  .registers 6
  .line 58
    const-string v0, "KEY_LOCALE"
    if-eqz p2, :L0
  .line 59
    const-string p2, "VALUE_FOLLOW_SYSTEM"
    invoke-static { p0, v0, p2 }, Lcom/luck/picture/lib/utils/SpUtils;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    goto :L1
  :L0
  .line 61
    invoke-virtual { p1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object p2
  .line 62
    invoke-virtual { p1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v1
  .line 63
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v2, "$"
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { p0, v0, p2 }, Lcom/luck/picture/lib/utils/SpUtils;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 65
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->updateLanguage(Landroid/content/Context;Ljava/util/Locale;)V
    return-void
.end method

.method private static equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
  .registers 8
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-eqz p0, :L5
    if-eqz p1, :L5
  .line 101
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-ne v2, v3, :L5
  .line 102
    instance-of v3, p0, Ljava/lang/String;
    if-eqz v3, :L1
    instance-of v3, p1, Ljava/lang/String;
    if-eqz v3, :L1
  .line 103
    invoke-virtual { p0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
  :L1
    move v3, v1
  :L2
    if-ge v3, v2, :L4
  .line 106
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    invoke-interface { p1, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v5
    if-eq v4, v5, :L3
    return v1
  :L3
    add-int/lit8 v3, v3, 1
    goto :L2
  :L4
    return v0
  :L5
    return v1
.end method

.method public static setAppLanguage(Landroid/content/Context;II)V
  .registers 3
    if-ltz p1, :L0
  .line 36
    invoke-static { p1 }, Lcom/luck/picture/lib/language/LocaleTransform;->getLanguage(I)Ljava/util/Locale;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->applyLanguage(Landroid/content/Context;Ljava/util/Locale;)V
    return-void
  :L0
    if-ltz p2, :L1
  .line 39
    invoke-static { p2 }, Lcom/luck/picture/lib/language/LocaleTransform;->getLanguage(I)Ljava/util/Locale;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->applyLanguage(Landroid/content/Context;Ljava/util/Locale;)V
    return-void
  :L1
  .line 41
    invoke-static { p0 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->setDefaultLanguage(Landroid/content/Context;)V
    return-void
.end method

.method private static setDefaultLanguage(Landroid/content/Context;)V
  .registers 5
  .line 90
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 91
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
  .line 92
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 93
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V
  .line 94
    invoke-virtual { p0, v1 }, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;
  .line 95
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    return-void
.end method

.method private static updateLanguage(Landroid/content/Context;Ljava/util/Locale;)V
  .registers 7
  .line 71
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 72
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
  .line 73
    iget-object v2, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
  .line 74
    invoke-virtual { v2 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v4
    invoke-static { v3, v4 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L0
  .line 75
    invoke-virtual { v2 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v3
    invoke-static { v2, v3 }, Lcom/luck/picture/lib/language/PictureLanguageUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L0
    return-void
  :L0
  .line 78
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
  .line 79
    invoke-virtual { v1, p1 }, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V
  .line 80
    invoke-virtual { p0, v1 }, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;
  .line 81
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    return-void
.end method
