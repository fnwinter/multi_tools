.class public final Lcom/ltwoo/estep/AppConfig;
.super Ljava/lang/Object;
.source "AppConfig.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/AppConfig$AppStateEnum;,
    Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;,
    Lcom/ltwoo/estep/AppConfig$WhenMappings;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u00080\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002EFB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010 \u001a\u00020\u000b2\u0006\u0010!\u001a\u00020\u000bR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u000c\u0010\u0003\u001a\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\u00108FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0011\u0010\u0003\u001a\u0004\u0008\u0012\u0010\u0013R\u001a\u0010\u0014\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0015\u0010\u0003\u001a\u0004\u0008\u0016\u0010\u000eR\u001a\u0010\u0017\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0018\u0010\u0003\u001a\u0004\u0008\u0019\u0010\u000eR\u001a\u0010\u001a\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u001b\u0010\u0003\u001a\u0004\u0008\u001c\u0010\u000eR\u001a\u0010\u001d\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u001e\u0010\u0003\u001a\u0004\u0008\u001f\u0010\u000eR\u001a\u0010\"\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008#\u0010\u0003\u001a\u0004\u0008$\u0010\u000eR\u001a\u0010%\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008&\u0010\u0003\u001a\u0004\u0008'\u0010\u000eR\u001a\u0010(\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008)\u0010\u0003\u001a\u0004\u0008*\u0010\u000eR\u001a\u0010+\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008,\u0010\u0003\u001a\u0004\u0008-\u0010\u000eR\u001a\u0010.\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008/\u0010\u0003\u001a\u0004\u00080\u0010\u000eR\u001a\u00101\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u00082\u0010\u0003\u001a\u0004\u00083\u0010\u000eR\u001a\u00104\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u00085\u0010\u0003\u001a\u0004\u00086\u0010\u000eR\u001a\u00107\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u00088\u0010\u0003\u001a\u0004\u00089\u0010\u000eR\u001a\u0010:\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008;\u0010\u0003\u001a\u0004\u0008<\u0010\u000eR\u001a\u0010=\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008>\u0010\u0003\u001a\u0004\u0008?\u0010\u000eR\u001a\u0010@\u001a\u00020A8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008B\u0010\u0003\u001a\u0004\u0008C\u0010D\u00a8\u0006G"
  }
  d2 = {
    "Lcom/ltwoo/estep/AppConfig;",
    "",
    "<init>",
    "()V",
    "sysTime",
    "",
    "getSysTime",
    "()J",
    "setSysTime",
    "(J)V",
    "lang",
    "",
    "getLang$annotations",
    "getLang",
    "()Ljava/lang/String;",
    "Environment",
    "Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;",
    "getEnvironment$annotations",
    "getEnvironment",
    "()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;",
    "BASE_URL",
    "getBASE_URL$annotations",
    "getBASE_URL",
    "BASE_FILE_URL",
    "getBASE_FILE_URL$annotations",
    "getBASE_FILE_URL",
    "NET_APP_KEY",
    "getNET_APP_KEY$annotations",
    "getNET_APP_KEY",
    "NET_APP_SECURITY",
    "getNET_APP_SECURITY$annotations",
    "getNET_APP_SECURITY",
    "createSign",
    "timeStamp",
    "app_version",
    "getApp_version$annotations",
    "getApp_version",
    "term_1_html_url",
    "getTerm_1_html_url$annotations",
    "getTerm_1_html_url",
    "term_2_html_url",
    "getTerm_2_html_url$annotations",
    "getTerm_2_html_url",
    "help_html_url",
    "getHelp_html_url$annotations",
    "getHelp_html_url",
    "manual_html_url",
    "getManual_html_url$annotations",
    "getManual_html_url",
    "updateFilePath",
    "getUpdateFilePath$annotations",
    "getUpdateFilePath",
    "updateApkName",
    "getUpdateApkName$annotations",
    "getUpdateApkName",
    "updateDfuFileName",
    "getUpdateDfuFileName$annotations",
    "getUpdateDfuFileName",
    "updateFDFileName",
    "getUpdateFDFileName$annotations",
    "getUpdateFDFileName",
    "updateShifterFileName",
    "getUpdateShifterFileName$annotations",
    "getUpdateShifterFileName",
    "AppState",
    "Lcom/ltwoo/estep/AppConfig$AppStateEnum;",
    "getAppState$annotations",
    "getAppState",
    "()Lcom/ltwoo/estep/AppConfig$AppStateEnum;",
    "EnvironmentEnum",
    "AppStateEnum",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/AppConfig;

.field private static sysTime:J

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/ltwoo/estep/AppConfig;
    invoke-direct { v0 }, Lcom/ltwoo/estep/AppConfig;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
  .line 19
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sput-wide v0, Lcom/ltwoo/estep/AppConfig;->sysTime:J
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
  .registers 1
  .line 257
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-eqz v0, :L0
  .line 258
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    return-object v0
  :L0
  .line 260
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result v0
    if-nez v0, :L1
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-eqz v0, :L1
  .line 261
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    return-object v0
  :L1
  .line 263
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result v0
    if-eqz v0, :L2
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-nez v0, :L2
  .line 264
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    return-object v0
  :L2
  .line 266
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result v0
    if-nez v0, :L3
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLogin()Z
    move-result v0
    if-nez v0, :L3
  .line 267
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    return-object v0
  :L3
  .line 269
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    return-object v0
.end method

.method public static synthetic getAppState$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getApp_version()Ljava/lang/String;
  .registers 3
  .line 188
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->getAppVersionName()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "v"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getApp_version$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getBASE_FILE_URL()Ljava/lang/String;
  .registers 2
  .line 74
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->ordinal()I
    move-result v0
    aget v0, v1, v0
  .line 75
    const-string v0, "http://oss.ltwoo-app.top/"
    return-object v0
.end method

.method public static synthetic getBASE_FILE_URL$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getBASE_URL()Ljava/lang/String;
  .registers 2
  .line 64
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->ordinal()I
    move-result v0
    aget v0, v1, v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 65
    const-string v0, "http://et-api.ltwoo-app.top/ltwoo-et/api/"
    return-object v0
  :L0
  .line 67
    const-string v0, "https://ltwoo-app.top/ltwoo-et/api/"
    return-object v0
.end method

.method public static synthetic getBASE_URL$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
  .registers 3
  .line 53
    const-string v0, "google"
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const v2, -1240244679
    if-eq v1, v2, :L3
    const v2, 111277
    if-eq v1, v2, :L2
    const v2, 115560
    if-eq v1, v2, :L0
    goto :L4
  :L0
    const-string/jumbo v1, "uat"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    goto :L4
  :L1
  .line 56
    sget-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    return-object v0
  :L2
  .line 53
    const-string v1, "pro"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  .line 54
    sget-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->RELEASE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    return-object v0
  :L3
  .line 53
    invoke-virtual { v0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
  :L4
  .line 57
    sget-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    return-object v0
  :L5
  .line 55
    sget-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->GOOGLE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    return-object v0
.end method

.method public static synthetic getEnvironment$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getHelp_html_url()Ljava/lang/String;
  .registers 3
  .line 206
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getLang()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "http://oss.ltwoo-app.top/html/"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/help.html"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getHelp_html_url$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getLang()Ljava/lang/String;
  .registers 5
  .line 30
    const-string v0, "language"
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v2
    const-string v3, "SP_LANGUAGE"
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "EN"
    if-eqz v1, :L5
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v3
    const/16 v4, 3246
    if-eq v3, v4, :L3
    const/16 v4, 3886
    if-eq v3, v4, :L0
    goto :L5
  :L0
    const-string/jumbo v3, "zh"
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    goto :L5
  :L1
  .line 32
    invoke-static { v0 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v1
    const-string v3, "SP_COUNTRY"
    invoke-virtual { v0, v3, v1 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "CN"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    return-object v1
  :L2
    return-object v2
  :L3
  .line 30
    const-string v0, "es"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
    goto :L5
  :L4
  .line 39
    const-string v0, "ES"
    return-object v0
  :L5
    return-object v2
.end method

.method public static synthetic getLang$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getManual_html_url()Ljava/lang/String;
  .registers 4
  .line 215
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getLang()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "http://oss.ltwoo-app.top/html/"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "/"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/manual.html"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getManual_html_url$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getNET_APP_KEY()Ljava/lang/String;
  .registers 2
  .line 120
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->ordinal()I
    move-result v0
    aget v0, v1, v0
  .line 121
    const-string v0, "ec84de53121b0fb7039bb183d7ee9653"
    return-object v0
.end method

.method public static synthetic getNET_APP_KEY$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getNET_APP_SECURITY()Ljava/lang/String;
  .registers 2
  .line 168
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->ordinal()I
    move-result v0
    aget v0, v1, v0
  .line 169
    const-string v0, "4c99b940814025f6d4c8b8ac39eafdd4"
    return-object v0
.end method

.method public static synthetic getNET_APP_SECURITY$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getTerm_1_html_url()Ljava/lang/String;
  .registers 3
  .line 194
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getLang()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "http://oss.ltwoo-app.top/html/"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/userAgreement.html"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getTerm_1_html_url$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getTerm_2_html_url()Ljava/lang/String;
  .registers 3
  .line 200
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getLang()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "http://oss.ltwoo-app.top/html/"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/privacy.html"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getTerm_2_html_url$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getUpdateApkName()Ljava/lang/String;
  .registers 1
  .line 226
    const-string/jumbo v0, "updateAppFile.apk"
    return-object v0
.end method

.method public static synthetic getUpdateApkName$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getUpdateDfuFileName()Ljava/lang/String;
  .registers 1
  .line 232
    const-string/jumbo v0, "updateFile.zip"
    return-object v0
.end method

.method public static synthetic getUpdateDfuFileName$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getUpdateFDFileName()Ljava/lang/String;
  .registers 1
  .line 239
    const-string/jumbo v0, "updateFDFile.bin"
    return-object v0
.end method

.method public static synthetic getUpdateFDFileName$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getUpdateFilePath()Ljava/lang/String;
  .registers 2
  .line 221
    invoke-static { }, Lcom/blankj/utilcode/util/PathUtils;->getInternalAppCachePath()Ljava/lang/String;
    move-result-object v0
    const-string v1, "getInternalAppCachePath(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object v0
.end method

.method public static synthetic getUpdateFilePath$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getUpdateShifterFileName()Ljava/lang/String;
  .registers 1
  .line 245
    const-string/jumbo v0, "updateShifterFile.bin"
    return-object v0
.end method

.method public static synthetic getUpdateShifterFileName$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final createSign(Ljava/lang/String;)Ljava/lang/String;
  .registers 6
    const-string/jumbo v0, "timeStamp"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 178
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getApp_version()Ljava/lang/String;
    move-result-object v0
  .line 179
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getNET_APP_KEY()Ljava/lang/String;
    move-result-object v1
  .line 180
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getNET_APP_SECURITY()Ljava/lang/String;
    move-result-object v2
  .line 181
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 182
    invoke-static { p1 }, Lcom/blankj/utilcode/util/EncryptUtils;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "encryptMD5ToString(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    const-string v1, "getDefault(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "toLowerCase(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public final getSysTime()J
  .registers 3
  .line 19
    sget-wide v0, Lcom/ltwoo/estep/AppConfig;->sysTime:J
    return-wide v0
.end method

.method public final setSysTime(J)V
  .registers 3
  .line 19
    sput-wide p1, Lcom/ltwoo/estep/AppConfig;->sysTime:J
    return-void
.end method
