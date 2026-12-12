package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.Point;
import java.util.Map;

public class AddPointRequest extends BaseRequest {
  private String a;
  
  private Point b;
  
  private String c;
  
  private Map<String, String> d;
  
  public AddPointRequest() {}
  
  public AddPointRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public AddPointRequest(int paramInt, long paramLong, String paramString1, Point paramPoint, String paramString2, Map<String, String> paramMap) {
    this(paramInt, paramLong);
    this.a = paramString1;
    this.b = paramPoint;
    this.c = paramString2;
    this.d = paramMap;
  }
  
  public Map<String, String> getColumns() {
    return this.d;
  }
  
  public String getEntityName() {
    return this.a;
  }
  
  public String getObjectName() {
    return this.c;
  }
  
  public Point getPoint() {
    return this.b;
  }
  
  public void setColumns(Map<String, String> paramMap) {
    this.d = paramMap;
  }
  
  public void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public void setObjectName(String paramString) {
    this.c = paramString;
  }
  
  public void setPoint(Point paramPoint) {
    this.b = paramPoint;
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("AddPointRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", entityName='").append(this.a).append("', point=");
    stringBuffer.append(this.b);
    stringBuffer.append(", objectName='").append(this.c).append("', columns=");
    stringBuffer.append(this.d);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\AddPointRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */