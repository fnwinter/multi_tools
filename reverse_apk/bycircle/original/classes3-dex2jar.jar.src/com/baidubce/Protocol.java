package com.baidubce;

public enum Protocol {
  HTTP, HTTPS;
  
  private static final Protocol[] $VALUES;
  
  private int defaultPort;
  
  private String protocol;
  
  static {
    Protocol protocol1 = new Protocol("HTTP", 0, "http", 80);
    HTTP = protocol1;
    Protocol protocol2 = new Protocol("HTTPS", 1, "https", 443);
    HTTPS = protocol2;
    $VALUES = new Protocol[] { protocol1, protocol2 };
  }
  
  Protocol(String paramString1, int paramInt1) {
    this.protocol = paramString1;
    this.defaultPort = paramInt1;
  }
  
  public int getDefaultPort() {
    return this.defaultPort;
  }
  
  public String toString() {
    return this.protocol;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\Protocol.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */