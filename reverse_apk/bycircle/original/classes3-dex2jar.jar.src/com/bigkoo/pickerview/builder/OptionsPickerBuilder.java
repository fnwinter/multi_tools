package com.bigkoo.pickerview.builder;

import android.content.Context;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import com.bigkoo.pickerview.configure.PickerOptions;
import com.bigkoo.pickerview.listener.CustomListener;
import com.bigkoo.pickerview.listener.OnOptionsSelectChangeListener;
import com.bigkoo.pickerview.listener.OnOptionsSelectListener;
import com.bigkoo.pickerview.view.OptionsPickerView;
import com.contrarywind.view.WheelView;

public class OptionsPickerBuilder {
  private PickerOptions mPickerOptions;
  
  public OptionsPickerBuilder(Context paramContext, OnOptionsSelectListener paramOnOptionsSelectListener) {
    PickerOptions pickerOptions = new PickerOptions(1);
    this.mPickerOptions = pickerOptions;
    pickerOptions.context = paramContext;
    this.mPickerOptions.optionsSelectListener = paramOnOptionsSelectListener;
  }
  
  public OptionsPickerBuilder addOnCancelClickListener(View.OnClickListener paramOnClickListener) {
    this.mPickerOptions.cancelListener = paramOnClickListener;
    return this;
  }
  
  public <T> OptionsPickerView<T> build() {
    return new OptionsPickerView(this.mPickerOptions);
  }
  
  public OptionsPickerBuilder isAlphaGradient(boolean paramBoolean) {
    this.mPickerOptions.isAlphaGradient = paramBoolean;
    return this;
  }
  
  public OptionsPickerBuilder isCenterLabel(boolean paramBoolean) {
    this.mPickerOptions.isCenterLabel = paramBoolean;
    return this;
  }
  
  public OptionsPickerBuilder isDialog(boolean paramBoolean) {
    this.mPickerOptions.isDialog = paramBoolean;
    return this;
  }
  
  public OptionsPickerBuilder isRestoreItem(boolean paramBoolean) {
    this.mPickerOptions.isRestoreItem = paramBoolean;
    return this;
  }
  
  @Deprecated
  public OptionsPickerBuilder setBackgroundId(int paramInt) {
    this.mPickerOptions.outSideColor = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setBgColor(int paramInt) {
    this.mPickerOptions.bgColorWheel = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setCancelColor(int paramInt) {
    this.mPickerOptions.textColorCancel = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setCancelText(String paramString) {
    this.mPickerOptions.textContentCancel = paramString;
    return this;
  }
  
  public OptionsPickerBuilder setContentTextSize(int paramInt) {
    this.mPickerOptions.textSizeContent = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setCyclic(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    this.mPickerOptions.cyclic1 = paramBoolean1;
    this.mPickerOptions.cyclic2 = paramBoolean2;
    this.mPickerOptions.cyclic3 = paramBoolean3;
    return this;
  }
  
  public OptionsPickerBuilder setDecorView(ViewGroup paramViewGroup) {
    this.mPickerOptions.decorView = paramViewGroup;
    return this;
  }
  
  public OptionsPickerBuilder setDividerColor(int paramInt) {
    this.mPickerOptions.dividerColor = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setDividerType(WheelView.DividerType paramDividerType) {
    this.mPickerOptions.dividerType = paramDividerType;
    return this;
  }
  
  public OptionsPickerBuilder setItemVisibleCount(int paramInt) {
    this.mPickerOptions.itemsVisibleCount = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setLabels(String paramString1, String paramString2, String paramString3) {
    this.mPickerOptions.label1 = paramString1;
    this.mPickerOptions.label2 = paramString2;
    this.mPickerOptions.label3 = paramString3;
    return this;
  }
  
  public OptionsPickerBuilder setLayoutRes(int paramInt, CustomListener paramCustomListener) {
    this.mPickerOptions.layoutRes = paramInt;
    this.mPickerOptions.customListener = paramCustomListener;
    return this;
  }
  
  public OptionsPickerBuilder setLineSpacingMultiplier(float paramFloat) {
    this.mPickerOptions.lineSpacingMultiplier = paramFloat;
    return this;
  }
  
  public OptionsPickerBuilder setOptionsSelectChangeListener(OnOptionsSelectChangeListener paramOnOptionsSelectChangeListener) {
    this.mPickerOptions.optionsSelectChangeListener = paramOnOptionsSelectChangeListener;
    return this;
  }
  
  public OptionsPickerBuilder setOutSideCancelable(boolean paramBoolean) {
    this.mPickerOptions.cancelable = paramBoolean;
    return this;
  }
  
  public OptionsPickerBuilder setOutSideColor(int paramInt) {
    this.mPickerOptions.outSideColor = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setSelectOptions(int paramInt) {
    this.mPickerOptions.option1 = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setSelectOptions(int paramInt1, int paramInt2) {
    this.mPickerOptions.option1 = paramInt1;
    this.mPickerOptions.option2 = paramInt2;
    return this;
  }
  
  public OptionsPickerBuilder setSelectOptions(int paramInt1, int paramInt2, int paramInt3) {
    this.mPickerOptions.option1 = paramInt1;
    this.mPickerOptions.option2 = paramInt2;
    this.mPickerOptions.option3 = paramInt3;
    return this;
  }
  
  public OptionsPickerBuilder setSubCalSize(int paramInt) {
    this.mPickerOptions.textSizeSubmitCancel = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setSubmitColor(int paramInt) {
    this.mPickerOptions.textColorConfirm = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setSubmitText(String paramString) {
    this.mPickerOptions.textContentConfirm = paramString;
    return this;
  }
  
  public OptionsPickerBuilder setTextColorCenter(int paramInt) {
    this.mPickerOptions.textColorCenter = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setTextColorOut(int paramInt) {
    this.mPickerOptions.textColorOut = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setTextXOffset(int paramInt1, int paramInt2, int paramInt3) {
    this.mPickerOptions.x_offset_one = paramInt1;
    this.mPickerOptions.x_offset_two = paramInt2;
    this.mPickerOptions.x_offset_three = paramInt3;
    return this;
  }
  
  public OptionsPickerBuilder setTitleBgColor(int paramInt) {
    this.mPickerOptions.bgColorTitle = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setTitleColor(int paramInt) {
    this.mPickerOptions.textColorTitle = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setTitleSize(int paramInt) {
    this.mPickerOptions.textSizeTitle = paramInt;
    return this;
  }
  
  public OptionsPickerBuilder setTitleText(String paramString) {
    this.mPickerOptions.textContentTitle = paramString;
    return this;
  }
  
  public OptionsPickerBuilder setTypeface(Typeface paramTypeface) {
    this.mPickerOptions.font = paramTypeface;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\builder\OptionsPickerBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */