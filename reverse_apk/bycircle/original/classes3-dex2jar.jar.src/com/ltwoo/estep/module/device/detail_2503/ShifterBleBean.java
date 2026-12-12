package com.ltwoo.estep.module.device.detail_2503;

import com.ltwoo.estep.R;

public class ShifterBleBean {
  private String direction;
  
  private int id;
  
  private int img;
  
  public String mac = "";
  
  public String mechanicalStructure;
  
  private String name;
  
  public String projectCode;
  
  public String serialNumber;
  
  public ShifterBleBean(String paramString) {
    int i = 0;
    this.id = Integer.parseInt(paramString.substring(0, 2), 16);
    StringBuilder stringBuilder = new StringBuilder();
    String str = paramString.substring(2, 10);
    while (i < str.length()) {
      int j = i + 2;
      stringBuilder.append((char)Integer.parseInt(str.substring(i, j), 16));
      i = j;
    } 
    this.projectCode = stringBuilder.toString();
    this.mechanicalStructure = String.valueOf((char)Integer.parseInt(paramString.substring(12, 14), 16));
    this.serialNumber = paramString.substring(14, 26);
  }
  
  public String getDirection() {
    String str = this.mechanicalStructure;
    str.hashCode();
    int i = str.hashCode();
    byte b = -1;
    switch (i) {
      case 82:
        if (!str.equals("R"))
          break; 
        b = 2;
        break;
      case 76:
        if (!str.equals("L"))
          break; 
        b = 1;
        break;
      case 48:
        if (!str.equals("0"))
          break; 
        b = 0;
        break;
    } 
    switch (b) {
      default:
        return this.direction;
      case 2:
        this.direction = "Right";
      case 1:
        this.direction = "Left";
      case 0:
        break;
    } 
    this.direction = "Undefined";
  }
  
  public int getId() {
    return this.id;
  }
  
  public int getImg() {
    String str = this.projectCode;
    str.hashCode();
    if (!str.equals("2101")) {
      if (!str.equals("2300")) {
        this.img = R.drawable.ic_shifter_m_1;
      } else {
        this.img = R.drawable.ic_tt_r_2;
      } 
    } else {
      this.img = R.drawable.ic_shifter_m_2;
    } 
    return this.img;
  }
  
  public String getMac() {
    return this.mac;
  }
  
  public String getName() {
    String str = this.projectCode.substring(0, 2);
    str.hashCode();
    if (!str.equals("21")) {
      if (!str.equals("23")) {
        this.name = "Shifter";
      } else {
        this.name = "Controller";
      } 
    } else {
      this.name = "Thumb shifter";
    } 
    return this.name;
  }
  
  public void setMac(String paramString) {
    this.mac = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2503\ShifterBleBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */