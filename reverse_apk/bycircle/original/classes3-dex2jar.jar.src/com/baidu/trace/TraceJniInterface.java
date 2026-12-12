package com.baidu.trace;

public final class TraceJniInterface {
  private static final TraceJniInterface a = new TraceJniInterface();
  
  static {
    bd.a().a("BaiduTraceSDK_v3_2_2");
  }
  
  protected static TraceJniInterface a() {
    return a;
  }
  
  public static native void clearTrackData();
  
  public static native double[] gcjToBaidu(double paramDouble1, double paramDouble2);
  
  public static native byte[] getCipherData(byte[] paramArrayOfbyte);
  
  public static native byte[] getClearData(byte[] paramArrayOfbyte);
  
  public static native double[] processTrackPoint(double paramDouble1, double paramDouble2, double paramDouble3, long paramLong, int paramInt);
  
  public static native double[] wgsToBaidu(double paramDouble1, double paramDouble2);
  
  protected final native void addAttributeData(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2);
  
  protected final native void addCustomData(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2);
  
  protected final native void addWifiData(byte[] paramArrayOfbyte1, byte paramByte1, byte[] paramArrayOfbyte2, byte paramByte2, byte paramByte3);
  
  protected final native byte[] buildHeartbeatData();
  
  protected final native byte[] buildLocationData(int paramInt);
  
  protected final native byte[] buildRequestProtocolData(short paramShort, int paramInt);
  
  protected final native void clearAttributeData();
  
  protected final native void clearBluetoothData();
  
  protected final native void clearCellData();
  
  protected final native void clearCustomData();
  
  protected final native void clearNearbyCells();
  
  protected final native void clearWifiData();
  
  protected final native byte[] parseResponseProtocolData(byte[] paramArrayOfbyte);
  
  protected final native void setAppInfo(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, long paramLong, byte[] paramArrayOfbyte3, byte[] paramArrayOfbyte4);
  
  protected final native void setCellData(byte paramByte1, byte paramByte2, byte paramByte3, short paramShort1, short paramShort2, int paramInt1, long paramLong1, int paramInt2, long paramLong2, int paramInt3, int paramInt4);
  
  protected final native void setDeviceInfo(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, byte[] paramArrayOfbyte3, byte[] paramArrayOfbyte4, byte[] paramArrayOfbyte5, byte[] paramArrayOfbyte6, byte[] paramArrayOfbyte7, byte[] paramArrayOfbyte8);
  
  protected final native void setGPSData(byte paramByte1, short paramShort1, byte paramByte2, short paramShort2, short paramShort3, int paramInt1, int paramInt2);
  
  protected final native void setPackData(byte paramByte, byte[] paramArrayOfbyte);
  
  protected final native void setPushResult(int paramInt, byte paramByte);
  
  protected final native void socketDisconnection();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\TraceJniInterface.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */