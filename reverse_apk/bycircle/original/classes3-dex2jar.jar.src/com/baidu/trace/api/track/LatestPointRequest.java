package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.ProcessOption;

public final class LatestPointRequest extends BaseRequest {
  private String a;
  
  private ProcessOption b;
  
  private CoordType c = CoordType.bd09ll;
  
  public LatestPointRequest() {}
  
  public LatestPointRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public LatestPointRequest(int paramInt, long paramLong, String paramString) {
    this(paramInt, paramLong);
    this.a = paramString;
  }
  
  public LatestPointRequest(int paramInt, long paramLong, String paramString, ProcessOption paramProcessOption, CoordType paramCoordType) {
    this(paramInt, paramLong, paramString);
    this.b = paramProcessOption;
    this.c = paramCoordType;
  }
  
  public final CoordType getCoordTypeOutput() {
    return this.c;
  }
  
  public final String getEntityName() {
    return this.a;
  }
  
  public final ProcessOption getProcessOption() {
    return this.b;
  }
  
  public final void setCoordTypeOutput(CoordType paramCoordType) {
    this.c = paramCoordType;
  }
  
  public final void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public final void setProcessOption(ProcessOption paramProcessOption) {
    this.b = paramProcessOption;
  }
  
  public final String toString() {
    int i = this.tag;
    long l = this.serviceId;
    String str = this.a;
    ProcessOption processOption = this.b;
    CoordType coordType = this.c;
    return "LatestPointRequest [tag=" + i + ", serviceId=" + l + ", entityName=" + str + ", processOption=" + processOption + ", coordTypeOutput=" + coordType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\LatestPointRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */