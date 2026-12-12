package com.kongzue.dialogx.util;

public class InputInfo {
  private int MAX_LENGTH = -1;
  
  private int inputType;
  
  private boolean multipleLines;
  
  private boolean selectAllText;
  
  private TextInfo textInfo;
  
  public int getInputType() {
    return this.inputType;
  }
  
  public int getMAX_LENGTH() {
    return this.MAX_LENGTH;
  }
  
  public TextInfo getTextInfo() {
    return this.textInfo;
  }
  
  public boolean isMultipleLines() {
    return this.multipleLines;
  }
  
  public boolean isSelectAllText() {
    return this.selectAllText;
  }
  
  public InputInfo setInputType(int paramInt) {
    this.inputType = paramInt;
    return this;
  }
  
  public InputInfo setMAX_LENGTH(int paramInt) {
    this.MAX_LENGTH = paramInt;
    return this;
  }
  
  public InputInfo setMultipleLines(boolean paramBoolean) {
    this.multipleLines = paramBoolean;
    return this;
  }
  
  public InputInfo setSelectAllText(boolean paramBoolean) {
    this.selectAllText = paramBoolean;
    return this;
  }
  
  public InputInfo setTextInfo(TextInfo paramTextInfo) {
    this.textInfo = paramTextInfo;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\InputInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */