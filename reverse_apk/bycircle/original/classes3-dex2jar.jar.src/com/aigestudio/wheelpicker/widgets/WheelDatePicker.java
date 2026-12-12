package com.aigestudio.wheelpicker.widgets;

import android.content.Context;
import android.graphics.Typeface;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.aigestudio.wheelpicker.IDebug;
import com.aigestudio.wheelpicker.IWheelPicker;
import com.aigestudio.wheelpicker.R;
import com.aigestudio.wheelpicker.WheelPicker;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

public class WheelDatePicker extends LinearLayout implements WheelPicker.OnItemSelectedListener, IDebug, IWheelPicker, IWheelDatePicker, IWheelYearPicker, IWheelMonthPicker, IWheelDayPicker {
  private static final SimpleDateFormat SDF = new SimpleDateFormat("yyyy-M-d", Locale.getDefault());
  
  private int mDay;
  
  private OnDateSelectedListener mListener;
  
  private int mMonth;
  
  private WheelDayPicker mPickerDay;
  
  private WheelMonthPicker mPickerMonth;
  
  private WheelYearPicker mPickerYear;
  
  private TextView mTVDay;
  
  private TextView mTVMonth;
  
  private TextView mTVYear;
  
  private int mYear;
  
  public WheelDatePicker(Context paramContext) {
    this(paramContext, null);
  }
  
  public WheelDatePicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    LayoutInflater.from(paramContext).inflate(R.layout.view_wheel_date_picker, (ViewGroup)this);
    this.mPickerYear = (WheelYearPicker)findViewById(R.id.wheel_date_picker_year);
    this.mPickerMonth = (WheelMonthPicker)findViewById(R.id.wheel_date_picker_month);
    this.mPickerDay = (WheelDayPicker)findViewById(R.id.wheel_date_picker_day);
    this.mPickerYear.setOnItemSelectedListener(this);
    this.mPickerMonth.setOnItemSelectedListener(this);
    this.mPickerDay.setOnItemSelectedListener(this);
    setMaximumWidthTextYear();
    this.mPickerMonth.setMaximumWidthText("00");
    this.mPickerDay.setMaximumWidthText("00");
    this.mTVYear = (TextView)findViewById(R.id.wheel_date_picker_year_tv);
    this.mTVMonth = (TextView)findViewById(R.id.wheel_date_picker_month_tv);
    this.mTVDay = (TextView)findViewById(R.id.wheel_date_picker_day_tv);
    this.mYear = this.mPickerYear.getCurrentYear();
    this.mMonth = this.mPickerMonth.getCurrentMonth();
    this.mDay = this.mPickerDay.getCurrentDay();
  }
  
  private void setMaximumWidthTextYear() {
    List list = this.mPickerYear.getData();
    String str = String.valueOf(list.get(list.size() - 1));
    StringBuilder stringBuilder = new StringBuilder();
    for (byte b = 0; b < str.length(); b++)
      stringBuilder.append("0"); 
    this.mPickerYear.setMaximumWidthText(stringBuilder.toString());
  }
  
  public Date getCurrentDate() {
    String str = this.mYear + "-" + this.mMonth + "-" + this.mDay;
    try {
      return SDF.parse(str);
    } catch (ParseException parseException) {
      parseException.printStackTrace();
      return null;
    } 
  }
  
  public int getCurrentDay() {
    return this.mPickerDay.getCurrentDay();
  }
  
  @Deprecated
  public int getCurrentItemPosition() {
    throw new UnsupportedOperationException("You can not get position of current item fromWheelDatePicker");
  }
  
  public int getCurrentMonth() {
    return this.mPickerMonth.getCurrentMonth();
  }
  
  public int getCurrentYear() {
    return this.mPickerYear.getCurrentYear();
  }
  
  public int getCurtainColor() {
    if (this.mPickerYear.getCurtainColor() == this.mPickerMonth.getCurtainColor() && this.mPickerMonth.getCurtainColor() == this.mPickerDay.getCurtainColor())
      return this.mPickerYear.getCurtainColor(); 
    throw new RuntimeException("Can not get curtain color correctly from WheelDatePicker!");
  }
  
  @Deprecated
  public List getData() {
    throw new UnsupportedOperationException("You can not get data source from WheelDatePicker");
  }
  
  public int getIndicatorColor() {
    if (this.mPickerYear.getCurtainColor() == this.mPickerMonth.getCurtainColor() && this.mPickerMonth.getCurtainColor() == this.mPickerDay.getCurtainColor())
      return this.mPickerYear.getCurtainColor(); 
    throw new RuntimeException("Can not get indicator color correctly from WheelDatePicker!");
  }
  
  public int getIndicatorSize() {
    if (this.mPickerYear.getIndicatorSize() == this.mPickerMonth.getIndicatorSize() && this.mPickerMonth.getIndicatorSize() == this.mPickerDay.getIndicatorSize())
      return this.mPickerYear.getIndicatorSize(); 
    throw new RuntimeException("Can not get indicator size correctly from WheelDatePicker!");
  }
  
  @Deprecated
  public int getItemAlign() {
    throw new UnsupportedOperationException("You can not get item align from WheelDatePicker");
  }
  
  public int getItemAlignDay() {
    return this.mPickerDay.getItemAlign();
  }
  
  public int getItemAlignMonth() {
    return this.mPickerMonth.getItemAlign();
  }
  
  public int getItemAlignYear() {
    return this.mPickerYear.getItemAlign();
  }
  
  public int getItemSpace() {
    if (this.mPickerYear.getItemSpace() == this.mPickerMonth.getItemSpace() && this.mPickerMonth.getItemSpace() == this.mPickerDay.getItemSpace())
      return this.mPickerYear.getItemSpace(); 
    throw new RuntimeException("Can not get item space correctly from WheelDatePicker!");
  }
  
  public int getItemTextColor() {
    if (this.mPickerYear.getItemTextColor() == this.mPickerMonth.getItemTextColor() && this.mPickerMonth.getItemTextColor() == this.mPickerDay.getItemTextColor())
      return this.mPickerYear.getItemTextColor(); 
    throw new RuntimeException("Can not get color of item text correctly fromWheelDatePicker!");
  }
  
  public int getItemTextSize() {
    if (this.mPickerYear.getItemTextSize() == this.mPickerMonth.getItemTextSize() && this.mPickerMonth.getItemTextSize() == this.mPickerDay.getItemTextSize())
      return this.mPickerYear.getItemTextSize(); 
    throw new RuntimeException("Can not get size of item text correctly fromWheelDatePicker!");
  }
  
  @Deprecated
  public String getMaximumWidthText() {
    throw new UnsupportedOperationException("You can not get maximum width text fromWheelDatePicker");
  }
  
  @Deprecated
  public int getMaximumWidthTextPosition() {
    throw new UnsupportedOperationException("You can not get maximum width text positionfrom WheelDatePicker");
  }
  
  public int getMonth() {
    return getSelectedMonth();
  }
  
  public int getSelectedDay() {
    return this.mPickerDay.getSelectedDay();
  }
  
  @Deprecated
  public int getSelectedItemPosition() {
    throw new UnsupportedOperationException("You can not get position of selected item fromWheelDatePicker");
  }
  
  public int getSelectedItemTextColor() {
    if (this.mPickerYear.getSelectedItemTextColor() == this.mPickerMonth.getSelectedItemTextColor() && this.mPickerMonth.getSelectedItemTextColor() == this.mPickerDay.getSelectedItemTextColor())
      return this.mPickerYear.getSelectedItemTextColor(); 
    throw new RuntimeException("Can not get color of selected item text correctly fromWheelDatePicker!");
  }
  
  public int getSelectedMonth() {
    return this.mPickerMonth.getSelectedMonth();
  }
  
  public int getSelectedYear() {
    return this.mPickerYear.getSelectedYear();
  }
  
  public TextView getTextViewDay() {
    return this.mTVDay;
  }
  
  public TextView getTextViewMonth() {
    return this.mTVMonth;
  }
  
  public TextView getTextViewYear() {
    return this.mTVYear;
  }
  
  public Typeface getTypeface() {
    if (this.mPickerYear.getTypeface().equals(this.mPickerMonth.getTypeface()) && this.mPickerMonth.getTypeface().equals(this.mPickerDay.getTypeface()))
      return this.mPickerYear.getTypeface(); 
    throw new RuntimeException("Can not get typeface correctly from WheelDatePicker!");
  }
  
  public int getVisibleItemCount() {
    if (this.mPickerYear.getVisibleItemCount() == this.mPickerMonth.getVisibleItemCount() && this.mPickerMonth.getVisibleItemCount() == this.mPickerDay.getVisibleItemCount())
      return this.mPickerYear.getVisibleItemCount(); 
    throw new ArithmeticException("Can not get visible item count correctly fromWheelDatePicker!");
  }
  
  public WheelDayPicker getWheelDayPicker() {
    return this.mPickerDay;
  }
  
  public WheelMonthPicker getWheelMonthPicker() {
    return this.mPickerMonth;
  }
  
  public WheelYearPicker getWheelYearPicker() {
    return this.mPickerYear;
  }
  
  public int getYear() {
    return getSelectedYear();
  }
  
  public int getYearEnd() {
    return this.mPickerYear.getYearEnd();
  }
  
  public int getYearStart() {
    return this.mPickerYear.getYearStart();
  }
  
  public boolean hasAtmospheric() {
    boolean bool;
    if (this.mPickerYear.hasAtmospheric() && this.mPickerMonth.hasAtmospheric() && this.mPickerDay.hasAtmospheric()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean hasCurtain() {
    boolean bool;
    if (this.mPickerYear.hasCurtain() && this.mPickerMonth.hasCurtain() && this.mPickerDay.hasCurtain()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean hasIndicator() {
    boolean bool;
    if (this.mPickerYear.hasIndicator() && this.mPickerMonth.hasIndicator() && this.mPickerDay.hasIndicator()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  @Deprecated
  public boolean hasSameWidth() {
    throw new UnsupportedOperationException("You don't need to set same width forWheelDatePicker");
  }
  
  public boolean isCurved() {
    boolean bool;
    if (this.mPickerYear.isCurved() && this.mPickerMonth.isCurved() && this.mPickerDay.isCurved()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isCyclic() {
    boolean bool;
    if (this.mPickerYear.isCyclic() && this.mPickerMonth.isCyclic() && this.mPickerDay.isCyclic()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void onItemSelected(WheelPicker paramWheelPicker, Object paramObject, int paramInt) {
    if (paramWheelPicker.getId() == R.id.wheel_date_picker_year) {
      paramInt = ((Integer)paramObject).intValue();
      this.mYear = paramInt;
      this.mPickerDay.setYear(paramInt);
    } else if (paramWheelPicker.getId() == R.id.wheel_date_picker_month) {
      paramInt = ((Integer)paramObject).intValue();
      this.mMonth = paramInt;
      this.mPickerDay.setMonth(paramInt);
    } 
    this.mDay = this.mPickerDay.getCurrentDay();
    paramObject = this.mYear + "-" + this.mMonth + "-" + this.mDay;
    OnDateSelectedListener onDateSelectedListener = this.mListener;
    if (onDateSelectedListener != null)
      try {
        onDateSelectedListener.onDateSelected(this, SDF.parse((String)paramObject));
      } catch (ParseException parseException) {
        parseException.printStackTrace();
      }  
  }
  
  public void setAtmospheric(boolean paramBoolean) {
    this.mPickerYear.setAtmospheric(paramBoolean);
    this.mPickerMonth.setAtmospheric(paramBoolean);
    this.mPickerDay.setAtmospheric(paramBoolean);
  }
  
  public void setCurtain(boolean paramBoolean) {
    this.mPickerYear.setCurtain(paramBoolean);
    this.mPickerMonth.setCurtain(paramBoolean);
    this.mPickerDay.setCurtain(paramBoolean);
  }
  
  public void setCurtainColor(int paramInt) {
    this.mPickerYear.setCurtainColor(paramInt);
    this.mPickerMonth.setCurtainColor(paramInt);
    this.mPickerDay.setCurtainColor(paramInt);
  }
  
  public void setCurved(boolean paramBoolean) {
    this.mPickerYear.setCurved(paramBoolean);
    this.mPickerMonth.setCurved(paramBoolean);
    this.mPickerDay.setCurved(paramBoolean);
  }
  
  public void setCyclic(boolean paramBoolean) {
    this.mPickerYear.setCyclic(paramBoolean);
    this.mPickerMonth.setCyclic(paramBoolean);
    this.mPickerDay.setCyclic(paramBoolean);
  }
  
  @Deprecated
  public void setData(List paramList) {
    throw new UnsupportedOperationException("You don't need to set data source forWheelDatePicker");
  }
  
  public void setDebug(boolean paramBoolean) {
    this.mPickerYear.setDebug(paramBoolean);
    this.mPickerMonth.setDebug(paramBoolean);
    this.mPickerDay.setDebug(paramBoolean);
  }
  
  public void setIndicator(boolean paramBoolean) {
    this.mPickerYear.setIndicator(paramBoolean);
    this.mPickerMonth.setIndicator(paramBoolean);
    this.mPickerDay.setIndicator(paramBoolean);
  }
  
  public void setIndicatorColor(int paramInt) {
    this.mPickerYear.setIndicatorColor(paramInt);
    this.mPickerMonth.setIndicatorColor(paramInt);
    this.mPickerDay.setIndicatorColor(paramInt);
  }
  
  public void setIndicatorSize(int paramInt) {
    this.mPickerYear.setIndicatorSize(paramInt);
    this.mPickerMonth.setIndicatorSize(paramInt);
    this.mPickerDay.setIndicatorSize(paramInt);
  }
  
  @Deprecated
  public void setItemAlign(int paramInt) {
    throw new UnsupportedOperationException("You don't need to set item align forWheelDatePicker");
  }
  
  public void setItemAlignDay(int paramInt) {
    this.mPickerDay.setItemAlign(paramInt);
  }
  
  public void setItemAlignMonth(int paramInt) {
    this.mPickerMonth.setItemAlign(paramInt);
  }
  
  public void setItemAlignYear(int paramInt) {
    this.mPickerYear.setItemAlign(paramInt);
  }
  
  public void setItemSpace(int paramInt) {
    this.mPickerYear.setItemSpace(paramInt);
    this.mPickerMonth.setItemSpace(paramInt);
    this.mPickerDay.setItemSpace(paramInt);
  }
  
  public void setItemTextColor(int paramInt) {
    this.mPickerYear.setItemTextColor(paramInt);
    this.mPickerMonth.setItemTextColor(paramInt);
    this.mPickerDay.setItemTextColor(paramInt);
  }
  
  public void setItemTextSize(int paramInt) {
    this.mPickerYear.setItemTextSize(paramInt);
    this.mPickerMonth.setItemTextSize(paramInt);
    this.mPickerDay.setItemTextSize(paramInt);
  }
  
  @Deprecated
  public void setMaximumWidthText(String paramString) {
    throw new UnsupportedOperationException("You don't need to set maximum width text forWheelDatePicker");
  }
  
  @Deprecated
  public void setMaximumWidthTextPosition(int paramInt) {
    throw new UnsupportedOperationException("You don't need to set maximum width textposition for WheelDatePicker");
  }
  
  public void setMonth(int paramInt) {
    this.mMonth = paramInt;
    this.mPickerMonth.setSelectedMonth(paramInt);
    this.mPickerDay.setMonth(paramInt);
  }
  
  public void setOnDateSelectedListener(OnDateSelectedListener paramOnDateSelectedListener) {
    this.mListener = paramOnDateSelectedListener;
  }
  
  @Deprecated
  public void setOnItemSelectedListener(WheelPicker.OnItemSelectedListener paramOnItemSelectedListener) {
    throw new UnsupportedOperationException("You can not set OnItemSelectedListener forWheelDatePicker");
  }
  
  @Deprecated
  public void setOnWheelChangeListener(WheelPicker.OnWheelChangeListener paramOnWheelChangeListener) {
    throw new UnsupportedOperationException("WheelDatePicker unsupport setOnWheelChangeListener");
  }
  
  @Deprecated
  public void setSameWidth(boolean paramBoolean) {
    throw new UnsupportedOperationException("You don't need to set same width forWheelDatePicker");
  }
  
  public void setSelectedDay(int paramInt) {
    this.mDay = paramInt;
    this.mPickerDay.setSelectedDay(paramInt);
  }
  
  @Deprecated
  public void setSelectedItemPosition(int paramInt) {
    throw new UnsupportedOperationException("You can not set position of selected item forWheelDatePicker");
  }
  
  public void setSelectedItemTextColor(int paramInt) {
    this.mPickerYear.setSelectedItemTextColor(paramInt);
    this.mPickerMonth.setSelectedItemTextColor(paramInt);
    this.mPickerDay.setSelectedItemTextColor(paramInt);
  }
  
  public void setSelectedMonth(int paramInt) {
    this.mMonth = paramInt;
    this.mPickerMonth.setSelectedMonth(paramInt);
    this.mPickerDay.setMonth(paramInt);
  }
  
  public void setSelectedYear(int paramInt) {
    this.mYear = paramInt;
    this.mPickerYear.setSelectedYear(paramInt);
    this.mPickerDay.setYear(paramInt);
  }
  
  public void setTypeface(Typeface paramTypeface) {
    this.mPickerYear.setTypeface(paramTypeface);
    this.mPickerMonth.setTypeface(paramTypeface);
    this.mPickerDay.setTypeface(paramTypeface);
  }
  
  public void setVisibleItemCount(int paramInt) {
    this.mPickerYear.setVisibleItemCount(paramInt);
    this.mPickerMonth.setVisibleItemCount(paramInt);
    this.mPickerDay.setVisibleItemCount(paramInt);
  }
  
  public void setYear(int paramInt) {
    this.mYear = paramInt;
    this.mPickerYear.setSelectedYear(paramInt);
    this.mPickerDay.setYear(paramInt);
  }
  
  public void setYearAndMonth(int paramInt1, int paramInt2) {
    this.mYear = paramInt1;
    this.mMonth = paramInt2;
    this.mPickerYear.setSelectedYear(paramInt1);
    this.mPickerMonth.setSelectedMonth(paramInt2);
    this.mPickerDay.setYearAndMonth(paramInt1, paramInt2);
  }
  
  public void setYearEnd(int paramInt) {
    this.mPickerYear.setYearEnd(paramInt);
  }
  
  public void setYearFrame(int paramInt1, int paramInt2) {
    this.mPickerYear.setYearFrame(paramInt1, paramInt2);
  }
  
  public void setYearStart(int paramInt) {
    this.mPickerYear.setYearStart(paramInt);
  }
  
  public static interface OnDateSelectedListener {
    void onDateSelected(WheelDatePicker param1WheelDatePicker, Date param1Date);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\widgets\WheelDatePicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */