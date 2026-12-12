package com.google.android.material.datepicker;

import android.content.res.Resources;
import android.icu.text.DateFormat;
import android.icu.text.DisplayContext;
import android.icu.util.TimeZone;
import com.google.android.material.R;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Locale;
import java.util.TimeZone;
import java.util.concurrent.atomic.AtomicReference;

class UtcDates {
  static final String UTC = "UTC";
  
  static AtomicReference<TimeSource> timeSourceRef = new AtomicReference<>();
  
  static long canonicalYearMonthDay(long paramLong) {
    Calendar calendar = getUtcCalendar();
    calendar.setTimeInMillis(paramLong);
    return getDayCopy(calendar).getTimeInMillis();
  }
  
  private static int findCharactersInDateFormatPattern(String paramString1, String paramString2, int paramInt1, int paramInt2) {
    while (paramInt2 >= 0 && paramInt2 < paramString1.length() && paramString2.indexOf(paramString1.charAt(paramInt2)) == -1) {
      int i = paramInt2;
      if (paramString1.charAt(paramInt2) == '\'')
        while (true) {
          paramInt2 += paramInt1;
          i = paramInt2;
          if (paramInt2 >= 0) {
            i = paramInt2;
            if (paramInt2 < paramString1.length()) {
              i = paramInt2;
              if (paramString1.charAt(paramInt2) != '\'')
                continue; 
            } 
          } 
          break;
        }  
      paramInt2 = i + paramInt1;
    } 
    return paramInt2;
  }
  
  static DateFormat getAbbrMonthDayFormat(Locale paramLocale) {
    return getAndroidFormat("MMMd", paramLocale);
  }
  
  private static DateFormat getAndroidFormat(String paramString, Locale paramLocale) {
    DateFormat dateFormat = DateFormat.getInstanceForSkeleton(paramString, paramLocale);
    dateFormat.setTimeZone(getUtcAndroidTimeZone());
    dateFormat.setContext(DisplayContext.CAPITALIZATION_FOR_STANDALONE);
    return dateFormat;
  }
  
  static String getDatePatternAsInputFormat(String paramString) {
    return paramString.replaceAll("[^dMy/\\-.]", "").replaceAll("d{1,2}", "dd").replaceAll("M{1,2}", "MM").replaceAll("y{1,4}", "yyyy").replaceAll("\\.$", "").replaceAll("My", "M/y");
  }
  
  static Calendar getDayCopy(Calendar paramCalendar) {
    Calendar calendar = getUtcCalendarOf(paramCalendar);
    paramCalendar = getUtcCalendar();
    paramCalendar.set(calendar.get(1), calendar.get(2), calendar.get(5));
    return paramCalendar;
  }
  
  static SimpleDateFormat getDefaultTextInputFormat() {
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(getDatePatternAsInputFormat(((SimpleDateFormat)DateFormat.getDateInstance(3, Locale.getDefault())).toPattern()), Locale.getDefault());
    simpleDateFormat.setTimeZone(getTimeZone());
    simpleDateFormat.setLenient(false);
    return simpleDateFormat;
  }
  
  static String getDefaultTextInputHint(Resources paramResources, SimpleDateFormat paramSimpleDateFormat) {
    String str2 = paramSimpleDateFormat.toPattern();
    String str3 = paramResources.getString(R.string.mtrl_picker_text_input_year_abbr);
    String str4 = paramResources.getString(R.string.mtrl_picker_text_input_month_abbr);
    String str5 = paramResources.getString(R.string.mtrl_picker_text_input_day_abbr);
    String str1 = str2;
    if (Locale.getDefault().getLanguage().equals(Locale.KOREAN.getLanguage()))
      str1 = str2.replaceAll("d+", "d").replaceAll("M+", "M").replaceAll("y+", "y"); 
    return str1.replace("d", str5).replace("M", str4).replace("y", str3);
  }
  
  private static DateFormat getFormat(int paramInt, Locale paramLocale) {
    DateFormat dateFormat = DateFormat.getDateInstance(paramInt, paramLocale);
    dateFormat.setTimeZone(getTimeZone());
    return dateFormat;
  }
  
  static DateFormat getFullFormat() {
    return getFullFormat(Locale.getDefault());
  }
  
  static DateFormat getFullFormat(Locale paramLocale) {
    return getFormat(0, paramLocale);
  }
  
  static DateFormat getMediumFormat() {
    return getMediumFormat(Locale.getDefault());
  }
  
  static DateFormat getMediumFormat(Locale paramLocale) {
    return getFormat(2, paramLocale);
  }
  
  static DateFormat getMediumNoYear() {
    return getMediumNoYear(Locale.getDefault());
  }
  
  static DateFormat getMediumNoYear(Locale paramLocale) {
    SimpleDateFormat simpleDateFormat = (SimpleDateFormat)getMediumFormat(paramLocale);
    simpleDateFormat.applyPattern(removeYearFromDateFormatPattern(simpleDateFormat.toPattern()));
    return simpleDateFormat;
  }
  
  static DateFormat getMonthWeekdayDayFormat(Locale paramLocale) {
    return getAndroidFormat("MMMMEEEEd", paramLocale);
  }
  
  static DateFormat getNormalizedFormat(DateFormat paramDateFormat) {
    paramDateFormat = (DateFormat)paramDateFormat.clone();
    paramDateFormat.setTimeZone(getTimeZone());
    return paramDateFormat;
  }
  
  static SimpleDateFormat getSimpleFormat(String paramString) {
    return getSimpleFormat(paramString, Locale.getDefault());
  }
  
  private static SimpleDateFormat getSimpleFormat(String paramString, Locale paramLocale) {
    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(paramString, paramLocale);
    simpleDateFormat.setTimeZone(getTimeZone());
    return simpleDateFormat;
  }
  
  static TimeSource getTimeSource() {
    TimeSource timeSource2 = timeSourceRef.get();
    TimeSource timeSource1 = timeSource2;
    if (timeSource2 == null)
      timeSource1 = TimeSource.system(); 
    return timeSource1;
  }
  
  private static TimeZone getTimeZone() {
    return TimeZone.getTimeZone("UTC");
  }
  
  static Calendar getTodayCalendar() {
    Calendar calendar = getTimeSource().now();
    calendar.set(11, 0);
    calendar.set(12, 0);
    calendar.set(13, 0);
    calendar.set(14, 0);
    calendar.setTimeZone(getTimeZone());
    return calendar;
  }
  
  private static TimeZone getUtcAndroidTimeZone() {
    return TimeZone.getTimeZone("UTC");
  }
  
  static Calendar getUtcCalendar() {
    return getUtcCalendarOf(null);
  }
  
  static Calendar getUtcCalendarOf(Calendar paramCalendar) {
    Calendar calendar = Calendar.getInstance(getTimeZone());
    if (paramCalendar == null) {
      calendar.clear();
    } else {
      calendar.setTimeInMillis(paramCalendar.getTimeInMillis());
    } 
    return calendar;
  }
  
  static DateFormat getYearAbbrMonthDayFormat(Locale paramLocale) {
    return getAndroidFormat("yMMMd", paramLocale);
  }
  
  static DateFormat getYearMonthFormat(Locale paramLocale) {
    return getAndroidFormat("yMMMM", paramLocale);
  }
  
  static DateFormat getYearMonthWeekdayDayFormat(Locale paramLocale) {
    return getAndroidFormat("yMMMMEEEEd", paramLocale);
  }
  
  private static String removeYearFromDateFormatPattern(String paramString) {
    int i = findCharactersInDateFormatPattern(paramString, "yY", 1, 0);
    if (i >= paramString.length())
      return paramString; 
    String str = "EMd";
    int j = findCharactersInDateFormatPattern(paramString, "EMd", 1, i);
    if (j < paramString.length())
      str = "EMd,"; 
    return paramString.replace(paramString.substring(findCharactersInDateFormatPattern(paramString, str, -1, i) + 1, j), " ").trim();
  }
  
  static void setTimeSource(TimeSource paramTimeSource) {
    timeSourceRef.set(paramTimeSource);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\UtcDates.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */