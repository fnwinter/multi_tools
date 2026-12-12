package com.baidu.trace.api.track;

import java.util.List;

public class FailInfo {
  private List<ParamError> a;
  
  private List<InternalError> b;
  
  public FailInfo() {}
  
  public FailInfo(List<ParamError> paramList, List<InternalError> paramList1) {
    this.a = paramList;
    this.b = paramList1;
  }
  
  public List<InternalError> getInternalErrors() {
    return this.b;
  }
  
  public List<ParamError> getParamErrors() {
    return this.a;
  }
  
  public void setInternalErrors(List<InternalError> paramList) {
    this.b = paramList;
  }
  
  public void setParamErrors(List<ParamError> paramList) {
    this.a = paramList;
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("FailInfo{paramErrors=");
    stringBuffer.append(this.a);
    stringBuffer.append(", internalErrors=").append(this.b);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
  
  public class InternalError {
    String a;
    
    TrackPoint b;
    
    public InternalError(FailInfo this$0) {}
    
    public InternalError(FailInfo this$0, String param1String, TrackPoint param1TrackPoint) {
      this.a = param1String;
      this.b = param1TrackPoint;
    }
    
    public String getEntityName() {
      return this.a;
    }
    
    public TrackPoint getTrackPoint() {
      return this.b;
    }
    
    public void setEntityName(String param1String) {
      this.a = param1String;
    }
    
    public void setTrackPoint(TrackPoint param1TrackPoint) {
      this.b = param1TrackPoint;
    }
    
    public String toString() {
      StringBuffer stringBuffer = new StringBuffer("InternalError{entityName='");
      stringBuffer.append(this.a).append("', trackPoint=");
      stringBuffer.append(this.b);
      stringBuffer.append('}');
      return stringBuffer.toString();
    }
  }
  
  public class ParamError extends InternalError {
    private String c;
    
    public ParamError(FailInfo this$0) {
      super(this$0);
    }
    
    public ParamError(FailInfo this$0, String param1String1, TrackPoint param1TrackPoint, String param1String2) {
      super(this$0, param1String1, param1TrackPoint);
      this.c = param1String2;
    }
    
    public String getError() {
      return this.c;
    }
    
    public void setError(String param1String) {
      this.c = param1String;
    }
    
    public String toString() {
      StringBuffer stringBuffer = new StringBuffer("ParamError{entityName='");
      stringBuffer.append(this.a).append("', trackPoint=");
      stringBuffer.append(this.b);
      stringBuffer.append(", error='").append(this.c).append("'}");
      return stringBuffer.toString();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\FailInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */