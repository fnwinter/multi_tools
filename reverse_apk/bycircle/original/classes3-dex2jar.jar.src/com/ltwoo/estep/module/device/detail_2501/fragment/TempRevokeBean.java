package com.ltwoo.estep.module.device.detail_2501.fragment;

public class TempRevokeBean {
  public String allFineTuningValue;
  
  public String currentGear;
  
  public String isPositive;
  
  public String singleFineTuningValue;
  
  public TempRevokeBean(String paramString1, String paramString2, String paramString3, String paramString4) {
    this.currentGear = paramString1;
    this.singleFineTuningValue = paramString2;
    this.isPositive = paramString3;
    this.allFineTuningValue = paramString4;
  }
  
  public String toString() {
    return "TempRevokeBean{currentGear=" + this.currentGear + ", singleFineTuningValue='" + this.singleFineTuningValue + "', isPositive=" + this.isPositive + ", allFineTuningValue='" + this.allFineTuningValue + "'}";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\fragment\TempRevokeBean.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */