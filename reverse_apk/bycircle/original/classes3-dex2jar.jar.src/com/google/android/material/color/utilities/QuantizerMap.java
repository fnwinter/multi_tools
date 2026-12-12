package com.google.android.material.color.utilities;

import java.util.LinkedHashMap;
import java.util.Map;

public final class QuantizerMap implements Quantizer {
  Map<Integer, Integer> colorToCount;
  
  public Map<Integer, Integer> getColorToCount() {
    return this.colorToCount;
  }
  
  public QuantizerResult quantize(int[] paramArrayOfint, int paramInt) {
    LinkedHashMap<Object, Object> linkedHashMap = new LinkedHashMap<>();
    int i = paramArrayOfint.length;
    for (paramInt = 0; paramInt < i; paramInt++) {
      int k = paramArrayOfint[paramInt];
      Integer integer = (Integer)linkedHashMap.get(Integer.valueOf(k));
      int j = 1;
      if (integer != null)
        j = 1 + integer.intValue(); 
      linkedHashMap.put(Integer.valueOf(k), Integer.valueOf(j));
    } 
    this.colorToCount = (Map)linkedHashMap;
    return new QuantizerResult((Map)linkedHashMap);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\QuantizerMap.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */