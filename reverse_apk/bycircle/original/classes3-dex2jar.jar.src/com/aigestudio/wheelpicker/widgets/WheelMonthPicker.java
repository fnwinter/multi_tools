package com.aigestudio.wheelpicker.widgets;

import android.content.Context;
import android.util.AttributeSet;
import com.aigestudio.wheelpicker.WheelPicker;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class WheelMonthPicker extends WheelPicker implements IWheelMonthPicker {
  private int mSelectedMonth;
  
  public WheelMonthPicker(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public WheelMonthPicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    ArrayList<Integer> arrayList = new ArrayList();
    for (byte b = 1; b <= 12; b++)
      arrayList.add(Integer.valueOf(b)); 
    super.setData(arrayList);
    this.mSelectedMonth = Calendar.getInstance().get(2) + 1;
    updateSelectedYear();
  }
  
  private void updateSelectedYear() {
    setSelectedItemPosition(this.mSelectedMonth - 1);
  }
  
  public int getCurrentMonth() {
    return Integer.valueOf(String.valueOf(getData().get(getCurrentItemPosition()))).intValue();
  }
  
  public int getSelectedMonth() {
    return this.mSelectedMonth;
  }
  
  public void setData(List paramList) {
    throw new UnsupportedOperationException("You can not invoke setData in WheelMonthPicker");
  }
  
  public void setSelectedMonth(int paramInt) {
    this.mSelectedMonth = paramInt;
    updateSelectedYear();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\widgets\WheelMonthPicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */