package com.google.zxing.common;

import com.google.zxing.FormatException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;

public final class ECIStringBuilder {
  private StringBuilder currentBytes = new StringBuilder();
  
  private Charset currentCharset = StandardCharsets.ISO_8859_1;
  
  private StringBuilder result;
  
  public ECIStringBuilder() {}
  
  public ECIStringBuilder(int paramInt) {}
  
  private void encodeCurrentBytesIfAny() {
    if (this.currentCharset.equals(StandardCharsets.ISO_8859_1)) {
      if (this.currentBytes.length() > 0) {
        StringBuilder stringBuilder = this.result;
        if (stringBuilder == null) {
          this.result = this.currentBytes;
          this.currentBytes = new StringBuilder();
        } else {
          stringBuilder.append(this.currentBytes);
          this.currentBytes = new StringBuilder();
        } 
      } 
    } else if (this.currentBytes.length() > 0) {
      byte[] arrayOfByte = this.currentBytes.toString().getBytes(StandardCharsets.ISO_8859_1);
      this.currentBytes = new StringBuilder();
      StringBuilder stringBuilder = this.result;
      if (stringBuilder == null) {
        this.result = new StringBuilder(new String(arrayOfByte, this.currentCharset));
      } else {
        stringBuilder.append(new String(arrayOfByte, this.currentCharset));
      } 
    } 
  }
  
  public void append(byte paramByte) {
    this.currentBytes.append((char)(paramByte & 0xFF));
  }
  
  public void append(char paramChar) {
    this.currentBytes.append((char)(paramChar & 0xFF));
  }
  
  public void append(int paramInt) {
    append(String.valueOf(paramInt));
  }
  
  public void append(String paramString) {
    this.currentBytes.append(paramString);
  }
  
  public void appendCharacters(StringBuilder paramStringBuilder) {
    encodeCurrentBytesIfAny();
    this.result.append(paramStringBuilder);
  }
  
  public void appendECI(int paramInt) throws FormatException {
    encodeCurrentBytesIfAny();
    CharacterSetECI characterSetECI = CharacterSetECI.getCharacterSetECIByValue(paramInt);
    if (characterSetECI != null) {
      this.currentCharset = characterSetECI.getCharset();
      return;
    } 
    throw FormatException.getFormatInstance();
  }
  
  public boolean isEmpty() {
    if (this.currentBytes.length() == 0) {
      StringBuilder stringBuilder = this.result;
      if (stringBuilder == null || stringBuilder.length() == 0)
        return true; 
    } 
    return false;
  }
  
  public int length() {
    return toString().length();
  }
  
  public String toString() {
    String str;
    encodeCurrentBytesIfAny();
    StringBuilder stringBuilder = this.result;
    if (stringBuilder == null) {
      str = "";
    } else {
      str = str.toString();
    } 
    return str;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\ECIStringBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */