package com.google.android.material.color;

import android.app.Activity;
import android.graphics.Bitmap;
import com.google.android.material.color.utilities.QuantizerCelebi;
import com.google.android.material.color.utilities.Score;

public class DynamicColorsOptions {
  private static final DynamicColors.Precondition ALWAYS_ALLOW = new DynamicColors.Precondition() {
      public boolean shouldApplyDynamicColors(Activity param1Activity, int param1Int) {
        return true;
      }
    };
  
  private static final DynamicColors.OnAppliedCallback NO_OP_CALLBACK = new DynamicColors.OnAppliedCallback() {
      public void onApplied(Activity param1Activity) {}
    };
  
  private Integer contentBasedSeedColor;
  
  private final DynamicColors.OnAppliedCallback onAppliedCallback;
  
  private final DynamicColors.Precondition precondition;
  
  private final int themeOverlay;
  
  private DynamicColorsOptions(Builder paramBuilder) {
    this.themeOverlay = paramBuilder.themeOverlay;
    this.precondition = paramBuilder.precondition;
    this.onAppliedCallback = paramBuilder.onAppliedCallback;
    if (paramBuilder.contentBasedSourceColor != null) {
      this.contentBasedSeedColor = paramBuilder.contentBasedSourceColor;
    } else if (paramBuilder.contentBasedSourceBitmap != null) {
      this.contentBasedSeedColor = Integer.valueOf(extractSeedColorFromImage(paramBuilder.contentBasedSourceBitmap));
    } 
  }
  
  private static int extractSeedColorFromImage(Bitmap paramBitmap) {
    int j = paramBitmap.getWidth();
    int i = paramBitmap.getHeight();
    int[] arrayOfInt = new int[j * i];
    paramBitmap.getPixels(arrayOfInt, 0, j, 0, 0, j, i);
    return ((Integer)Score.score(QuantizerCelebi.quantize(arrayOfInt, 128)).get(0)).intValue();
  }
  
  public Integer getContentBasedSeedColor() {
    return this.contentBasedSeedColor;
  }
  
  public DynamicColors.OnAppliedCallback getOnAppliedCallback() {
    return this.onAppliedCallback;
  }
  
  public DynamicColors.Precondition getPrecondition() {
    return this.precondition;
  }
  
  public int getThemeOverlay() {
    return this.themeOverlay;
  }
  
  public static class Builder {
    private Bitmap contentBasedSourceBitmap;
    
    private Integer contentBasedSourceColor;
    
    private DynamicColors.OnAppliedCallback onAppliedCallback = DynamicColorsOptions.NO_OP_CALLBACK;
    
    private DynamicColors.Precondition precondition = DynamicColorsOptions.ALWAYS_ALLOW;
    
    private int themeOverlay;
    
    public DynamicColorsOptions build() {
      return new DynamicColorsOptions(this);
    }
    
    public Builder setContentBasedSource(int param1Int) {
      this.contentBasedSourceBitmap = null;
      this.contentBasedSourceColor = Integer.valueOf(param1Int);
      return this;
    }
    
    public Builder setContentBasedSource(Bitmap param1Bitmap) {
      this.contentBasedSourceBitmap = param1Bitmap;
      this.contentBasedSourceColor = null;
      return this;
    }
    
    public Builder setOnAppliedCallback(DynamicColors.OnAppliedCallback param1OnAppliedCallback) {
      this.onAppliedCallback = param1OnAppliedCallback;
      return this;
    }
    
    public Builder setPrecondition(DynamicColors.Precondition param1Precondition) {
      this.precondition = param1Precondition;
      return this;
    }
    
    public Builder setThemeOverlay(int param1Int) {
      this.themeOverlay = param1Int;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\DynamicColorsOptions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */