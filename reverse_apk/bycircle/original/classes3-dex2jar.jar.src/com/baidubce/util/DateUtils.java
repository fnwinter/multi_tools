package com.baidubce.util;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;

public class DateUtils {
  private static String DATA_TIME_AlternateIso8601_FORMAT = "yyyy-MM-dd'T'HH:mm:ss'Z'";
  
  private static String DATA_TIME_Rfc822_FORMAT = "EEE, dd MMM yyyy HH:mm:ss 'GMT'";
  
  public static String alternateIso8601DateFormat(Date paramDate) {
    return (new SimpleDateFormat(DATA_TIME_AlternateIso8601_FORMAT, Locale.ENGLISH)).format(Long.valueOf(paramDate.getTime() - 28800000L));
  }
  
  public static Date parseAlternateIso8601Date(String paramString) throws ParseException {
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(DATA_TIME_AlternateIso8601_FORMAT);
    simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
    return simpleDateFormat.parse(paramString);
  }
  
  public static Date parseRfc822Date(String paramString) {
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(DATA_TIME_Rfc822_FORMAT, Locale.ENGLISH);
    simpleDateFormat.setTimeZone(TimeZone.getTimeZone("GMT"));
    new Date();
    try {
      return simpleDateFormat.parse(paramString);
    } catch (ParseException parseException) {
      parseException.printStackTrace();
      return null;
    } 
  }
  
  public static String rfc822DateFormat() {
    return rfc822DateFormat(new Date());
  }
  
  public static String rfc822DateFormat(Date paramDate) {
    Calendar calendar = Calendar.getInstance();
    calendar.setTime(paramDate);
    calendar.set(10, calendar.get(10) - 8);
    return (new SimpleDateFormat(DATA_TIME_Rfc822_FORMAT, Locale.ENGLISH)).format(calendar.getTime());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\DateUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */