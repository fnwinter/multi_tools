package com.aigestudio.wheelpicker.widgets;

import android.content.Context;
import android.util.AttributeSet;
import com.aigestudio.wheelpicker.WheelPicker;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class WheelYearPicker extends WheelPicker implements IWheelYearPicker {
  private int mSelectedYear;
  
  private int mYearEnd = 3000;
  
  private int mYearStart = 1000;
  
  public WheelYearPicker(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public WheelYearPicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    updateYears();
    this.mSelectedYear = Calendar.getInstance().get(1);
    updateSelectedYear();
  }
  
  private void updateSelectedYear() {
    setSelectedItemPosition(this.mSelectedYear - this.mYearStart);
  }
  
  private void updateYears() {
    ArrayList<Integer> arrayList = new ArrayList();
    for (int i = this.mYearStart; i <= this.mYearEnd; i++)
      arrayList.add(Integer.valueOf(i)); 
    super.setData(arrayList);
  }
  
  public int getCurrentYear() {
    return Integer.valueOf(String.valueOf(getData().get(getCurrentItemPosition()))).intValue();
  }
  
  public int getSelectedYear() {
    return this.mSelectedYear;
  }
  
  public int getYearEnd() {
    return this.mYearEnd;
  }
  
  public int getYearStart() {
    return this.mYearStart;
  }
  
  public void setData(List paramList) {
    throw new UnsupportedOperationException("You can not invoke setData in WheelYearPicker");
  }
  
  public void setSelectedYear(int paramInt) {
    this.mSelectedYear = paramInt;
    updateSelectedYear();
  }
  
  public void setYearEnd(int paramInt) {
    this.mYearEnd = paramInt;
    updateYears();
  }
  
  public void setYearFrame(int paramInt1, int paramInt2) {
    this.mYearStart = paramInt1;
    this.mYearEnd = paramInt2;
    this.mSelectedYear = getCurrentYear();
    updateYears();
    updateSelectedYear();
  }
  
  public void setYearStart(int paramInt) {
    this.mYearStart = paramInt;
    this.mSelectedYear = getCurrentYear();
    updateYears();
    updateSelectedYear();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\widgets\WheelYearPicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */