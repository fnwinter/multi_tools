package com.google.zxing.common;

public interface ECIInput {
  char charAt(int paramInt);
  
  int getECIValue(int paramInt);
  
  boolean haveNCharacters(int paramInt1, int paramInt2);
  
  boolean isECI(int paramInt);
  
  int length();
  
  CharSequence subSequence(int paramInt1, int paramInt2);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\ECIInput.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */