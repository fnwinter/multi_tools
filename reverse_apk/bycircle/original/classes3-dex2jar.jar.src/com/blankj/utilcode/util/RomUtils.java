package com.blankj.utilcode.util;

import android.os.Build;
import android.os.Environment;
import android.text.TextUtils;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.Properties;

public final class RomUtils {
  private static final String[] ROM_360;
  
  private static final String[] ROM_COOLPAD;
  
  private static final String[] ROM_GIONEE;
  
  private static final String[] ROM_GOOGLE;
  
  private static final String[] ROM_HTC;
  
  private static final String[] ROM_HUAWEI = new String[] { "huawei" };
  
  private static final String[] ROM_LEECO;
  
  private static final String[] ROM_LENOVO;
  
  private static final String[] ROM_LG;
  
  private static final String[] ROM_MEIZU;
  
  private static final String[] ROM_MOTOROLA;
  
  private static final String[] ROM_NUBIA;
  
  private static final String[] ROM_ONEPLUS;
  
  private static final String[] ROM_OPPO;
  
  private static final String[] ROM_SAMSUNG;
  
  private static final String[] ROM_SMARTISAN;
  
  private static final String[] ROM_SONY;
  
  private static final String[] ROM_VIVO = new String[] { "vivo" };
  
  private static final String[] ROM_XIAOMI = new String[] { "xiaomi" };
  
  private static final String[] ROM_ZTE;
  
  private static final String UNKNOWN = "unknown";
  
  private static final String VERSION_PROPERTY_360 = "ro.build.uiversion";
  
  private static final String VERSION_PROPERTY_HUAWEI = "ro.build.version.emui";
  
  private static final String VERSION_PROPERTY_LEECO = "ro.letv.release.version";
  
  private static final String VERSION_PROPERTY_NUBIA = "ro.build.rom.id";
  
  private static final String VERSION_PROPERTY_ONEPLUS = "ro.rom.version";
  
  private static final String VERSION_PROPERTY_OPPO = "ro.build.version.opporom";
  
  private static final String VERSION_PROPERTY_VIVO = "ro.vivo.os.build.display.id";
  
  private static final String VERSION_PROPERTY_XIAOMI = "ro.build.version.incremental";
  
  private static final String VERSION_PROPERTY_ZTE = "ro.build.MiFavor_version";
  
  private static RomInfo bean;
  
  static {
    ROM_OPPO = new String[] { "oppo" };
    ROM_LEECO = new String[] { "leeco", "letv" };
    ROM_360 = new String[] { "360", "qiku" };
    ROM_ZTE = new String[] { "zte" };
    ROM_ONEPLUS = new String[] { "oneplus" };
    ROM_NUBIA = new String[] { "nubia" };
    ROM_COOLPAD = new String[] { "coolpad", "yulong" };
    ROM_LG = new String[] { "lg", "lge" };
    ROM_GOOGLE = new String[] { "google" };
    ROM_SAMSUNG = new String[] { "samsung" };
    ROM_MEIZU = new String[] { "meizu" };
    ROM_LENOVO = new String[] { "lenovo" };
    ROM_SMARTISAN = new String[] { "smartisan", "deltainno" };
    ROM_HTC = new String[] { "htc" };
    ROM_SONY = new String[] { "sony" };
    ROM_GIONEE = new String[] { "gionee", "amigo" };
    ROM_MOTOROLA = new String[] { "motorola" };
    bean = null;
  }
  
  private RomUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static String getBrand() {
    try {
      String str = Build.BRAND;
      if (!TextUtils.isEmpty(str))
        return str.toLowerCase(); 
    } finally {
      Exception exception;
    } 
    return "unknown";
  }
  
  private static String getManufacturer() {
    try {
      String str = Build.MANUFACTURER;
      if (!TextUtils.isEmpty(str))
        return str.toLowerCase(); 
    } finally {
      Exception exception;
    } 
    return "unknown";
  }
  
  public static RomInfo getRomInfo() {
    String[] arrayOfString1;
    RomInfo romInfo = bean;
    if (romInfo != null)
      return romInfo; 
    bean = new RomInfo();
    String str2 = getBrand();
    String str1 = getManufacturer();
    String[] arrayOfString2 = ROM_HUAWEI;
    if (isRightRom(str2, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      str1 = getRomVersion("ro.build.version.emui");
      arrayOfString1 = str1.split("_");
      if (arrayOfString1.length > 1) {
        RomInfo.access$102(bean, arrayOfString1[1]);
      } else {
        RomInfo.access$102(bean, str1);
      } 
      return bean;
    } 
    arrayOfString2 = ROM_VIVO;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.vivo.os.build.display.id"));
      return bean;
    } 
    arrayOfString2 = ROM_XIAOMI;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.build.version.incremental"));
      return bean;
    } 
    arrayOfString2 = ROM_OPPO;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.build.version.opporom"));
      return bean;
    } 
    arrayOfString2 = ROM_LEECO;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.letv.release.version"));
      return bean;
    } 
    arrayOfString2 = ROM_360;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.build.uiversion"));
      return bean;
    } 
    arrayOfString2 = ROM_ZTE;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.build.MiFavor_version"));
      return bean;
    } 
    arrayOfString2 = ROM_ONEPLUS;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.rom.version"));
      return bean;
    } 
    arrayOfString2 = ROM_NUBIA;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
      RomInfo.access$102(bean, getRomVersion("ro.build.rom.id"));
      return bean;
    } 
    arrayOfString2 = ROM_COOLPAD;
    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
      RomInfo.access$002(bean, arrayOfString2[0]);
    } else {
      arrayOfString2 = ROM_LG;
      if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
        RomInfo.access$002(bean, arrayOfString2[0]);
      } else {
        arrayOfString2 = ROM_GOOGLE;
        if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
          RomInfo.access$002(bean, arrayOfString2[0]);
        } else {
          arrayOfString2 = ROM_SAMSUNG;
          if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
            RomInfo.access$002(bean, arrayOfString2[0]);
          } else {
            arrayOfString2 = ROM_MEIZU;
            if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
              RomInfo.access$002(bean, arrayOfString2[0]);
            } else {
              arrayOfString2 = ROM_LENOVO;
              if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
                RomInfo.access$002(bean, arrayOfString2[0]);
              } else {
                arrayOfString2 = ROM_SMARTISAN;
                if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
                  RomInfo.access$002(bean, arrayOfString2[0]);
                } else {
                  arrayOfString2 = ROM_HTC;
                  if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
                    RomInfo.access$002(bean, arrayOfString2[0]);
                  } else {
                    arrayOfString2 = ROM_SONY;
                    if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
                      RomInfo.access$002(bean, arrayOfString2[0]);
                    } else {
                      arrayOfString2 = ROM_GIONEE;
                      if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
                        RomInfo.access$002(bean, arrayOfString2[0]);
                      } else {
                        arrayOfString2 = ROM_MOTOROLA;
                        if (isRightRom((String)arrayOfString1, str1, arrayOfString2)) {
                          RomInfo.access$002(bean, arrayOfString2[0]);
                        } else {
                          RomInfo.access$002(bean, str1);
                        } 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    RomInfo.access$102(bean, getRomVersion(""));
    return bean;
  }
  
  private static String getRomVersion(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   4: ifne -> 15
    //   7: aload_0
    //   8: invokestatic getSystemProperty : (Ljava/lang/String;)Ljava/lang/String;
    //   11: astore_0
    //   12: goto -> 18
    //   15: ldc ''
    //   17: astore_0
    //   18: aload_0
    //   19: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   22: ifne -> 36
    //   25: aload_0
    //   26: astore_1
    //   27: aload_0
    //   28: ldc 'unknown'
    //   30: invokevirtual equals : (Ljava/lang/Object;)Z
    //   33: ifeq -> 54
    //   36: getstatic android/os/Build.DISPLAY : Ljava/lang/String;
    //   39: astore_2
    //   40: aload_0
    //   41: astore_1
    //   42: aload_2
    //   43: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   46: ifne -> 54
    //   49: aload_2
    //   50: invokevirtual toLowerCase : ()Ljava/lang/String;
    //   53: astore_1
    //   54: aload_1
    //   55: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   58: ifeq -> 64
    //   61: ldc 'unknown'
    //   63: areturn
    //   64: aload_1
    //   65: areturn
    //   66: astore_1
    //   67: aload_0
    //   68: astore_1
    //   69: goto -> 54
    // Exception table:
    //   from	to	target	type
    //   36	40	66	finally
    //   42	54	66	finally
  }
  
  private static String getSystemProperty(String paramString) {
    String str = getSystemPropertyByShell(paramString);
    if (!TextUtils.isEmpty(str))
      return str; 
    str = getSystemPropertyByStream(paramString);
    return !TextUtils.isEmpty(str) ? str : ((Build.VERSION.SDK_INT < 28) ? getSystemPropertyByReflect(paramString) : str);
  }
  
  private static String getSystemPropertyByReflect(String paramString) {
    try {
      Class<?> clazz = Class.forName("android.os.SystemProperties");
      return (String)clazz.getMethod("get", new Class[] { String.class, String.class }).invoke(clazz, new Object[] { paramString, "" });
    } catch (Exception exception) {
      return "";
    } 
  }
  
  private static String getSystemPropertyByShell(String paramString) {
    String str = null;
    IOException iOException = null;
    try {
      Runtime runtime = Runtime.getRuntime();
      StringBuilder stringBuilder = new StringBuilder();
      this("getprop ");
      Process process = runtime.exec(stringBuilder.append(paramString).toString());
      BufferedReader bufferedReader = new BufferedReader();
      InputStreamReader inputStreamReader = new InputStreamReader();
      this(process.getInputStream());
      this(inputStreamReader, 1024);
    } catch (IOException iOException1) {
    
    } finally {
      if (iOException != null)
        try {
          iOException.close();
        } catch (IOException iOException1) {} 
    } 
    if (paramString != null)
      paramString.close(); 
    return "";
  }
  
  private static String getSystemPropertyByStream(String paramString) {
    try {
      Properties properties = new Properties();
      this();
      FileInputStream fileInputStream = new FileInputStream();
      File file = new File();
      this(Environment.getRootDirectory(), "build.prop");
      this(file);
      properties.load(fileInputStream);
      return properties.getProperty(paramString, "");
    } catch (Exception exception) {
      return "";
    } 
  }
  
  public static boolean is360() {
    return ROM_360[0].equals((getRomInfo()).name);
  }
  
  public static boolean isCoolpad() {
    return ROM_COOLPAD[0].equals((getRomInfo()).name);
  }
  
  public static boolean isGionee() {
    return ROM_GIONEE[0].equals((getRomInfo()).name);
  }
  
  public static boolean isGoogle() {
    return ROM_GOOGLE[0].equals((getRomInfo()).name);
  }
  
  public static boolean isHtc() {
    return ROM_HTC[0].equals((getRomInfo()).name);
  }
  
  public static boolean isHuawei() {
    return ROM_HUAWEI[0].equals((getRomInfo()).name);
  }
  
  public static boolean isLeeco() {
    return ROM_LEECO[0].equals((getRomInfo()).name);
  }
  
  public static boolean isLenovo() {
    return ROM_LENOVO[0].equals((getRomInfo()).name);
  }
  
  public static boolean isLg() {
    return ROM_LG[0].equals((getRomInfo()).name);
  }
  
  public static boolean isMeizu() {
    return ROM_MEIZU[0].equals((getRomInfo()).name);
  }
  
  public static boolean isMotorola() {
    return ROM_MOTOROLA[0].equals((getRomInfo()).name);
  }
  
  public static boolean isNubia() {
    return ROM_NUBIA[0].equals((getRomInfo()).name);
  }
  
  public static boolean isOneplus() {
    return ROM_ONEPLUS[0].equals((getRomInfo()).name);
  }
  
  public static boolean isOppo() {
    return ROM_OPPO[0].equals((getRomInfo()).name);
  }
  
  private static boolean isRightRom(String paramString1, String paramString2, String... paramVarArgs) {
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      String str = paramVarArgs[b];
      if (paramString1.contains(str) || paramString2.contains(str))
        return true; 
    } 
    return false;
  }
  
  public static boolean isSamsung() {
    return ROM_SAMSUNG[0].equals((getRomInfo()).name);
  }
  
  public static boolean isSmartisan() {
    return ROM_SMARTISAN[0].equals((getRomInfo()).name);
  }
  
  public static boolean isSony() {
    return ROM_SONY[0].equals((getRomInfo()).name);
  }
  
  public static boolean isVivo() {
    return ROM_VIVO[0].equals((getRomInfo()).name);
  }
  
  public static boolean isXiaomi() {
    return ROM_XIAOMI[0].equals((getRomInfo()).name);
  }
  
  public static boolean isZte() {
    return ROM_ZTE[0].equals((getRomInfo()).name);
  }
  
  public static class RomInfo {
    private String name;
    
    private String version;
    
    public String getName() {
      return this.name;
    }
    
    public String getVersion() {
      return this.version;
    }
    
    public String toString() {
      return "RomInfo{name=" + this.name + ", version=" + this.version + "}";
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\RomUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */