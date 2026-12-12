package com.google.android.material.timepicker;

import android.content.Context;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Checkable;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import com.google.android.material.R;
import com.google.android.material.button.MaterialButtonToggleGroup;
import com.google.android.material.chip.Chip;
import java.util.Locale;

class TimePickerView extends ConstraintLayout implements TimePickerControls {
  static final String GENERIC_VIEW_ACCESSIBILITY_CLASS_NAME = "android.view.View";
  
  private final ClockFaceView clockFace;
  
  private final ClockHandView clockHandView;
  
  private final Chip hourView;
  
  private final Chip minuteView;
  
  private OnDoubleTapListener onDoubleTapListener;
  
  private OnPeriodChangeListener onPeriodChangeListener;
  
  private OnSelectionChange onSelectionChangeListener;
  
  private final View.OnClickListener selectionListener = new View.OnClickListener() {
      final TimePickerView this$0;
      
      public void onClick(View param1View) {
        if (TimePickerView.this.onSelectionChangeListener != null)
          TimePickerView.this.onSelectionChangeListener.onSelectionChanged(((Integer)param1View.getTag(R.id.selection_type)).intValue()); 
      }
    };
  
  private final MaterialButtonToggleGroup toggle;
  
  public TimePickerView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public TimePickerView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public TimePickerView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    LayoutInflater.from(paramContext).inflate(R.layout.material_timepicker, (ViewGroup)this);
    this.clockFace = (ClockFaceView)findViewById(R.id.material_clock_face);
    MaterialButtonToggleGroup materialButtonToggleGroup = (MaterialButtonToggleGroup)findViewById(R.id.material_clock_period_toggle);
    this.toggle = materialButtonToggleGroup;
    materialButtonToggleGroup.addOnButtonCheckedListener(new TimePickerView$$ExternalSyntheticLambda0(this));
    this.minuteView = (Chip)findViewById(R.id.material_minute_tv);
    this.hourView = (Chip)findViewById(R.id.material_hour_tv);
    this.clockHandView = (ClockHandView)findViewById(R.id.material_clock_hand);
    setupDoubleTap();
    setUpDisplay();
  }
  
  private void setUpDisplay() {
    this.minuteView.setTag(R.id.selection_type, Integer.valueOf(12));
    this.hourView.setTag(R.id.selection_type, Integer.valueOf(10));
    this.minuteView.setOnClickListener(this.selectionListener);
    this.hourView.setOnClickListener(this.selectionListener);
    this.minuteView.setAccessibilityClassName("android.view.View");
    this.hourView.setAccessibilityClassName("android.view.View");
  }
  
  private void setupDoubleTap() {
    View.OnTouchListener onTouchListener = new View.OnTouchListener() {
        final TimePickerView this$0;
        
        final GestureDetector val$gestureDetector;
        
        public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
          return ((Checkable)param1View).isChecked() ? gestureDetector.onTouchEvent(param1MotionEvent) : false;
        }
      };
    this.minuteView.setOnTouchListener(onTouchListener);
    this.hourView.setOnTouchListener(onTouchListener);
  }
  
  private void updateSelection(Chip paramChip, boolean paramBoolean) {
    boolean bool;
    paramChip.setChecked(paramBoolean);
    if (paramBoolean) {
      bool = true;
    } else {
      bool = false;
    } 
    paramChip.setAccessibilityLiveRegion(bool);
  }
  
  public void addOnRotateListener(ClockHandView.OnRotateListener paramOnRotateListener) {
    this.clockHandView.addOnRotateListener(paramOnRotateListener);
  }
  
  int getCurrentLevel() {
    return this.clockFace.getCurrentLevel();
  }
  
  protected void onVisibilityChanged(View paramView, int paramInt) {
    super.onVisibilityChanged(paramView, paramInt);
    if (paramView == this && paramInt == 0)
      this.hourView.sendAccessibilityEvent(8); 
  }
  
  public void setActiveSelection(int paramInt) {
    boolean bool1;
    Chip chip = this.minuteView;
    boolean bool2 = true;
    if (paramInt == 12) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    updateSelection(chip, bool1);
    chip = this.hourView;
    if (paramInt == 10) {
      bool1 = bool2;
    } else {
      bool1 = false;
    } 
    updateSelection(chip, bool1);
  }
  
  public void setAnimateOnTouchUp(boolean paramBoolean) {
    this.clockHandView.setAnimateOnTouchUp(paramBoolean);
  }
  
  void setCurrentLevel(int paramInt) {
    this.clockFace.setCurrentLevel(paramInt);
  }
  
  public void setHandRotation(float paramFloat) {
    this.clockHandView.setHandRotation(paramFloat);
  }
  
  public void setHandRotation(float paramFloat, boolean paramBoolean) {
    this.clockHandView.setHandRotation(paramFloat, paramBoolean);
  }
  
  public void setHourClickDelegate(AccessibilityDelegateCompat paramAccessibilityDelegateCompat) {
    ViewCompat.setAccessibilityDelegate((View)this.minuteView, paramAccessibilityDelegateCompat);
  }
  
  public void setMinuteHourDelegate(AccessibilityDelegateCompat paramAccessibilityDelegateCompat) {
    ViewCompat.setAccessibilityDelegate((View)this.hourView, paramAccessibilityDelegateCompat);
  }
  
  public void setOnActionUpListener(ClockHandView.OnActionUpListener paramOnActionUpListener) {
    this.clockHandView.setOnActionUpListener(paramOnActionUpListener);
  }
  
  void setOnDoubleTapListener(OnDoubleTapListener paramOnDoubleTapListener) {
    this.onDoubleTapListener = paramOnDoubleTapListener;
  }
  
  void setOnPeriodChangeListener(OnPeriodChangeListener paramOnPeriodChangeListener) {
    this.onPeriodChangeListener = paramOnPeriodChangeListener;
  }
  
  void setOnSelectionChangeListener(OnSelectionChange paramOnSelectionChange) {
    this.onSelectionChangeListener = paramOnSelectionChange;
  }
  
  public void setValues(String[] paramArrayOfString, int paramInt) {
    this.clockFace.setValues(paramArrayOfString, paramInt);
  }
  
  public void showToggle() {
    this.toggle.setVisibility(0);
  }
  
  public void updateTime(int paramInt1, int paramInt2, int paramInt3) {
    if (paramInt1 == 1) {
      paramInt1 = R.id.material_clock_period_pm_button;
    } else {
      paramInt1 = R.id.material_clock_period_am_button;
    } 
    this.toggle.check(paramInt1);
    Locale locale = (getResources().getConfiguration()).locale;
    String str1 = String.format(locale, "%02d", new Object[] { Integer.valueOf(paramInt3) });
    String str2 = String.format(locale, "%02d", new Object[] { Integer.valueOf(paramInt2) });
    if (!TextUtils.equals(this.minuteView.getText(), str1))
      this.minuteView.setText(str1); 
    if (!TextUtils.equals(this.hourView.getText(), str2))
      this.hourView.setText(str2); 
  }
  
  static interface OnDoubleTapListener {
    void onDoubleTap();
  }
  
  static interface OnPeriodChangeListener {
    void onPeriodChange(int param1Int);
  }
  
  static interface OnSelectionChange {
    void onSelectionChanged(int param1Int);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\timepicker\TimePickerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */