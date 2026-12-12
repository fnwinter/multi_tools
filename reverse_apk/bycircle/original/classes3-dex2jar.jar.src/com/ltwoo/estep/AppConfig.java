package com.ltwoo.estep;

import com.blankj.utilcode.util.AppUtils;
import com.blankj.utilcode.util.EncryptUtils;
import com.blankj.utilcode.util.NetworkUtils;
import com.blankj.utilcode.util.PathUtils;
import com.hjq.language.MultiLanguages;
import com.ltwoo.estep.ble.BleTool;
import com.ltwoo.estep.ble.DeviceType;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000,\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\t\n\002\b\005\n\002\020\016\n\002\b\004\n\002\030\002\n\002\b0\n\002\030\002\n\002\b\006\bÆ\002\030\0002\0020\001:\002EFB\t\b\002¢\006\004\b\002\020\003J\016\020 \032\0020\0132\006\020!\032\0020\013R\032\020\004\032\0020\005X\016¢\006\016\n\000\032\004\b\006\020\007\"\004\b\b\020\tR\032\020\n\032\0020\0138FX\004¢\006\f\022\004\b\f\020\003\032\004\b\r\020\016R\032\020\017\032\0020\0208FX\004¢\006\f\022\004\b\021\020\003\032\004\b\022\020\023R\032\020\024\032\0020\0138FX\004¢\006\f\022\004\b\025\020\003\032\004\b\026\020\016R\032\020\027\032\0020\0138FX\004¢\006\f\022\004\b\030\020\003\032\004\b\031\020\016R\032\020\032\032\0020\0138FX\004¢\006\f\022\004\b\033\020\003\032\004\b\034\020\016R\032\020\035\032\0020\0138FX\004¢\006\f\022\004\b\036\020\003\032\004\b\037\020\016R\032\020\"\032\0020\0138FX\004¢\006\f\022\004\b#\020\003\032\004\b$\020\016R\032\020%\032\0020\0138FX\004¢\006\f\022\004\b&\020\003\032\004\b'\020\016R\032\020(\032\0020\0138FX\004¢\006\f\022\004\b)\020\003\032\004\b*\020\016R\032\020+\032\0020\0138FX\004¢\006\f\022\004\b,\020\003\032\004\b-\020\016R\032\020.\032\0020\0138FX\004¢\006\f\022\004\b/\020\003\032\004\b0\020\016R\032\0201\032\0020\0138FX\004¢\006\f\022\004\b2\020\003\032\004\b3\020\016R\032\0204\032\0020\0138FX\004¢\006\f\022\004\b5\020\003\032\004\b6\020\016R\032\0207\032\0020\0138FX\004¢\006\f\022\004\b8\020\003\032\004\b9\020\016R\032\020:\032\0020\0138FX\004¢\006\f\022\004\b;\020\003\032\004\b<\020\016R\032\020=\032\0020\0138FX\004¢\006\f\022\004\b>\020\003\032\004\b?\020\016R\032\020@\032\0020A8FX\004¢\006\f\022\004\bB\020\003\032\004\bC\020D¨\006G"}, d2 = {"Lcom/ltwoo/estep/AppConfig;", "", "<init>", "()V", "sysTime", "", "getSysTime", "()J", "setSysTime", "(J)V", "lang", "", "getLang$annotations", "getLang", "()Ljava/lang/String;", "Environment", "Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;", "getEnvironment$annotations", "getEnvironment", "()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;", "BASE_URL", "getBASE_URL$annotations", "getBASE_URL", "BASE_FILE_URL", "getBASE_FILE_URL$annotations", "getBASE_FILE_URL", "NET_APP_KEY", "getNET_APP_KEY$annotations", "getNET_APP_KEY", "NET_APP_SECURITY", "getNET_APP_SECURITY$annotations", "getNET_APP_SECURITY", "createSign", "timeStamp", "app_version", "getApp_version$annotations", "getApp_version", "term_1_html_url", "getTerm_1_html_url$annotations", "getTerm_1_html_url", "term_2_html_url", "getTerm_2_html_url$annotations", "getTerm_2_html_url", "help_html_url", "getHelp_html_url$annotations", "getHelp_html_url", "manual_html_url", "getManual_html_url$annotations", "getManual_html_url", "updateFilePath", "getUpdateFilePath$annotations", "getUpdateFilePath", "updateApkName", "getUpdateApkName$annotations", "getUpdateApkName", "updateDfuFileName", "getUpdateDfuFileName$annotations", "getUpdateDfuFileName", "updateFDFileName", "getUpdateFDFileName$annotations", "getUpdateFDFileName", "updateShifterFileName", "getUpdateShifterFileName$annotations", "getUpdateShifterFileName", "AppState", "Lcom/ltwoo/estep/AppConfig$AppStateEnum;", "getAppState$annotations", "getAppState", "()Lcom/ltwoo/estep/AppConfig$AppStateEnum;", "EnvironmentEnum", "AppStateEnum", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class AppConfig {
  public static final AppConfig INSTANCE = new AppConfig();
  
  private static long sysTime = System.currentTimeMillis();
  
  public static final AppStateEnum getAppState() {
    return (NetworkUtils.isConnected() && ExtensionsKt.isLogin()) ? AppStateEnum.ONLINE_LOGIN : ((!NetworkUtils.isConnected() && ExtensionsKt.isLogin()) ? AppStateEnum.OFFLINE_LOGIN : ((NetworkUtils.isConnected() && !ExtensionsKt.isLogin()) ? AppStateEnum.ONLINE_NOT_LOGIN : ((!NetworkUtils.isConnected() && !ExtensionsKt.isLogin()) ? AppStateEnum.OFFLINE_NOT_LOGIN : AppStateEnum.ONLINE_NOT_LOGIN)));
  }
  
  public static final String getApp_version() {
    String str = AppUtils.getAppVersionName();
    return "v" + str;
  }
  
  public static final String getBASE_FILE_URL() {
    EnvironmentEnum environmentEnum = getEnvironment();
    int i = WhenMappings.$EnumSwitchMapping$0[environmentEnum.ordinal()];
    return "http://oss.ltwoo-app.top/";
  }
  
  public static final String getBASE_URL() {
    String str;
    EnvironmentEnum environmentEnum = getEnvironment();
    if (WhenMappings.$EnumSwitchMapping$0[environmentEnum.ordinal()] == 1) {
      str = "http://et-api.ltwoo-app.top/ltwoo-et/api/";
    } else {
      str = "https://ltwoo-app.top/ltwoo-et/api/";
    } 
    return str;
  }
  
  public static final EnvironmentEnum getEnvironment() {
    // Byte code:
    //   0: ldc 'google'
    //   2: invokevirtual hashCode : ()I
    //   5: istore_0
    //   6: iload_0
    //   7: ldc -1240244679
    //   9: if_icmpeq -> 64
    //   12: iload_0
    //   13: ldc 111277
    //   15: if_icmpeq -> 47
    //   18: iload_0
    //   19: ldc 115560
    //   21: if_icmpeq -> 27
    //   24: goto -> 74
    //   27: ldc 'google'
    //   29: ldc 'uat'
    //   31: invokevirtual equals : (Ljava/lang/Object;)Z
    //   34: ifne -> 40
    //   37: goto -> 74
    //   40: getstatic com/ltwoo/estep/AppConfig$EnvironmentEnum.DEBUG : Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    //   43: astore_1
    //   44: goto -> 85
    //   47: ldc 'google'
    //   49: ldc 'pro'
    //   51: invokevirtual equals : (Ljava/lang/Object;)Z
    //   54: ifeq -> 74
    //   57: getstatic com/ltwoo/estep/AppConfig$EnvironmentEnum.RELEASE : Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    //   60: astore_1
    //   61: goto -> 85
    //   64: ldc 'google'
    //   66: ldc 'google'
    //   68: invokevirtual equals : (Ljava/lang/Object;)Z
    //   71: ifne -> 81
    //   74: getstatic com/ltwoo/estep/AppConfig$EnvironmentEnum.DEBUG : Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    //   77: astore_1
    //   78: goto -> 85
    //   81: getstatic com/ltwoo/estep/AppConfig$EnvironmentEnum.GOOGLE : Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    //   84: astore_1
    //   85: aload_1
    //   86: areturn
  }
  
  public static final String getHelp_html_url() {
    String str = getLang();
    return "http://oss.ltwoo-app.top/html/" + str + "/help.html";
  }
  
  public static final String getLang() {
    String str3 = MMKV.mmkvWithID("language").getString("SP_LANGUAGE", MultiLanguages.getSystemLanguage().getLanguage());
    String str2 = "EN";
    String str1 = str2;
    if (str3 != null) {
      int i = str3.hashCode();
      if (i != 3246) {
        if (i != 3886) {
          str1 = str2;
        } else if (!str3.equals("zh")) {
          str1 = str2;
        } else {
          str1 = str2;
          if (Intrinsics.areEqual(MMKV.mmkvWithID("language").getString("SP_COUNTRY", MultiLanguages.getSystemLanguage().getCountry()), "CN"))
            str1 = "CN"; 
        } 
      } else if (!str3.equals("es")) {
        str1 = str2;
      } else {
        str1 = "ES";
      } 
    } 
    return str1;
  }
  
  public static final String getManual_html_url() {
    String str1 = getLang();
    DeviceType deviceType = BleTool.INSTANCE.getDeviceType();
    Intrinsics.checkNotNull(deviceType);
    String str2 = deviceType.getTypeName();
    return "http://oss.ltwoo-app.top/html/" + str1 + "/" + str2 + "/manual.html";
  }
  
  public static final String getNET_APP_KEY() {
    EnvironmentEnum environmentEnum = getEnvironment();
    int i = WhenMappings.$EnumSwitchMapping$0[environmentEnum.ordinal()];
    return "ec84de53121b0fb7039bb183d7ee9653";
  }
  
  public static final String getNET_APP_SECURITY() {
    EnvironmentEnum environmentEnum = getEnvironment();
    int i = WhenMappings.$EnumSwitchMapping$0[environmentEnum.ordinal()];
    return "4c99b940814025f6d4c8b8ac39eafdd4";
  }
  
  public static final String getTerm_1_html_url() {
    String str = getLang();
    return "http://oss.ltwoo-app.top/html/" + str + "/userAgreement.html";
  }
  
  public static final String getTerm_2_html_url() {
    String str = getLang();
    return "http://oss.ltwoo-app.top/html/" + str + "/privacy.html";
  }
  
  public static final String getUpdateApkName() {
    return "updateAppFile.apk";
  }
  
  public static final String getUpdateDfuFileName() {
    return "updateFile.zip";
  }
  
  public static final String getUpdateFDFileName() {
    return "updateFDFile.bin";
  }
  
  public static final String getUpdateFilePath() {
    String str = PathUtils.getInternalAppCachePath();
    Intrinsics.checkNotNullExpressionValue(str, "getInternalAppCachePath(...)");
    return str;
  }
  
  public static final String getUpdateShifterFileName() {
    return "updateShifterFile.bin";
  }
  
  public final String createSign(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "timeStamp");
    String str1 = getApp_version();
    String str2 = getNET_APP_KEY();
    String str3 = getNET_APP_SECURITY();
    paramString = EncryptUtils.encryptMD5ToString(str1 + str2 + str3 + paramString);
    Intrinsics.checkNotNullExpressionValue(paramString, "encryptMD5ToString(...)");
    Locale locale = Locale.getDefault();
    Intrinsics.checkNotNullExpressionValue(locale, "getDefault(...)");
    paramString = paramString.toLowerCase(locale);
    Intrinsics.checkNotNullExpressionValue(paramString, "toLowerCase(...)");
    return paramString;
  }
  
  public final long getSysTime() {
    return sysTime;
  }
  
  public final void setSysTime(long paramLong) {
    sysTime = paramLong;
  }
  
  @Metadata(d1 = {"\000\f\n\002\030\002\n\002\020\020\n\002\b\007\b\002\030\0002\b\022\004\022\0020\0000\001B\t\b\002¢\006\004\b\002\020\003j\002\b\004j\002\b\005j\002\b\006j\002\b\007¨\006\b"}, d2 = {"Lcom/ltwoo/estep/AppConfig$AppStateEnum;", "", "<init>", "(Ljava/lang/String;I)V", "ONLINE_LOGIN", "ONLINE_NOT_LOGIN", "OFFLINE_LOGIN", "OFFLINE_NOT_LOGIN", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public enum AppStateEnum {
    OFFLINE_LOGIN, OFFLINE_NOT_LOGIN, ONLINE_LOGIN, ONLINE_NOT_LOGIN;
    
    private static final EnumEntries $ENTRIES;
    
    private static final AppStateEnum[] $VALUES;
    
    static {
      AppStateEnum[] arrayOfAppStateEnum = $values();
      $VALUES = arrayOfAppStateEnum;
      $ENTRIES = EnumEntriesKt.enumEntries((Enum[])arrayOfAppStateEnum);
    }
    
    public static EnumEntries<AppStateEnum> getEntries() {
      return $ENTRIES;
    }
  }
  
  @Metadata(d1 = {"\000\f\n\002\030\002\n\002\020\020\n\002\b\006\b\002\030\0002\b\022\004\022\0020\0000\001B\t\b\002¢\006\004\b\002\020\003j\002\b\004j\002\b\005j\002\b\006¨\006\007"}, d2 = {"Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;", "", "<init>", "(Ljava/lang/String;I)V", "RELEASE", "GOOGLE", "DEBUG", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public enum EnvironmentEnum {
    RELEASE, DEBUG, GOOGLE;
    
    private static final EnumEntries $ENTRIES;
    
    private static final EnvironmentEnum[] $VALUES;
    
    static {
      DEBUG = new EnvironmentEnum("DEBUG", 2);
      EnvironmentEnum[] arrayOfEnvironmentEnum = $values();
      $VALUES = arrayOfEnvironmentEnum;
      $ENTRIES = EnumEntriesKt.enumEntries((Enum[])arrayOfEnvironmentEnum);
    }
    
    public static EnumEntries<EnvironmentEnum> getEntries() {
      return $ENTRIES;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\AppConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */