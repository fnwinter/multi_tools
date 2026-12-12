package com.aigestudio.wheelpicker.widgets;

import android.content.Context;
import android.util.AttributeSet;
import com.aigestudio.wheelpicker.WheelPicker;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class WheelDayPicker extends WheelPicker implements IWheelDayPicker {
  private static final Map<Integer, List<Integer>> DAYS = new HashMap<>();
  
  private Calendar mCalendar;
  
  private int mMonth;
  
  private int mSelectedDay;
  
  private int mYear;
  
  public WheelDayPicker(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public WheelDayPicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    Calendar calendar = Calendar.getInstance();
    this.mCalendar = calendar;
    this.mYear = calendar.get(1);
    this.mMonth = this.mCalendar.get(2);
    updateDays();
    this.mSelectedDay = this.mCalendar.get(5);
    updateSelectedDay();
  }
  
  private void updateDays() {
    Calendar calendar = this.mCalendar;
    int i = this.mYear;
    byte b = 1;
    calendar.set(1, i);
    this.mCalendar.set(2, this.mMonth);
    i = this.mCalendar.getActualMaximum(5);
    List<Integer> list2 = DAYS.get(Integer.valueOf(i));
    List<Integer> list1 = list2;
    if (list2 == null) {
      list1 = new ArrayList();
      while (b <= i) {
        list1.add(Integer.valueOf(b));
        b++;
      } 
      DAYS.put(Integer.valueOf(i), list1);
    } 
    super.setData(list1);
  }
  
  private void updateSelectedDay() {
    setSelectedItemPosition(this.mSelectedDay - 1);
  }
  
  public int getCurrentDay() {
    return Integer.valueOf(String.valueOf(getData().get(getCurrentItemPosition()))).intValue();
  }
  
  public int getMonth() {
    return this.mMonth;
  }
  
  public int getSelectedDay() {
    return this.mSelectedDay;
  }
  
  public int getYear() {
    return this.mYear;
  }
  
  public void setData(List paramList) {
    throw new UnsupportedOperationException("You can not invoke setData in WheelDayPicker");
  }
  
  public void setMonth(int paramInt) {
    this.mMonth = paramInt - 1;
    updateDays();
  }
  
  public void setSelectedDay(int paramInt) {
    this.mSelectedDay = paramInt;
    updateSelectedDay();
  }
  
  public void setYear(int paramInt) {
    this.mYear = paramInt;
    updateDays();
  }
  
  public void setYearAndMonth(int paramInt1, int paramInt2) {
    this.mYear = paramInt1;
    this.mMonth = paramInt2 - 1;
    updateDays();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\widgets\WheelDayPicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */