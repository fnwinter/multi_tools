.class public Lcom/blankj/utilcode/util/LanguageUtils;
.super Ljava/lang/Object;
.source "LanguageUtils.java"

.field private final static KEY_LOCALE:Ljava/lang/String; = "KEY_LOCALE"

.field private final static VALUE_FOLLOW_SYSTEM:Ljava/lang/String; = "VALUE_FOLLOW_SYSTEM"

.method private constructor <init>()V
  .registers 3
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method static synthetic access$000(Z)V
  .registers 1
  .line 24
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->restart(Z)V
    return-void
.end method

.method static applyLanguage(Landroid/app/Activity;)V
  .registers 3
  .line 231
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getSpUtils4Utils()Lcom/blankj/utilcode/util/SPUtils;
    move-result-object v0
    const-string v1, "KEY_LOCALE"
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/SPUtils;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 232
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    return-void
  :L0
  .line 237
    const-string v1, "VALUE_FOLLOW_SYSTEM"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 238
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->getLocal(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object v0
    goto :L2
  :L1
  .line 240
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->string2Locale(Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v0
  :L2
    if-nez v0, :L3
    return-void
  :L3
  .line 245
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->updateConfiguration(Landroid/content/Context;Ljava/util/Locale;)V
  .line 246
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object p0
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->updateConfiguration(Landroid/content/Context;Ljava/util/Locale;)V
    return-void
.end method

.method public static applyLanguage(Ljava/util/Locale;)V
  .registers 2
    const/4 v0, 0
  .line 55
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->applyLanguage(Ljava/util/Locale;Z)V
    return-void
.end method

.method public static applyLanguage(Ljava/util/Locale;Z)V
  .registers 2
  .line 66
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/LanguageUtils;->applyLanguageReal(Ljava/util/Locale;Z)V
    return-void
.end method

.method private static applyLanguageReal(Ljava/util/Locale;Z)V
  .registers 6
    const/4 v0, 1
  .line 71
    const-string v1, "KEY_LOCALE"
    if-nez p0, :L0
  .line 72
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getSpUtils4Utils()Lcom/blankj/utilcode/util/SPUtils;
    move-result-object v2
    const-string v3, "VALUE_FOLLOW_SYSTEM"
    invoke-virtual { v2, v1, v3, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;Ljava/lang/String;Z)V
    goto :L1
  :L0
  .line 74
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getSpUtils4Utils()Lcom/blankj/utilcode/util/SPUtils;
    move-result-object v2
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->locale2String(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v1, v3, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;Ljava/lang/String;Z)V
  :L1
    if-nez p0, :L2
  .line 77
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->getLocal(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object p0
  :L2
  .line 78
    new-instance v0, Lcom/blankj/utilcode/util/LanguageUtils$1;
    invoke-direct { v0, p1 }, Lcom/blankj/utilcode/util/LanguageUtils$1;-><init>(Z)V
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->updateAppContextLanguage(Ljava/util/Locale;Lcom/blankj/utilcode/util/Utils$Consumer;)V
    return-void
.end method

.method public static applySystemLanguage()V
  .registers 1
    const/4 v0, 0
  .line 37
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->applySystemLanguage(Z)V
    return-void
.end method

.method public static applySystemLanguage(Z)V
  .registers 2
    const/4 v0, 0
  .line 46
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->applyLanguageReal(Ljava/util/Locale;Z)V
    return-void
.end method

.method public static attachBaseContext(Landroid/content/Context;)Landroid/content/Context;
  .registers 3
  .line 209
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getSpUtils4Utils()Lcom/blankj/utilcode/util/SPUtils;
    move-result-object v0
    const-string v1, "KEY_LOCALE"
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/SPUtils;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 210
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
    const-string v1, "VALUE_FOLLOW_SYSTEM"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    goto :L2
  :L0
  .line 214
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->string2Locale(Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v0
    if-nez v0, :L1
    return-object p0
  :L1
  .line 217
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 218
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
  .line 220
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->setLocal(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .line 223
    invoke-virtual { p0, v1 }, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;
    move-result-object p0
  :L2
    return-object p0
.end method

.method public static getAppContextLanguage()Ljava/util/Locale;
  .registers 1
  .line 152
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->getContextLanguage(Landroid/content/Context;)Ljava/util/Locale;
    move-result-object v0
    return-object v0
.end method

.method public static getAppliedLanguage()Ljava/util/Locale;
  .registers 2
  .line 130
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getSpUtils4Utils()Lcom/blankj/utilcode/util/SPUtils;
    move-result-object v0
    const-string v1, "KEY_LOCALE"
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/SPUtils;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 131
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
    const-string v1, "VALUE_FOLLOW_SYSTEM"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    goto :L1
  :L0
  .line 134
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->string2Locale(Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v0
    return-object v0
  :L1
    const/4 v0, 0
    return-object v0
.end method

.method public static getContextLanguage(Landroid/content/Context;)Ljava/util/Locale;
  .registers 1
  .line 143
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->getLocal(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object p0
    return-object p0
.end method

.method private static getLocal(Landroid/content/res/Configuration;)Ljava/util/Locale;
  .registers 2
  .line 305
    invoke-virtual { p0 }, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;
    move-result-object p0
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;
    move-result-object p0
    return-object p0
.end method

.method public static getSystemLanguage()Ljava/util/Locale;
  .registers 1
  .line 161
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->getLocal(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object v0
    return-object v0
.end method

.method public static isAppliedLanguage()Z
  .registers 1
  .line 107
    invoke-static { }, Lcom/blankj/utilcode/util/LanguageUtils;->getAppliedLanguage()Ljava/util/Locale;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static isAppliedLanguage(Ljava/util/Locale;)Z
  .registers 2
  .line 117
    invoke-static { }, Lcom/blankj/utilcode/util/LanguageUtils;->getAppliedLanguage()Ljava/util/Locale;
    move-result-object v0
    if-nez v0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 121
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/LanguageUtils;->isSameLocale(Ljava/util/Locale;Ljava/util/Locale;)Z
    move-result p0
    return p0
.end method

.method private static isRightFormatLocalStr(Ljava/lang/String;)Z
  .registers 8
  .line 285
    invoke-virtual { p0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object p0
  .line 287
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    const/4 v4, 1
    if-ge v2, v0, :L3
    aget-char v5, p0, v2
    const/16 v6, 36
    if-ne v5, v6, :L2
    if-lt v3, v4, :L1
    return v1
  :L1
    add-int/lit8 v3, v3, 1
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    if-ne v3, v4, :L4
    move v1, v4
  :L4
    return v1
.end method

.method private static isSameLocale(Ljava/util/Locale;Ljava/util/Locale;)Z
  .registers 4
  .line 299
    invoke-virtual { p1 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/UtilsBridge;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 300
    invoke-virtual { p1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object p0
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static locale2String(Ljava/util/Locale;)Ljava/lang/String;
  .registers 3
  .line 257
    invoke-virtual { p0 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v0
  .line 258
    invoke-virtual { p0 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object p0
  .line 259
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "$"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static pollCheckAppContextLocal(Ljava/util/Locale;ILcom/blankj/utilcode/util/Utils$Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Locale;",
      "I",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Ljava/lang/Boolean;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 175
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 176
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
  .line 177
    invoke-static { v1 }, Lcom/blankj/utilcode/util/LanguageUtils;->getLocal(Landroid/content/res/Configuration;)Ljava/util/Locale;
    move-result-object v2
  .line 179
    invoke-static { v1, p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->setLocal(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .line 181
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    invoke-virtual { v3, v1, v0 }, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    if-nez p2, :L0
    return-void
  :L0
  .line 185
    invoke-static { v2, p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->isSameLocale(Ljava/util/Locale;Ljava/util/Locale;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 p0, 1
  .line 186
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    invoke-interface { p2, p0 }, Lcom/blankj/utilcode/util/Utils$Consumer;->accept(Ljava/lang/Object;)V
    goto :L3
  :L1
    const/16 v0, 20
    if-ge p1, v0, :L2
  .line 189
    new-instance v0, Lcom/blankj/utilcode/util/LanguageUtils$2;
    invoke-direct { v0, p0, p1, p2 }, Lcom/blankj/utilcode/util/LanguageUtils$2;-><init>(Ljava/util/Locale;ILcom/blankj/utilcode/util/Utils$Consumer;)V
    const-wide/16 p0, 16
    invoke-static { v0, p0, p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L2
  .line 197
    const-string p0, "LanguageUtils"
    const-string p1, "appLocal didn't update."
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    const/4 p0, 0
  .line 198
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    invoke-interface { p2, p0 }, Lcom/blankj/utilcode/util/Utils$Consumer;->accept(Ljava/lang/Object;)V
  :L3
    return-void
.end method

.method private static restart(Z)V
  .registers 2
    if-eqz p0, :L0
  .line 93
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->relaunchApp()V
    goto :L2
  :L0
  .line 95
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getActivityList()Ljava/util/List;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
  .line 96
    invoke-virtual { v0 }, Landroid/app/Activity;->recreate()V
    goto :L1
  :L2
    return-void
.end method

.method private static setLocal(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .registers 2
  .line 313
    invoke-virtual { p0, p1 }, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V
    return-void
.end method

.method private static string2Locale(Ljava/lang/String;)Ljava/util/Locale;
  .registers 4
  .line 263
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->string2LocaleReal(Ljava/lang/String;)Ljava/util/Locale;
    move-result-object v0
    if-nez v0, :L0
  .line 265
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "The string of "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, " is not in the correct format."
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v1, "LanguageUtils"
    invoke-static { v1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 266
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getSpUtils4Utils()Lcom/blankj/utilcode/util/SPUtils;
    move-result-object p0
    const-string v1, "KEY_LOCALE"
    invoke-virtual { p0, v1 }, Lcom/blankj/utilcode/util/SPUtils;->remove(Ljava/lang/String;)V
  :L0
    return-object v0
.end method

.method private static string2LocaleReal(Ljava/lang/String;)Ljava/util/Locale;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  .line 272
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LanguageUtils;->isRightFormatLocalStr(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 277
    const-string v0, "$"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v0
  .line 278
    new-instance v2, Ljava/util/Locale;
    const/4 v3, 0
    invoke-virtual { p0, v3, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v2, v3, p0 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  :L1
    return-object v2
  :L2
    return-object v1
.end method

.method public static updateAppContextLanguage(Ljava/util/Locale;Lcom/blankj/utilcode/util/Utils$Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Locale;",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Ljava/lang/Boolean;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 171
    invoke-static { p0, v0, p1 }, Lcom/blankj/utilcode/util/LanguageUtils;->pollCheckAppContextLocal(Ljava/util/Locale;ILcom/blankj/utilcode/util/Utils$Consumer;)V
    return-void
.end method

.method private static updateConfiguration(Landroid/content/Context;Ljava/util/Locale;)V
  .registers 3
  .line 250
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
  .line 251
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
  .line 252
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/LanguageUtils;->setLocal(Landroid/content/res/Configuration;Ljava/util/Locale;)V
  .line 253
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    return-void
.end method
