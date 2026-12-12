package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import java.util.List;

public final class CreateFenceRequest extends BaseRequest {
  private Fence a;
  
  private CreateFenceRequest(int paramInt, long paramLong, Fence paramFence) {
    super(paramInt, paramLong);
    this.a = paramFence;
  }
  
  public static CreateFenceRequest buildLocalCircleRequest(int paramInt1, long paramLong, String paramString1, String paramString2, LatLng paramLatLng, double paramDouble, int paramInt2, CoordType paramCoordType) {
    return new CreateFenceRequest(paramInt1, paramLong, CircleFence.buildLocalFence(0L, paramString1, paramString2, paramLatLng, paramDouble, paramInt2, paramCoordType));
  }
  
  public static CreateFenceRequest buildServerCircleRequest(int paramInt1, long paramLong, String paramString1, String paramString2, LatLng paramLatLng, double paramDouble, int paramInt2, CoordType paramCoordType) {
    return new CreateFenceRequest(paramInt1, paramLong, CircleFence.buildServerFence(0L, paramString1, paramString2, paramLatLng, paramDouble, paramInt2, paramCoordType));
  }
  
  public static CreateFenceRequest buildServerDistrictRequest(int paramInt1, long paramLong, String paramString1, String paramString2, String paramString3, int paramInt2) {
    return new CreateFenceRequest(paramInt1, paramLong, DistrictFence.buildServerFence(0L, paramString1, paramString2, paramInt2, paramString3));
  }
  
  public static CreateFenceRequest buildServerPolygonRequest(int paramInt1, long paramLong, String paramString1, String paramString2, List<LatLng> paramList, int paramInt2, CoordType paramCoordType) {
    return new CreateFenceRequest(paramInt1, paramLong, PolygonFence.buildServerFence(0L, paramString1, paramString2, paramList, paramInt2, paramCoordType));
  }
  
  public static CreateFenceRequest buildServerPolylineRequest(int paramInt1, long paramLong, String paramString1, String paramString2, List<LatLng> paramList, int paramInt2, int paramInt3, CoordType paramCoordType) {
    return new CreateFenceRequest(paramInt1, paramLong, PolylineFence.buildServerFence(0L, paramString1, paramString2, paramList, paramInt2, paramInt3, paramCoordType));
  }
  
  public final Fence getFence() {
    return this.a;
  }
  
  public final String toString() {
    Fence fence = this.a;
    if (fence instanceof CircleFence) {
      int j = this.tag;
      long l1 = this.serviceId;
      String str3 = this.a.toString();
      stringBuilder = (new StringBuilder("CreateFenceRequest [tag=")).append(j).append(", serviceId=").append(l1);
      String str4 = ", circleFence=";
      return stringBuilder.append(str4).append(str3).append("]").toString();
    } 
    if (stringBuilder instanceof PolygonFence) {
      int j = this.tag;
      long l1 = this.serviceId;
      String str3 = this.a.toString();
      stringBuilder = (new StringBuilder("CreateFenceRequest [tag=")).append(j).append(", serviceId=").append(l1);
      String str4 = ", polygonFence=";
      return stringBuilder.append(str4).append(str3).append("]").toString();
    } 
    if (stringBuilder instanceof PolylineFence) {
      int j = this.tag;
      long l1 = this.serviceId;
      String str3 = this.a.toString();
      stringBuilder = (new StringBuilder("CreateFenceRequest [tag=")).append(j).append(", serviceId=").append(l1);
      String str4 = ", polylineFence=";
      return stringBuilder.append(str4).append(str3).append("]").toString();
    } 
    if (stringBuilder instanceof DistrictFence) {
      int j = this.tag;
      long l1 = this.serviceId;
      String str3 = this.a.toString();
      stringBuilder = (new StringBuilder("CreateFenceRequest [tag=")).append(j).append(", serviceId=").append(l1);
      String str4 = ", districtFence=";
      return stringBuilder.append(str4).append(str3).append("]").toString();
    } 
    int i = this.tag;
    long l = this.serviceId;
    String str1 = this.a.toString();
    StringBuilder stringBuilder = (new StringBuilder("CreateFenceRequest [tag=")).append(i).append(", serviceId=").append(l);
    String str2 = ", Fence=";
    return stringBuilder.append(str2).append(str1).append("]").toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\CreateFenceRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */