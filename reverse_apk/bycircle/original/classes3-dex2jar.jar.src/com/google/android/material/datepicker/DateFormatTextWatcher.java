package com.google.android.material.datepicker;

import android.content.Context;
import android.text.Editable;
import android.text.TextUtils;
import android.view.View;
import com.google.android.material.R;
import com.google.android.material.internal.TextWatcherAdapter;
import com.google.android.material.textfield.TextInputLayout;
import java.text.DateFormat;
import java.text.ParseException;
import java.util.Date;
import java.util.Locale;

abstract class DateFormatTextWatcher extends TextWatcherAdapter {
  private final CalendarConstraints constraints;
  
  private final DateFormat dateFormat;
  
  private final String formatHint;
  
  private int lastLength = 0;
  
  private final String outOfRange;
  
  private final Runnable setErrorCallback;
  
  private Runnable setRangeErrorCallback;
  
  private final TextInputLayout textInputLayout;
  
  DateFormatTextWatcher(String paramString, DateFormat paramDateFormat, TextInputLayout paramTextInputLayout, CalendarConstraints paramCalendarConstraints) {
    this.formatHint = paramString;
    this.dateFormat = paramDateFormat;
    this.textInputLayout = paramTextInputLayout;
    this.constraints = paramCalendarConstraints;
    this.outOfRange = paramTextInputLayout.getContext().getString(R.string.mtrl_picker_out_of_range);
    this.setErrorCallback = new DateFormatTextWatcher$$ExternalSyntheticLambda0(this, paramString);
  }
  
  private Runnable createRangeErrorCallback(long paramLong) {
    return new DateFormatTextWatcher$$ExternalSyntheticLambda1(this, paramLong);
  }
  
  private String sanitizeDateString(String paramString) {
    return paramString.replace(' ', ' ');
  }
  
  public void afterTextChanged(Editable paramEditable) {
    if (Locale.getDefault().getLanguage().equals(Locale.KOREAN.getLanguage()))
      return; 
    if (paramEditable.length() != 0 && paramEditable.length() < this.formatHint.length() && paramEditable.length() >= this.lastLength) {
      char c = this.formatHint.charAt(paramEditable.length());
      if (!Character.isLetterOrDigit(c))
        paramEditable.append(c); 
    } 
  }
  
  public void beforeTextChanged(CharSequence paramCharSequence, int paramInt1, int paramInt2, int paramInt3) {
    this.lastLength = paramCharSequence.length();
  }
  
  void onInvalidDate() {}
  
  public void onTextChanged(CharSequence paramCharSequence, int paramInt1, int paramInt2, int paramInt3) {
    this.textInputLayout.removeCallbacks(this.setErrorCallback);
    this.textInputLayout.removeCallbacks(this.setRangeErrorCallback);
    this.textInputLayout.setError(null);
    onValidDate(null);
    if (!TextUtils.isEmpty(paramCharSequence) && paramCharSequence.length() >= this.formatHint.length())
      try {
        Date date = this.dateFormat.parse(paramCharSequence.toString());
        this.textInputLayout.setError(null);
        long l = date.getTime();
        if (this.constraints.getDateValidator().isValid(l) && this.constraints.isWithinBounds(l)) {
          onValidDate(Long.valueOf(date.getTime()));
          return;
        } 
        Runnable runnable = createRangeErrorCallback(l);
        this.setRangeErrorCallback = runnable;
        runValidation((View)this.textInputLayout, runnable);
      } catch (ParseException parseException) {
        runValidation((View)this.textInputLayout, this.setErrorCallback);
      }  
  }
  
  abstract void onValidDate(Long paramLong);
  
  public void runValidation(View paramView, Runnable paramRunnable) {
    paramView.post(paramRunnable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\DateFormatTextWatcher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */