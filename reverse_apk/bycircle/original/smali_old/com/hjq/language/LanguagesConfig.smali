.class final Lcom/hjq/language/LanguagesConfig;
.super Ljava/lang/Object;
.source "LanguagesConfig.java"

.field private final static KEY_COUNTRY:Ljava/lang/String; = "key_country"

.field private final static KEY_LANGUAGE:Ljava/lang/String; = "key_language"

.field private static volatile sCurrentLanguage:Ljava/util/Locale;

.field private static sSharedPreferencesName:Ljava/lang/String; = "language_setting"

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static clearLanguage(Landroid/content/Context;)V
  .registers 2
  .line 59
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v0
    sput-object v0, Lcom/hjq/language/LanguagesConfig;->sCurrentLanguage:Ljava/util/Locale;
  .line 60
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    const-string v0, "key_language"
  .line 61
    invoke-interface { p0, v0 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    const-string v0, "key_country"
  .line 62
    invoke-interface { p0, v0 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
  .line 63
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method static getAppLanguage(Landroid/content/Context;)Ljava/util/Locale;
  .registers 5
  .line 41
    sget-object v0, Lcom/hjq/language/LanguagesConfig;->sCurrentLanguage:Ljava/util/Locale;
    if-nez v0, :L1
  .line 42
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "key_language"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 43
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v3, "key_country"
    invoke-interface { v1, v3, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 44
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L0
  .line 45
    new-instance p0, Ljava/util/Locale;
    invoke-direct { p0, v0, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    sput-object p0, Lcom/hjq/language/LanguagesConfig;->sCurrentLanguage:Ljava/util/Locale;
    goto :L1
  :L0
  .line 47
    invoke-static { p0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object p0
    sput-object p0, Lcom/hjq/language/LanguagesConfig;->sCurrentLanguage:Ljava/util/Locale;
  :L1
  .line 50
    sget-object p0, Lcom/hjq/language/LanguagesConfig;->sCurrentLanguage:Ljava/util/Locale;
    return-object p0
.end method

.method private static getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
  .registers 3
  .line 29
    sget-object v0, Lcom/hjq/language/LanguagesConfig;->sSharedPreferencesName:Ljava/lang/String;
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p0
    return-object p0
.end method

.method public static isSystemLanguage(Landroid/content/Context;)Z
  .registers 3
  .line 54
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    const-string v0, "key_language"
    const/4 v1, 0
    invoke-interface { p0, v0, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L1
  .line 55
    const-string v0, ""
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method static setAppLanguage(Landroid/content/Context;Ljava/util/Locale;)V
  .registers 4
  .line 33
    sput-object p1, Lcom/hjq/language/LanguagesConfig;->sCurrentLanguage:Ljava/util/Locale;
  .line 34
    invoke-static { p0 }, Lcom/hjq/language/LanguagesConfig;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface { p0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    const-string v0, "key_language"
  .line 35
    invoke-virtual { p1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v1
    invoke-interface { p0, v0, v1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    const-string v0, "key_country"
  .line 36
    invoke-virtual { p1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object p1
    invoke-interface { p0, v0, p1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
  .line 37
    invoke-interface { p0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method static setSharedPreferencesName(Ljava/lang/String;)V
  .registers 1
  .line 25
    sput-object p0, Lcom/hjq/language/LanguagesConfig;->sSharedPreferencesName:Ljava/lang/String;
    return-void
.end method
