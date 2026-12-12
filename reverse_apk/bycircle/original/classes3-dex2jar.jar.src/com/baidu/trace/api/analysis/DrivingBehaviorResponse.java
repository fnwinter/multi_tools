package com.baidu.trace.api.analysis;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public final class DrivingBehaviorResponse extends BaseResponse {
  private double a;
  
  private int b;
  
  private double c;
  
  private double d;
  
  private int e;
  
  private int f;
  
  private int g;
  
  private int h;
  
  private StartPoint i;
  
  private EndPoint j;
  
  private List<SpeedingInfo> k;
  
  private List<HarshAccelerationPoint> l;
  
  private List<HarshBreakingPoint> m;
  
  private List<HarshSteeringPoint> n;
  
  public DrivingBehaviorResponse() {}
  
  public DrivingBehaviorResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public DrivingBehaviorResponse(int paramInt1, int paramInt2, String paramString, double paramDouble1, int paramInt3, double paramDouble2, double paramDouble3, int paramInt4, int paramInt5, int paramInt6, int paramInt7, StartPoint paramStartPoint, EndPoint paramEndPoint, List<SpeedingInfo> paramList, List<HarshAccelerationPoint> paramList1, List<HarshBreakingPoint> paramList2, List<HarshSteeringPoint> paramList3) {
    super(paramInt1, paramInt2, paramString);
    this.a = paramDouble1;
    this.b = paramInt3;
    this.c = paramDouble2;
    this.d = paramDouble3;
    this.e = paramInt4;
    this.f = paramInt5;
    this.g = paramInt6;
    this.h = paramInt7;
    this.i = paramStartPoint;
    this.j = paramEndPoint;
    this.k = paramList;
    this.l = paramList1;
    this.m = paramList2;
    this.n = paramList3;
  }
  
  public final double getAverageSpeed() {
    return this.c;
  }
  
  public final double getDistance() {
    return this.a;
  }
  
  public final int getDuration() {
    return this.b;
  }
  
  public final EndPoint getEndPoint() {
    return this.j;
  }
  
  public final int getHarshAccelerationNum() {
    return this.f;
  }
  
  public final List<HarshAccelerationPoint> getHarshAccelerationPoints() {
    return this.l;
  }
  
  public final int getHarshBreakingNum() {
    return this.g;
  }
  
  public final List<HarshBreakingPoint> getHarshBreakingPoints() {
    return this.m;
  }
  
  public final int getHarshSteeringNum() {
    return this.h;
  }
  
  public final List<HarshSteeringPoint> getHarshSteeringPoints() {
    return this.n;
  }
  
  public final double getMaxSpeed() {
    return this.d;
  }
  
  public final int getSpeedingNum() {
    return this.e;
  }
  
  public final List<SpeedingInfo> getSpeedings() {
    return this.k;
  }
  
  public final StartPoint getStartPoint() {
    return this.i;
  }
  
  public final void setAverageSpeed(double paramDouble) {
    this.c = paramDouble;
  }
  
  public final void setDistance(double paramDouble) {
    this.a = paramDouble;
  }
  
  public final void setDuration(int paramInt) {
    this.b = paramInt;
  }
  
  public final void setEndPoint(EndPoint paramEndPoint) {
    this.j = paramEndPoint;
  }
  
  public final void setHarshAccelerationNum(int paramInt) {
    this.f = paramInt;
  }
  
  public final void setHarshAccelerationPoints(List<HarshAccelerationPoint> paramList) {
    this.l = paramList;
  }
  
  public final void setHarshBreakingNum(int paramInt) {
    this.g = paramInt;
  }
  
  public final void setHarshBreakingPoints(List<HarshBreakingPoint> paramList) {
    this.m = paramList;
  }
  
  public final void setHarshSteeringNum(int paramInt) {
    this.h = paramInt;
  }
  
  public final void setHarshSteeringPoints(List<HarshSteeringPoint> paramList) {
    this.n = paramList;
  }
  
  public final void setMaxSpeed(double paramDouble) {
    this.d = paramDouble;
  }
  
  public final void setSpeedingNum(int paramInt) {
    this.e = paramInt;
  }
  
  public final void setSpeedings(List<SpeedingInfo> paramList) {
    this.k = paramList;
  }
  
  public final void setStartPoint(StartPoint paramStartPoint) {
    this.i = paramStartPoint;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("[");
    List<SpeedingInfo> list = this.k;
    if (list != null && list.size() > 0) {
      int i3 = this.k.size();
      for (byte b = 0; b < i3; b++) {
        stringBuffer.append("[");
        SpeedingInfo speedingInfo = this.k.get(b);
        if (speedingInfo != null && speedingInfo.getPoints() != null && speedingInfo.getPoints().size() != 0) {
          List<SpeedingPoint> list4 = speedingInfo.getPoints();
          int i4 = list4.size();
          for (byte b1 = 0; b1 < i4; b1++) {
            stringBuffer.append(((SpeedingPoint)list4.get(b1)).toString());
            if (b1 < i4 - 1)
              stringBuffer.append(","); 
          } 
          stringBuffer.append("]");
          if (b < i3 - 1)
            stringBuffer.append(","); 
        } 
      } 
    } 
    stringBuffer.append("]");
    int j = this.tag;
    int i2 = this.status;
    String str1 = this.message;
    double d1 = this.a;
    int m = this.b;
    double d3 = this.c;
    double d2 = this.d;
    int k = this.e;
    int i = this.f;
    int i1 = this.g;
    int n = this.h;
    StartPoint startPoint = this.i;
    EndPoint endPoint = this.j;
    String str2 = stringBuffer.toString();
    List<HarshAccelerationPoint> list3 = this.l;
    List<HarshBreakingPoint> list2 = this.m;
    List<HarshSteeringPoint> list1 = this.n;
    return "DrivingBehaviorResponse [tag=" + j + ", status=" + i2 + ", message=" + str1 + ", distance=" + d1 + ", duration=" + m + ", averageSpeed=" + d3 + ", maxSpeed=" + d2 + ", speedingNum=" + k + ", harshAccelerationNum=" + i + ", harshBreakingNum=" + i1 + ", harshSteeringNum=" + n + ", startPoint=" + startPoint + ", endPoint=" + endPoint + ", speedingPoints=" + str2 + ", harshAccelerationPoints=" + list3 + ", harshBreakingPoints=" + list2 + ", harshSteeringPoints=" + list1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\analysis\DrivingBehaviorResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */