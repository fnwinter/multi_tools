package com.wynsbin.vciv;

import android.text.method.PasswordTransformationMethod;
import android.view.View;

public class AsteriskPasswordTransformationMethod extends PasswordTransformationMethod {
  public CharSequence getTransformation(CharSequence paramCharSequence, View paramView) {
    return new PasswordCharSequence(paramCharSequence);
  }
  
  private class PasswordCharSequence implements CharSequence {
    private CharSequence mSource;
    
    final AsteriskPasswordTransformationMethod this$0;
    
    public PasswordCharSequence(CharSequence param1CharSequence) {
      this.mSource = param1CharSequence;
    }
    
    public char charAt(int param1Int) {
      return '•';
    }
    
    public int length() {
      return this.mSource.length();
    }
    
    public CharSequence subSequence(int param1Int1, int param1Int2) {
      return this.mSource.subSequence(param1Int1, param1Int2);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\wynsbin\vciv\AsteriskPasswordTransformationMethod.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */