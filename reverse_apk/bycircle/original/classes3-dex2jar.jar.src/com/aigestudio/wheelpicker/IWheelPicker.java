package com.aigestudio.wheelpicker;

import android.graphics.Typeface;
import java.util.List;

public interface IWheelPicker {
  int getCurrentItemPosition();
  
  int getCurtainColor();
  
  List getData();
  
  int getIndicatorColor();
  
  int getIndicatorSize();
  
  int getItemAlign();
  
  int getItemSpace();
  
  int getItemTextColor();
  
  int getItemTextSize();
  
  String getMaximumWidthText();
  
  int getMaximumWidthTextPosition();
  
  int getSelectedItemPosition();
  
  int getSelectedItemTextColor();
  
  Typeface getTypeface();
  
  int getVisibleItemCount();
  
  boolean hasAtmospheric();
  
  boolean hasCurtain();
  
  boolean hasIndicator();
  
  boolean hasSameWidth();
  
  boolean isCurved();
  
  boolean isCyclic();
  
  void setAtmospheric(boolean paramBoolean);
  
  void setCurtain(boolean paramBoolean);
  
  void setCurtainColor(int paramInt);
  
  void setCurved(boolean paramBoolean);
  
  void setCyclic(boolean paramBoolean);
  
  void setData(List paramList);
  
  void setIndicator(boolean paramBoolean);
  
  void setIndicatorColor(int paramInt);
  
  void setIndicatorSize(int paramInt);
  
  void setItemAlign(int paramInt);
  
  void setItemSpace(int paramInt);
  
  void setItemTextColor(int paramInt);
  
  void setItemTextSize(int paramInt);
  
  void setMaximumWidthText(String paramString);
  
  void setMaximumWidthTextPosition(int paramInt);
  
  void setOnItemSelectedListener(WheelPicker.OnItemSelectedListener paramOnItemSelectedListener);
  
  void setOnWheelChangeListener(WheelPicker.OnWheelChangeListener paramOnWheelChangeListener);
  
  void setSameWidth(boolean paramBoolean);
  
  void setSelectedItemPosition(int paramInt);
  
  void setSelectedItemTextColor(int paramInt);
  
  void setTypeface(Typeface paramTypeface);
  
  void setVisibleItemCount(int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\IWheelPicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */