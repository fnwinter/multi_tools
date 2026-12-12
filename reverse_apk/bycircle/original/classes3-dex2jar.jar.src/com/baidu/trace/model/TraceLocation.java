package com.baidu.trace.model;

import android.os.Parcel;
import android.os.Parcelable;

public final class TraceLocation extends BaseResponse implements Parcelable {
  public static final Parcelable.Creator<TraceLocation> CREATOR = new a();
  
  private LocType a = LocType.NONE;
  
  private String b = "";
  
  private String c = "";
  
  private String d = "";
  
  private double e = 0.0D;
  
  private double f = 0.0D;
  
  private CoordType g;
  
  private double h;
  
  private float i;
  
  private float j;
  
  private int k;
  
  private String l;
  
  public TraceLocation() {
    this.g = CoordType.bd09ll;
    this.h = 0.0D;
    this.i = 0.0F;
    this.j = 0.0F;
    this.k = 0;
    this.l = "";
  }
  
  public TraceLocation(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
    this.g = CoordType.bd09ll;
    this.h = 0.0D;
    this.i = 0.0F;
    this.j = 0.0F;
    this.k = 0;
    this.l = "";
  }
  
  public TraceLocation(int paramInt1, int paramInt2, String paramString1, String paramString2, String paramString3, String paramString4, double paramDouble1, double paramDouble2, CoordType paramCoordType, double paramDouble3, float paramFloat1, float paramFloat2, int paramInt3, String paramString5) {
    super(paramInt1, paramInt2, paramString1);
    CoordType coordType = CoordType.bd09ll;
    this.b = paramString2;
    this.c = paramString3;
    this.d = paramString4;
    this.e = paramDouble1;
    this.f = paramDouble2;
    this.g = paramCoordType;
    this.h = paramDouble3;
    this.i = paramFloat1;
    this.j = paramFloat2;
    this.k = paramInt3;
    this.l = paramString5;
  }
  
  private TraceLocation(Parcel paramParcel) {
    this.g = CoordType.bd09ll;
    this.h = 0.0D;
    this.i = 0.0F;
    this.j = 0.0F;
    this.k = 0;
    this.l = "";
    readFromParcel(paramParcel);
  }
  
  public final int describeContents() {
    return 0;
  }
  
  public final int getAltitude() {
    return this.k;
  }
  
  public final String getBuilding() {
    return this.d;
  }
  
  public final CoordType getCoordType() {
    return this.g;
  }
  
  public final float getDirection() {
    return this.i;
  }
  
  public final String getFloor() {
    return this.b;
  }
  
  public final String getIndoor() {
    return this.c;
  }
  
  public final double getLatitude() {
    return this.e;
  }
  
  public final LocType getLocType() {
    return this.a;
  }
  
  public final double getLongitude() {
    return this.f;
  }
  
  public final double getRadius() {
    return this.h;
  }
  
  public final float getSpeed() {
    return this.j;
  }
  
  public final String getTime() {
    return this.l;
  }
  
  public final void readFromParcel(Parcel paramParcel) {
    CoordType coordType;
    this.b = paramParcel.readString();
    this.c = paramParcel.readString();
    this.d = paramParcel.readString();
    this.e = paramParcel.readDouble();
    this.f = paramParcel.readDouble();
    int i = paramParcel.readInt();
    if (i != 0) {
      if (i != 1) {
        if (i != 2) {
          this.h = paramParcel.readDouble();
          this.i = paramParcel.readFloat();
          this.j = paramParcel.readFloat();
          this.k = paramParcel.readInt();
          this.l = paramParcel.readString();
          return;
        } 
        coordType = CoordType.bd09ll;
      } else {
        coordType = CoordType.gcj02;
      } 
    } else {
      coordType = CoordType.wgs84;
    } 
    this.g = coordType;
    this.h = paramParcel.readDouble();
    this.i = paramParcel.readFloat();
    this.j = paramParcel.readFloat();
    this.k = paramParcel.readInt();
    this.l = paramParcel.readString();
  }
  
  public final void setAltitude(int paramInt) {
    this.k = paramInt;
  }
  
  public final void setBuilding(String paramString) {
    this.d = paramString;
  }
  
  public final void setCoordType(CoordType paramCoordType) {
    this.g = paramCoordType;
  }
  
  public final void setDirection(float paramFloat) {
    this.i = paramFloat;
  }
  
  public final void setFloor(String paramString) {
    this.b = paramString;
  }
  
  public final void setIndoor(String paramString) {
    this.c = paramString;
  }
  
  public final void setLatitude(double paramDouble) {
    this.e = paramDouble;
  }
  
  public final void setLocType(LocType paramLocType) {
    this.a = paramLocType;
  }
  
  public final void setLongitude(double paramDouble) {
    this.f = paramDouble;
  }
  
  public final void setRadius(double paramDouble) {
    this.h = paramDouble;
  }
  
  public final void setSpeed(float paramFloat) {
    this.j = paramFloat;
  }
  
  public final void setTime(String paramString) {
    this.l = paramString;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("TraceLocation{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", status=").append(this.status);
    stringBuffer.append(", message='").append(this.message).append("', locType=");
    stringBuffer.append(this.a);
    stringBuffer.append(", floor='").append(this.b).append("', indoor='");
    stringBuffer.append(this.c).append("', building='");
    stringBuffer.append(this.d).append("', latitude=");
    stringBuffer.append(this.e);
    stringBuffer.append(", longitude=").append(this.f);
    stringBuffer.append(", coordType=").append(this.g);
    stringBuffer.append(", radius=").append(this.h);
    stringBuffer.append(", direction=").append(this.i);
    stringBuffer.append(", speed=").append(this.j);
    stringBuffer.append(", altitude=").append(this.k);
    stringBuffer.append(", time='").append(this.l).append("'}");
    return stringBuffer.toString();
  }
  
  public final void writeToParcel(Parcel paramParcel, int paramInt) {
    paramParcel.writeString(this.b);
    paramParcel.writeString(this.c);
    paramParcel.writeString(this.d);
    paramParcel.writeDouble(this.e);
    paramParcel.writeDouble(this.f);
    paramParcel.writeInt(this.g.ordinal());
    paramParcel.writeDouble(this.h);
    paramParcel.writeFloat(this.i);
    paramParcel.writeFloat(this.j);
    paramParcel.writeInt(this.k);
    paramParcel.writeString(this.l);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\TraceLocation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */