package com.google.android.material.color.utilities;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public final class TemperatureCache {
  private final Hct input;
  
  private Hct precomputedComplement;
  
  private List<Hct> precomputedHctsByHue;
  
  private List<Hct> precomputedHctsByTemp;
  
  private Map<Hct, Double> precomputedTempsByHct;
  
  private TemperatureCache() {
    throw new UnsupportedOperationException();
  }
  
  public TemperatureCache(Hct paramHct) {
    this.input = paramHct;
  }
  
  private Hct getColdest() {
    return getHctsByTemp().get(0);
  }
  
  private List<Hct> getHctsByHue() {
    List<Hct> list = this.precomputedHctsByHue;
    if (list != null)
      return list; 
    list = new ArrayList<>();
    for (double d = 0.0D; d <= 360.0D; d++)
      list.add(Hct.from(d, this.input.getChroma(), this.input.getTone())); 
    list = Collections.unmodifiableList(list);
    this.precomputedHctsByHue = list;
    return list;
  }
  
  private List<Hct> getHctsByTemp() {
    List<Hct> list = this.precomputedHctsByTemp;
    if (list != null)
      return list; 
    list = new ArrayList<>(getHctsByHue());
    list.add(this.input);
    Collections.sort(list, Comparator.comparing(new TemperatureCache$$ExternalSyntheticLambda0(this), new TemperatureCache$$ExternalSyntheticLambda1()));
    this.precomputedHctsByTemp = list;
    return list;
  }
  
  private Map<Hct, Double> getTempsByHct() {
    Map<Hct, Double> map = this.precomputedTempsByHct;
    if (map != null)
      return map; 
    ArrayList<Hct> arrayList = new ArrayList<>(getHctsByHue());
    arrayList.add(this.input);
    map = new HashMap<>();
    for (Hct hct : arrayList)
      map.put(hct, Double.valueOf(rawTemperature(hct))); 
    this.precomputedTempsByHct = map;
    return map;
  }
  
  private Hct getWarmest() {
    return getHctsByTemp().get(getHctsByTemp().size() - 1);
  }
  
  private static boolean isBetween(double paramDouble1, double paramDouble2, double paramDouble3) {
    boolean bool1 = false;
    boolean bool2 = false;
    if (paramDouble2 < paramDouble3) {
      bool1 = bool2;
      if (paramDouble2 <= paramDouble1) {
        bool1 = bool2;
        if (paramDouble1 <= paramDouble3)
          bool1 = true; 
      } 
      return bool1;
    } 
    if (paramDouble2 <= paramDouble1 || paramDouble1 <= paramDouble3)
      bool1 = true; 
    return bool1;
  }
  
  public static double rawTemperature(Hct paramHct) {
    double[] arrayOfDouble = ColorUtils.labFromArgb(paramHct.toInt());
    double d = MathUtils.sanitizeDegreesDouble(Math.toDegrees(Math.atan2(arrayOfDouble[2], arrayOfDouble[1])));
    return Math.pow(Math.hypot(arrayOfDouble[1], arrayOfDouble[2]), 1.07D) * 0.02D * Math.cos(Math.toRadians(MathUtils.sanitizeDegreesDouble(d - 50.0D))) - 0.5D;
  }
  
  public List<Hct> getAnalogousColors() {
    return getAnalogousColors(5, 12);
  }
  
  public List<Hct> getAnalogousColors(int paramInt1, int paramInt2) {
    int m = (int)Math.round(this.input.getHue());
    Hct hct = getHctsByHue().get(m);
    double d1 = getRelativeTemperature(hct);
    ArrayList<Hct> arrayList1 = new ArrayList();
    arrayList1.add(hct);
    double d3 = 0.0D;
    double d2 = 0.0D;
    int i = 0;
    while (i < 360) {
      int n = MathUtils.sanitizeDegreesInt(m + i);
      double d = getRelativeTemperature(getHctsByHue().get(n));
      d2 += Math.abs(d - d1);
      i++;
      d1 = d;
    } 
    double d4 = d2 / paramInt2;
    d1 = getRelativeTemperature(hct);
    int j = 1;
    d2 = d3;
    while (arrayList1.size() < paramInt2) {
      i = MathUtils.sanitizeDegreesInt(m + j);
      hct = getHctsByHue().get(i);
      d3 = getRelativeTemperature(hct);
      d2 += Math.abs(d3 - d1);
      if (d2 >= arrayList1.size() * d4) {
        i = 1;
      } else {
        i = 0;
      } 
      for (byte b = 1; i != 0 && arrayList1.size() < paramInt2; b++) {
        arrayList1.add(hct);
        if (d2 >= (arrayList1.size() + b) * d4) {
          i = 1;
        } else {
          i = 0;
        } 
      } 
      if (++j > 360) {
        while (arrayList1.size() < paramInt2)
          arrayList1.add(hct); 
        break;
      } 
      d1 = d3;
    } 
    ArrayList<Hct> arrayList2 = new ArrayList();
    arrayList2.add(this.input);
    int k = (int)Math.floor((paramInt1 - 1.0D) / 2.0D);
    for (i = 1; i < k + 1; i++) {
      for (paramInt2 = 0 - i; paramInt2 < 0; paramInt2 += arrayList1.size());
      j = paramInt2;
      if (paramInt2 >= arrayList1.size())
        j = paramInt2 % arrayList1.size(); 
      arrayList2.add(0, arrayList1.get(j));
    } 
    for (paramInt2 = 1; paramInt2 < paramInt1 - k; paramInt2++) {
      for (i = paramInt2; i < 0; i += arrayList1.size());
      j = i;
      if (i >= arrayList1.size())
        j = i % arrayList1.size(); 
      arrayList2.add(arrayList1.get(j));
    } 
    return arrayList2;
  }
  
  public Hct getComplement() {
    double d1;
    Hct hct = this.precomputedComplement;
    if (hct != null)
      return hct; 
    double d3 = getColdest().getHue();
    double d6 = ((Double)getTempsByHct().get(getColdest())).doubleValue();
    double d2 = getWarmest().getHue();
    double d5 = ((Double)getTempsByHct().get(getWarmest())).doubleValue();
    boolean bool = isBetween(this.input.getHue(), d3, d2);
    if (bool) {
      d1 = d2;
    } else {
      d1 = d3;
    } 
    if (bool)
      d2 = d3; 
    hct = getHctsByHue().get((int)Math.round(this.input.getHue()));
    double d7 = getRelativeTemperature(this.input);
    double d4 = 1000.0D;
    d3 = 0.0D;
    while (d3 <= 360.0D) {
      double d = MathUtils.sanitizeDegreesDouble(d1 + 1.0D * d3);
      if (!isBetween(d, d1, d2)) {
        d = d4;
      } else {
        Hct hct1 = getHctsByHue().get((int)Math.round(d));
        double d8 = Math.abs(1.0D - d7 - (((Double)getTempsByHct().get(hct1)).doubleValue() - d6) / (d5 - d6));
        d = d4;
        if (d8 < d4) {
          hct = hct1;
          d = d8;
        } 
      } 
      d3++;
      d4 = d;
    } 
    this.precomputedComplement = hct;
    return hct;
  }
  
  public double getRelativeTemperature(Hct paramHct) {
    double d2 = ((Double)getTempsByHct().get(getWarmest())).doubleValue() - ((Double)getTempsByHct().get(getColdest())).doubleValue();
    double d1 = ((Double)getTempsByHct().get(paramHct)).doubleValue();
    double d3 = ((Double)getTempsByHct().get(getColdest())).doubleValue();
    return (d2 == 0.0D) ? 0.5D : ((d1 - d3) / d2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\TemperatureCache.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */