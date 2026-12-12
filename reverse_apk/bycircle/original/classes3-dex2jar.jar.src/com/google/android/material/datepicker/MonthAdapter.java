package com.google.android.material.datepicker;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import androidx.core.util.Pair;
import com.google.android.material.R;
import java.util.Collection;
import java.util.Iterator;

class MonthAdapter extends BaseAdapter {
  private static final int MAXIMUM_GRID_CELLS;
  
  static final int MAXIMUM_WEEKS = UtcDates.getUtcCalendar().getMaximum(4);
  
  private static final int NO_DAY_NUMBER = -1;
  
  final CalendarConstraints calendarConstraints;
  
  CalendarStyle calendarStyle;
  
  final DateSelector<?> dateSelector;
  
  final DayViewDecorator dayViewDecorator;
  
  final Month month;
  
  private Collection<Long> previouslySelectedDates;
  
  static {
    MAXIMUM_GRID_CELLS = UtcDates.getUtcCalendar().getMaximum(5) + UtcDates.getUtcCalendar().getMaximum(7) - 1;
  }
  
  MonthAdapter(Month paramMonth, DateSelector<?> paramDateSelector, CalendarConstraints paramCalendarConstraints, DayViewDecorator paramDayViewDecorator) {
    this.month = paramMonth;
    this.dateSelector = paramDateSelector;
    this.calendarConstraints = paramCalendarConstraints;
    this.dayViewDecorator = paramDayViewDecorator;
    this.previouslySelectedDates = paramDateSelector.getSelectedDays();
  }
  
  private String getDayContentDescription(Context paramContext, long paramLong) {
    return DateStrings.getDayContentDescription(paramContext, paramLong, isToday(paramLong), isStartOfRange(paramLong), isEndOfRange(paramLong));
  }
  
  private void initializeStyles(Context paramContext) {
    if (this.calendarStyle == null)
      this.calendarStyle = new CalendarStyle(paramContext); 
  }
  
  private boolean isSelected(long paramLong) {
    Iterator<Long> iterator = this.dateSelector.getSelectedDays().iterator();
    while (iterator.hasNext()) {
      long l = ((Long)iterator.next()).longValue();
      if (UtcDates.canonicalYearMonthDay(paramLong) == UtcDates.canonicalYearMonthDay(l))
        return true; 
    } 
    return false;
  }
  
  private boolean isToday(long paramLong) {
    boolean bool;
    if (UtcDates.getTodayCalendar().getTimeInMillis() == paramLong) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void updateSelectedState(TextView paramTextView, long paramLong, int paramInt) {
    boolean bool;
    CalendarItemStyle calendarItemStyle;
    if (paramTextView == null)
      return; 
    Context context = paramTextView.getContext();
    String str = getDayContentDescription(context, paramLong);
    paramTextView.setContentDescription(str);
    boolean bool1 = this.calendarConstraints.getDateValidator().isValid(paramLong);
    if (bool1) {
      paramTextView.setEnabled(true);
      bool = isSelected(paramLong);
      paramTextView.setSelected(bool);
      if (bool) {
        calendarItemStyle = this.calendarStyle.selectedDay;
      } else if (isToday(paramLong)) {
        calendarItemStyle = this.calendarStyle.todayDay;
      } else {
        calendarItemStyle = this.calendarStyle.day;
      } 
    } else {
      paramTextView.setEnabled(false);
      calendarItemStyle = this.calendarStyle.invalidDay;
      bool = false;
    } 
    if (this.dayViewDecorator != null && paramInt != -1) {
      int j = this.month.year;
      int i = this.month.month;
      calendarItemStyle.styleItem(paramTextView, this.dayViewDecorator.getBackgroundColor(context, j, i, paramInt, bool1, bool), this.dayViewDecorator.getTextColor(context, j, i, paramInt, bool1, bool));
      paramTextView.setCompoundDrawables(this.dayViewDecorator.getCompoundDrawableLeft(context, j, i, paramInt, bool1, bool), this.dayViewDecorator.getCompoundDrawableTop(context, j, i, paramInt, bool1, bool), this.dayViewDecorator.getCompoundDrawableRight(context, j, i, paramInt, bool1, bool), this.dayViewDecorator.getCompoundDrawableBottom(context, j, i, paramInt, bool1, bool));
      paramTextView.setContentDescription(this.dayViewDecorator.getContentDescription(context, j, i, paramInt, bool1, bool, str));
    } else {
      calendarItemStyle.styleItem(paramTextView);
    } 
  }
  
  private void updateSelectedStateForDate(MaterialCalendarGridView paramMaterialCalendarGridView, long paramLong) {
    if (Month.create(paramLong).equals(this.month)) {
      int i = this.month.getDayOfMonth(paramLong);
      updateSelectedState((TextView)paramMaterialCalendarGridView.getChildAt(paramMaterialCalendarGridView.getAdapter().dayToPosition(i) - paramMaterialCalendarGridView.getFirstVisiblePosition()), paramLong, i);
    } 
  }
  
  int dayToPosition(int paramInt) {
    return firstPositionInMonth() + paramInt - 1;
  }
  
  int firstPositionInMonth() {
    return this.month.daysFromStartOfWeekToFirstOfMonth(this.calendarConstraints.getFirstDayOfWeek());
  }
  
  public int getCount() {
    return MAXIMUM_GRID_CELLS;
  }
  
  public Long getItem(int paramInt) {
    return (paramInt < firstPositionInMonth() || paramInt > lastPositionInMonth()) ? null : Long.valueOf(this.month.getDay(positionToDay(paramInt)));
  }
  
  public long getItemId(int paramInt) {
    return (paramInt / this.month.daysInWeek);
  }
  
  public TextView getView(int paramInt, View paramView, ViewGroup paramViewGroup) {
    initializeStyles(paramViewGroup.getContext());
    TextView textView = (TextView)paramView;
    if (paramView == null)
      textView = (TextView)LayoutInflater.from(paramViewGroup.getContext()).inflate(R.layout.mtrl_calendar_day, paramViewGroup, false); 
    int i = paramInt - firstPositionInMonth();
    if (i < 0 || i >= this.month.daysInMonth) {
      textView.setVisibility(8);
      textView.setEnabled(false);
      i = -1;
    } else {
      i++;
      textView.setTag(this.month);
      textView.setText(String.format((textView.getResources().getConfiguration()).locale, "%d", new Object[] { Integer.valueOf(i) }));
      textView.setVisibility(0);
      textView.setEnabled(true);
    } 
    Long long_ = getItem(paramInt);
    if (long_ == null)
      return textView; 
    updateSelectedState(textView, long_.longValue(), i);
    return textView;
  }
  
  public boolean hasStableIds() {
    return true;
  }
  
  boolean isEndOfRange(long paramLong) {
    for (Pair<Long, Long> pair : this.dateSelector.getSelectedRanges()) {
      if (pair.second != null && ((Long)pair.second).longValue() == paramLong)
        return true; 
    } 
    return false;
  }
  
  boolean isFirstInRow(int paramInt) {
    boolean bool;
    if (paramInt % this.month.daysInWeek == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isLastInRow(int paramInt) {
    boolean bool = true;
    if ((paramInt + 1) % this.month.daysInWeek != 0)
      bool = false; 
    return bool;
  }
  
  boolean isStartOfRange(long paramLong) {
    for (Pair<Long, Long> pair : this.dateSelector.getSelectedRanges()) {
      if (pair.first != null && ((Long)pair.first).longValue() == paramLong)
        return true; 
    } 
    return false;
  }
  
  int lastPositionInMonth() {
    return firstPositionInMonth() + this.month.daysInMonth - 1;
  }
  
  int positionToDay(int paramInt) {
    return paramInt - firstPositionInMonth() + 1;
  }
  
  public void updateSelectedStates(MaterialCalendarGridView paramMaterialCalendarGridView) {
    Iterator<Long> iterator = this.previouslySelectedDates.iterator();
    while (iterator.hasNext())
      updateSelectedStateForDate(paramMaterialCalendarGridView, ((Long)iterator.next()).longValue()); 
    DateSelector<?> dateSelector = this.dateSelector;
    if (dateSelector != null) {
      Iterator<Long> iterator1 = dateSelector.getSelectedDays().iterator();
      while (iterator1.hasNext())
        updateSelectedStateForDate(paramMaterialCalendarGridView, ((Long)iterator1.next()).longValue()); 
      this.previouslySelectedDates = this.dateSelector.getSelectedDays();
    } 
  }
  
  boolean withinMonth(int paramInt) {
    boolean bool;
    if (paramInt >= firstPositionInMonth() && paramInt <= lastPositionInMonth()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\MonthAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */