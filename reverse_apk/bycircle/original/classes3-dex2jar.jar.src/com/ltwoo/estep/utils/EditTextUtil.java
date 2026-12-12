package com.ltwoo.estep.utils;

import android.text.TextUtils;
import android.widget.EditText;

public class EditTextUtil {
  private static final String POINTER = ".";
  
  private static final int POINTER_LENGTH = 2;
  
  private static final String ZERO = "0";
  
  private static int curSelection;
  
  private static String number;
  
  public static void keepTwoDecimals(EditText paramEditText, int paramInt) {
    String str = paramEditText.getText().toString();
    number = str;
    if (str.length() == 1 && TextUtils.equals(number.substring(0, 1), ".")) {
      paramEditText.setText("");
      return;
    } 
    if (number.length() > 1 && TextUtils.equals(number.substring(0, 1), "0") && !TextUtils.equals(number.substring(1, 2), ".")) {
      paramEditText.setText(number.substring(0, 1));
      paramEditText.setSelection(paramEditText.length());
      return;
    } 
    String[] arrayOfString = number.split("\\.");
    if (arrayOfString.length == 2) {
      if (arrayOfString[1].length() > 2) {
        int i;
        curSelection = paramEditText.getSelectionEnd();
        paramEditText.setText(number.substring(0, arrayOfString[0].length() + 3));
        if (curSelection > number.length()) {
          i = number.length();
        } else {
          i = curSelection;
        } 
        paramEditText.setSelection(i);
      } 
      if (arrayOfString[0].length() > paramInt) {
        curSelection = paramEditText.getSelectionEnd();
        paramEditText.setText(number.substring(0, paramInt) + number.substring(paramInt + 1));
        int i = curSelection;
        if (i <= paramInt)
          paramInt = i; 
        paramEditText.setSelection(paramInt);
      } 
    } else if (paramEditText.length() > paramInt) {
      if (number.contains("."))
        return; 
      curSelection = paramEditText.getSelectionEnd();
      paramEditText.setText(number.substring(0, paramInt));
      int i = curSelection;
      if (i <= paramInt)
        paramInt = i; 
      paramEditText.setSelection(paramInt);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\EditTextUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */