package com.google.android.material.datepicker;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.widget.Adapter;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.core.util.Pair;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.internal.ViewUtils;
import java.util.Calendar;

final class MaterialCalendarGridView extends GridView {
  private final Calendar dayCompute = UtcDates.getUtcCalendar();
  
  private final boolean nestedScrollable;
  
  public MaterialCalendarGridView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialCalendarGridView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public MaterialCalendarGridView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    if (MaterialDatePicker.isFullscreen(getContext())) {
      setNextFocusLeftId(R.id.cancel_button);
      setNextFocusRightId(R.id.confirm_button);
    } 
    this.nestedScrollable = MaterialDatePicker.isNestedScrollable(getContext());
    ViewCompat.setAccessibilityDelegate((View)this, new AccessibilityDelegateCompat() {
          final MaterialCalendarGridView this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            param1AccessibilityNodeInfoCompat.setCollectionInfo(null);
          }
        });
  }
  
  private void gainFocus(int paramInt, Rect paramRect) {
    if (paramInt == 33) {
      setSelection(getAdapter().lastPositionInMonth());
    } else if (paramInt == 130) {
      setSelection(getAdapter().firstPositionInMonth());
    } else {
      super.onFocusChanged(true, paramInt, paramRect);
    } 
  }
  
  private View getChildAtPosition(int paramInt) {
    return getChildAt(paramInt - getFirstVisiblePosition());
  }
  
  private static int horizontalMidPoint(View paramView) {
    return paramView.getLeft() + paramView.getWidth() / 2;
  }
  
  private static boolean skipMonth(Long paramLong1, Long paramLong2, Long paramLong3, Long paramLong4) {
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (paramLong1 != null) {
      bool1 = bool2;
      if (paramLong2 != null) {
        bool1 = bool2;
        if (paramLong3 != null)
          if (paramLong4 == null) {
            bool1 = bool2;
          } else {
            bool1 = bool2;
            if (paramLong3.longValue() <= paramLong2.longValue())
              if (paramLong4.longValue() < paramLong1.longValue()) {
                bool1 = bool2;
              } else {
                bool1 = false;
              }  
          }  
      } 
    } 
    return bool1;
  }
  
  public MonthAdapter getAdapter() {
    return (MonthAdapter)super.getAdapter();
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    getAdapter().notifyDataSetChanged();
  }
  
  protected final void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    MonthAdapter monthAdapter = getAdapter();
    DateSelector<?> dateSelector = monthAdapter.dateSelector;
    CalendarStyle calendarStyle = monthAdapter.calendarStyle;
    int j = Math.max(monthAdapter.firstPositionInMonth(), getFirstVisiblePosition());
    int i = Math.min(monthAdapter.lastPositionInMonth(), getLastVisiblePosition());
    Long long_1 = monthAdapter.getItem(j);
    Long long_2 = monthAdapter.getItem(i);
    for (Pair<Long, Long> pair : dateSelector.getSelectedRanges()) {
      int k;
      int m;
      int n;
      int i1;
      if (pair.first == null || pair.second == null)
        continue; 
      long l1 = ((Long)pair.first).longValue();
      long l2 = ((Long)pair.second).longValue();
      if (skipMonth(long_1, long_2, Long.valueOf(l1), Long.valueOf(l2)))
        continue; 
      boolean bool = ViewUtils.isLayoutRtl((View)this);
      if (l1 < long_1.longValue()) {
        if (monthAdapter.isFirstInRow(j)) {
          k = 0;
        } else if (!bool) {
          k = getChildAtPosition(j - 1).getRight();
        } else {
          k = getChildAtPosition(j - 1).getLeft();
        } 
        n = j;
      } else {
        this.dayCompute.setTimeInMillis(l1);
        n = monthAdapter.dayToPosition(this.dayCompute.get(5));
        k = horizontalMidPoint(getChildAtPosition(n));
      } 
      if (l2 > long_2.longValue()) {
        if (monthAdapter.isLastInRow(i)) {
          m = getWidth();
        } else if (!bool) {
          m = getChildAtPosition(i).getRight();
        } else {
          m = getChildAtPosition(i).getLeft();
        } 
        i1 = i;
      } else {
        this.dayCompute.setTimeInMillis(l2);
        i1 = monthAdapter.dayToPosition(this.dayCompute.get(5));
        m = horizontalMidPoint(getChildAtPosition(i1));
      } 
      int i2 = (int)monthAdapter.getItemId(n);
      int i3 = (int)monthAdapter.getItemId(i1);
      while (i2 <= i3) {
        int i4;
        int i6 = getNumColumns() * i2;
        int i5 = i6 + getNumColumns() - 1;
        View view = getChildAtPosition(i6);
        int i8 = view.getTop();
        int i9 = calendarStyle.day.getTopInset();
        int i10 = view.getBottom();
        int i7 = calendarStyle.day.getBottomInset();
        if (!bool) {
          if (i6 > n) {
            i4 = 0;
          } else {
            i4 = k;
          } 
          if (i1 > i5) {
            i6 = getWidth();
            i5 = i4;
            i4 = i6;
          } else {
            i6 = m;
            i5 = i4;
            i4 = i6;
          } 
        } else {
          if (i1 > i5) {
            i4 = 0;
          } else {
            i4 = m;
          } 
          if (i6 > n) {
            i5 = getWidth();
          } else {
            i5 = k;
          } 
          i6 = i4;
          i4 = i5;
          i5 = i6;
        } 
        paramCanvas.drawRect(i5, (i8 + i9), i4, (i10 - i7), calendarStyle.rangeFill);
        i2++;
      } 
    } 
  }
  
  protected void onFocusChanged(boolean paramBoolean, int paramInt, Rect paramRect) {
    if (paramBoolean) {
      gainFocus(paramInt, paramRect);
    } else {
      super.onFocusChanged(false, paramInt, paramRect);
    } 
  }
  
  public boolean onKeyDown(int paramInt, KeyEvent paramKeyEvent) {
    if (!super.onKeyDown(paramInt, paramKeyEvent))
      return false; 
    int i = getSelectedItemPosition();
    if (i == -1 || (i >= getAdapter().firstPositionInMonth() && i <= getAdapter().lastPositionInMonth()))
      return true; 
    if (19 == paramInt) {
      setSelection(getAdapter().firstPositionInMonth());
      return true;
    } 
    return false;
  }
  
  public void onMeasure(int paramInt1, int paramInt2) {
    if (this.nestedScrollable) {
      super.onMeasure(paramInt1, View.MeasureSpec.makeMeasureSpec(16777215, -2147483648));
      (getLayoutParams()).height = getMeasuredHeight();
    } else {
      super.onMeasure(paramInt1, paramInt2);
    } 
  }
  
  public final void setAdapter(ListAdapter paramListAdapter) {
    if (paramListAdapter instanceof MonthAdapter) {
      super.setAdapter(paramListAdapter);
      return;
    } 
    throw new IllegalArgumentException(String.format("%1$s must have its Adapter set to a %2$s", new Object[] { MaterialCalendarGridView.class.getCanonicalName(), MonthAdapter.class.getCanonicalName() }));
  }
  
  public void setSelection(int paramInt) {
    if (paramInt < getAdapter().firstPositionInMonth()) {
      super.setSelection(getAdapter().firstPositionInMonth());
    } else {
      super.setSelection(paramInt);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\MaterialCalendarGridView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */