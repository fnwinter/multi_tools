package com.baidu.trace.model;

public enum ProtocolType {
  HTTP, HTTPS;
  
  private static final ProtocolType[] a;
  
  static {
    ProtocolType protocolType1 = new ProtocolType("HTTP", 0);
    HTTP = protocolType1;
    ProtocolType protocolType2 = new ProtocolType("HTTPS", 1);
    HTTPS = protocolType2;
    a = new ProtocolType[] { protocolType1, protocolType2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\ProtocolType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */