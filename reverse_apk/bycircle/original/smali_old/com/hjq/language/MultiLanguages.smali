.class public final Lcom/hjq/language/MultiLanguages;
.super Ljava/lang/Object;
.source "MultiLanguages.java"

.field private static sApplication:Landroid/app/Application;

.field private static sLanguageListener:Lcom/hjq/language/OnLanguageListener;

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static attach(Landroid/content/Context;)Landroid/content/Context;
  .registers 3
  .line 44
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v0
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getAppLanguage(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-object p0
  :L0
  .line 47
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getAppLanguage(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/hjq/language/LanguagesUtils;->attachLanguages(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/Context;
    move-result-object p0
    return-object p0
.end method

.method public static clearAppLanguage(Landroid/content/Context;)Z
  .registers 3
  .line 116
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->clearLanguage(Landroid/content/Context;)V
  .line 117
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 121
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/hjq/language/LanguagesUtils;->updateLanguages(Landroid/content/res/Resources;Ljava/util/Locale;)V
  .line 122
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->setDefaultLocale(Landroid/content/Context;)V
  .line 123
    sget-object v0, Lcom/hjq/language/MultiLanguages;->sApplication:Landroid/app/Application;
    if-eq p0, v0, :L1
  .line 125
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/hjq/language/LanguagesUtils;->updateLanguages(Landroid/content/res/Resources;Ljava/util/Locale;)V
  :L1
    const/4 p0, 1
    return p0
.end method

.method public static equalsCountry(Ljava/util/Locale;Ljava/util/Locale;)Z
  .registers 3
  .line 148
    invoke-static { p0, p1 }, Lcom/hjq/language/MultiLanguages;->equalsLanguage(Ljava/util/Locale;Ljava/util/Locale;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static equalsLanguage(Ljava/util/Locale;Ljava/util/Locale;)Z
  .registers 2
  .line 141
    invoke-virtual { p0 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static getAppLanguage()Ljava/util/Locale;
  .registers 1
  .line 74
    sget-object v0, Lcom/hjq/language/MultiLanguages;->sApplication:Landroid/app/Application;
    invoke-static { v0 }, Lcom/hjq/language/LanguagesConfig;->getAppLanguage(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v0
    return-object v0
.end method

.method static getApplication()Landroid/app/Application;
  .registers 1
  .line 190
    sget-object v0, Lcom/hjq/language/MultiLanguages;->sApplication:Landroid/app/Application;
    return-object v0
.end method

.method public static getLanguageResources(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;
  .registers 2
  .line 162
    invoke-static { p0, p1 }, Lcom/hjq/language/LanguagesUtils;->getLanguageResources(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;
    move-result-object p0
    return-object p0
.end method

.method public static getLanguageString(Landroid/content/Context;Ljava/util/Locale;I)Ljava/lang/String;
  .registers 3
  .line 155
    invoke-static { p0, p1 }, Lcom/hjq/language/MultiLanguages;->getLanguageResources(Landroid/content/Context;Ljava/util/Locale;)Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, p2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static getOnLanguagesListener()Lcom/hjq/language/OnLanguageListener;
  .registers 1
  .line 183
    sget-object v0, Lcom/hjq/language/MultiLanguages;->sLanguageListener:Lcom/hjq/language/OnLanguageListener;
    return-object v0
.end method

.method public static getSystemLanguage()Ljava/util/Locale;
  .registers 1
  .line 107
    invoke-static { }, Lcom/hjq/language/LanguagesObserver;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v0
    return-object v0
.end method

.method public static init(Landroid/app/Application;)V
  .registers 2
    const/4 v0, 1
  .line 28
    invoke-static { p0, v0 }, Lcom/hjq/language/MultiLanguages;->init(Landroid/app/Application;Z)V
    return-void
.end method

.method public static init(Landroid/app/Application;Z)V
  .registers 2
  .line 32
    sput-object p0, Lcom/hjq/language/MultiLanguages;->sApplication:Landroid/app/Application;
  .line 33
    invoke-static { p0 }, Lcom/hjq/language/LanguagesObserver;->register(Landroid/app/Application;)V
  .line 34
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->setDefaultLocale(Landroid/content/Context;)V
    if-eqz p1, :L0
  .line 36
    invoke-static { p0 }, Lcom/hjq/language/ActivityLanguages;->inject(Landroid/app/Application;)V
  :L0
    return-void
.end method

.method public static isSystemLanguage()Z
  .registers 1
  .line 134
    sget-object v0, Lcom/hjq/language/MultiLanguages;->sApplication:Landroid/app/Application;
    invoke-static { v0 }, Lcom/hjq/language/LanguagesConfig;->isSystemLanguage(Landroid/content/Context;)Z
    move-result v0
    return v0
.end method

.method public static setAppLanguage(Landroid/content/Context;Ljava/util/Locale;)Z
  .registers 4
  .line 83
    invoke-static { p0, p1 }, Lcom/hjq/language/LanguagesConfig;->setAppLanguage(Landroid/content/Context;Ljava/util/Locale;)V
  .line 84
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 88
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v0
  .line 90
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-static { v1, p1 }, Lcom/hjq/language/LanguagesUtils;->updateLanguages(Landroid/content/res/Resources;Ljava/util/Locale;)V
  .line 91
    sget-object v1, Lcom/hjq/language/MultiLanguages;->sApplication:Landroid/app/Application;
    if-eq p0, v1, :L1
  .line 93
    invoke-virtual { v1 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-static { v1, p1 }, Lcom/hjq/language/LanguagesUtils;->updateLanguages(Landroid/content/res/Resources;Ljava/util/Locale;)V
  :L1
  .line 96
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->setDefaultLocale(Landroid/content/Context;)V
  .line 97
    sget-object p0, Lcom/hjq/language/MultiLanguages;->sLanguageListener:Lcom/hjq/language/OnLanguageListener;
    if-eqz p0, :L2
  .line 98
    invoke-interface { p0, v0, p1 }, Lcom/hjq/language/OnLanguageListener;->onAppLocaleChange(Ljava/util/Locale;Ljava/util/Locale;)V
  :L2
    const/4 p0, 1
    return p0
.end method

.method public static setOnLanguageListener(Lcom/hjq/language/OnLanguageListener;)V
  .registers 1
  .line 169
    sput-object p0, Lcom/hjq/language/MultiLanguages;->sLanguageListener:Lcom/hjq/language/OnLanguageListener;
    return-void
.end method

.method public static setSharedPreferencesName(Ljava/lang/String;)V
  .registers 1
  .line 176
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->setSharedPreferencesName(Ljava/lang/String;)V
    return-void
.end method

.method public static updateAppLanguage(Landroid/content/Context;)V
  .registers 1
  .line 54
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-static { p0 }, Lcom/hjq/language/MultiLanguages;->updateAppLanguage(Landroid/content/res/Resources;)V
    return-void
.end method

.method public static updateAppLanguage(Landroid/content/res/Resources;)V
  .registers 3
    if-nez p0, :L0
    return-void
  :L0
  .line 64
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    invoke-static { v0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object v0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getAppLanguage()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    return-void
  :L1
  .line 67
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getAppLanguage()Ljava/util/Locale;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/hjq/language/LanguagesUtils;->updateLanguages(Landroid/content/res/Resources;Ljava/util/Locale;)V
    return-void
.end method
