package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.ProcessOption;

public final class DistanceRequest extends BaseRequest {
  private String a;
  
  private long b;
  
  private long c;
  
  private boolean d;
  
  private ProcessOption e;
  
  private SupplementMode f;
  
  private double g;
  
  public DistanceRequest() {
    this.d = false;
  }
  
  public DistanceRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.d = false;
  }
  
  public DistanceRequest(int paramInt, long paramLong, String paramString) {
    super(paramInt, paramLong);
    this.d = false;
    this.a = paramString;
  }
  
  public DistanceRequest(int paramInt, long paramLong1, String paramString, long paramLong2, long paramLong3, boolean paramBoolean, ProcessOption paramProcessOption, SupplementMode paramSupplementMode) {
    super(paramInt, paramLong1);
    this.a = paramString;
    this.b = paramLong2;
    this.c = paramLong3;
    this.d = paramBoolean;
    this.e = paramProcessOption;
    this.f = paramSupplementMode;
  }
  
  public DistanceRequest(int paramInt, long paramLong1, String paramString, long paramLong2, long paramLong3, boolean paramBoolean, ProcessOption paramProcessOption, SupplementMode paramSupplementMode, double paramDouble) {
    super(paramInt, paramLong1);
    this.a = paramString;
    this.b = paramLong2;
    this.c = paramLong3;
    this.d = paramBoolean;
    this.e = paramProcessOption;
    this.f = paramSupplementMode;
    this.g = paramDouble;
  }
  
  public final long getEndTime() {
    return this.c;
  }
  
  public final String getEntityName() {
    return this.a;
  }
  
  public final double getLowSpeedThreshold() {
    return this.g;
  }
  
  public final ProcessOption getProcessOption() {
    return this.e;
  }
  
  public final long getStartTime() {
    return this.b;
  }
  
  public final SupplementMode getSupplementMode() {
    return this.f;
  }
  
  public final boolean isProcessed() {
    return this.d;
  }
  
  public final void setEndTime(long paramLong) {
    this.c = paramLong;
  }
  
  public final void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public final void setLowSpeedThreshold(double paramDouble) {
    this.g = paramDouble;
  }
  
  public final void setProcessOption(ProcessOption paramProcessOption) {
    this.e = paramProcessOption;
  }
  
  public final void setProcessed(boolean paramBoolean) {
    this.d = paramBoolean;
  }
  
  public final void setStartTime(long paramLong) {
    this.b = paramLong;
  }
  
  public final void setSupplementMode(SupplementMode paramSupplementMode) {
    this.f = paramSupplementMode;
  }
  
  public final String toString() {
    int i = this.tag;
    long l1 = this.serviceId;
    String str = this.a;
    long l2 = this.b;
    long l3 = this.c;
    boolean bool = this.d;
    ProcessOption processOption = this.e;
    SupplementMode supplementMode = this.f;
    double d = this.g;
    return "DistanceRequest [tag=" + i + ", serviceId=" + l1 + ", entityName=" + str + ", startTime=" + l2 + ", endTime=" + l3 + ", isProcessed=" + bool + ", processOption=" + processOption + ", supplementMode=" + supplementMode + ", lowSpeedThreshold=" + d + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\DistanceRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */