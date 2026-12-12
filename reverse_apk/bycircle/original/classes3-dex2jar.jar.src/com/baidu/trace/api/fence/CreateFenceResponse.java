package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public final class CreateFenceResponse extends BaseResponse {
  private long a;
  
  private String b;
  
  private FenceType c;
  
  private FenceShape d;
  
  private String e;
  
  private List<String> f;
  
  public CreateFenceResponse(int paramInt1, int paramInt2, String paramString, FenceType paramFenceType) {
    super(paramInt1, paramInt2, paramString);
    this.c = paramFenceType;
  }
  
  public CreateFenceResponse(int paramInt1, int paramInt2, String paramString1, String paramString2, FenceShape paramFenceShape, FenceType paramFenceType) {
    this(paramInt1, paramInt2, paramString1, paramFenceType);
    this.b = paramString2;
    this.d = paramFenceShape;
  }
  
  public final String getDistrict() {
    return this.e;
  }
  
  public final List<String> getDistrictList() {
    return this.f;
  }
  
  public final long getFenceId() {
    return this.a;
  }
  
  public final String getFenceName() {
    return this.b;
  }
  
  public final FenceShape getFenceShape() {
    return this.d;
  }
  
  public final FenceType getFenceType() {
    return this.c;
  }
  
  public final void setDistrict(String paramString) {
    this.e = paramString;
  }
  
  public final void setDistrictList(List<String> paramList) {
    this.f = paramList;
  }
  
  public final void setFenceId(long paramLong) {
    this.a = paramLong;
  }
  
  public final void setFenceName(String paramString) {
    this.b = paramString;
  }
  
  public final void setFenceShape(FenceShape paramFenceShape) {
    this.d = paramFenceShape;
  }
  
  public final void setFenceType(FenceType paramFenceType) {
    this.c = paramFenceType;
  }
  
  public final String toString() {
    if (FenceShape.district != this.d) {
      int k = this.tag;
      int m = this.status;
      String str4 = this.message;
      long l1 = this.a;
      String str5 = this.b;
      FenceType fenceType1 = this.c;
      FenceShape fenceShape1 = this.d;
      StringBuilder stringBuilder1 = (new StringBuilder("CreateFenceResponse [tag=")).append(k).append(", status=").append(m).append(", message=").append(str4).append(", fenceId=").append(l1).append(", fenceName=").append(str5).append(", fenceType=").append(fenceType1).append(", fenceShape=").append(fenceShape1);
      return stringBuilder1.append("]").toString();
    } 
    int j = this.tag;
    int i = this.status;
    String str2 = this.message;
    long l = this.a;
    String str3 = this.b;
    FenceType fenceType = this.c;
    FenceShape fenceShape = this.d;
    String str1 = this.e;
    List<String> list = this.f;
    StringBuilder stringBuilder = (new StringBuilder("CreateFenceResponse [tag=")).append(j).append(", status=").append(i).append(", message=").append(str2).append(", fenceId=").append(l).append(", fenceName=").append(str3).append(", fenceType=").append(fenceType).append(", fenceShape=").append(fenceShape).append(", district=").append(str1).append(", districtList=").append(list);
    return stringBuilder.append("]").toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\CreateFenceResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */