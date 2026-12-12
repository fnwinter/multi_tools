package com.google.android.material.color.utilities;

import java.util.HashMap;
import java.util.Map;

public final class TonalPalette {
  Map<Integer, Integer> cache = new HashMap<>();
  
  double chroma;
  
  double hue;
  
  Hct keyColor;
  
  private TonalPalette(double paramDouble1, double paramDouble2, Hct paramHct) {
    this.hue = paramDouble1;
    this.chroma = paramDouble2;
    this.keyColor = paramHct;
  }
  
  public static TonalPalette fromHct(Hct paramHct) {
    return new TonalPalette(paramHct.getHue(), paramHct.getChroma(), paramHct);
  }
  
  public static TonalPalette fromHueAndChroma(double paramDouble1, double paramDouble2) {
    return new TonalPalette(paramDouble1, paramDouble2, (new KeyColor(paramDouble1, paramDouble2)).create());
  }
  
  public static TonalPalette fromInt(int paramInt) {
    return fromHct(Hct.fromInt(paramInt));
  }
  
  public double getChroma() {
    return this.chroma;
  }
  
  public Hct getHct(double paramDouble) {
    return Hct.from(this.hue, this.chroma, paramDouble);
  }
  
  public double getHue() {
    return this.hue;
  }
  
  public Hct getKeyColor() {
    return this.keyColor;
  }
  
  public int tone(int paramInt) {
    Integer integer2 = this.cache.get(Integer.valueOf(paramInt));
    Integer integer1 = integer2;
    if (integer2 == null) {
      integer1 = Integer.valueOf(Hct.from(this.hue, this.chroma, paramInt).toInt());
      this.cache.put(Integer.valueOf(paramInt), integer1);
    } 
    return integer1.intValue();
  }
  
  private static final class KeyColor {
    private static final double MAX_CHROMA_VALUE = 200.0D;
    
    private final Map<Integer, Double> chromaCache = new HashMap<>();
    
    private final double hue;
    
    private final double requestedChroma;
    
    public KeyColor(double param1Double1, double param1Double2) {
      this.hue = param1Double1;
      this.requestedChroma = param1Double2;
    }
    
    private double maxChroma(int param1Int) {
      if (this.chromaCache.get(Integer.valueOf(param1Int)) == null) {
        Double double_ = Double.valueOf(Hct.from(this.hue, 200.0D, param1Int).getChroma());
        if (double_ != null)
          this.chromaCache.put(Integer.valueOf(param1Int), double_); 
      } 
      return ((Double)this.chromaCache.get(Integer.valueOf(param1Int))).doubleValue();
    }
    
    public Hct create() {
      int j = 100;
      int i = 0;
      while (i < j) {
        boolean bool;
        int k = (i + j) / 2;
        double d = maxChroma(k);
        int m = k + 1;
        if (d < maxChroma(m)) {
          bool = true;
        } else {
          bool = false;
        } 
        if (maxChroma(k) >= this.requestedChroma - 0.01D) {
          if (Math.abs(i - 50) >= Math.abs(j - 50)) {
            if (i == k)
              return Hct.from(this.hue, this.requestedChroma, i); 
            i = k;
            continue;
          } 
        } else if (bool) {
          i = m;
          continue;
        } 
        j = k;
      } 
      return Hct.from(this.hue, this.requestedChroma, i);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\TonalPalette.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */