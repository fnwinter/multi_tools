package com.google.zxing.pdf417.decoder;

import com.google.zxing.pdf417.PDF417Common;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

final class BarcodeValue {
  private final Map<Integer, Integer> values = new HashMap<>();
  
  Integer getConfidence(int paramInt) {
    return this.values.get(Integer.valueOf(paramInt));
  }
  
  int[] getValue() {
    ArrayList arrayList = new ArrayList();
    Iterator<Map.Entry> iterator = this.values.entrySet().iterator();
    int i = -1;
    while (iterator.hasNext()) {
      Map.Entry entry = iterator.next();
      if (((Integer)entry.getValue()).intValue() > i) {
        i = ((Integer)entry.getValue()).intValue();
        arrayList.clear();
        arrayList.add(entry.getKey());
        continue;
      } 
      if (((Integer)entry.getValue()).intValue() == i)
        arrayList.add(entry.getKey()); 
    } 
    return PDF417Common.toIntArray(arrayList);
  }
  
  void setValue(int paramInt) {
    Integer integer2 = this.values.get(Integer.valueOf(paramInt));
    Integer integer1 = integer2;
    if (integer2 == null)
      integer1 = Integer.valueOf(0); 
    int i = integer1.intValue();
    this.values.put(Integer.valueOf(paramInt), Integer.valueOf(i + 1));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\BarcodeValue.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */