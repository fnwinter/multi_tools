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
import java.util.List;

public class OptionsPickerView<T> extends BasePickerView implements View.OnClickListener {
  private static final String TAG_CANCEL = "cancel";
  
  private static final String TAG_SUBMIT = "submit";
  
  private WheelOptions<T> wheelOptions;
  
  public OptionsPickerView(PickerOptions paramPickerOptions) {
    super(paramPickerOptions.context);
    this.mPickerOptions = paramPickerOptions;
    initView(paramPickerOptions.context);
  }
  
  private void initView(Context paramContext) {
    String str;
    setDialogOutSideCancelable();
    initViews();
    initAnim();
    initEvents();
    if (this.mPickerOptions.customListener == null) {
      String str1;
      LayoutInflater.from(paramContext).inflate(this.mPickerOptions.layoutRes, this.contentContainer);
      TextView textView = (TextView)findViewById(R.id.tvTitle);
      RelativeLayout relativeLayout = (RelativeLayout)findViewById(R.id.rv_topbar);
      Button button1 = (Button)findViewById(R.id.btnSubmit);
      Button button2 = (Button)findViewById(R.id.btnCancel);
      button1.setTag("submit");
      button2.setTag("cancel");
      button1.setOnClickListener(this);
      button2.setOnClickListener(this);
      if (TextUtils.isEmpty(this.mPickerOptions.textContentConfirm)) {
        str1 = paramContext.getResources().getString(R.string.pickerview_submit);
      } else {
        str1 = this.mPickerOptions.textContentConfirm;
      } 
      button1.setText(str1);
      if (TextUtils.isEmpty(this.mPickerOptions.textContentCancel)) {
        str = paramContext.getResources().getString(R.string.pickerview_cancel);
      } else {
        str = this.mPickerOptions.textContentCancel;
      } 
      button2.setText(str);
      if (TextUtils.isEmpty(this.mPickerOptions.textContentTitle)) {
        str = "";
      } else {
        str = this.mPickerOptions.textContentTitle;
      } 
      textView.setText(str);
      button1.setTextColor(this.mPickerOptions.textColorConfirm);
      button2.setTextColor(this.mPickerOptions.textColorCancel);
      textView.setTextColor(this.mPickerOptions.textColorTitle);
      relativeLayout.setBackgroundColor(this.mPickerOptions.bgColorTitle);
      button1.setTextSize(this.mPickerOptions.textSizeSubmitCancel);
      button2.setTextSize(this.mPickerOptions.textSizeSubmitCancel);
      textView.setTextSize(this.mPickerOptions.textSizeTitle);
    } else {
      this.mPickerOptions.customListener.customLayout(LayoutInflater.from((Context)str).inflate(this.mPickerOptions.layoutRes, this.contentContainer));
    } 
    LinearLayout linearLayout = (LinearLayout)findViewById(R.id.optionspicker);
    linearLayout.setBackgroundColor(this.mPickerOptions.bgColorWheel);
    this.wheelOptions = new WheelOptions<>((View)linearLayout, this.mPickerOptions.isRestoreItem);
    if (this.mPickerOptions.optionsSelectChangeListener != null)
      this.wheelOptions.setOptionsSelectChangeListener(this.mPickerOptions.optionsSelectChangeListener); 
    this.wheelOptions.setTextContentSize(this.mPickerOptions.textSizeContent);
    this.wheelOptions.setItemsVisible(this.mPickerOptions.itemsVisibleCount);
    this.wheelOptions.setAlphaGradient(this.mPickerOptions.isAlphaGradient);
    this.wheelOptions.setLabels(this.mPickerOptions.label1, this.mPickerOptions.label2, this.mPickerOptions.label3);
    this.wheelOptions.setTextXOffset(this.mPickerOptions.x_offset_one, this.mPickerOptions.x_offset_two, this.mPickerOptions.x_offset_three);
    this.wheelOptions.setCyclic(this.mPickerOptions.cyclic1, this.mPickerOptions.cyclic2, this.mPickerOptions.cyclic3);
    this.wheelOptions.setTypeface(this.mPickerOptions.font);
    setOutSideCancelable(this.mPickerOptions.cancelable);
    this.wheelOptions.setDividerColor(this.mPickerOptions.dividerColor);
    this.wheelOptions.setDividerType(this.mPickerOptions.dividerType);
    this.wheelOptions.setLineSpacingMultiplier(this.mPickerOptions.lineSpacingMultiplier);
    this.wheelOptions.setTextColorOut(this.mPickerOptions.textColorOut);
    this.wheelOptions.setTextColorCenter(this.mPickerOptions.textColorCenter);
    this.wheelOptions.isCenterLabel(this.mPickerOptions.isCenterLabel);
  }
  
  private void reSetCurrentItems() {
    WheelOptions<T> wheelOptions = this.wheelOptions;
    if (wheelOptions != null)
      wheelOptions.setCurrentItems(this.mPickerOptions.option1, this.mPickerOptions.option2, this.mPickerOptions.option3); 
  }
  
  public boolean isDialog() {
    return this.mPickerOptions.isDialog;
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
    if (this.mPickerOptions.optionsSelectListener != null) {
      int[] arrayOfInt = this.wheelOptions.getCurrentItems();
      this.mPickerOptions.optionsSelectListener.onOptionsSelect(arrayOfInt[0], arrayOfInt[1], arrayOfInt[2], this.clickView);
    } 
  }
  
  public void setNPicker(List<T> paramList1, List<T> paramList2, List<T> paramList3) {
    this.wheelOptions.setLinkage(false);
    this.wheelOptions.setNPicker(paramList1, paramList2, paramList3);
    reSetCurrentItems();
  }
  
  public void setPicker(List<T> paramList) {
    setPicker(paramList, (List<List<T>>)null, (List<List<List<T>>>)null);
  }
  
  public void setPicker(List<T> paramList, List<List<T>> paramList1) {
    setPicker(paramList, paramList1, (List<List<List<T>>>)null);
  }
  
  public void setPicker(List<T> paramList, List<List<T>> paramList1, List<List<List<T>>> paramList2) {
    this.wheelOptions.setPicker(paramList, paramList1, paramList2);
    reSetCurrentItems();
  }
  
  public void setSelectOptions(int paramInt) {
    this.mPickerOptions.option1 = paramInt;
    reSetCurrentItems();
  }
  
  public void setSelectOptions(int paramInt1, int paramInt2) {
    this.mPickerOptions.option1 = paramInt1;
    this.mPickerOptions.option2 = paramInt2;
    reSetCurrentItems();
  }
  
  public void setSelectOptions(int paramInt1, int paramInt2, int paramInt3) {
    this.mPickerOptions.option1 = paramInt1;
    this.mPickerOptions.option2 = paramInt2;
    this.mPickerOptions.option3 = paramInt3;
    reSetCurrentItems();
  }
  
  public void setTitleText(String paramString) {
    TextView textView = (TextView)findViewById(R.id.tvTitle);
    if (textView != null)
      textView.setText(paramString); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickerview\view\OptionsPickerView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */