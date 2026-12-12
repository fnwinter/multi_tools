package com.scwang.smart.refresh.layout.constant;

public class DimensionStatus {
  public static final DimensionStatus CodeExact;
  
  public static final DimensionStatus CodeExactUnNotify;
  
  public static final DimensionStatus DeadLock;
  
  public static final DimensionStatus DeadLockUnNotify;
  
  public static final DimensionStatus Default;
  
  public static final DimensionStatus DefaultUnNotify;
  
  public static final DimensionStatus XmlExact;
  
  public static final DimensionStatus XmlExactUnNotify;
  
  public static final DimensionStatus XmlLayout;
  
  public static final DimensionStatus XmlLayoutUnNotify;
  
  public static final DimensionStatus XmlWrap;
  
  public static final DimensionStatus XmlWrapUnNotify;
  
  public static final DimensionStatus[] values;
  
  public final boolean notified;
  
  public final int ordinal;
  
  static {
    DimensionStatus dimensionStatus8 = new DimensionStatus(0, false);
    DefaultUnNotify = dimensionStatus8;
    DimensionStatus dimensionStatus6 = new DimensionStatus(1, true);
    Default = dimensionStatus6;
    DimensionStatus dimensionStatus9 = new DimensionStatus(2, false);
    XmlWrapUnNotify = dimensionStatus9;
    DimensionStatus dimensionStatus4 = new DimensionStatus(3, true);
    XmlWrap = dimensionStatus4;
    DimensionStatus dimensionStatus10 = new DimensionStatus(4, false);
    XmlExactUnNotify = dimensionStatus10;
    DimensionStatus dimensionStatus2 = new DimensionStatus(5, true);
    XmlExact = dimensionStatus2;
    DimensionStatus dimensionStatus3 = new DimensionStatus(6, false);
    XmlLayoutUnNotify = dimensionStatus3;
    DimensionStatus dimensionStatus1 = new DimensionStatus(7, true);
    XmlLayout = dimensionStatus1;
    DimensionStatus dimensionStatus12 = new DimensionStatus(8, false);
    CodeExactUnNotify = dimensionStatus12;
    DimensionStatus dimensionStatus7 = new DimensionStatus(9, true);
    CodeExact = dimensionStatus7;
    DimensionStatus dimensionStatus11 = new DimensionStatus(10, false);
    DeadLockUnNotify = dimensionStatus11;
    DimensionStatus dimensionStatus5 = new DimensionStatus(10, true);
    DeadLock = dimensionStatus5;
    values = new DimensionStatus[] { 
        dimensionStatus8, dimensionStatus6, dimensionStatus9, dimensionStatus4, dimensionStatus10, dimensionStatus2, dimensionStatus3, dimensionStatus1, dimensionStatus12, dimensionStatus7, 
        dimensionStatus11, dimensionStatus5 };
  }
  
  private DimensionStatus(int paramInt, boolean paramBoolean) {
    this.ordinal = paramInt;
    this.notified = paramBoolean;
  }
  
  public boolean canReplaceWith(DimensionStatus paramDimensionStatus) {
    int i = this.ordinal;
    int j = paramDimensionStatus.ordinal;
    return (i < j || ((!this.notified || CodeExact == this) && i == j));
  }
  
  public DimensionStatus notified() {
    return !this.notified ? values[this.ordinal + 1] : this;
  }
  
  public DimensionStatus unNotify() {
    if (this.notified) {
      DimensionStatus dimensionStatus = values[this.ordinal - 1];
      return !dimensionStatus.notified ? dimensionStatus : DefaultUnNotify;
    } 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\constant\DimensionStatus.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */