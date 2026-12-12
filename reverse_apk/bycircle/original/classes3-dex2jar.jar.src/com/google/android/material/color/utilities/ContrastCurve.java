package com.google.android.material.color.utilities;

public final class ContrastCurve {
  private final double high;
  
  private final double low;
  
  private final double medium;
  
  private final double normal;
  
  public ContrastCurve(double paramDouble1, double paramDouble2, double paramDouble3, double paramDouble4) {
    this.low = paramDouble1;
    this.normal = paramDouble2;
    this.medium = paramDouble3;
    this.high = paramDouble4;
  }
  
  public double get(double paramDouble) {
    return (paramDouble <= -1.0D) ? this.low : ((paramDouble < 0.0D) ? MathUtils.lerp(this.low, this.normal, (paramDouble + 1.0D) / 1.0D) : ((paramDouble < 0.5D) ? MathUtils.lerp(this.normal, this.medium, (paramDouble - 0.0D) / 0.5D) : ((paramDouble < 1.0D) ? MathUtils.lerp(this.medium, this.high, (paramDouble - 0.5D) / 0.5D) : this.high)));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\ContrastCurve.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */