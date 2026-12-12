package com.baidu.trace.api.fence;

public class DistrictFence extends Fence {
  private String f;
  
  private String g;
  
  private DistrictFence(long paramLong, String paramString1, String paramString2, int paramInt, FenceType paramFenceType, String paramString3) {
    super(paramLong, paramString1, paramString2, paramInt, paramFenceType);
    this.f = paramString3;
  }
  
  public static DistrictFence buildServerFence(long paramLong, String paramString1, String paramString2, int paramInt, String paramString3) {
    return new DistrictFence(paramLong, paramString1, paramString2, paramInt, FenceType.server, paramString3);
  }
  
  public String getDistrict() {
    return this.g;
  }
  
  public String getKeyword() {
    return this.f;
  }
  
  public void setDistrict(String paramString) {
    this.g = paramString;
  }
  
  public void setKeyword(String paramString) {
    this.f = paramString;
  }
  
  public String toString() {
    long l = this.a;
    String str2 = this.b;
    FenceType fenceType = this.e;
    String str1 = this.c;
    String str4 = this.f;
    String str3 = this.g;
    int i = this.d;
    return "DistrictFence [fenceId=" + l + ", fenceName=" + str2 + ", fenceType=" + fenceType + ", monitoredPerson=" + str1 + ", keyword=" + str4 + ", district=" + str3 + ", denoise=" + i + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\DistrictFence.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */