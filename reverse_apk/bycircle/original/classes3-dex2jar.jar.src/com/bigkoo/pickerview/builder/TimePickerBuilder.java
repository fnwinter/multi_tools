package com.bigkoo.pickerview.builder;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import com.bigkoo.pickerview.configure.PickerOptions;
import com.bigkoo.pickerview.listener.CustomListener;
import com.bigkoo.pickerview.listener.OnTimeSelectChangeListener;
import com.bigkoo.pickerview.listener.OnTimeSelectListener;
import com.bigkoo.pickerview.view.TimePickerView;
import com.contrarywind.view.WheelView;
import java.util.Calendar;

public class TimePickerBuilder {
  private PickerOptions mPickerOptions;
  
  public TimePickerBuilder(Context paramContext, OnTimeSelectListener paramOnTimeSelectListener) {
    PickerOptions pickerOptions = new PickerOptions(2);
    this.mPickerOptions = pickerOptions;
    pickerOptions.context = paramContext;
    this.mPickerOptions.timeSelectListener = paramOnTimeSelectListener;
  }
  
  public TimePickerBuilder addOnCancelClickListener(View.OnClickListener paramOnClickListener) {
    this.mPickerOptions.cancelListener = paramOnClickListener;
    return this;
  }
  
  public TimePickerView build() {
    return new TimePickerView(this.mPickerOptions);
  }
  
  public TimePickerBuilder isAlphaGradient(boolean paramBoolean) {
    this.mPickerOptions.isAlphaGradient = paramBoolean;
    return this;
  }
  
  public TimePickerBuilder isCenterLabel(boolean paramBoolean) {
    this.mPickerOptions.isCenterLabel = paramBoolean;
    return this;
  }
  
  public TimePickerBuilder isCyclic(boolean paramBoolean) {
    this.mPickerOptions.cyclic = paramBoolean;
    return this;
  }
  
  public TimePickerBuilder isDialog(boolean paramBoolean) {
    this.mPickerOptions.isDialog = paramBoolean;
    return this;
  }
  
  @Deprecated
  public TimePickerBuilder setBackgroundId(int paramInt) {
    this.mPickerOptions.outSideColor = paramInt;
    return this;
  }
  
  public TimePickerBuilder setBgColor(int paramInt) {
    this.mPickerOptions.bgColorWheel = paramInt;
    return this;
  }
  
  public TimePickerBuilder setCancelColor(int paramInt) {
    this.mPickerOptions.textColorCancel = paramInt;
    return this;
  }
  
  public TimePickerBuilder setCancelText(String paramString) {
    this.mPickerOptions.textContentCancel = paramString;
    return this;
  }
  
  public TimePickerBuilder setContentTextSize(int paramInt) {
    this.mPickerOptions.textSizeContent = paramInt;
    return this;
  }
  
  public TimePickerBuilder setDate(Calendar paramCalendar) {
    this.mPickerOptions.date = paramCalendar;
    return this;
  }
  
  public TimePickerBuilder setDecorView(ViewGroup paramViewGroup) {
    this.mPickerOptions.decorView = paramViewGroup;
    return this;
  }
  
  public TimePickerBuilder setDividerColor(int paramInt) {
    this.mPickerOptions.dividerColor = paramInt;
    return this;
  }
  
  public TimePickerBuilder setDividerType(WheelView.DividerType paramDividerType) {
    this.mPickerOptions.dividerType = paramDividerType;
    return this;
  }
  
  public TimePickerBuilder setGravity(int paramInt) {
    this.mPickerOptions.textGravity = paramInt;
    return this;
  }
  
  public TimePickerBuilder setItemVisibleCount(int paramInt) {
    this.mPickerOptions.itemsVisibleCount = paramInt;
    return this;
  }
  
  public TimePickerBuilder setLabel(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, String paramString6) {
    this.mPickerOptions.label_year = paramString1;
    this.mPickerOptions.label_month = paramString2;
    this.mPickerOptions.label_day = paramString3;
    this.mPickerOptions.label_hours = paramString4;
    this.mPickerOptions.label_minutes = paramString5;
    this.mPickerOptions.label_seconds = paramString6;
    return this;
  }
  
  public TimePickerBuilder setLayoutRes(int paramInt, CustomListener paramCustomListener) {
    this.mPickerOptions.layoutRes = paramInt;
    this.mPickerOptions.customListener = paramCustomListener;
    return this;
  }
  
  public TimePickerBuilder setLineSpacingMultiplier(float paramFloat) {
    this.mPickerOptions.lineSpacingMultiplier = paramFloat;
    return this;
  }
  
  public TimePickerBuilder setLunarCalendar(boolean paramBoolean) {
    this.mPickerOptions.isLunarCalendar = paramBoolean;
    return this;
  }
  
  public TimePickerBuilder setOutSideCancelable(boolean paramBoolean) {
    this.mPickerOptions.cancelable = paramBoolean;
    return this;
  }
  
  public TimePickerBuilder setOutSideColor(int paramInt) {
    this.mPickerOptions.outSideColor = paramInt;
    return this;
  }
  
  public TimePickerBuilder setRangDate(Calendar paramCalendar1, Calendar paramCalendar2) {
    this.mPickerOptions.startDate = paramCalendar1;
    this.mPickerOptions.endDate = paramCalendar2;
    return this;
  }
  
  public TimePickerBuilder setSubCalSize(int paramInt) {
    this.mPickerOptions.textSizeSubmitCancel = paramInt;
    return this;
  }
  
  public TimePickerBuilder setSubmitColor(int paramInt) {
    this.mPickerOptions.textColorConfirm = paramInt;
    return this;
  }
  
  public TimePickerBuilder setSubmitText(String paramString) {
    this.mPickerOptions.textContentConfirm = paramString;
    return this;
  }
  
  public TimePickerBuilder setTextColorCenter(int paramInt) {
    this.mPickerOptions.textColorCenter = paramInt;
    return this;
  }
  
  public TimePickerBuilder setTextColorOut(int paramInt) {
    this.mPickerOptions.textColorOut = paramInt;
    return this;
  }
  
  public TimePickerBuilder setTextXOffset(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    this.mPickerOptions.x_offset_year = paramInt1;
    this.mPickerOptions.x_offset_month = paramInt2;
    this.mPickerOptions.x_offset_day = paramInt3;
    this.mPickerOptions.x_offset_hours = paramInt4;
    this.mPickerOptions.x_offset_minutes = paramInt5;
    this.mPickerOptions.x_offset_seconds = paramInt6;
    return this;
  }
  
  public TimePickerBuilder setTimeSelectChangeListener(OnTimeSelectChangeListener paramOnTimeSelectChangeListener) {
    this.mPickerOptions.timeSelectChangeListener = paramOnTimeSelectChangeListener;
    return this;
  }
  
  public TimePickerBuilder setTitleBgColor(int paramInt) {
    this.mPickerOptions.bgColorTitle = paramInt;
    return this;
  }
  
  public TimePickerBuilder setTitleColor(int paramInt) {
    this.mPickerOptions.textColorTitle = paramInt;
    return this;
  }
  
  public TimePickerBuilder setTitleSize(int paramInt) {
    this.mPickerOptions.textSizeTitle = paramInt;
    return this;
  }
  
  public TimePickerBuilder setTitleText(String paramString) {
    this.mPickerOptions.textContentTitle = paramString;
    return this;
  }
  
  public TimePickerBuilder setType(boolean[] paramArrayOfboolean) {
    this.mPickerOptions.type = paramArrayOfboolean;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\builder\TimePickerBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */