package com.kongzue.dialogx.util;

public class TextInfo {
  private boolean bold = false;
  
  private int fontColor = 1;
  
  private int fontSize = -1;
  
  private FONT_SIZE_UNIT fontSizeUnit = FONT_SIZE_UNIT.DP;
  
  private int gravity = -1;
  
  private int maxLines = -1;
  
  private boolean showEllipsis = false;
  
  public int getFontColor() {
    return this.fontColor;
  }
  
  public int getFontSize() {
    return this.fontSize;
  }
  
  public int getFontSizeComplexUnit() {
    if (this.fontSizeUnit == null)
      return 1; 
    int i = null.$SwitchMap$com$kongzue$dialogx$util$TextInfo$FONT_SIZE_UNIT[this.fontSizeUnit.ordinal()];
    return (i != 1) ? ((i != 2) ? 1 : 2) : 0;
  }
  
  public FONT_SIZE_UNIT getFontSizeUnit() {
    return this.fontSizeUnit;
  }
  
  public int getGravity() {
    return this.gravity;
  }
  
  public int getMaxLines() {
    return this.maxLines;
  }
  
  public boolean isBold() {
    return this.bold;
  }
  
  public boolean isShowEllipsis() {
    return this.showEllipsis;
  }
  
  public TextInfo setBold(boolean paramBoolean) {
    this.bold = paramBoolean;
    return this;
  }
  
  public TextInfo setFontColor(int paramInt) {
    this.fontColor = paramInt;
    return this;
  }
  
  public TextInfo setFontSize(int paramInt) {
    this.fontSize = paramInt;
    return this;
  }
  
  public TextInfo setFontSizeUnit(FONT_SIZE_UNIT paramFONT_SIZE_UNIT) {
    this.fontSizeUnit = paramFONT_SIZE_UNIT;
    return this;
  }
  
  public TextInfo setGravity(int paramInt) {
    this.gravity = paramInt;
    return this;
  }
  
  public TextInfo setMaxLines(int paramInt) {
    this.maxLines = paramInt;
    return this;
  }
  
  public TextInfo setShowEllipsis(boolean paramBoolean) {
    this.showEllipsis = paramBoolean;
    return this;
  }
  
  public String toString() {
    return "TextInfo{fontSize=" + this.fontSize + ", gravity=" + this.gravity + ", fontColor=" + this.fontColor + ", bold=" + this.bold + ", maxLines=" + this.maxLines + ", showEllipsis=" + this.showEllipsis + '}';
  }
  
  public enum FONT_SIZE_UNIT {
    DP, PX, SP;
    
    private static final FONT_SIZE_UNIT[] $VALUES;
    
    static {
      FONT_SIZE_UNIT fONT_SIZE_UNIT3 = new FONT_SIZE_UNIT("DP", 0);
      DP = fONT_SIZE_UNIT3;
      FONT_SIZE_UNIT fONT_SIZE_UNIT1 = new FONT_SIZE_UNIT("PX", 1);
      PX = fONT_SIZE_UNIT1;
      FONT_SIZE_UNIT fONT_SIZE_UNIT2 = new FONT_SIZE_UNIT("SP", 2);
      SP = fONT_SIZE_UNIT2;
      $VALUES = new FONT_SIZE_UNIT[] { fONT_SIZE_UNIT3, fONT_SIZE_UNIT1, fONT_SIZE_UNIT2 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\TextInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */