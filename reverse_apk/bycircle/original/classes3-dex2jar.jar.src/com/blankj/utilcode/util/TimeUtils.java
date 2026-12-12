package com.blankj.utilcode.util;

import android.content.ContentResolver;
import android.provider.Settings;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

public final class TimeUtils {
  private static final String[] CHINESE_ZODIAC;
  
  private static final ThreadLocal<Map<String, SimpleDateFormat>> SDF_THREAD_LOCAL = new ThreadLocal<Map<String, SimpleDateFormat>>() {
      protected Map<String, SimpleDateFormat> initialValue() {
        return new HashMap<>();
      }
    };
  
  private static final String[] ZODIAC;
  
  private static final int[] ZODIAC_FLAGS;
  
  static {
    CHINESE_ZODIAC = new String[] { 
        "猴", "鸡", "狗", "猪", "鼠", "牛", "虎", "兔", "龙", "蛇", 
        "马", "羊" };
    ZODIAC_FLAGS = new int[] { 
        20, 19, 21, 21, 21, 22, 23, 23, 23, 24, 
        23, 22 };
    ZODIAC = new String[] { 
        "水瓶座", "双鱼座", "白羊座", "金牛座", "双子座", "巨蟹座", "狮子座", "处女座", "天秤座", "天蝎座", 
        "射手座", "摩羯座" };
  }
  
  private TimeUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static long date2Millis(Date paramDate) {
    return paramDate.getTime();
  }
  
  public static String date2String(Date paramDate) {
    return date2String(paramDate, getDefaultFormat());
  }
  
  public static String date2String(Date paramDate, String paramString) {
    return getSafeDateFormat(paramString).format(paramDate);
  }
  
  public static String date2String(Date paramDate, DateFormat paramDateFormat) {
    return paramDateFormat.format(paramDate);
  }
  
  public static String getChineseWeek(long paramLong) {
    return getChineseWeek(new Date(paramLong));
  }
  
  public static String getChineseWeek(String paramString) {
    return getChineseWeek(string2Date(paramString, getDefaultFormat()));
  }
  
  public static String getChineseWeek(String paramString, DateFormat paramDateFormat) {
    return getChineseWeek(string2Date(paramString, paramDateFormat));
  }
  
  public static String getChineseWeek(Date paramDate) {
    return (new SimpleDateFormat("E", Locale.CHINA)).format(paramDate);
  }
  
  public static String getChineseZodiac(int paramInt) {
    return CHINESE_ZODIAC[paramInt % 12];
  }
  
  public static String getChineseZodiac(long paramLong) {
    return getChineseZodiac(millis2Date(paramLong));
  }
  
  public static String getChineseZodiac(String paramString) {
    return getChineseZodiac(string2Date(paramString, getDefaultFormat()));
  }
  
  public static String getChineseZodiac(String paramString, DateFormat paramDateFormat) {
    return getChineseZodiac(string2Date(paramString, paramDateFormat));
  }
  
  public static String getChineseZodiac(Date paramDate) {
    Calendar calendar = Calendar.getInstance();
    calendar.setTime(paramDate);
    return CHINESE_ZODIAC[calendar.get(1) % 12];
  }
  
  public static Date getDate(long paramLong1, long paramLong2, int paramInt) {
    return millis2Date(paramLong1 + timeSpan2Millis(paramLong2, paramInt));
  }
  
  public static Date getDate(String paramString, long paramLong, int paramInt) {
    return getDate(paramString, getDefaultFormat(), paramLong, paramInt);
  }
  
  public static Date getDate(String paramString, DateFormat paramDateFormat, long paramLong, int paramInt) {
    return millis2Date(string2Millis(paramString, paramDateFormat) + timeSpan2Millis(paramLong, paramInt));
  }
  
  public static Date getDate(Date paramDate, long paramLong, int paramInt) {
    return millis2Date(date2Millis(paramDate) + timeSpan2Millis(paramLong, paramInt));
  }
  
  public static Date getDateByNow(long paramLong, int paramInt) {
    return getDate(getNowMills(), paramLong, paramInt);
  }
  
  private static SimpleDateFormat getDefaultFormat() {
    return getSafeDateFormat("yyyy-MM-dd HH:mm:ss");
  }
  
  public static String getFitTimeSpan(long paramLong1, long paramLong2, int paramInt) {
    return millis2FitTimeSpan(paramLong1 - paramLong2, paramInt);
  }
  
  public static String getFitTimeSpan(String paramString1, String paramString2, int paramInt) {
    return millis2FitTimeSpan(string2Millis(paramString1, getDefaultFormat()) - string2Millis(paramString2, getDefaultFormat()), paramInt);
  }
  
  public static String getFitTimeSpan(String paramString1, String paramString2, DateFormat paramDateFormat, int paramInt) {
    return millis2FitTimeSpan(string2Millis(paramString1, paramDateFormat) - string2Millis(paramString2, paramDateFormat), paramInt);
  }
  
  public static String getFitTimeSpan(Date paramDate1, Date paramDate2, int paramInt) {
    return millis2FitTimeSpan(date2Millis(paramDate1) - date2Millis(paramDate2), paramInt);
  }
  
  public static String getFitTimeSpanByNow(long paramLong, int paramInt) {
    return getFitTimeSpan(paramLong, System.currentTimeMillis(), paramInt);
  }
  
  public static String getFitTimeSpanByNow(String paramString, int paramInt) {
    return getFitTimeSpan(paramString, getNowString(), getDefaultFormat(), paramInt);
  }
  
  public static String getFitTimeSpanByNow(String paramString, DateFormat paramDateFormat, int paramInt) {
    return getFitTimeSpan(paramString, getNowString(paramDateFormat), paramDateFormat, paramInt);
  }
  
  public static String getFitTimeSpanByNow(Date paramDate, int paramInt) {
    return getFitTimeSpan(paramDate, getNowDate(), paramInt);
  }
  
  public static String getFriendlyTimeSpanByNow(long paramLong) {
    long l = System.currentTimeMillis() - paramLong;
    if (l < 0L)
      return String.format("%tc", new Object[] { Long.valueOf(paramLong) }); 
    if (l < 1000L)
      return "刚刚"; 
    if (l < 60000L)
      return String.format(Locale.getDefault(), "%d秒前", new Object[] { Long.valueOf(l / 1000L) }); 
    if (l < 3600000L)
      return String.format(Locale.getDefault(), "%d分钟前", new Object[] { Long.valueOf(l / 60000L) }); 
    l = getWeeOfToday();
    return (paramLong >= l) ? String.format("今天%tR", new Object[] { Long.valueOf(paramLong) }) : ((paramLong >= l - 86400000L) ? String.format("昨天%tR", new Object[] { Long.valueOf(paramLong) }) : String.format("%tF", new Object[] { Long.valueOf(paramLong) }));
  }
  
  public static String getFriendlyTimeSpanByNow(String paramString) {
    return getFriendlyTimeSpanByNow(paramString, getDefaultFormat());
  }
  
  public static String getFriendlyTimeSpanByNow(String paramString, DateFormat paramDateFormat) {
    return getFriendlyTimeSpanByNow(string2Millis(paramString, paramDateFormat));
  }
  
  public static String getFriendlyTimeSpanByNow(Date paramDate) {
    return getFriendlyTimeSpanByNow(paramDate.getTime());
  }
  
  public static long getMillis(long paramLong1, long paramLong2, int paramInt) {
    return paramLong1 + timeSpan2Millis(paramLong2, paramInt);
  }
  
  public static long getMillis(String paramString, long paramLong, int paramInt) {
    return getMillis(paramString, getDefaultFormat(), paramLong, paramInt);
  }
  
  public static long getMillis(String paramString, DateFormat paramDateFormat, long paramLong, int paramInt) {
    return string2Millis(paramString, paramDateFormat) + timeSpan2Millis(paramLong, paramInt);
  }
  
  public static long getMillis(Date paramDate, long paramLong, int paramInt) {
    return date2Millis(paramDate) + timeSpan2Millis(paramLong, paramInt);
  }
  
  public static long getMillisByNow(long paramLong, int paramInt) {
    return getMillis(getNowMills(), paramLong, paramInt);
  }
  
  public static Date getNowDate() {
    return new Date();
  }
  
  public static long getNowMills() {
    return System.currentTimeMillis();
  }
  
  public static String getNowString() {
    return millis2String(System.currentTimeMillis(), getDefaultFormat());
  }
  
  public static String getNowString(DateFormat paramDateFormat) {
    return millis2String(System.currentTimeMillis(), paramDateFormat);
  }
  
  public static SimpleDateFormat getSafeDateFormat(String paramString) {
    Map<String, SimpleDateFormat> map = SDF_THREAD_LOCAL.get();
    SimpleDateFormat simpleDateFormat2 = (SimpleDateFormat)map.get(paramString);
    SimpleDateFormat simpleDateFormat1 = simpleDateFormat2;
    if (simpleDateFormat2 == null) {
      simpleDateFormat1 = new SimpleDateFormat(paramString);
      map.put(paramString, simpleDateFormat1);
    } 
    return simpleDateFormat1;
  }
  
  public static String getString(long paramLong1, long paramLong2, int paramInt) {
    return getString(paramLong1, getDefaultFormat(), paramLong2, paramInt);
  }
  
  public static String getString(long paramLong1, DateFormat paramDateFormat, long paramLong2, int paramInt) {
    return millis2String(paramLong1 + timeSpan2Millis(paramLong2, paramInt), paramDateFormat);
  }
  
  public static String getString(String paramString, long paramLong, int paramInt) {
    return getString(paramString, getDefaultFormat(), paramLong, paramInt);
  }
  
  public static String getString(String paramString, DateFormat paramDateFormat, long paramLong, int paramInt) {
    return millis2String(string2Millis(paramString, paramDateFormat) + timeSpan2Millis(paramLong, paramInt), paramDateFormat);
  }
  
  public static String getString(Date paramDate, long paramLong, int paramInt) {
    return getString(paramDate, getDefaultFormat(), paramLong, paramInt);
  }
  
  public static String getString(Date paramDate, DateFormat paramDateFormat, long paramLong, int paramInt) {
    return millis2String(date2Millis(paramDate) + timeSpan2Millis(paramLong, paramInt), paramDateFormat);
  }
  
  public static String getStringByNow(long paramLong, int paramInt) {
    return getStringByNow(paramLong, getDefaultFormat(), paramInt);
  }
  
  public static String getStringByNow(long paramLong, DateFormat paramDateFormat, int paramInt) {
    return getString(getNowMills(), paramDateFormat, paramLong, paramInt);
  }
  
  public static long getTimeSpan(long paramLong1, long paramLong2, int paramInt) {
    return millis2TimeSpan(paramLong1 - paramLong2, paramInt);
  }
  
  public static long getTimeSpan(String paramString1, String paramString2, int paramInt) {
    return getTimeSpan(paramString1, paramString2, getDefaultFormat(), paramInt);
  }
  
  public static long getTimeSpan(String paramString1, String paramString2, DateFormat paramDateFormat, int paramInt) {
    return millis2TimeSpan(string2Millis(paramString1, paramDateFormat) - string2Millis(paramString2, paramDateFormat), paramInt);
  }
  
  public static long getTimeSpan(Date paramDate1, Date paramDate2, int paramInt) {
    return millis2TimeSpan(date2Millis(paramDate1) - date2Millis(paramDate2), paramInt);
  }
  
  public static long getTimeSpanByNow(long paramLong, int paramInt) {
    return getTimeSpan(paramLong, System.currentTimeMillis(), paramInt);
  }
  
  public static long getTimeSpanByNow(String paramString, int paramInt) {
    return getTimeSpan(paramString, getNowString(), getDefaultFormat(), paramInt);
  }
  
  public static long getTimeSpanByNow(String paramString, DateFormat paramDateFormat, int paramInt) {
    return getTimeSpan(paramString, getNowString(paramDateFormat), paramDateFormat, paramInt);
  }
  
  public static long getTimeSpanByNow(Date paramDate, int paramInt) {
    return getTimeSpan(paramDate, new Date(), paramInt);
  }
  
  public static String getUSWeek(long paramLong) {
    return getUSWeek(new Date(paramLong));
  }
  
  public static String getUSWeek(String paramString) {
    return getUSWeek(string2Date(paramString, getDefaultFormat()));
  }
  
  public static String getUSWeek(String paramString, DateFormat paramDateFormat) {
    return getUSWeek(string2Date(paramString, paramDateFormat));
  }
  
  public static String getUSWeek(Date paramDate) {
    return (new SimpleDateFormat("EEEE", Locale.US)).format(paramDate);
  }
  
  public static int getValueByCalendarField(int paramInt) {
    return Calendar.getInstance().get(paramInt);
  }
  
  public static int getValueByCalendarField(long paramLong, int paramInt) {
    Calendar calendar = Calendar.getInstance();
    calendar.setTimeInMillis(paramLong);
    return calendar.get(paramInt);
  }
  
  public static int getValueByCalendarField(String paramString, int paramInt) {
    return getValueByCalendarField(string2Date(paramString, getDefaultFormat()), paramInt);
  }
  
  public static int getValueByCalendarField(String paramString, DateFormat paramDateFormat, int paramInt) {
    return getValueByCalendarField(string2Date(paramString, paramDateFormat), paramInt);
  }
  
  public static int getValueByCalendarField(Date paramDate, int paramInt) {
    Calendar calendar = Calendar.getInstance();
    calendar.setTime(paramDate);
    return calendar.get(paramInt);
  }
  
  private static long getWeeOfToday() {
    Calendar calendar = Calendar.getInstance();
    calendar.set(11, 0);
    calendar.set(13, 0);
    calendar.set(12, 0);
    calendar.set(14, 0);
    return calendar.getTimeInMillis();
  }
  
  public static String getZodiac(int paramInt1, int paramInt2) {
    String[] arrayOfString = ZODIAC;
    int[] arrayOfInt = ZODIAC_FLAGS;
    int i = paramInt1 - 1;
    if (paramInt2 >= arrayOfInt[i]) {
      paramInt1 = i;
    } else {
      paramInt1 = (paramInt1 + 10) % 12;
    } 
    return arrayOfString[paramInt1];
  }
  
  public static String getZodiac(long paramLong) {
    return getZodiac(millis2Date(paramLong));
  }
  
  public static String getZodiac(String paramString) {
    return getZodiac(string2Date(paramString, getDefaultFormat()));
  }
  
  public static String getZodiac(String paramString, DateFormat paramDateFormat) {
    return getZodiac(string2Date(paramString, paramDateFormat));
  }
  
  public static String getZodiac(Date paramDate) {
    Calendar calendar = Calendar.getInstance();
    calendar.setTime(paramDate);
    return getZodiac(calendar.get(2) + 1, calendar.get(5));
  }
  
  public static boolean isAm() {
    boolean bool;
    if (Calendar.getInstance().get(9) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isAm(long paramLong) {
    boolean bool;
    if (getValueByCalendarField(paramLong, 9) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isAm(String paramString) {
    boolean bool;
    if (getValueByCalendarField(paramString, getDefaultFormat(), 9) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isAm(String paramString, DateFormat paramDateFormat) {
    boolean bool;
    if (getValueByCalendarField(paramString, paramDateFormat, 9) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isAm(Date paramDate) {
    boolean bool;
    if (getValueByCalendarField(paramDate, 9) == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isLeapYear(int paramInt) {
    boolean bool;
    if ((paramInt % 4 == 0 && paramInt % 100 != 0) || paramInt % 400 == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isLeapYear(long paramLong) {
    return isLeapYear(millis2Date(paramLong));
  }
  
  public static boolean isLeapYear(String paramString) {
    return isLeapYear(string2Date(paramString, getDefaultFormat()));
  }
  
  public static boolean isLeapYear(String paramString, DateFormat paramDateFormat) {
    return isLeapYear(string2Date(paramString, paramDateFormat));
  }
  
  public static boolean isLeapYear(Date paramDate) {
    Calendar calendar = Calendar.getInstance();
    calendar.setTime(paramDate);
    return isLeapYear(calendar.get(1));
  }
  
  public static boolean isPm() {
    return isAm() ^ true;
  }
  
  public static boolean isPm(long paramLong) {
    return isAm(paramLong) ^ true;
  }
  
  public static boolean isPm(String paramString) {
    return isAm(paramString) ^ true;
  }
  
  public static boolean isPm(String paramString, DateFormat paramDateFormat) {
    return isAm(paramString, paramDateFormat) ^ true;
  }
  
  public static boolean isPm(Date paramDate) {
    return isAm(paramDate) ^ true;
  }
  
  public static boolean isToday(long paramLong) {
    boolean bool;
    long l = getWeeOfToday();
    if (paramLong >= l && paramLong < l + 86400000L) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isToday(String paramString) {
    return isToday(string2Millis(paramString, getDefaultFormat()));
  }
  
  public static boolean isToday(String paramString, DateFormat paramDateFormat) {
    return isToday(string2Millis(paramString, paramDateFormat));
  }
  
  public static boolean isToday(Date paramDate) {
    return isToday(paramDate.getTime());
  }
  
  public static boolean isUsingNetworkProvidedTime() {
    ContentResolver contentResolver = Utils.getApp().getContentResolver();
    boolean bool = false;
    if (Settings.Global.getInt(contentResolver, "auto_time", 0) == 1)
      bool = true; 
    return bool;
  }
  
  public static Date millis2Date(long paramLong) {
    return new Date(paramLong);
  }
  
  static String millis2FitTimeSpan(long paramLong, int paramInt) {
    if (paramInt <= 0)
      return null; 
    int i = Math.min(paramInt, 5);
    String[] arrayOfString = new String[5];
    paramInt = 0;
    arrayOfString[0] = "天";
    arrayOfString[1] = "小时";
    arrayOfString[2] = "分钟";
    arrayOfString[3] = "秒";
    arrayOfString[4] = "毫秒";
    int j = paramLong cmp 0L;
    if (j == 0)
      return "0" + arrayOfString[i - 1]; 
    StringBuilder stringBuilder = new StringBuilder();
    long l = paramLong;
    if (j < 0) {
      stringBuilder.append("-");
      l = -paramLong;
    } 
    while (paramInt < i) {
      (new int[5])[0] = 86400000;
      (new int[5])[1] = 3600000;
      (new int[5])[2] = 60000;
      (new int[5])[3] = 1000;
      (new int[5])[4] = 1;
      j = (new int[5])[paramInt];
      paramLong = l;
      if (l >= j) {
        long l1 = l / j;
        paramLong = l - j * l1;
        stringBuilder.append(l1).append(arrayOfString[paramInt]);
      } 
      paramInt++;
      l = paramLong;
    } 
    return stringBuilder.toString();
  }
  
  public static String millis2String(long paramLong) {
    return millis2String(paramLong, getDefaultFormat());
  }
  
  public static String millis2String(long paramLong, String paramString) {
    return millis2String(paramLong, getSafeDateFormat(paramString));
  }
  
  public static String millis2String(long paramLong, DateFormat paramDateFormat) {
    return paramDateFormat.format(new Date(paramLong));
  }
  
  private static long millis2TimeSpan(long paramLong, int paramInt) {
    return paramLong / paramInt;
  }
  
  public static Date string2Date(String paramString) {
    return string2Date(paramString, getDefaultFormat());
  }
  
  public static Date string2Date(String paramString1, String paramString2) {
    return string2Date(paramString1, getSafeDateFormat(paramString2));
  }
  
  public static Date string2Date(String paramString, DateFormat paramDateFormat) {
    try {
      return paramDateFormat.parse(paramString);
    } catch (ParseException parseException) {
      parseException.printStackTrace();
      return null;
    } 
  }
  
  public static long string2Millis(String paramString) {
    return string2Millis(paramString, getDefaultFormat());
  }
  
  public static long string2Millis(String paramString1, String paramString2) {
    return string2Millis(paramString1, getSafeDateFormat(paramString2));
  }
  
  public static long string2Millis(String paramString, DateFormat paramDateFormat) {
    try {
      return paramDateFormat.parse(paramString).getTime();
    } catch (ParseException parseException) {
      parseException.printStackTrace();
      return -1L;
    } 
  }
  
  private static long timeSpan2Millis(long paramLong, int paramInt) {
    return paramLong * paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\TimeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */