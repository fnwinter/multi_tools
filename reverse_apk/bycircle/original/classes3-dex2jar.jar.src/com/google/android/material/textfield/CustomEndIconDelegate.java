package com.google.android.material.textfield;

class CustomEndIconDelegate extends EndIconDelegate {
  CustomEndIconDelegate(EndCompoundLayout paramEndCompoundLayout) {
    super(paramEndCompoundLayout);
  }
  
  void setUp() {
    this.endLayout.setEndIconOnLongClickListener(null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\CustomEndIconDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */