package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public final class FenceListResponse extends BaseResponse {
  private int a;
  
  private int b;
  
  private FenceType c;
  
  private List<FenceInfo> d;
  
  public FenceListResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, FenceType paramFenceType, List<FenceInfo> paramList) {
    this(paramInt1, paramInt2, paramString, paramFenceType);
    this.a = paramInt3;
    this.d = paramList;
  }
  
  public FenceListResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, FenceType paramFenceType, List<FenceInfo> paramList, int paramInt4) {
    this(paramInt1, paramInt2, paramString, paramFenceType);
    this.a = paramInt3;
    this.d = paramList;
    this.b = paramInt4;
  }
  
  public FenceListResponse(int paramInt1, int paramInt2, String paramString, FenceType paramFenceType) {
    super(paramInt1, paramInt2, paramString);
    this.c = paramFenceType;
  }
  
  public final List<FenceInfo> getFenceInfos() {
    return this.d;
  }
  
  public final FenceType getFenceType() {
    return this.c;
  }
  
  public final int getSize() {
    return this.a;
  }
  
  public final int getTotalSize() {
    return this.b;
  }
  
  public final void setFenceInfos(List<FenceInfo> paramList) {
    this.d = paramList;
  }
  
  public final void setFenceType(FenceType paramFenceType) {
    this.c = paramFenceType;
  }
  
  public final void setSize(int paramInt) {
    this.a = paramInt;
  }
  
  public final void setTotalSize(int paramInt) {
    this.b = paramInt;
  }
  
  public final String toString() {
    int j = this.tag;
    int k = this.status;
    String str = this.message;
    int i = this.a;
    FenceType fenceType = this.c;
    List<FenceInfo> list = this.d;
    int m = this.b;
    return "FenceListResponse [tag=" + j + ", status=" + k + ", message=" + str + ", size=" + i + ", fenceType=" + fenceType + ", fenceInfos=" + list + "totalSize=" + m + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\FenceListResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */