.class final Lcom/hjq/language/LanguagesObserver;
.super Ljava/lang/Object;
.implements Landroid/content/ComponentCallbacks;
.source "LanguagesObserver.java"

.field private static volatile sSystemLanguage:Ljava/util/Locale;

.method static constructor <clinit>()V
  .registers 1
  .line 23
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    invoke-static { v0 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object v0
    sput-object v0, Lcom/hjq/language/LanguagesObserver;->sSystemLanguage:Ljava/util/Locale;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static getSystemLanguage()Ljava/util/Locale;
  .registers 1
  .line 30
    sget-object v0, Lcom/hjq/language/LanguagesObserver;->sSystemLanguage:Ljava/util/Locale;
    return-object v0
.end method

.method static register(Landroid/app/Application;)V
  .registers 2
  .line 37
    new-instance v0, Lcom/hjq/language/LanguagesObserver;
    invoke-direct { v0 }, Lcom/hjq/language/LanguagesObserver;-><init>()V
    invoke-virtual { p0, v0 }, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 5
  .line 45
    invoke-static { p1 }, Lcom/hjq/language/LanguagesUtils;->getLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object v0
  .line 47
    sget-object v1, Lcom/hjq/language/LanguagesObserver;->sSystemLanguage:Ljava/util/Locale;
  .line 50
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getApplication()Landroid/app/Application;
    move-result-object v2
    invoke-static { v2, p1 }, Lcom/hjq/language/LanguagesUtils;->updateConfigurationChanged(Landroid/content/Context;Landroid/content/res/Configuration;)V
  .line 52
    invoke-virtual { v0, v1 }, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    return-void
  :L0
  .line 55
    sput-object v0, Lcom/hjq/language/LanguagesObserver;->sSystemLanguage:Ljava/util/Locale;
  .line 58
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getApplication()Landroid/app/Application;
    move-result-object p1
    invoke-static { p1 }, Lcom/hjq/language/LanguagesConfig;->isSystemLanguage(Landroid/content/Context;)Z
    move-result p1
    if-eqz p1, :L1
  .line 59
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getApplication()Landroid/app/Application;
    move-result-object p1
    invoke-static { p1 }, Lcom/hjq/language/LanguagesConfig;->clearLanguage(Landroid/content/Context;)V
  :L1
  .line 62
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getOnLanguagesListener()Lcom/hjq/language/OnLanguageListener;
    move-result-object p1
    if-eqz p1, :L2
  .line 64
    invoke-interface { p1, v1, v0 }, Lcom/hjq/language/OnLanguageListener;->onSystemLocaleChange(Ljava/util/Locale;Ljava/util/Locale;)V
  :L2
    return-void
.end method

.method public onLowMemory()V
  .registers 1
    return-void
.end method
