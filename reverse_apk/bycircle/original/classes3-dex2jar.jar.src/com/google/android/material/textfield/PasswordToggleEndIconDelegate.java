package com.google.android.material.textfield;

import android.text.method.PasswordTransformationMethod;
import android.text.method.TransformationMethod;
import android.view.View;
import android.widget.EditText;
import com.google.android.material.R;

class PasswordToggleEndIconDelegate extends EndIconDelegate {
  private EditText editText;
  
  private int iconResId = R.drawable.design_password_eye;
  
  private final View.OnClickListener onIconClickListener = new PasswordToggleEndIconDelegate$$ExternalSyntheticLambda0(this);
  
  PasswordToggleEndIconDelegate(EndCompoundLayout paramEndCompoundLayout, int paramInt) {
    super(paramEndCompoundLayout);
    if (paramInt != 0)
      this.iconResId = paramInt; 
  }
  
  private boolean hasPasswordTransformation() {
    boolean bool;
    EditText editText = this.editText;
    if (editText != null && editText.getTransformationMethod() instanceof PasswordTransformationMethod) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isInputTypePassword(EditText paramEditText) {
    boolean bool;
    if (paramEditText != null && (paramEditText.getInputType() == 16 || paramEditText.getInputType() == 128 || paramEditText.getInputType() == 144 || paramEditText.getInputType() == 224)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void beforeEditTextChanged(CharSequence paramCharSequence, int paramInt1, int paramInt2, int paramInt3) {
    refreshIconState();
  }
  
  int getIconContentDescriptionResId() {
    return R.string.password_toggle_content_description;
  }
  
  int getIconDrawableResId() {
    return this.iconResId;
  }
  
  View.OnClickListener getOnIconClickListener() {
    return this.onIconClickListener;
  }
  
  boolean isIconCheckable() {
    return true;
  }
  
  boolean isIconChecked() {
    return hasPasswordTransformation() ^ true;
  }
  
  void onEditTextAttached(EditText paramEditText) {
    this.editText = paramEditText;
    refreshIconState();
  }
  
  void setUp() {
    if (isInputTypePassword(this.editText))
      this.editText.setTransformationMethod((TransformationMethod)PasswordTransformationMethod.getInstance()); 
  }
  
  void tearDown() {
    EditText editText = this.editText;
    if (editText != null)
      editText.setTransformationMethod((TransformationMethod)PasswordTransformationMethod.getInstance()); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\PasswordToggleEndIconDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */