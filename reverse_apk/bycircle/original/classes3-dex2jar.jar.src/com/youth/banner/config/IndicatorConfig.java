package com.youth.banner.config;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public class IndicatorConfig {
  private boolean attachToBanner = true;
  
  private int currentPosition;
  
  private int gravity = 1;
  
  private int height = BannerConfig.INDICATOR_HEIGHT;
  
  private int indicatorSize;
  
  private int indicatorSpace = BannerConfig.INDICATOR_SPACE;
  
  private Margins margins;
  
  private int normalColor = -1996488705;
  
  private int normalWidth = BannerConfig.INDICATOR_NORMAL_WIDTH;
  
  private int radius = BannerConfig.INDICATOR_RADIUS;
  
  private int selectedColor = -2013265920;
  
  private int selectedWidth = BannerConfig.INDICATOR_SELECTED_WIDTH;
  
  public int getCurrentPosition() {
    return this.currentPosition;
  }
  
  public int getGravity() {
    return this.gravity;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public int getIndicatorSize() {
    return this.indicatorSize;
  }
  
  public int getIndicatorSpace() {
    return this.indicatorSpace;
  }
  
  public Margins getMargins() {
    if (this.margins == null)
      setMargins(new Margins()); 
    return this.margins;
  }
  
  public int getNormalColor() {
    return this.normalColor;
  }
  
  public int getNormalWidth() {
    return this.normalWidth;
  }
  
  public int getRadius() {
    return this.radius;
  }
  
  public int getSelectedColor() {
    return this.selectedColor;
  }
  
  public int getSelectedWidth() {
    return this.selectedWidth;
  }
  
  public boolean isAttachToBanner() {
    return this.attachToBanner;
  }
  
  public IndicatorConfig setAttachToBanner(boolean paramBoolean) {
    this.attachToBanner = paramBoolean;
    return this;
  }
  
  public IndicatorConfig setCurrentPosition(int paramInt) {
    this.currentPosition = paramInt;
    return this;
  }
  
  public IndicatorConfig setGravity(int paramInt) {
    this.gravity = paramInt;
    return this;
  }
  
  public IndicatorConfig setHeight(int paramInt) {
    this.height = paramInt;
    return this;
  }
  
  public IndicatorConfig setIndicatorSize(int paramInt) {
    this.indicatorSize = paramInt;
    return this;
  }
  
  public IndicatorConfig setIndicatorSpace(int paramInt) {
    this.indicatorSpace = paramInt;
    return this;
  }
  
  public IndicatorConfig setMargins(Margins paramMargins) {
    this.margins = paramMargins;
    return this;
  }
  
  public IndicatorConfig setNormalColor(int paramInt) {
    this.normalColor = paramInt;
    return this;
  }
  
  public IndicatorConfig setNormalWidth(int paramInt) {
    this.normalWidth = paramInt;
    return this;
  }
  
  public IndicatorConfig setRadius(int paramInt) {
    this.radius = paramInt;
    return this;
  }
  
  public IndicatorConfig setSelectedColor(int paramInt) {
    this.selectedColor = paramInt;
    return this;
  }
  
  public IndicatorConfig setSelectedWidth(int paramInt) {
    this.selectedWidth = paramInt;
    return this;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Direction {
    public static final int CENTER = 1;
    
    public static final int LEFT = 0;
    
    public static final int RIGHT = 2;
  }
  
  public static class Margins {
    public int bottomMargin;
    
    public int leftMargin;
    
    public int rightMargin;
    
    public int topMargin;
    
    public Margins() {
      this(BannerConfig.INDICATOR_MARGIN);
    }
    
    public Margins(int param1Int) {
      this(param1Int, param1Int, param1Int, param1Int);
    }
    
    public Margins(int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
      this.leftMargin = param1Int1;
      this.topMargin = param1Int2;
      this.rightMargin = param1Int3;
      this.bottomMargin = param1Int4;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\config\IndicatorConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */