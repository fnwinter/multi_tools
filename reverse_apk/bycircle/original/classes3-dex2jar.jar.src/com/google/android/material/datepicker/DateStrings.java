package com.google.android.material.datepicker;

import android.content.Context;
import androidx.core.util.Pair;
import com.google.android.material.R;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

class DateStrings {
  static Pair<String, String> getDateRangeString(Long paramLong1, Long paramLong2) {
    return getDateRangeString(paramLong1, paramLong2, null);
  }
  
  static Pair<String, String> getDateRangeString(Long paramLong1, Long paramLong2, SimpleDateFormat paramSimpleDateFormat) {
    Date date1;
    Date date2;
    if (paramLong1 == null && paramLong2 == null)
      return Pair.create(null, null); 
    if (paramLong1 == null)
      return Pair.create(null, getDateString(paramLong2.longValue(), paramSimpleDateFormat)); 
    if (paramLong2 == null)
      return Pair.create(getDateString(paramLong1.longValue(), paramSimpleDateFormat), null); 
    Calendar calendar1 = UtcDates.getTodayCalendar();
    Calendar calendar2 = UtcDates.getUtcCalendar();
    calendar2.setTimeInMillis(paramLong1.longValue());
    Calendar calendar3 = UtcDates.getUtcCalendar();
    calendar3.setTimeInMillis(paramLong2.longValue());
    if (paramSimpleDateFormat != null) {
      date1 = new Date(paramLong1.longValue());
      date2 = new Date(paramLong2.longValue());
      return Pair.create(paramSimpleDateFormat.format(date1), paramSimpleDateFormat.format(date2));
    } 
    return (calendar2.get(1) == calendar3.get(1)) ? ((calendar2.get(1) == calendar1.get(1)) ? Pair.create(getMonthDay(date1.longValue(), Locale.getDefault()), getMonthDay(date2.longValue(), Locale.getDefault())) : Pair.create(getMonthDay(date1.longValue(), Locale.getDefault()), getYearMonthDay(date2.longValue(), Locale.getDefault()))) : Pair.create(getYearMonthDay(date1.longValue(), Locale.getDefault()), getYearMonthDay(date2.longValue(), Locale.getDefault()));
  }
  
  static String getDateString(long paramLong) {
    return getDateString(paramLong, null);
  }
  
  static String getDateString(long paramLong, SimpleDateFormat paramSimpleDateFormat) {
    return (paramSimpleDateFormat != null) ? paramSimpleDateFormat.format(new Date(paramLong)) : (isDateWithinCurrentYear(paramLong) ? getMonthDay(paramLong) : getYearMonthDay(paramLong));
  }
  
  static String getDayContentDescription(Context paramContext, long paramLong, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    String str2 = getOptionalYearMonthDayOfWeekDay(paramLong);
    String str1 = str2;
    if (paramBoolean1)
      str1 = String.format(paramContext.getString(R.string.mtrl_picker_today_description), new Object[] { str2 }); 
    return paramBoolean2 ? String.format(paramContext.getString(R.string.mtrl_picker_start_date_description), new Object[] { str1 }) : (paramBoolean3 ? String.format(paramContext.getString(R.string.mtrl_picker_end_date_description), new Object[] { str1 }) : str1);
  }
  
  static String getMonthDay(long paramLong) {
    return getMonthDay(paramLong, Locale.getDefault());
  }
  
  static String getMonthDay(long paramLong, Locale paramLocale) {
    return UtcDates.getAbbrMonthDayFormat(paramLocale).format(new Date(paramLong));
  }
  
  static String getMonthDayOfWeekDay(long paramLong) {
    return getMonthDayOfWeekDay(paramLong, Locale.getDefault());
  }
  
  static String getMonthDayOfWeekDay(long paramLong, Locale paramLocale) {
    return UtcDates.getMonthWeekdayDayFormat(paramLocale).format(new Date(paramLong));
  }
  
  static String getOptionalYearMonthDayOfWeekDay(long paramLong) {
    return isDateWithinCurrentYear(paramLong) ? getMonthDayOfWeekDay(paramLong) : getYearMonthDayOfWeekDay(paramLong);
  }
  
  static String getYearContentDescription(Context paramContext, int paramInt) {
    return (UtcDates.getTodayCalendar().get(1) == paramInt) ? String.format(paramContext.getString(R.string.mtrl_picker_navigate_to_current_year_description), new Object[] { Integer.valueOf(paramInt) }) : String.format(paramContext.getString(R.string.mtrl_picker_navigate_to_year_description), new Object[] { Integer.valueOf(paramInt) });
  }
  
  static String getYearMonth(long paramLong) {
    return UtcDates.getYearMonthFormat(Locale.getDefault()).format(new Date(paramLong));
  }
  
  static String getYearMonthDay(long paramLong) {
    return getYearMonthDay(paramLong, Locale.getDefault());
  }
  
  static String getYearMonthDay(long paramLong, Locale paramLocale) {
    return UtcDates.getYearAbbrMonthDayFormat(paramLocale).format(new Date(paramLong));
  }
  
  static String getYearMonthDayOfWeekDay(long paramLong) {
    return getYearMonthDayOfWeekDay(paramLong, Locale.getDefault());
  }
  
  static String getYearMonthDayOfWeekDay(long paramLong, Locale paramLocale) {
    return UtcDates.getYearMonthWeekdayDayFormat(paramLocale).format(new Date(paramLong));
  }
  
  private static boolean isDateWithinCurrentYear(long paramLong) {
    Calendar calendar1 = UtcDates.getTodayCalendar();
    Calendar calendar2 = UtcDates.getUtcCalendar();
    calendar2.setTimeInMillis(paramLong);
    boolean bool = true;
    if (calendar1.get(1) != calendar2.get(1))
      bool = false; 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\DateStrings.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */