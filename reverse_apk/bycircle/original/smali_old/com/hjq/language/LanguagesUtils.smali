.class final Lcom/hjq/language/LanguagesUtils;
.super Ljava/lang/Object;
.source "LanguagesUtils.java"

.method constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static attachLanguages(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/Context;
  .registers 5
  .line 67
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 68
    new-instance v1, Landroid/content/res/Configuration;
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V
  .line 69
    invoke-static { v1, p1 }, Lcom/hjq/language/LanguagesUtils;->setLocale(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .line 71
    invoke-virtual { p0, v1 }, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;
    move-result-object p0
  .line 73
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    return-object p0
.end method

.method static getLanguageResources(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;
  .registers 3
  .line 102
    new-instance v0, Landroid/content/res/Configuration;
    invoke-direct { v0 }, Landroid/content/res/Configuration;-><init>()V
  .line 103
    invoke-static { v0, p1 }, Lcom/hjq/language/LanguagesUtils;->setLocale(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .line 105
    invoke-virtual { p0, v0 }, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    return-object p0
.end method

.method static getLocale(Landroid/content/Context;)Ljava/util/Locale;
  .registers 1
  .line 24
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object p0
    return-object p0
.end method

.method static getLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;
  .registers 2
  .line 29
    invoke-virtual { p0 }, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;
    move-result-object p0
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;
    move-result-object p0
    return-object p0
.end method

.method static setDefaultLocale(Landroid/content/Context;)V
  .registers 1
  .line 55
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
  .line 57
    invoke-virtual { p0 }, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;
    move-result-object p0
    invoke-static { p0 }, Landroid/os/LocaleList;->setDefault(Landroid/os/LocaleList;)V
    return-void
.end method

.method static setLocale(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .registers 5
  .line 41
    new-instance v0, Landroid/os/LocaleList;
    const/4 v1, 1
    new-array v1, v1, [Ljava/util/Locale;
    const/4 v2, 0
    aput-object p1, v1, v2
    invoke-direct { v0, v1 }, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V
  .line 42
    invoke-virtual { p0, v0 }, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V
    return-void
.end method

.method static updateConfigurationChanged(Landroid/content/Context;Landroid/content/res/Configuration;)V
  .registers 3
  .line 90
    new-instance v0, Landroid/content/res/Configuration;
    invoke-direct { v0, p1 }, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V
  .line 92
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getAppLanguage(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/hjq/language/LanguagesUtils;->setLocale(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .line 93
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
  .line 95
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    return-void
.end method

.method static updateLanguages(Landroid/content/res/Resources;Ljava/util/Locale;)V
  .registers 3
  .line 81
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
  .line 82
    invoke-static { v0, p1 }, Lcom/hjq/language/LanguagesUtils;->setLocale(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .line 83
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    return-void
.end method
