package com.google.android.material.timepicker;

import android.content.Context;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import androidx.core.content.ContextCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;

class TimePickerClockPresenter implements ClockHandView.OnRotateListener, TimePickerView.OnSelectionChange, TimePickerView.OnPeriodChangeListener, ClockHandView.OnActionUpListener, TimePickerPresenter {
  private static final int DEGREES_PER_HOUR = 30;
  
  private static final int DEGREES_PER_MINUTE = 6;
  
  private static final String[] HOUR_CLOCK_24_VALUES;
  
  private static final String[] HOUR_CLOCK_VALUES = new String[] { 
      "12", "1", "2", "3", "4", "5", "6", "7", "8", "9", 
      "10", "11" };
  
  private static final String[] MINUTE_CLOCK_VALUES;
  
  private boolean broadcasting = false;
  
  private float hourRotation;
  
  private float minuteRotation;
  
  private final TimeModel time;
  
  private final TimePickerView timePickerView;
  
  static {
    HOUR_CLOCK_24_VALUES = new String[] { 
        "00", "1", "2", "3", "4", "5", "6", "7", "8", "9", 
        "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", 
        "20", "21", "22", "23" };
    MINUTE_CLOCK_VALUES = new String[] { 
        "00", "5", "10", "15", "20", "25", "30", "35", "40", "45", 
        "50", "55" };
  }
  
  public TimePickerClockPresenter(TimePickerView paramTimePickerView, TimeModel paramTimeModel) {
    this.timePickerView = paramTimePickerView;
    this.time = paramTimeModel;
    initialize();
  }
  
  private String[] getHourClockValues() {
    String[] arrayOfString;
    if (this.time.format == 1) {
      arrayOfString = HOUR_CLOCK_24_VALUES;
    } else {
      arrayOfString = HOUR_CLOCK_VALUES;
    } 
    return arrayOfString;
  }
  
  private int getHourRotation() {
    return this.time.getHourForDisplay() * 30 % 360;
  }
  
  private void performHapticFeedback(int paramInt1, int paramInt2) {
    if (this.time.minute != paramInt2 || this.time.hour != paramInt1)
      this.timePickerView.performHapticFeedback(4); 
  }
  
  private void updateCurrentLevel() {
    int i = this.time.selection;
    byte b2 = 1;
    byte b1 = b2;
    if (i == 10) {
      b1 = b2;
      if (this.time.format == 1) {
        b1 = b2;
        if (this.time.hour >= 12)
          b1 = 2; 
      } 
    } 
    this.timePickerView.setCurrentLevel(b1);
  }
  
  private void updateTime() {
    this.timePickerView.updateTime(this.time.period, this.time.getHourForDisplay(), this.time.minute);
  }
  
  private void updateValues() {
    updateValues(HOUR_CLOCK_VALUES, "%d");
    updateValues(HOUR_CLOCK_24_VALUES, "%d");
    updateValues(MINUTE_CLOCK_VALUES, "%02d");
  }
  
  private void updateValues(String[] paramArrayOfString, String paramString) {
    for (byte b = 0; b < paramArrayOfString.length; b++)
      paramArrayOfString[b] = TimeModel.formatText(this.timePickerView.getResources(), paramArrayOfString[b], paramString); 
  }
  
  public void hide() {
    this.timePickerView.setVisibility(8);
  }
  
  public void initialize() {
    if (this.time.format == 0)
      this.timePickerView.showToggle(); 
    this.timePickerView.addOnRotateListener(this);
    this.timePickerView.setOnSelectionChangeListener(this);
    this.timePickerView.setOnPeriodChangeListener(this);
    this.timePickerView.setOnActionUpListener(this);
    updateValues();
    invalidate();
  }
  
  public void invalidate() {
    this.hourRotation = getHourRotation();
    this.minuteRotation = (this.time.minute * 6);
    setSelection(this.time.selection, false);
    updateTime();
  }
  
  public void onActionUp(float paramFloat, boolean paramBoolean) {
    this.broadcasting = true;
    int j = this.time.minute;
    int i = this.time.hour;
    if (this.time.selection == 10) {
      this.timePickerView.setHandRotation(this.hourRotation, false);
      AccessibilityManager accessibilityManager = (AccessibilityManager)ContextCompat.getSystemService(this.timePickerView.getContext(), AccessibilityManager.class);
      if (accessibilityManager == null || !accessibilityManager.isTouchExplorationEnabled())
        setSelection(12, true); 
    } else {
      int k = Math.round(paramFloat);
      if (!paramBoolean) {
        k = (k + 15) / 30;
        this.time.setMinute(k * 5);
        this.minuteRotation = (this.time.minute * 6);
      } 
      this.timePickerView.setHandRotation(this.minuteRotation, paramBoolean);
    } 
    this.broadcasting = false;
    updateTime();
    performHapticFeedback(i, j);
  }
  
  public void onPeriodChange(int paramInt) {
    this.time.setPeriod(paramInt);
  }
  
  public void onRotate(float paramFloat, boolean paramBoolean) {
    if (!this.broadcasting && !paramBoolean) {
      int j = this.time.hour;
      int k = this.time.minute;
      int i = Math.round(paramFloat);
      if (this.time.selection == 12) {
        this.time.setMinute((i + 3) / 6);
        this.minuteRotation = (float)Math.floor((this.time.minute * 6));
      } else {
        int m = (i + 15) / 30;
        i = m;
        if (this.time.format == 1) {
          m %= 12;
          i = m;
          if (this.timePickerView.getCurrentLevel() == 2)
            i = m + 12; 
        } 
        this.time.setHour(i);
        this.hourRotation = getHourRotation();
      } 
      updateTime();
      performHapticFeedback(j, k);
    } 
  }
  
  public void onSelectionChanged(int paramInt) {
    setSelection(paramInt, true);
  }
  
  void setSelection(int paramInt, boolean paramBoolean) {
    float f;
    int i;
    boolean bool;
    String[] arrayOfString;
    if (paramInt == 12) {
      bool = true;
    } else {
      bool = false;
    } 
    this.timePickerView.setAnimateOnTouchUp(bool);
    this.time.selection = paramInt;
    TimePickerView timePickerView2 = this.timePickerView;
    if (bool) {
      arrayOfString = MINUTE_CLOCK_VALUES;
    } else {
      arrayOfString = getHourClockValues();
    } 
    if (bool) {
      i = R.string.material_minute_suffix;
    } else {
      i = this.time.getHourContentDescriptionResId();
    } 
    timePickerView2.setValues(arrayOfString, i);
    updateCurrentLevel();
    TimePickerView timePickerView1 = this.timePickerView;
    if (bool) {
      f = this.minuteRotation;
    } else {
      f = this.hourRotation;
    } 
    timePickerView1.setHandRotation(f, paramBoolean);
    this.timePickerView.setActiveSelection(paramInt);
    this.timePickerView.setMinuteHourDelegate(new ClickActionDelegate(this.timePickerView.getContext(), R.string.material_hour_selection) {
          final TimePickerClockPresenter this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            param1AccessibilityNodeInfoCompat.setContentDescription(param1View.getResources().getString(TimePickerClockPresenter.this.time.getHourContentDescriptionResId(), new Object[] { String.valueOf(TimePickerClockPresenter.access$000(this.this$0).getHourForDisplay()) }));
          }
        });
    this.timePickerView.setHourClickDelegate(new ClickActionDelegate(this.timePickerView.getContext(), R.string.material_minute_selection) {
          final TimePickerClockPresenter this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            param1AccessibilityNodeInfoCompat.setContentDescription(param1View.getResources().getString(R.string.material_minute_suffix, new Object[] { String.valueOf((TimePickerClockPresenter.access$000(this.this$0)).minute) }));
          }
        });
  }
  
  public void show() {
    this.timePickerView.setVisibility(0);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\timepicker\TimePickerClockPresenter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */