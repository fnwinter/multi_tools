package com.baidu.trace.api.entity;

import java.util.List;

public final class DistrictSearchResponse extends CommonResponse {
  private List<String> d;
  
  public DistrictSearchResponse() {}
  
  public DistrictSearchResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public DistrictSearchResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, int paramInt4, List<EntityInfo> paramList) {
    super(paramInt1, paramInt2, paramString, paramInt3, paramInt4, paramList);
  }
  
  public final List<String> getDistrictList() {
    return this.d;
  }
  
  public final void setDistrictList(List<String> paramList) {
    this.d = paramList;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("DistrictSearchResponse{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", status=").append(this.status);
    stringBuffer.append(", message='").append(this.message).append("', total=");
    stringBuffer.append(this.a);
    stringBuffer.append(", size=").append(this.b);
    stringBuffer.append(", entities=").append(this.c);
    stringBuffer.append(", districtList=").append(this.d);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\DistrictSearchResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */