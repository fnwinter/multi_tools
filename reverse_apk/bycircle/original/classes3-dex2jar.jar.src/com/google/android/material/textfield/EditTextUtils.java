package com.google.android.material.textfield;

import android.widget.EditText;

class EditTextUtils {
  static boolean isEditable(EditText paramEditText) {
    boolean bool;
    if (paramEditText.getInputType() != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\EditTextUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */