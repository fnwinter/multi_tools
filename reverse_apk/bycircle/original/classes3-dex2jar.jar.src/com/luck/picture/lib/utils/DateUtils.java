package com.luck.picture.lib.utils;

import android.content.Context;
import com.luck.picture.lib.R;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

public class DateUtils {
  private static final SimpleDateFormat SDF;
  
  private static final SimpleDateFormat SDF_YEAR;
  
  private static final SimpleDateFormat SF = new SimpleDateFormat("yyyyMMddHHmmssSSS");
  
  static {
    SDF = new SimpleDateFormat("yyyy-MM");
    SDF_YEAR = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
  }
  
  public static String cdTime(long paramLong1, long paramLong2) {
    String str;
    StringBuilder stringBuilder;
    paramLong1 = paramLong2 - paramLong1;
    if (paramLong1 > 1000L) {
      stringBuilder = (new StringBuilder()).append(paramLong1 / 1000L);
      str = "秒";
    } else {
      stringBuilder = (new StringBuilder()).append(paramLong1);
      str = "毫秒";
    } 
    return stringBuilder.append(str).toString();
  }
  
  public static int dateDiffer(long paramLong) {
    try {
      paramLong = Math.abs(getCurrentTimeMillis() - paramLong);
      return (int)paramLong;
    } catch (Exception exception) {
      exception.printStackTrace();
      return -1;
    } 
  }
  
  public static String formatDurationTime(long paramLong) {
    String str;
    if (paramLong < 0L) {
      str = "-";
    } else {
      str = "";
    } 
    long l2 = Math.abs(paramLong) / 1000L;
    paramLong = l2 % 60L;
    long l1 = l2 / 60L % 60L;
    l2 /= 3600L;
    if (l2 > 0L) {
      str = String.format(Locale.getDefault(), "%s%d:%02d:%02d", new Object[] { str, Long.valueOf(l2), Long.valueOf(l1), Long.valueOf(paramLong) });
    } else {
      str = String.format(Locale.getDefault(), "%s%02d:%02d", new Object[] { str, Long.valueOf(l1), Long.valueOf(paramLong) });
    } 
    return str;
  }
  
  public static String getCreateFileName() {
    long l = System.currentTimeMillis();
    return SF.format(Long.valueOf(l));
  }
  
  public static String getCreateFileName(String paramString) {
    long l = System.currentTimeMillis();
    return paramString + SF.format(Long.valueOf(l));
  }
  
  public static long getCurrentTimeMillis() {
    String str2 = ValueOf.toString(Long.valueOf(System.currentTimeMillis()));
    String str1 = str2;
    if (str2.length() > 10)
      str1 = str2.substring(0, 10); 
    return ValueOf.toLong(str1);
  }
  
  public static String getDataFormat(Context paramContext, long paramLong) {
    if (String.valueOf(paramLong).length() <= 10)
      paramLong *= 1000L; 
    return isThisWeek(paramLong) ? paramContext.getString(R.string.ps_current_week) : (isThisMonth(paramLong) ? paramContext.getString(R.string.ps_current_month) : SDF.format(Long.valueOf(paramLong)));
  }
  
  public static String getYearDataFormat(long paramLong) {
    if (String.valueOf(paramLong).length() <= 10)
      paramLong *= 1000L; 
    return SDF_YEAR.format(Long.valueOf(paramLong));
  }
  
  public static boolean isThisMonth(long paramLong) {
    Date date = new Date(paramLong);
    SimpleDateFormat simpleDateFormat = SDF;
    return simpleDateFormat.format(date).equals(simpleDateFormat.format(new Date()));
  }
  
  private static boolean isThisWeek(long paramLong) {
    boolean bool;
    Calendar calendar = Calendar.getInstance();
    int i = calendar.get(3);
    calendar.setTime(new Date(paramLong));
    if (calendar.get(3) == i) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static long millisecondToSecond(long paramLong) {
    return paramLong / 1000L * 1000L;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\DateUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */