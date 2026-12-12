package com.google.android.material.color.utilities;

import java.util.Iterator;
import java.util.Map;
import java.util.Set;

public final class QuantizerCelebi {
  public static Map<Integer, Integer> quantize(int[] paramArrayOfint, int paramInt) {
    Set<Integer> set = ((new QuantizerWu()).quantize(paramArrayOfint, paramInt)).colorToCount.keySet();
    int[] arrayOfInt = new int[set.size()];
    Iterator<Integer> iterator = set.iterator();
    for (byte b = 0; iterator.hasNext(); b++)
      arrayOfInt[b] = ((Integer)iterator.next()).intValue(); 
    return QuantizerWsmeans.quantize(paramArrayOfint, arrayOfInt, paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\QuantizerCelebi.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */