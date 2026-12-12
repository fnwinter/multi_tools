package com.king.zxing;

import android.graphics.Rect;
import com.google.zxing.DecodeHintType;
import java.util.Map;

public class DecodeConfig {
  public static final float DEFAULT_AREA_RECT_RATIO = 0.8F;
  
  private Rect analyzeAreaRect;
  
  private int areaRectHorizontalOffset;
  
  private float areaRectRatio = 0.8F;
  
  private int areaRectVerticalOffset;
  
  private Map<DecodeHintType, Object> hints = DecodeFormatManager.DEFAULT_HINTS;
  
  private boolean isFullAreaScan = false;
  
  private boolean isMultiDecode = true;
  
  private boolean isSupportLuminanceInvert;
  
  private boolean isSupportLuminanceInvertMultiDecode;
  
  private boolean isSupportVerticalCode;
  
  private boolean isSupportVerticalCodeMultiDecode;
  
  public Rect getAnalyzeAreaRect() {
    return this.analyzeAreaRect;
  }
  
  public int getAreaRectHorizontalOffset() {
    return this.areaRectHorizontalOffset;
  }
  
  public float getAreaRectRatio() {
    return this.areaRectRatio;
  }
  
  public int getAreaRectVerticalOffset() {
    return this.areaRectVerticalOffset;
  }
  
  public Map<DecodeHintType, Object> getHints() {
    return this.hints;
  }
  
  public boolean isFullAreaScan() {
    return this.isFullAreaScan;
  }
  
  public boolean isMultiDecode() {
    return this.isMultiDecode;
  }
  
  public boolean isSupportLuminanceInvert() {
    return this.isSupportLuminanceInvert;
  }
  
  public boolean isSupportLuminanceInvertMultiDecode() {
    return this.isSupportLuminanceInvertMultiDecode;
  }
  
  public boolean isSupportVerticalCode() {
    return this.isSupportVerticalCode;
  }
  
  public boolean isSupportVerticalCodeMultiDecode() {
    return this.isSupportVerticalCodeMultiDecode;
  }
  
  public DecodeConfig setAnalyzeAreaRect(Rect paramRect) {
    this.analyzeAreaRect = paramRect;
    return this;
  }
  
  public DecodeConfig setAreaRectHorizontalOffset(int paramInt) {
    this.areaRectHorizontalOffset = paramInt;
    return this;
  }
  
  public DecodeConfig setAreaRectRatio(float paramFloat) {
    this.areaRectRatio = paramFloat;
    return this;
  }
  
  public DecodeConfig setAreaRectVerticalOffset(int paramInt) {
    this.areaRectVerticalOffset = paramInt;
    return this;
  }
  
  public DecodeConfig setFullAreaScan(boolean paramBoolean) {
    this.isFullAreaScan = paramBoolean;
    return this;
  }
  
  public DecodeConfig setHints(Map<DecodeHintType, Object> paramMap) {
    this.hints = paramMap;
    return this;
  }
  
  public DecodeConfig setMultiDecode(boolean paramBoolean) {
    this.isMultiDecode = paramBoolean;
    return this;
  }
  
  public DecodeConfig setSupportLuminanceInvert(boolean paramBoolean) {
    this.isSupportLuminanceInvert = paramBoolean;
    return this;
  }
  
  public DecodeConfig setSupportLuminanceInvertMultiDecode(boolean paramBoolean) {
    this.isSupportLuminanceInvertMultiDecode = paramBoolean;
    return this;
  }
  
  public DecodeConfig setSupportVerticalCode(boolean paramBoolean) {
    this.isSupportVerticalCode = paramBoolean;
    return this;
  }
  
  public DecodeConfig setSupportVerticalCodeMultiDecode(boolean paramBoolean) {
    this.isSupportVerticalCodeMultiDecode = paramBoolean;
    return this;
  }
  
  public String toString() {
    return "DecodeConfig{hints=" + this.hints + ", isMultiDecode=" + this.isMultiDecode + ", isSupportLuminanceInvert=" + this.isSupportLuminanceInvert + ", isSupportLuminanceInvertMultiDecode=" + this.isSupportLuminanceInvertMultiDecode + ", isSupportVerticalCode=" + this.isSupportVerticalCode + ", isSupportVerticalCodeMultiDecode=" + this.isSupportVerticalCodeMultiDecode + ", analyzeAreaRect=" + this.analyzeAreaRect + ", isFullAreaScan=" + this.isFullAreaScan + ", areaRectRatio=" + this.areaRectRatio + ", areaRectVerticalOffset=" + this.areaRectVerticalOffset + ", areaRectHorizontalOffset=" + this.areaRectHorizontalOffset + '}';
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\DecodeConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */