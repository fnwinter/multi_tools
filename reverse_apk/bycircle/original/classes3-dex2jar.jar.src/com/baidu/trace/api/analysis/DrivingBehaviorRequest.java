package com.baidu.trace.api.analysis;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.ProcessOption;

public final class DrivingBehaviorRequest extends BaseRequest {
  private String a;
  
  private long b;
  
  private long c;
  
  private int d = 0;
  
  private ThresholdOption e = null;
  
  private ProcessOption f;
  
  private CoordType g;
  
  public DrivingBehaviorRequest() {
    this.g = CoordType.bd09ll;
  }
  
  public DrivingBehaviorRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.g = CoordType.bd09ll;
  }
  
  public DrivingBehaviorRequest(int paramInt, long paramLong, String paramString) {
    super(paramInt, paramLong);
    this.g = CoordType.bd09ll;
    this.a = paramString;
  }
  
  public DrivingBehaviorRequest(int paramInt1, long paramLong1, String paramString, long paramLong2, long paramLong3, int paramInt2, ProcessOption paramProcessOption, CoordType paramCoordType) {
    super(paramInt1, paramLong1);
    CoordType coordType = CoordType.bd09ll;
    this.a = paramString;
    this.b = paramLong2;
    this.c = paramLong3;
    this.d = paramInt2;
    this.f = paramProcessOption;
    this.g = paramCoordType;
  }
  
  public DrivingBehaviorRequest(int paramInt, long paramLong1, String paramString, long paramLong2, long paramLong3, ThresholdOption paramThresholdOption, ProcessOption paramProcessOption, CoordType paramCoordType) {
    super(paramInt, paramLong1);
    CoordType coordType = CoordType.bd09ll;
    this.a = paramString;
    this.b = paramLong2;
    this.c = paramLong3;
    this.e = paramThresholdOption;
    this.f = paramProcessOption;
    this.g = paramCoordType;
  }
  
  public final CoordType getCoordTypeOutput() {
    return this.g;
  }
  
  public final long getEndTime() {
    return this.c;
  }
  
  public final String getEntityName() {
    return this.a;
  }
  
  public final ProcessOption getProcessOption() {
    return this.f;
  }
  
  public final int getSpeedingThreshold() {
    return this.d;
  }
  
  public final long getStartTime() {
    return this.b;
  }
  
  public final ThresholdOption getThresholdOption() {
    return this.e;
  }
  
  public final void setCoordTypeOutput(CoordType paramCoordType) {
    this.g = paramCoordType;
  }
  
  public final void setEndTime(long paramLong) {
    this.c = paramLong;
  }
  
  public final void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public final void setProcessOption(ProcessOption paramProcessOption) {
    this.f = paramProcessOption;
  }
  
  public final void setSpeedingThreshold(int paramInt) {
    this.d = paramInt;
  }
  
  public final void setStartTime(long paramLong) {
    this.b = paramLong;
  }
  
  public final void setThresholdOption(ThresholdOption paramThresholdOption) {
    this.e = paramThresholdOption;
  }
  
  public final String toString() {
    int i = this.tag;
    long l1 = this.serviceId;
    String str = this.a;
    long l2 = this.b;
    long l3 = this.c;
    ThresholdOption thresholdOption = this.e;
    ProcessOption processOption = this.f;
    CoordType coordType = this.g;
    return "DrivingBehaviorRequest [tag=" + i + ", serviceId=" + l1 + ", entityName=" + str + ", startTime=" + l2 + ", endTime=" + l3 + ", thresholdOption=" + thresholdOption + ", processOption=" + processOption + ", coordTypeOutput=" + coordType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\DrivingBehaviorRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */