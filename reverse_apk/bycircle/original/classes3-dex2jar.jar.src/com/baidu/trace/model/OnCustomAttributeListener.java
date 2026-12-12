package com.baidu.trace.model;

import java.util.Map;

public interface OnCustomAttributeListener {
  Map<String, String> onTrackAttributeCallback();
  
  Map<String, String> onTrackAttributeCallback(long paramLong);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\OnCustomAttributeListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */