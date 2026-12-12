package com.aigestudio.wheelpicker.widgets;

import android.widget.TextView;
import java.util.Date;

public interface IWheelDatePicker {
  Date getCurrentDate();
  
  int getItemAlignDay();
  
  int getItemAlignMonth();
  
  int getItemAlignYear();
  
  TextView getTextViewDay();
  
  TextView getTextViewMonth();
  
  TextView getTextViewYear();
  
  WheelDayPicker getWheelDayPicker();
  
  WheelMonthPicker getWheelMonthPicker();
  
  WheelYearPicker getWheelYearPicker();
  
  void setItemAlignDay(int paramInt);
  
  void setItemAlignMonth(int paramInt);
  
  void setItemAlignYear(int paramInt);
  
  void setOnDateSelectedListener(WheelDatePicker.OnDateSelectedListener paramOnDateSelectedListener);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\widgets\IWheelDatePicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */