package com.blankj.utilcode.util;

import android.content.ClipData;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import androidx.collection.SimpleArrayMap;
import java.io.File;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.Formatter;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public final class LogUtils {
  public static final int A = 7;
  
  private static final String ARGS = "args";
  
  private static final String BOTTOM_BORDER = "└────────────────────────────────────────────────────────────────────────────────────────────────────────────────";
  
  private static final String BOTTOM_CORNER = "└";
  
  private static final Config CONFIG;
  
  public static final int D = 3;
  
  public static final int E = 6;
  
  private static final ExecutorService EXECUTOR;
  
  private static final int FILE = 16;
  
  private static final String FILE_SEP;
  
  public static final int I = 4;
  
  private static final SimpleArrayMap<Class, IFormatter> I_FORMATTER_MAP;
  
  private static final int JSON = 32;
  
  private static final String LEFT_BORDER = "│ ";
  
  private static final String LINE_SEP;
  
  private static final int MAX_LEN = 1100;
  
  private static final String MIDDLE_BORDER = "├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  private static final String MIDDLE_CORNER = "├";
  
  private static final String MIDDLE_DIVIDER = "┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄";
  
  private static final String NOTHING = "log nothing";
  
  private static final String NULL = "null";
  
  private static final String PLACEHOLDER = " ";
  
  private static final String SIDE_DIVIDER = "────────────────────────────────────────────────────────";
  
  private static final char[] T = new char[] { 'V', 'D', 'I', 'W', 'E', 'A' };
  
  private static final String TOP_BORDER = "┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────";
  
  private static final String TOP_CORNER = "┌";
  
  public static final int V = 2;
  
  public static final int W = 5;
  
  private static final int XML = 48;
  
  private static SimpleDateFormat simpleDateFormat;
  
  static {
    FILE_SEP = System.getProperty("file.separator");
    LINE_SEP = System.getProperty("line.separator");
    CONFIG = new Config();
    EXECUTOR = Executors.newSingleThreadExecutor();
    I_FORMATTER_MAP = new SimpleArrayMap();
  }
  
  private LogUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void a(Object... paramVarArgs) {
    log(7, CONFIG.getGlobalTag(), paramVarArgs);
  }
  
  public static void aTag(String paramString, Object... paramVarArgs) {
    log(7, paramString, paramVarArgs);
  }
  
  private static boolean createOrExistsFile(String paramString1, String paramString2) {
    File file = new File(paramString1);
    if (file.exists())
      return file.isFile(); 
    if (!UtilsBridge.createOrExistsDir(file.getParentFile()))
      return false; 
    try {
      deleteDueLogs(paramString1, paramString2);
      boolean bool = file.createNewFile();
      if (bool)
        printDeviceInfo(paramString1, paramString2); 
      return bool;
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return false;
    } 
  }
  
  public static void d(Object... paramVarArgs) {
    log(3, CONFIG.getGlobalTag(), paramVarArgs);
  }
  
  public static void dTag(String paramString, Object... paramVarArgs) {
    log(3, paramString, paramVarArgs);
  }
  
  private static void deleteDueLogs(String paramString1, String paramString2) {
    Config config = CONFIG;
    if (config.getSaveDays() <= 0)
      return; 
    File[] arrayOfFile = (new File(paramString1)).getParentFile().listFiles(new FilenameFilter() {
          public boolean accept(File param1File, String param1String) {
            return LogUtils.isMatchLogFileName(param1String);
          }
        });
    if (arrayOfFile != null && arrayOfFile.length > 0) {
      SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy_MM_dd", Locale.getDefault());
      try {
        long l1 = simpleDateFormat.parse(paramString2).getTime();
        long l2 = config.getSaveDays();
        int i = arrayOfFile.length;
        for (byte b = 0; b < i; b++) {
          File file = arrayOfFile[b];
          String str = file.getName();
          str.length();
          if (simpleDateFormat.parse(findDate(str)).getTime() <= l1 - l2 * 86400000L) {
            ExecutorService executorService = EXECUTOR;
            Runnable runnable = new Runnable() {
                final File val$aFile;
                
                public void run() {
                  if (!aFile.delete())
                    Log.e("LogUtils", "delete " + aFile + " failed!"); 
                }
              };
            super(file);
            executorService.execute(runnable);
          } 
        } 
      } catch (ParseException parseException) {
        parseException.printStackTrace();
      } 
    } 
  }
  
  public static void e(Object... paramVarArgs) {
    log(6, CONFIG.getGlobalTag(), paramVarArgs);
  }
  
  public static void eTag(String paramString, Object... paramVarArgs) {
    log(6, paramString, paramVarArgs);
  }
  
  public static void file(int paramInt, Object paramObject) {
    log(paramInt | 0x10, CONFIG.getGlobalTag(), new Object[] { paramObject });
  }
  
  public static void file(int paramInt, String paramString, Object paramObject) {
    log(paramInt | 0x10, paramString, new Object[] { paramObject });
  }
  
  public static void file(Object paramObject) {
    log(19, CONFIG.getGlobalTag(), new Object[] { paramObject });
  }
  
  public static void file(String paramString, Object paramObject) {
    log(19, paramString, new Object[] { paramObject });
  }
  
  private static String findDate(String paramString) {
    Matcher matcher = Pattern.compile("[0-9]{4}_[0-9]{2}_[0-9]{2}").matcher(paramString);
    return matcher.find() ? matcher.group() : "";
  }
  
  private static String formatObject(int paramInt, Object paramObject) {
    return (paramObject == null) ? "null" : ((paramInt == 32) ? LogFormatter.object2String(paramObject, 32) : ((paramInt == 48) ? LogFormatter.object2String(paramObject, 48) : formatObject(paramObject)));
  }
  
  private static String formatObject(Object paramObject) {
    if (paramObject == null)
      return "null"; 
    SimpleArrayMap<Class, IFormatter> simpleArrayMap = I_FORMATTER_MAP;
    if (!simpleArrayMap.isEmpty()) {
      IFormatter<Object> iFormatter = (IFormatter)simpleArrayMap.get(getClassFromObject(paramObject));
      if (iFormatter != null)
        return iFormatter.format(paramObject); 
    } 
    return LogFormatter.object2String(paramObject);
  }
  
  private static Class getClassFromObject(Object<?> paramObject) {
    Class<?> clazz = paramObject.getClass();
    if (clazz.isAnonymousClass() || clazz.isSynthetic()) {
      Object<?> object;
      paramObject = (Object<?>)clazz.getGenericInterfaces();
      if (paramObject.length == 1) {
        for (paramObject = (Object<?>)paramObject[0]; paramObject instanceof ParameterizedType; paramObject = (Object<?>)((ParameterizedType)paramObject).getRawType());
        paramObject = (Object<?>)paramObject.toString();
      } else {
        for (paramObject = (Object<?>)clazz.getGenericSuperclass(); paramObject instanceof ParameterizedType; paramObject = (Object<?>)((ParameterizedType)paramObject).getRawType());
        paramObject = (Object<?>)paramObject.toString();
      } 
      if (paramObject.startsWith("class ")) {
        object = (Object<?>)paramObject.substring(6);
      } else {
        object = paramObject;
        if (paramObject.startsWith("interface "))
          object = (Object<?>)paramObject.substring(10); 
      } 
      try {
        return Class.forName((String)object);
      } catch (ClassNotFoundException classNotFoundException) {
        classNotFoundException.printStackTrace();
      } 
    } 
    return clazz;
  }
  
  public static Config getConfig() {
    return CONFIG;
  }
  
  public static String getCurrentLogFilePath() {
    return getCurrentLogFilePath(new Date());
  }
  
  private static String getCurrentLogFilePath(Date paramDate) {
    String str = getSdf().format(paramDate).substring(0, 10);
    StringBuilder stringBuilder = new StringBuilder();
    Config config = CONFIG;
    return stringBuilder.append(config.getDir()).append(config.getFilePrefix()).append("_").append(str).append("_").append(config.getProcessName()).append(config.getFileExtension()).toString();
  }
  
  private static String getFileName(StackTraceElement paramStackTraceElement) {
    String str3 = paramStackTraceElement.getFileName();
    if (str3 != null)
      return str3; 
    String str1 = paramStackTraceElement.getClassName();
    String[] arrayOfString = str1.split("\\.");
    if (arrayOfString.length > 0)
      str1 = arrayOfString[arrayOfString.length - 1]; 
    int i = str1.indexOf('$');
    String str2 = str1;
    if (i != -1)
      str2 = str1.substring(0, i); 
    return str2 + ".java";
  }
  
  public static List<File> getLogFiles() {
    File file = new File(CONFIG.getDir());
    if (!file.exists())
      return new ArrayList<>(); 
    File[] arrayOfFile = file.listFiles(new FilenameFilter() {
          public boolean accept(File param1File, String param1String) {
            return LogUtils.isMatchLogFileName(param1String);
          }
        });
    ArrayList<? super File> arrayList = new ArrayList();
    Collections.addAll(arrayList, arrayOfFile);
    return (List)arrayList;
  }
  
  private static SimpleDateFormat getSdf() {
    if (simpleDateFormat == null)
      simpleDateFormat = new SimpleDateFormat("yyyy_MM_dd HH:mm:ss.SSS ", Locale.getDefault()); 
    return simpleDateFormat;
  }
  
  private static <T> Class getTypeClassFromParadigm(IFormatter<T> paramIFormatter) {
    String str1;
    Type[] arrayOfType = paramIFormatter.getClass().getGenericInterfaces();
    if (arrayOfType.length == 1) {
      type = arrayOfType[0];
    } else {
      type = type.getClass().getGenericSuperclass();
    } 
    Type type;
    for (type = ((ParameterizedType)type).getActualTypeArguments()[0]; type instanceof ParameterizedType; type = ((ParameterizedType)type).getRawType());
    String str2 = type.toString();
    if (str2.startsWith("class ")) {
      str1 = str2.substring(6);
    } else {
      str1 = str2;
      if (str2.startsWith("interface "))
        str1 = str2.substring(10); 
    } 
    try {
      return Class.forName(str1);
    } catch (ClassNotFoundException classNotFoundException) {
      classNotFoundException.printStackTrace();
      return null;
    } 
  }
  
  public static void i(Object... paramVarArgs) {
    log(4, CONFIG.getGlobalTag(), paramVarArgs);
  }
  
  public static void iTag(String paramString, Object... paramVarArgs) {
    log(4, paramString, paramVarArgs);
  }
  
  private static void input2File(String paramString1, String paramString2) {
    Config config = CONFIG;
    if (config.mFileWriter == null) {
      UtilsBridge.writeFileFromString(paramString1, paramString2, true);
    } else {
      config.mFileWriter.write(paramString1, paramString2);
    } 
    if (config.mOnFileOutputListener != null)
      config.mOnFileOutputListener.onFileOutput(paramString1, paramString2); 
  }
  
  private static boolean isMatchLogFileName(String paramString) {
    return paramString.matches("^" + CONFIG.getFilePrefix() + "_[0-9]{4}_[0-9]{2}_[0-9]{2}_.*$");
  }
  
  public static void json(int paramInt, Object paramObject) {
    log(paramInt | 0x20, CONFIG.getGlobalTag(), new Object[] { paramObject });
  }
  
  public static void json(int paramInt, String paramString, Object paramObject) {
    log(paramInt | 0x20, paramString, new Object[] { paramObject });
  }
  
  public static void json(Object paramObject) {
    log(35, CONFIG.getGlobalTag(), new Object[] { paramObject });
  }
  
  public static void json(String paramString, Object paramObject) {
    log(35, paramString, new Object[] { paramObject });
  }
  
  public static void log(int paramInt, String paramString, Object... paramVarArgs) {
    Config config = CONFIG;
    if (!config.isLogSwitch())
      return; 
    final int type_low = paramInt & 0xF;
    paramInt &= 0xF0;
    if (config.isLog2ConsoleSwitch() || config.isLog2FileSwitch() || paramInt == 16) {
      if (i < config.mConsoleFilter && i < config.mFileFilter)
        return; 
      final TagHead tagHead = processTagAndHead(paramString);
      final String body = processBody(paramInt, paramVarArgs);
      if (config.isLog2ConsoleSwitch() && paramInt != 16 && i >= config.mConsoleFilter)
        print2Console(i, tagHead.tag, tagHead.consoleHead, str); 
      if ((config.isLog2FileSwitch() || paramInt == 16) && i >= config.mFileFilter)
        EXECUTOR.execute(new Runnable() {
              final String val$body;
              
              final LogUtils.TagHead val$tagHead;
              
              final int val$type_low;
              
              public void run() {
                LogUtils.print2File(type_low, tagHead.tag, tagHead.fileHead + body);
              }
            }); 
    } 
  }
  
  private static void print2Console(int paramInt, String paramString1, String paramString2) {
    Log.println(paramInt, paramString1, paramString2);
    Config config = CONFIG;
    if (config.mOnConsoleOutputListener != null)
      config.mOnConsoleOutputListener.onConsoleOutput(paramInt, paramString1, paramString2); 
  }
  
  private static void print2Console(int paramInt, String paramString1, String[] paramArrayOfString, String paramString2) {
    if (CONFIG.isSingleTagSwitch()) {
      printSingleTagMsg(paramInt, paramString1, processSingleTagMsg(paramInt, paramString1, paramArrayOfString, paramString2));
    } else {
      printBorder(paramInt, paramString1, true);
      printHead(paramInt, paramString1, paramArrayOfString);
      printMsg(paramInt, paramString1, paramString2);
      printBorder(paramInt, paramString1, false);
    } 
  }
  
  private static void print2File(int paramInt, String paramString1, String paramString2) {
    Date date = new Date();
    String str3 = getSdf().format(date);
    String str2 = str3.substring(0, 10);
    String str1 = getCurrentLogFilePath(date);
    if (!createOrExistsFile(str1, str2)) {
      Log.e("LogUtils", "create " + str1 + " failed!");
      return;
    } 
    str2 = str3.substring(11);
    input2File(str1, str2 + T[paramInt - 2] + "/" + paramString1 + paramString2 + LINE_SEP);
  }
  
  private static void printBorder(int paramInt, String paramString, boolean paramBoolean) {
    if (CONFIG.isLogBorderSwitch()) {
      String str;
      if (paramBoolean) {
        str = "┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────";
      } else {
        str = "└────────────────────────────────────────────────────────────────────────────────────────────────────────────────";
      } 
      print2Console(paramInt, paramString, str);
    } 
  }
  
  private static void printDeviceInfo(String paramString1, String paramString2) {
    Config config = CONFIG;
    config.mFileHead.addFirst("Date of Log", paramString2);
    input2File(paramString1, config.mFileHead.toString());
  }
  
  private static void printHead(int paramInt, String paramString, String[] paramArrayOfString) {
    if (paramArrayOfString != null) {
      int i = paramArrayOfString.length;
      for (byte b = 0; b < i; b++) {
        String str2 = paramArrayOfString[b];
        String str1 = str2;
        if (CONFIG.isLogBorderSwitch())
          str1 = "│ " + str2; 
        print2Console(paramInt, paramString, str1);
      } 
      if (CONFIG.isLogBorderSwitch())
        print2Console(paramInt, paramString, "├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄"); 
    } 
  }
  
  private static void printMsg(int paramInt, String paramString1, String paramString2) {
    int j = paramString2.length();
    int i = j / 1100;
    if (i > 0) {
      byte b = 0;
      int k;
      for (k = 0; b < i; k = m) {
        int m = k + 1100;
        printSubMsg(paramInt, paramString1, paramString2.substring(k, m));
        b++;
      } 
      if (k != j)
        printSubMsg(paramInt, paramString1, paramString2.substring(k, j)); 
    } else {
      printSubMsg(paramInt, paramString1, paramString2);
    } 
  }
  
  private static void printSingleTagMsg(int paramInt, String paramString1, String paramString2) {
    int i;
    int k = paramString2.length();
    Config config = CONFIG;
    boolean bool = config.isLogBorderSwitch();
    int j = 1100;
    if (bool) {
      i = (k - "└────────────────────────────────────────────────────────────────────────────────────────────────────────────────".length()) / 1100;
    } else {
      i = k / 1100;
    } 
    if (i > 0) {
      bool = config.isLogBorderSwitch();
      int n = 1;
      int m = 1;
      if (bool) {
        print2Console(paramInt, paramString1, paramString2.substring(0, 1100) + LINE_SEP + "└────────────────────────────────────────────────────────────────────────────────────────────────────────────────");
        while (m < i) {
          StringBuilder stringBuilder = new StringBuilder(" ");
          String str = LINE_SEP;
          stringBuilder = stringBuilder.append(str).append("┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────").append(str).append("│ ");
          n = j + 1100;
          print2Console(paramInt, paramString1, stringBuilder.append(paramString2.substring(j, n)).append(str).append("└────────────────────────────────────────────────────────────────────────────────────────────────────────────────").toString());
          m++;
          j = n;
        } 
        if (j != k - "└────────────────────────────────────────────────────────────────────────────────────────────────────────────────".length()) {
          StringBuilder stringBuilder = new StringBuilder(" ");
          String str = LINE_SEP;
          print2Console(paramInt, paramString1, stringBuilder.append(str).append("┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────").append(str).append("│ ").append(paramString2.substring(j, k)).toString());
        } 
      } else {
        print2Console(paramInt, paramString1, paramString2.substring(0, 1100));
        m = n;
        while (m < i) {
          StringBuilder stringBuilder = (new StringBuilder(" ")).append(LINE_SEP);
          n = j + 1100;
          print2Console(paramInt, paramString1, stringBuilder.append(paramString2.substring(j, n)).toString());
          m++;
          j = n;
        } 
        if (j != k)
          print2Console(paramInt, paramString1, " " + LINE_SEP + paramString2.substring(j, k)); 
      } 
    } else {
      print2Console(paramInt, paramString1, paramString2);
    } 
  }
  
  private static void printSubMsg(int paramInt, String paramString1, String paramString2) {
    if (!CONFIG.isLogBorderSwitch()) {
      print2Console(paramInt, paramString1, paramString2);
      return;
    } 
    for (String paramString2 : paramString2.split(LINE_SEP))
      print2Console(paramInt, paramString1, "│ " + paramString2); 
  }
  
  private static String processBody(int paramInt, Object... paramVarArgs) {
    String str1;
    if (paramVarArgs != null) {
      int i = paramVarArgs.length;
      boolean bool = false;
      if (i == 1) {
        str1 = formatObject(paramInt, paramVarArgs[0]);
      } else {
        StringBuilder stringBuilder = new StringBuilder();
        i = str1.length;
        for (paramInt = bool; paramInt < i; paramInt++) {
          String str = str1[paramInt];
          stringBuilder.append("args[").append(paramInt).append("] = ").append(formatObject(str)).append(LINE_SEP);
        } 
        str1 = stringBuilder.toString();
      } 
    } else {
      str1 = "null";
    } 
    String str2 = str1;
    if (str1.length() == 0)
      str2 = "log nothing"; 
    return str2;
  }
  
  private static String processSingleTagMsg(int paramInt, String paramString1, String[] paramArrayOfString, String paramString2) {
    StringBuilder stringBuilder = new StringBuilder();
    boolean bool = CONFIG.isLogBorderSwitch();
    paramInt = 0;
    int i = 0;
    if (bool) {
      StringBuilder stringBuilder1 = stringBuilder.append(" ");
      String str = LINE_SEP;
      stringBuilder1.append(str);
      stringBuilder.append("┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────").append(str);
      if (paramArrayOfString != null) {
        int k = paramArrayOfString.length;
        for (paramInt = 0; paramInt < k; paramInt++) {
          str = paramArrayOfString[paramInt];
          stringBuilder.append("│ ").append(str).append(LINE_SEP);
        } 
        stringBuilder.append("├┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄").append(LINE_SEP);
      } 
      paramArrayOfString = paramString2.split(LINE_SEP);
      int j = paramArrayOfString.length;
      for (paramInt = i; paramInt < j; paramInt++) {
        paramString2 = paramArrayOfString[paramInt];
        stringBuilder.append("│ ").append(paramString2).append(LINE_SEP);
      } 
      stringBuilder.append("└────────────────────────────────────────────────────────────────────────────────────────────────────────────────");
    } else {
      if (paramArrayOfString != null) {
        stringBuilder.append(" ").append(LINE_SEP);
        i = paramArrayOfString.length;
        while (paramInt < i) {
          stringBuilder.append(paramArrayOfString[paramInt]).append(LINE_SEP);
          paramInt++;
        } 
      } 
      stringBuilder.append(paramString2);
    } 
    return stringBuilder.toString();
  }
  
  private static TagHead processTagAndHead(String paramString) {
    Config config = CONFIG;
    if (!config.mTagIsSpace && !config.isLogHeadSwitch()) {
      paramString = config.getGlobalTag();
    } else {
      StackTraceElement[] arrayOfStackTraceElement = (new Throwable()).getStackTrace();
      int i = config.getStackOffset() + 3;
      if (i >= arrayOfStackTraceElement.length) {
        String str4 = getFileName(arrayOfStackTraceElement[3]);
        String str3 = paramString;
        if (config.mTagIsSpace) {
          str3 = paramString;
          if (UtilsBridge.isSpace(paramString)) {
            int j = str4.indexOf('.');
            if (j == -1) {
              str3 = str4;
            } else {
              str3 = str4.substring(0, j);
            } 
          } 
        } 
        return new TagHead(str3, null, ": ");
      } 
      StackTraceElement stackTraceElement = arrayOfStackTraceElement[i];
      String str2 = getFileName(stackTraceElement);
      String str1 = paramString;
      if (config.mTagIsSpace) {
        str1 = paramString;
        if (UtilsBridge.isSpace(paramString)) {
          int j = str2.indexOf('.');
          if (j == -1) {
            str1 = str2;
          } else {
            str1 = str2.substring(0, j);
          } 
        } 
      } 
      paramString = str1;
      if (config.isLogHeadSwitch()) {
        paramString = Thread.currentThread().getName();
        String str = (new Formatter()).format("%s, %s.%s(%s:%d)", new Object[] { paramString, stackTraceElement.getClassName(), stackTraceElement.getMethodName(), str2, Integer.valueOf(stackTraceElement.getLineNumber()) }).toString();
        str2 = " [" + str + "]: ";
        int j = config.getStackDeep();
        byte b = 1;
        if (j <= 1)
          return new TagHead(str1, new String[] { str }, str2); 
        j = Math.min(config.getStackDeep(), arrayOfStackTraceElement.length - i);
        String[] arrayOfString = new String[j];
        arrayOfString[0] = str;
        int k = paramString.length();
        paramString = (new Formatter()).format("%" + (k + 2) + "s", new Object[] { "" }).toString();
        while (b < j) {
          StackTraceElement stackTraceElement1 = arrayOfStackTraceElement[b + i];
          arrayOfString[b] = (new Formatter()).format("%s%s.%s(%s:%d)", new Object[] { paramString, stackTraceElement1.getClassName(), stackTraceElement1.getMethodName(), getFileName(stackTraceElement1), Integer.valueOf(stackTraceElement1.getLineNumber()) }).toString();
          b++;
        } 
        return new TagHead(str1, arrayOfString, str2);
      } 
    } 
    return new TagHead(paramString, null, ": ");
  }
  
  public static void v(Object... paramVarArgs) {
    log(2, CONFIG.getGlobalTag(), paramVarArgs);
  }
  
  public static void vTag(String paramString, Object... paramVarArgs) {
    log(2, paramString, paramVarArgs);
  }
  
  public static void w(Object... paramVarArgs) {
    log(5, CONFIG.getGlobalTag(), paramVarArgs);
  }
  
  public static void wTag(String paramString, Object... paramVarArgs) {
    log(5, paramString, paramVarArgs);
  }
  
  public static void xml(int paramInt, String paramString) {
    log(paramInt | 0x30, CONFIG.getGlobalTag(), new Object[] { paramString });
  }
  
  public static void xml(int paramInt, String paramString1, String paramString2) {
    log(paramInt | 0x30, paramString1, new Object[] { paramString2 });
  }
  
  public static void xml(String paramString) {
    log(51, CONFIG.getGlobalTag(), new Object[] { paramString });
  }
  
  public static void xml(String paramString1, String paramString2) {
    log(51, paramString1, new Object[] { paramString2 });
  }
  
  public static final class Config {
    private int mConsoleFilter = 2;
    
    private String mDefaultDir;
    
    private String mDir;
    
    private String mFileExtension = ".txt";
    
    private int mFileFilter = 2;
    
    private UtilsBridge.FileHead mFileHead = new UtilsBridge.FileHead("Log");
    
    private String mFilePrefix = "util";
    
    private LogUtils.IFileWriter mFileWriter;
    
    private String mGlobalTag = "";
    
    private boolean mLog2ConsoleSwitch = true;
    
    private boolean mLog2FileSwitch = false;
    
    private boolean mLogBorderSwitch = true;
    
    private boolean mLogHeadSwitch = true;
    
    private boolean mLogSwitch = true;
    
    private LogUtils.OnConsoleOutputListener mOnConsoleOutputListener;
    
    private LogUtils.OnFileOutputListener mOnFileOutputListener;
    
    private String mProcessName = UtilsBridge.getCurrentProcessName();
    
    private int mSaveDays = -1;
    
    private boolean mSingleTagSwitch = true;
    
    private int mStackDeep = 1;
    
    private int mStackOffset = 0;
    
    private boolean mTagIsSpace = true;
    
    private Config() {
      if (UtilsBridge.isSDCardEnableByEnvironment() && Utils.getApp().getExternalFilesDir(null) != null) {
        this.mDefaultDir = Utils.getApp().getExternalFilesDir(null) + LogUtils.FILE_SEP + "log" + LogUtils.FILE_SEP;
      } else {
        this.mDefaultDir = Utils.getApp().getFilesDir() + LogUtils.FILE_SEP + "log" + LogUtils.FILE_SEP;
      } 
    }
    
    public final Config addFileExtraHead(String param1String1, String param1String2) {
      this.mFileHead.append(param1String1, param1String2);
      return this;
    }
    
    public final Config addFileExtraHead(Map<String, String> param1Map) {
      this.mFileHead.append(param1Map);
      return this;
    }
    
    public final <T> Config addFormatter(LogUtils.IFormatter<T> param1IFormatter) {
      if (param1IFormatter != null)
        LogUtils.I_FORMATTER_MAP.put(LogUtils.getTypeClassFromParadigm(param1IFormatter), param1IFormatter); 
      return this;
    }
    
    public final char getConsoleFilter() {
      return LogUtils.T[this.mConsoleFilter - 2];
    }
    
    public final String getDefaultDir() {
      return this.mDefaultDir;
    }
    
    public final String getDir() {
      String str2 = this.mDir;
      String str1 = str2;
      if (str2 == null)
        str1 = this.mDefaultDir; 
      return str1;
    }
    
    public final String getFileExtension() {
      return this.mFileExtension;
    }
    
    public final char getFileFilter() {
      return LogUtils.T[this.mFileFilter - 2];
    }
    
    public final String getFilePrefix() {
      return this.mFilePrefix;
    }
    
    public final String getGlobalTag() {
      return UtilsBridge.isSpace(this.mGlobalTag) ? "" : this.mGlobalTag;
    }
    
    public final String getProcessName() {
      String str = this.mProcessName;
      return (str == null) ? "" : str.replace(":", "_");
    }
    
    public final int getSaveDays() {
      return this.mSaveDays;
    }
    
    public final int getStackDeep() {
      return this.mStackDeep;
    }
    
    public final int getStackOffset() {
      return this.mStackOffset;
    }
    
    public final boolean haveSetOnConsoleOutputListener() {
      boolean bool;
      if (this.mOnConsoleOutputListener != null) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public final boolean haveSetOnFileOutputListener() {
      boolean bool;
      if (this.mOnFileOutputListener != null) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public final boolean isLog2ConsoleSwitch() {
      return this.mLog2ConsoleSwitch;
    }
    
    public final boolean isLog2FileSwitch() {
      return this.mLog2FileSwitch;
    }
    
    public final boolean isLogBorderSwitch() {
      return this.mLogBorderSwitch;
    }
    
    public final boolean isLogHeadSwitch() {
      return this.mLogHeadSwitch;
    }
    
    public final boolean isLogSwitch() {
      return this.mLogSwitch;
    }
    
    public final boolean isSingleTagSwitch() {
      return this.mSingleTagSwitch;
    }
    
    public final Config setBorderSwitch(boolean param1Boolean) {
      this.mLogBorderSwitch = param1Boolean;
      return this;
    }
    
    public final Config setConsoleFilter(int param1Int) {
      this.mConsoleFilter = param1Int;
      return this;
    }
    
    public final Config setConsoleSwitch(boolean param1Boolean) {
      this.mLog2ConsoleSwitch = param1Boolean;
      return this;
    }
    
    public final Config setDir(File param1File) {
      String str;
      if (param1File == null) {
        param1File = null;
      } else {
        str = param1File.getAbsolutePath() + LogUtils.FILE_SEP;
      } 
      this.mDir = str;
      return this;
    }
    
    public final Config setDir(String param1String) {
      if (UtilsBridge.isSpace(param1String)) {
        this.mDir = null;
      } else {
        if (!param1String.endsWith(LogUtils.FILE_SEP))
          param1String = param1String + LogUtils.FILE_SEP; 
        this.mDir = param1String;
      } 
      return this;
    }
    
    public final Config setFileExtension(String param1String) {
      if (UtilsBridge.isSpace(param1String)) {
        this.mFileExtension = ".txt";
      } else if (param1String.startsWith(".")) {
        this.mFileExtension = param1String;
      } else {
        this.mFileExtension = "." + param1String;
      } 
      return this;
    }
    
    public final Config setFileFilter(int param1Int) {
      this.mFileFilter = param1Int;
      return this;
    }
    
    public final Config setFilePrefix(String param1String) {
      if (UtilsBridge.isSpace(param1String)) {
        this.mFilePrefix = "util";
      } else {
        this.mFilePrefix = param1String;
      } 
      return this;
    }
    
    public final Config setFileWriter(LogUtils.IFileWriter param1IFileWriter) {
      this.mFileWriter = param1IFileWriter;
      return this;
    }
    
    public final Config setGlobalTag(String param1String) {
      if (UtilsBridge.isSpace(param1String)) {
        this.mGlobalTag = "";
        this.mTagIsSpace = true;
      } else {
        this.mGlobalTag = param1String;
        this.mTagIsSpace = false;
      } 
      return this;
    }
    
    public final Config setLog2FileSwitch(boolean param1Boolean) {
      this.mLog2FileSwitch = param1Boolean;
      return this;
    }
    
    public final Config setLogHeadSwitch(boolean param1Boolean) {
      this.mLogHeadSwitch = param1Boolean;
      return this;
    }
    
    public final Config setLogSwitch(boolean param1Boolean) {
      this.mLogSwitch = param1Boolean;
      return this;
    }
    
    public final Config setOnConsoleOutputListener(LogUtils.OnConsoleOutputListener param1OnConsoleOutputListener) {
      this.mOnConsoleOutputListener = param1OnConsoleOutputListener;
      return this;
    }
    
    public final Config setOnFileOutputListener(LogUtils.OnFileOutputListener param1OnFileOutputListener) {
      this.mOnFileOutputListener = param1OnFileOutputListener;
      return this;
    }
    
    public final Config setSaveDays(int param1Int) {
      this.mSaveDays = param1Int;
      return this;
    }
    
    public final Config setSingleTagSwitch(boolean param1Boolean) {
      this.mSingleTagSwitch = param1Boolean;
      return this;
    }
    
    public final Config setStackDeep(int param1Int) {
      this.mStackDeep = param1Int;
      return this;
    }
    
    public final Config setStackOffset(int param1Int) {
      this.mStackOffset = param1Int;
      return this;
    }
    
    public String toString() {
      String str;
      StringBuilder stringBuilder = (new StringBuilder("process: ")).append(getProcessName()).append(LogUtils.LINE_SEP).append("logSwitch: ").append(isLogSwitch()).append(LogUtils.LINE_SEP).append("consoleSwitch: ").append(isLog2ConsoleSwitch()).append(LogUtils.LINE_SEP).append("tag: ");
      if (getGlobalTag().equals("")) {
        str = "null";
      } else {
        str = getGlobalTag();
      } 
      return stringBuilder.append(str).append(LogUtils.LINE_SEP).append("headSwitch: ").append(isLogHeadSwitch()).append(LogUtils.LINE_SEP).append("fileSwitch: ").append(isLog2FileSwitch()).append(LogUtils.LINE_SEP).append("dir: ").append(getDir()).append(LogUtils.LINE_SEP).append("filePrefix: ").append(getFilePrefix()).append(LogUtils.LINE_SEP).append("borderSwitch: ").append(isLogBorderSwitch()).append(LogUtils.LINE_SEP).append("singleTagSwitch: ").append(isSingleTagSwitch()).append(LogUtils.LINE_SEP).append("consoleFilter: ").append(getConsoleFilter()).append(LogUtils.LINE_SEP).append("fileFilter: ").append(getFileFilter()).append(LogUtils.LINE_SEP).append("stackDeep: ").append(getStackDeep()).append(LogUtils.LINE_SEP).append("stackOffset: ").append(getStackOffset()).append(LogUtils.LINE_SEP).append("saveDays: ").append(getSaveDays()).append(LogUtils.LINE_SEP).append("formatter: ").append(LogUtils.I_FORMATTER_MAP).append(LogUtils.LINE_SEP).append("fileWriter: ").append(this.mFileWriter).append(LogUtils.LINE_SEP).append("onConsoleOutputListener: ").append(this.mOnConsoleOutputListener).append(LogUtils.LINE_SEP).append("onFileOutputListener: ").append(this.mOnFileOutputListener).append(LogUtils.LINE_SEP).append("fileExtraHeader: ").append(this.mFileHead.getAppended()).toString();
    }
  }
  
  public static interface IFileWriter {
    void write(String param1String1, String param1String2);
  }
  
  public static abstract class IFormatter<T> {
    public abstract String format(T param1T);
  }
  
  private static final class LogFormatter {
    private static String array2String(Object param1Object) {
      if (param1Object instanceof Object[])
        return Arrays.deepToString((Object[])param1Object); 
      if (param1Object instanceof boolean[])
        return Arrays.toString((boolean[])param1Object); 
      if (param1Object instanceof byte[])
        return Arrays.toString((byte[])param1Object); 
      if (param1Object instanceof char[])
        return Arrays.toString((char[])param1Object); 
      if (param1Object instanceof double[])
        return Arrays.toString((double[])param1Object); 
      if (param1Object instanceof float[])
        return Arrays.toString((float[])param1Object); 
      if (param1Object instanceof int[])
        return Arrays.toString((int[])param1Object); 
      if (param1Object instanceof long[])
        return Arrays.toString((long[])param1Object); 
      if (param1Object instanceof short[])
        return Arrays.toString((short[])param1Object); 
      throw new IllegalArgumentException("Array has incompatible type: " + param1Object.getClass());
    }
    
    private static String bundle2String(Bundle param1Bundle) {
      Iterator<String> iterator = param1Bundle.keySet().iterator();
      if (!iterator.hasNext())
        return "Bundle {}"; 
      StringBuilder stringBuilder = new StringBuilder(128);
      stringBuilder.append("Bundle { ");
      while (true) {
        String str = iterator.next();
        Object object = param1Bundle.get(str);
        stringBuilder.append(str).append('=');
        if (object instanceof Bundle) {
          if (object == param1Bundle) {
            str = "(this Bundle)";
          } else {
            str = bundle2String((Bundle)object);
          } 
          stringBuilder.append(str);
        } else {
          stringBuilder.append(LogUtils.formatObject(object));
        } 
        if (!iterator.hasNext())
          return stringBuilder.append(" }").toString(); 
        stringBuilder.append(", ");
      } 
    }
    
    private static void clipData2String(ClipData param1ClipData, StringBuilder param1StringBuilder) {
      ClipData.Item item = param1ClipData.getItemAt(0);
      if (item == null) {
        param1StringBuilder.append("ClipData.Item {}");
        return;
      } 
      param1StringBuilder.append("ClipData.Item { ");
      String str = item.getHtmlText();
      if (str != null) {
        param1StringBuilder.append("H:");
        param1StringBuilder.append(str);
        param1StringBuilder.append("}");
        return;
      } 
      CharSequence charSequence = item.getText();
      if (charSequence != null) {
        param1StringBuilder.append("T:");
        param1StringBuilder.append(charSequence);
        param1StringBuilder.append("}");
        return;
      } 
      Uri uri = item.getUri();
      if (uri != null) {
        param1StringBuilder.append("U:").append(uri);
        param1StringBuilder.append("}");
        return;
      } 
      Intent intent = item.getIntent();
      if (intent != null) {
        param1StringBuilder.append("I:");
        param1StringBuilder.append(intent2String(intent));
        param1StringBuilder.append("}");
        return;
      } 
      param1StringBuilder.append("NULL");
      param1StringBuilder.append("}");
    }
    
    private static String formatJson(String param1String) {
      try {
        int i = param1String.length();
        for (byte b = 0; b < i; b++) {
          char c = param1String.charAt(b);
          if (c == '{') {
            JSONObject jSONObject = new JSONObject();
            this(param1String);
            return jSONObject.toString(2);
          } 
          if (c == '[') {
            JSONArray jSONArray = new JSONArray();
            this(param1String);
            return jSONArray.toString(2);
          } 
          boolean bool = Character.isWhitespace(c);
          if (!bool)
            return param1String; 
        } 
      } catch (JSONException jSONException) {
        jSONException.printStackTrace();
      } 
      return param1String;
    }
    
    private static String formatXml(String param1String) {
      try {
        StreamSource streamSource = new StreamSource();
        StringReader stringReader = new StringReader();
        this(param1String);
        this(stringReader);
        StreamResult streamResult = new StreamResult();
        StringWriter stringWriter = new StringWriter();
        this();
        this(stringWriter);
        Transformer transformer = TransformerFactory.newInstance().newTransformer();
        transformer.setOutputProperty("indent", "yes");
        transformer.setOutputProperty("{http://xml.apache.org/xslt}indent-amount", "2");
        transformer.transform(streamSource, streamResult);
        String str = streamResult.getWriter().toString();
        StringBuilder stringBuilder = new StringBuilder();
        this(">");
        str = str.replaceFirst(">", stringBuilder.append(LogUtils.LINE_SEP).toString());
        param1String = str;
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
      return param1String;
    }
    
    private static String intent2String(Intent param1Intent) {
      StringBuilder stringBuilder = new StringBuilder(128);
      stringBuilder.append("Intent { ");
      String str2 = param1Intent.getAction();
      boolean bool = false;
      int k = 1;
      if (str2 != null) {
        stringBuilder.append("act=").append(str2);
        j = 0;
      } else {
        j = 1;
      } 
      Set set = param1Intent.getCategories();
      int i = j;
      if (set != null) {
        if (!j)
          stringBuilder.append(' '); 
        stringBuilder.append("cat=[");
        Iterator<String> iterator = set.iterator();
        for (i = k; iterator.hasNext(); i = 0) {
          String str = iterator.next();
          if (!i)
            stringBuilder.append(','); 
          stringBuilder.append(str);
        } 
        stringBuilder.append("]");
        i = 0;
      } 
      Uri uri = param1Intent.getData();
      int j = i;
      if (uri != null) {
        if (!i)
          stringBuilder.append(' '); 
        stringBuilder.append("dat=").append(uri);
        j = 0;
      } 
      String str1 = param1Intent.getType();
      i = j;
      if (str1 != null) {
        if (!j)
          stringBuilder.append(' '); 
        stringBuilder.append("typ=").append(str1);
        i = 0;
      } 
      k = param1Intent.getFlags();
      j = i;
      if (k != 0) {
        if (i == 0)
          stringBuilder.append(' '); 
        stringBuilder.append("flg=0x").append(Integer.toHexString(k));
        j = 0;
      } 
      str1 = param1Intent.getPackage();
      i = j;
      if (str1 != null) {
        if (j == 0)
          stringBuilder.append(' '); 
        stringBuilder.append("pkg=").append(str1);
        i = 0;
      } 
      ComponentName componentName = param1Intent.getComponent();
      j = i;
      if (componentName != null) {
        if (i == 0)
          stringBuilder.append(' '); 
        stringBuilder.append("cmp=").append(componentName.flattenToShortString());
        j = 0;
      } 
      Rect rect = param1Intent.getSourceBounds();
      i = j;
      if (rect != null) {
        if (j == 0)
          stringBuilder.append(' '); 
        stringBuilder.append("bnds=").append(rect.toShortString());
        i = 0;
      } 
      ClipData clipData = param1Intent.getClipData();
      j = i;
      if (clipData != null) {
        if (i == 0)
          stringBuilder.append(' '); 
        clipData2String(clipData, stringBuilder);
        j = 0;
      } 
      Bundle bundle = param1Intent.getExtras();
      if (bundle != null) {
        if (j == 0)
          stringBuilder.append(' '); 
        stringBuilder.append("extras={");
        stringBuilder.append(bundle2String(bundle));
        stringBuilder.append('}');
        i = bool;
      } else {
        i = j;
      } 
      Intent intent = param1Intent.getSelector();
      if (intent != null) {
        String str;
        if (i == 0)
          stringBuilder.append(' '); 
        stringBuilder.append("sel={");
        if (intent == param1Intent) {
          str = "(this Intent)";
        } else {
          str = intent2String(intent);
        } 
        stringBuilder.append(str);
        stringBuilder.append("}");
      } 
      stringBuilder.append(" }");
      return stringBuilder.toString();
    }
    
    private static String object2Json(Object param1Object) {
      if (param1Object instanceof CharSequence)
        return UtilsBridge.formatJson(param1Object.toString()); 
      try {
        return UtilsBridge.getGson4LogUtils().toJson(param1Object);
      } finally {
        Exception exception = null;
      } 
    }
    
    static String object2String(Object param1Object) {
      return object2String(param1Object, -1);
    }
    
    static String object2String(Object param1Object, int param1Int) {
      return param1Object.getClass().isArray() ? array2String(param1Object) : ((param1Object instanceof Throwable) ? UtilsBridge.getFullStackTrace((Throwable)param1Object) : ((param1Object instanceof Bundle) ? bundle2String((Bundle)param1Object) : ((param1Object instanceof Intent) ? intent2String((Intent)param1Object) : ((param1Int == 32) ? object2Json(param1Object) : ((param1Int == 48) ? formatXml(param1Object.toString()) : param1Object.toString())))));
    }
  }
  
  public static interface OnConsoleOutputListener {
    void onConsoleOutput(int param1Int, String param1String1, String param1String2);
  }
  
  public static interface OnFileOutputListener {
    void onFileOutput(String param1String1, String param1String2);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface TYPE {}
  
  private static final class TagHead {
    String[] consoleHead;
    
    String fileHead;
    
    String tag;
    
    TagHead(String param1String1, String[] param1ArrayOfString, String param1String2) {
      this.tag = param1String1;
      this.consoleHead = param1ArrayOfString;
      this.fileHead = param1String2;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\LogUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */