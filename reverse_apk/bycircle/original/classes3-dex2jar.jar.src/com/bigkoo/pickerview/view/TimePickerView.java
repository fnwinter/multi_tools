package com.bigkoo.pickerview.view;

import android.content.Context;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.bigkoo.pickerview.R;
import com.bigkoo.pickerview.configure.PickerOptions;
import com.bigkoo.pickerview.listener.ISelectTimeCallback;
import java.text.ParseException;
import java.util.Calendar;
import java.util.Date;

public class TimePickerView extends BasePickerView implements View.OnClickListener {
  private static final String TAG_CANCEL = "cancel";
  
  private static final String TAG_SUBMIT = "submit";
  
  private WheelTime wheelTime;
  
  public TimePickerView(PickerOptions paramPickerOptions) {
    super(paramPickerOptions.context);
    this.mPickerOptions = paramPickerOptions;
    initView(paramPickerOptions.context);
  }
  
  private void initDefaultSelectedDate() {
    if (this.mPickerOptions.startDate != null && this.mPickerOptions.endDate != null) {
      if (this.mPickerOptions.date == null || this.mPickerOptions.date.getTimeInMillis() < this.mPickerOptions.startDate.getTimeInMillis() || this.mPickerOptions.date.getTimeInMillis() > this.mPickerOptions.endDate.getTimeInMillis())
        this.mPickerOptions.date = this.mPickerOptions.startDate; 
    } else if (this.mPickerOptions.startDate != null) {
      this.mPickerOptions.date = this.mPickerOptions.startDate;
    } else if (this.mPickerOptions.endDate != null) {
      this.mPickerOptions.date = this.mPickerOptions.endDate;
    } 
  }
  
  private void initView(Context paramContext) {
    String str;
    setDialogOutSideCancelable();
    initViews();
    initAnim();
    if (this.mPickerOptions.customListener == null) {
      String str1;
      LayoutInflater.from(paramContext).inflate(R.layout.pickerview_time, this.contentContainer);
      TextView textView = (TextView)findViewById(R.id.tvTitle);
      RelativeLayout relativeLayout = (RelativeLayout)findViewById(R.id.rv_topbar);
      Button button2 = (Button)findViewById(R.id.btnSubmit);
      Button button1 = (Button)findViewById(R.id.btnCancel);
      button2.setTag("submit");
      button1.setTag("cancel");
      button2.setOnClickListener(this);
      button1.setOnClickListener(this);
      if (TextUtils.isEmpty(this.mPickerOptions.textContentConfirm)) {
        str1 = paramContext.getResources().getString(R.string.pickerview_submit);
      } else {
        str1 = this.mPickerOptions.textContentConfirm;
      } 
      button2.setText(str1);
      if (TextUtils.isEmpty(this.mPickerOptions.textContentCancel)) {
        str = paramContext.getResources().getString(R.string.pickerview_cancel);
      } else {
        str = this.mPickerOptions.textContentCancel;
      } 
      button1.setText(str);
      if (TextUtils.isEmpty(this.mPickerOptions.textContentTitle)) {
        str = "";
      } else {
        str = this.mPickerOptions.textContentTitle;
      } 
      textView.setText(str);
      button2.setTextColor(this.mPickerOptions.textColorConfirm);
      button1.setTextColor(this.mPickerOptions.textColorCancel);
      textView.setTextColor(this.mPickerOptions.textColorTitle);
      relativeLayout.setBackgroundColor(this.mPickerOptions.bgColorTitle);
      button2.setTextSize(this.mPickerOptions.textSizeSubmitCancel);
      button1.setTextSize(this.mPickerOptions.textSizeSubmitCancel);
      textView.setTextSize(this.mPickerOptions.textSizeTitle);
    } else {
      this.mPickerOptions.customListener.customLayout(LayoutInflater.from((Context)str).inflate(this.mPickerOptions.layoutRes, this.contentContainer));
    } 
    LinearLayout linearLayout = (LinearLayout)findViewById(R.id.timepicker);
    linearLayout.setBackgroundColor(this.mPickerOptions.bgColorWheel);
    initWheelTime(linearLayout);
  }
  
  private void initWheelTime(LinearLayout paramLinearLayout) {
    this.wheelTime = new WheelTime((View)paramLinearLayout, this.mPickerOptions.type, this.mPickerOptions.textGravity, this.mPickerOptions.textSizeContent);
    if (this.mPickerOptions.timeSelectChangeListener != null)
      this.wheelTime.setSelectChangeCallback(new ISelectTimeCallback() {
            final TimePickerView this$0;
            
            public void onTimeSelectChanged() {
              try {
                Date date = WheelTime.dateFormat.parse(TimePickerView.this.wheelTime.getTime());
                TimePickerView.this.mPickerOptions.timeSelectChangeListener.onTimeSelectChanged(date);
              } catch (ParseException parseException) {
                parseException.printStackTrace();
              } 
            }
          }); 
    this.wheelTime.setLunarMode(this.mPickerOptions.isLunarCalendar);
    if (this.mPickerOptions.startYear != 0 && this.mPickerOptions.endYear != 0 && this.mPickerOptions.startYear <= this.mPickerOptions.endYear)
      setRange(); 
    if (this.mPickerOptions.startDate != null && this.mPickerOptions.endDate != null) {
      if (this.mPickerOptions.startDate.getTimeInMillis() <= this.mPickerOptions.endDate.getTimeInMillis()) {
        setRangDate();
      } else {
        throw new IllegalArgumentException("startDate can't be later than endDate");
      } 
    } else if (this.mPickerOptions.startDate != null) {
      if (this.mPickerOptions.startDate.get(1) >= 1900) {
        setRangDate();
      } else {
        throw new IllegalArgumentException("The startDate can not as early as 1900");
      } 
    } else if (this.mPickerOptions.endDate != null) {
      if (this.mPickerOptions.endDate.get(1) <= 2100) {
        setRangDate();
      } else {
        throw new IllegalArgumentException("The endDate should not be later than 2100");
      } 
    } else {
      setRangDate();
    } 
    setTime();
    this.wheelTime.setLabels(this.mPickerOptions.label_year, this.mPickerOptions.label_month, this.mPickerOptions.label_day, this.mPickerOptions.label_hours, this.mPickerOptions.label_minutes, this.mPickerOptions.label_seconds);
    this.wheelTime.setTextXOffset(this.mPickerOptions.x_offset_year, this.mPickerOptions.x_offset_month, this.mPickerOptions.x_offset_day, this.mPickerOptions.x_offset_hours, this.mPickerOptions.x_offset_minutes, this.mPickerOptions.x_offset_seconds);
    this.wheelTime.setItemsVisible(this.mPickerOptions.itemsVisibleCount);
    this.wheelTime.setAlphaGradient(this.mPickerOptions.isAlphaGradient);
    setOutSideCancelable(this.mPickerOptions.cancelable);
    this.wheelTime.setCyclic(this.mPickerOptions.cyclic);
    this.wheelTime.setDividerColor(this.mPickerOptions.dividerColor);
    this.wheelTime.setDividerType(this.mPickerOptions.dividerType);
    this.wheelTime.setLineSpacingMultiplier(this.mPickerOptions.lineSpacingMultiplier);
    this.wheelTime.setTextColorOut(this.mPickerOptions.textColorOut);
    this.wheelTime.setTextColorCenter(this.mPickerOptions.textColorCenter);
    this.wheelTime.isCenterLabel(this.mPickerOptions.isCenterLabel);
  }
  
  private void setRangDate() {
    this.wheelTime.setRangDate(this.mPickerOptions.startDate, this.mPickerOptions.endDate);
    initDefaultSelectedDate();
  }
  
  private void setRange() {
    this.wheelTime.setStartYear(this.mPickerOptions.startYear);
    this.wheelTime.setEndYear(this.mPickerOptions.endYear);
  }
  
  private void setTime() {
    int i;
    int j;
    int k;
    int m;
    int n;
    int i1;
    Calendar calendar = Calendar.getInstance();
    if (this.mPickerOptions.date == null) {
      calendar.setTimeInMillis(System.currentTimeMillis());
      j = calendar.get(1);
      n = calendar.get(2);
      i1 = calendar.get(5);
      m = calendar.get(11);
      k = calendar.get(12);
      i = calendar.get(13);
    } else {
      j = this.mPickerOptions.date.get(1);
      n = this.mPickerOptions.date.get(2);
      i1 = this.mPickerOptions.date.get(5);
      m = this.mPickerOptions.date.get(11);
      k = this.mPickerOptions.date.get(12);
      i = this.mPickerOptions.date.get(13);
    } 
    this.wheelTime.setPicker(j, n, i1, m, k, i);
  }
  
  public boolean isDialog() {
    return this.mPickerOptions.isDialog;
  }
  
  public boolean isLunarCalendar() {
    return this.wheelTime.isLunarMode();
  }
  
  public void onClick(View paramView) {
    String str = (String)paramView.getTag();
    if (str.equals("submit")) {
      returnData();
    } else if (str.equals("cancel") && this.mPickerOptions.cancelListener != null) {
      this.mPickerOptions.cancelListener.onClick(paramView);
    } 
    dismiss();
  }
  
  public void returnData() {
    if (this.mPickerOptions.timeSelectListener != null)
      try {
        Date date = WheelTime.dateFormat.parse(this.wheelTime.getTime());
        this.mPickerOptions.timeSelectListener.onTimeSelect(date, this.clickView);
      } catch (ParseException parseException) {
        parseException.printStackTrace();
      }  
  }
  
  public void setDate(Calendar paramCalendar) {
    this.mPickerOptions.date = paramCalendar;
    setTime();
  }
  
  public void setLunarCalendar(boolean paramBoolean) {
    try {
      Calendar calendar = Calendar.getInstance();
      calendar.setTime(WheelTime.dateFormat.parse(this.wheelTime.getTime()));
      int m = calendar.get(1);
      int n = calendar.get(2);
      int j = calendar.get(5);
      int k = calendar.get(11);
      int i1 = calendar.get(12);
      int i = calendar.get(13);
      this.wheelTime.setLunarMode(paramBoolean);
      this.wheelTime.setLabels(this.mPickerOptions.label_year, this.mPickerOptions.label_month, this.mPickerOptions.label_day, this.mPickerOptions.label_hours, this.mPickerOptions.label_minutes, this.mPickerOptions.label_seconds);
      this.wheelTime.setPicker(m, n, j, k, i1, i);
    } catch (ParseException parseException) {
      parseException.printStackTrace();
    } 
  }
  
  public void setTitleText(String paramString) {
    TextView textView = (TextView)findViewById(R.id.tvTitle);
    if (textView != null)
      textView.setText(paramString); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\view\TimePickerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */