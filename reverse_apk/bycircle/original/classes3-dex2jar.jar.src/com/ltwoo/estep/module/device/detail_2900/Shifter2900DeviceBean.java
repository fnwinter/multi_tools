package com.ltwoo.estep.module.device.detail_2900;

public class Shifter2900DeviceBean {
  public String deviceName;
  
  public String hVersion;
  
  public boolean isLeft;
  
  public String sVersion;
  
  public Shifter2900DeviceBean(String paramString) {
    this.isLeft = false;
    this.sVersion = "";
    this.hVersion = "";
    this.deviceName = paramString;
  }
  
  public Shifter2900DeviceBean(String paramString1, boolean paramBoolean, String paramString2, String paramString3) {
    this.deviceName = paramString1;
    this.isLeft = paramBoolean;
    this.sVersion = paramString2;
    this.hVersion = paramString3;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2900\Shifter2900DeviceBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */