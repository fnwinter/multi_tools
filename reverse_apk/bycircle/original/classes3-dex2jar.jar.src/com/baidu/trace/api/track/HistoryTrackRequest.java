package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.ProcessOption;
import com.baidu.trace.model.SortType;

public final class HistoryTrackRequest extends BaseRequest {
  private String a;
  
  private long b;
  
  private long c;
  
  private boolean d = false;
  
  private ProcessOption e;
  
  private SupplementMode f = SupplementMode.no_supplement;
  
  private SortType g = SortType.asc;
  
  private CoordType h = CoordType.bd09ll;
  
  private int i;
  
  private int j;
  
  private double k;
  
  private SupplementContent l = SupplementContent.only_distance;
  
  private Extensions m = Extensions.base;
  
  public HistoryTrackRequest() {}
  
  public HistoryTrackRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public HistoryTrackRequest(int paramInt, long paramLong, String paramString) {
    this(paramInt, paramLong);
    this.a = paramString;
  }
  
  public HistoryTrackRequest(int paramInt1, long paramLong1, String paramString, long paramLong2, long paramLong3, boolean paramBoolean, ProcessOption paramProcessOption, SupplementMode paramSupplementMode, SortType paramSortType, CoordType paramCoordType, int paramInt2, int paramInt3) {
    this(paramInt1, paramLong1, paramString);
    this.b = paramLong2;
    this.c = paramLong3;
    this.d = paramBoolean;
    this.e = paramProcessOption;
    this.f = paramSupplementMode;
    this.g = paramSortType;
    this.h = paramCoordType;
    this.i = paramInt2;
    this.j = paramInt3;
  }
  
  public HistoryTrackRequest(int paramInt1, long paramLong1, String paramString, long paramLong2, long paramLong3, boolean paramBoolean, ProcessOption paramProcessOption, SupplementMode paramSupplementMode, SortType paramSortType, CoordType paramCoordType, int paramInt2, int paramInt3, double paramDouble) {
    this(paramInt1, paramLong1, paramString);
    this.b = paramLong2;
    this.c = paramLong3;
    this.d = paramBoolean;
    this.e = paramProcessOption;
    this.f = paramSupplementMode;
    this.g = paramSortType;
    this.h = paramCoordType;
    this.i = paramInt2;
    this.j = paramInt3;
    this.k = paramDouble;
  }
  
  public HistoryTrackRequest(int paramInt1, long paramLong1, String paramString, long paramLong2, long paramLong3, boolean paramBoolean, ProcessOption paramProcessOption, SupplementMode paramSupplementMode, SortType paramSortType, CoordType paramCoordType, int paramInt2, int paramInt3, double paramDouble, SupplementContent paramSupplementContent) {
    this(paramInt1, paramLong1, paramString);
    this.b = paramLong2;
    this.c = paramLong3;
    this.d = paramBoolean;
    this.e = paramProcessOption;
    this.f = paramSupplementMode;
    this.g = paramSortType;
    this.h = paramCoordType;
    this.i = paramInt2;
    this.j = paramInt3;
    this.k = paramDouble;
    this.l = paramSupplementContent;
  }
  
  public HistoryTrackRequest(int paramInt1, long paramLong1, String paramString, long paramLong2, long paramLong3, boolean paramBoolean, ProcessOption paramProcessOption, SupplementMode paramSupplementMode, SortType paramSortType, CoordType paramCoordType, int paramInt2, int paramInt3, double paramDouble, SupplementContent paramSupplementContent, Extensions paramExtensions) {
    this(paramInt1, paramLong1, paramString);
    this.b = paramLong2;
    this.c = paramLong3;
    this.d = paramBoolean;
    this.e = paramProcessOption;
    this.f = paramSupplementMode;
    this.g = paramSortType;
    this.h = paramCoordType;
    this.i = paramInt2;
    this.j = paramInt3;
    this.k = paramDouble;
    this.l = paramSupplementContent;
    this.m = paramExtensions;
  }
  
  public final CoordType getCoordTypeOutput() {
    return this.h;
  }
  
  public final long getEndTime() {
    return this.c;
  }
  
  public final String getEntityName() {
    return this.a;
  }
  
  public final Extensions getExtensions() {
    return this.m;
  }
  
  public final double getLowSpeedThreshold() {
    return this.k;
  }
  
  public final int getPageIndex() {
    return this.i;
  }
  
  public final int getPageSize() {
    return this.j;
  }
  
  public final ProcessOption getProcessOption() {
    return this.e;
  }
  
  public final SortType getSortType() {
    return this.g;
  }
  
  public final long getStartTime() {
    return this.b;
  }
  
  public final SupplementContent getSupplementContent() {
    return this.l;
  }
  
  public final SupplementMode getSupplementMode() {
    return this.f;
  }
  
  public final boolean isProcessed() {
    return this.d;
  }
  
  public final void setCoordTypeOutput(CoordType paramCoordType) {
    this.h = paramCoordType;
  }
  
  public final void setEndTime(long paramLong) {
    this.c = paramLong;
  }
  
  public final void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public final void setExtensions(Extensions paramExtensions) {
    this.m = paramExtensions;
  }
  
  public final void setLowSpeedThreshold(double paramDouble) {
    this.k = paramDouble;
  }
  
  public final void setPageIndex(int paramInt) {
    this.i = paramInt;
  }
  
  public final void setPageSize(int paramInt) {
    this.j = paramInt;
  }
  
  public final void setProcessOption(ProcessOption paramProcessOption) {
    this.e = paramProcessOption;
  }
  
  public final void setProcessed(boolean paramBoolean) {
    this.d = paramBoolean;
  }
  
  public final void setSortType(SortType paramSortType) {
    this.g = paramSortType;
  }
  
  public final void setStartTime(long paramLong) {
    this.b = paramLong;
  }
  
  public final void setSupplementContent(SupplementContent paramSupplementContent) {
    this.l = paramSupplementContent;
  }
  
  public final void setSupplementMode(SupplementMode paramSupplementMode) {
    this.f = paramSupplementMode;
  }
  
  public final String toString() {
    int k = this.tag;
    long l3 = this.serviceId;
    String str = this.a;
    long l1 = this.b;
    long l2 = this.c;
    boolean bool = this.d;
    ProcessOption processOption = this.e;
    SupplementMode supplementMode = this.f;
    SortType sortType = this.g;
    CoordType coordType = this.h;
    int j = this.i;
    int i = this.j;
    double d = this.k;
    SupplementContent supplementContent = this.l;
    Extensions extensions = this.m;
    return "HistoryTrackRequest [tag=" + k + ", serviceId=" + l3 + ", entityName=" + str + ", startTime=" + l1 + ", endTime=" + l2 + ", isProcessed=" + bool + ", processOption=" + processOption + ", supplementMode=" + supplementMode + ", sortType=" + sortType + ", coordTypeOutput=" + coordType + ", pageIndex=" + j + ", pageSize=" + i + "lowSpeedThreshold=" + d + "supplementContent=" + supplementContent + "extensions=" + extensions + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\HistoryTrackRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */