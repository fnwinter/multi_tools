package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseRequest;
import java.util.List;
import java.util.Map;

public class AddPointsRequest extends BaseRequest {
  private Map<String, List<TrackPoint>> a = null;
  
  public AddPointsRequest() {}
  
  public AddPointsRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public AddPointsRequest(int paramInt, long paramLong, Map<String, List<TrackPoint>> paramMap) {
    super(paramInt, paramLong);
  }
  
  public Map<String, List<TrackPoint>> getPoints() {
    return this.a;
  }
  
  public void setPoints(Map<String, List<TrackPoint>> paramMap) {
    this.a = paramMap;
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("AddPointsRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", points=").append(this.a);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\AddPointsRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */