package com.baidu.trace.api.fence;

public final class FenceInfo {
  private FenceShape a;
  
  private CircleFence b;
  
  private PolygonFence c;
  
  private PolylineFence d;
  
  private DistrictFence e;
  
  private String f;
  
  private String g;
  
  public FenceInfo() {}
  
  public FenceInfo(FenceShape paramFenceShape, CircleFence paramCircleFence, PolygonFence paramPolygonFence, PolylineFence paramPolylineFence, DistrictFence paramDistrictFence, String paramString1, String paramString2) {
    this.a = paramFenceShape;
    this.b = paramCircleFence;
    this.c = paramPolygonFence;
    this.d = paramPolylineFence;
    this.e = paramDistrictFence;
    this.f = paramString1;
    this.g = paramString2;
  }
  
  public FenceInfo(FenceShape paramFenceShape, CircleFence paramCircleFence, PolygonFence paramPolygonFence, PolylineFence paramPolylineFence, String paramString1, String paramString2) {
    this.a = paramFenceShape;
    this.b = paramCircleFence;
    this.c = paramPolygonFence;
    this.d = paramPolylineFence;
    this.f = paramString1;
    this.g = paramString2;
  }
  
  public final CircleFence getCircleFence() {
    return this.b;
  }
  
  public final String getCreateTime() {
    return this.f;
  }
  
  public final DistrictFence getDistrictFence() {
    return this.e;
  }
  
  public final FenceShape getFenceShape() {
    return this.a;
  }
  
  public final String getModifyTime() {
    return this.g;
  }
  
  public final PolygonFence getPolygonFence() {
    return this.c;
  }
  
  public final PolylineFence getPolylineFence() {
    return this.d;
  }
  
  public final void setCircleFence(CircleFence paramCircleFence) {
    this.b = paramCircleFence;
  }
  
  public final void setCreateTime(String paramString) {
    this.f = paramString;
  }
  
  public final void setDistrictFence(DistrictFence paramDistrictFence) {
    this.e = paramDistrictFence;
  }
  
  public final void setFenceShape(FenceShape paramFenceShape) {
    this.a = paramFenceShape;
  }
  
  public final void setModifyTime(String paramString) {
    this.g = paramString;
  }
  
  public final void setPolygonFence(PolygonFence paramPolygonFence) {
    this.c = paramPolygonFence;
  }
  
  public final void setPolylineFence(PolylineFence paramPolylineFence) {
    this.d = paramPolylineFence;
  }
  
  public final String toString() {
    DistrictFence districtFence;
    FenceShape fenceShape1 = FenceShape.circle;
    FenceShape fenceShape2 = this.a;
    if (fenceShape1 == fenceShape2) {
      CircleFence circleFence = this.b;
      String str2 = this.f;
      String str1 = this.g;
      StringBuilder stringBuilder1 = (new StringBuilder("FenceInfo [fenceShape=")).append(fenceShape2).append(", circleFence=").append(circleFence).append(", createTime=").append(str2);
    } else {
      fenceShape1 = FenceShape.polygon;
      fenceShape2 = this.a;
      if (fenceShape1 == fenceShape2) {
        PolygonFence polygonFence = this.c;
        String str2 = this.f;
        String str1 = this.g;
        StringBuilder stringBuilder1 = (new StringBuilder("FenceInfo [fenceShape=")).append(fenceShape2).append(", polygonFence=").append(polygonFence).append(", createTime=").append(str2);
      } else {
        String str;
        PolylineFence polylineFence;
        fenceShape2 = FenceShape.polyline;
        fenceShape1 = this.a;
        if (fenceShape2 == fenceShape1) {
          PolylineFence polylineFence1 = this.d;
          String str1 = this.f;
          String str2 = this.g;
          stringBuilder = (new StringBuilder("FenceInfo [fenceShape=")).append(fenceShape1).append(", polylineFence=");
        } else {
          fenceShape2 = FenceShape.district;
          fenceShape1 = this.a;
          if (fenceShape2 == fenceShape1) {
            DistrictFence districtFence1 = this.e;
            String str1 = this.f;
            String str2 = this.g;
            stringBuilder = (new StringBuilder("FenceInfo [fenceShape=")).append(fenceShape1).append(", districtFence=");
          } else {
            CircleFence circleFence = this.b;
            PolygonFence polygonFence = this.c;
            polylineFence = this.d;
            districtFence = this.e;
            String str1 = this.f;
            str = this.g;
            return "FenceInfo [fenceShape=" + stringBuilder + ", circleFence=" + circleFence + ", polygonFence=" + polygonFence + ", polylineFence=" + polylineFence + ", districtFence=" + districtFence + ", createTime=" + str1 + ", modifyTime=" + str + "]";
          } 
        } 
        stringBuilder = stringBuilder.append(str).append(", createTime=").append((String)districtFence).append(", modifyTime=").append((String)polylineFence);
        return stringBuilder.append("]").toString();
      } 
    } 
    StringBuilder stringBuilder = districtFence.append(", modifyTime=").append((String)stringBuilder);
    return stringBuilder.append("]").toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\FenceInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */