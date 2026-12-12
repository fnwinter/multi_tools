package com.clj.fastble.utils;

import com.clj.fastble.bluetooth.BleBluetooth;
import java.util.LinkedHashMap;
import java.util.Map;

public class BleLruHashMap<K, V> extends LinkedHashMap<K, V> {
  private final int MAX_SIZE;
  
  public BleLruHashMap(int paramInt) {
    super((int)Math.ceil(paramInt / 0.75D) + 1, 0.75F, true);
    this.MAX_SIZE = paramInt;
  }
  
  protected boolean removeEldestEntry(Map.Entry paramEntry) {
    boolean bool;
    if (size() > this.MAX_SIZE && paramEntry.getValue() instanceof BleBluetooth)
      ((BleBluetooth)paramEntry.getValue()).disconnect(); 
    if (size() > this.MAX_SIZE) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public String toString() {
    StringBuilder stringBuilder = new StringBuilder();
    for (Map.Entry<K, V> entry : entrySet()) {
      stringBuilder.append(String.format("%s:%s ", new Object[] { entry.getKey(), entry.getValue() }));
    } 
    return stringBuilder.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastbl\\utils\BleLruHashMap.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */