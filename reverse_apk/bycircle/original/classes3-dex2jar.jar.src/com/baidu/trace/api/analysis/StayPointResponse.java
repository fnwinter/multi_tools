package com.baidu.trace.api.analysis;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public final class StayPointResponse extends BaseResponse {
  private int a;
  
  private List<StayPoint> b;
  
  public StayPointResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public StayPointResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, List<StayPoint> paramList) {
    super(paramInt1, paramInt2, paramString);
    this.a = paramInt3;
    this.b = paramList;
  }
  
  public final int getStayPointNum() {
    return this.a;
  }
  
  public final List<StayPoint> getStayPoints() {
    return this.b;
  }
  
  public final void setStayPointNum(int paramInt) {
    this.a = paramInt;
  }
  
  public final void setStayPoints(List<StayPoint> paramList) {
    this.b = paramList;
  }
  
  public final String toString() {
    int i = this.tag;
    int j = this.status;
    String str = this.message;
    int k = this.a;
    List<StayPoint> list = this.b;
    return "StayPointResponse [tag=" + i + ", status=" + j + ", message=" + str + ", stayPointNum=" + k + ", stayPoints=" + list + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\StayPointResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */