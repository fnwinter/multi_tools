package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseResponse;

public final class DistanceResponse extends BaseResponse {
  private String a;
  
  private double b;
  
  private double c;
  
  public DistanceResponse() {}
  
  public DistanceResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public DistanceResponse(int paramInt1, int paramInt2, String paramString1, String paramString2, double paramDouble) {
    super(paramInt1, paramInt2, paramString1);
    this.a = paramString2;
    this.b = paramDouble;
  }
  
  public final double getDistance() {
    return this.b;
  }
  
  public final String getEntityName() {
    return this.a;
  }
  
  public final double getLowSpeedDistance() {
    return this.c;
  }
  
  public final void setDistance(double paramDouble) {
    this.b = paramDouble;
  }
  
  public final void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public final void setLowSpeedDistance(double paramDouble) {
    this.c = paramDouble;
  }
  
  public final String toString() {
    int i = this.tag;
    int j = this.status;
    String str1 = this.message;
    String str2 = this.a;
    double d2 = this.b;
    double d1 = this.c;
    return "DistanceResponse [tag=" + i + ", status=" + j + ", message=" + str1 + ", entityName=" + str2 + ", distance=" + d2 + ", lowSpeedDistance=" + d1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\DistanceResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */