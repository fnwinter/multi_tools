package com.google.android.material.datepicker;

import android.content.Context;
import android.os.Bundle;
import android.os.Parcelable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import androidx.core.util.Pair;
import com.google.android.material.internal.ViewUtils;
import java.text.SimpleDateFormat;
import java.util.Collection;

public interface DateSelector<S> extends Parcelable {
  static boolean isTouchExplorationEnabled(Context paramContext) {
    boolean bool;
    AccessibilityManager accessibilityManager = (AccessibilityManager)paramContext.getSystemService("accessibility");
    if (accessibilityManager != null && accessibilityManager.isTouchExplorationEnabled()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static void showKeyboardWithAutoHideBehavior(EditText... paramVarArgs) {
    if (paramVarArgs.length == 0)
      return; 
    DateSelector$$ExternalSyntheticLambda0 dateSelector$$ExternalSyntheticLambda0 = new DateSelector$$ExternalSyntheticLambda0(paramVarArgs);
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++)
      paramVarArgs[b].setOnFocusChangeListener(dateSelector$$ExternalSyntheticLambda0); 
    EditText editText = paramVarArgs[0];
    editText.postDelayed(new DateSelector$$ExternalSyntheticLambda1((View)editText), 100L);
  }
  
  int getDefaultThemeResId(Context paramContext);
  
  int getDefaultTitleResId();
  
  String getError();
  
  Collection<Long> getSelectedDays();
  
  Collection<Pair<Long, Long>> getSelectedRanges();
  
  S getSelection();
  
  String getSelectionContentDescription(Context paramContext);
  
  String getSelectionDisplayString(Context paramContext);
  
  boolean isSelectionComplete();
  
  View onCreateTextInputView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle, CalendarConstraints paramCalendarConstraints, OnSelectionChangedListener<S> paramOnSelectionChangedListener);
  
  void select(long paramLong);
  
  void setSelection(S paramS);
  
  void setTextInputFormat(SimpleDateFormat paramSimpleDateFormat);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\DateSelector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */