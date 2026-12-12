package com.google.android.material.color.utilities;

public final class Hct {
  private int argb;
  
  private double chroma;
  
  private double hue;
  
  private double tone;
  
  private Hct(int paramInt) {
    setInternalState(paramInt);
  }
  
  public static Hct from(double paramDouble1, double paramDouble2, double paramDouble3) {
    return new Hct(HctSolver.solveToInt(paramDouble1, paramDouble2, paramDouble3));
  }
  
  public static Hct fromInt(int paramInt) {
    return new Hct(paramInt);
  }
  
  private void setInternalState(int paramInt) {
    this.argb = paramInt;
    Cam16 cam16 = Cam16.fromInt(paramInt);
    this.hue = cam16.getHue();
    this.chroma = cam16.getChroma();
    this.tone = ColorUtils.lstarFromArgb(paramInt);
  }
  
  public double getChroma() {
    return this.chroma;
  }
  
  public double getHue() {
    return this.hue;
  }
  
  public double getTone() {
    return this.tone;
  }
  
  public Hct inViewingConditions(ViewingConditions paramViewingConditions) {
    double[] arrayOfDouble = Cam16.fromInt(toInt()).xyzInViewingConditions(paramViewingConditions, null);
    Cam16 cam16 = Cam16.fromXyzInViewingConditions(arrayOfDouble[0], arrayOfDouble[1], arrayOfDouble[2], ViewingConditions.DEFAULT);
    return from(cam16.getHue(), cam16.getChroma(), ColorUtils.lstarFromY(arrayOfDouble[1]));
  }
  
  public void setChroma(double paramDouble) {
    setInternalState(HctSolver.solveToInt(this.hue, paramDouble, this.tone));
  }
  
  public void setHue(double paramDouble) {
    setInternalState(HctSolver.solveToInt(paramDouble, this.chroma, this.tone));
  }
  
  public void setTone(double paramDouble) {
    setInternalState(HctSolver.solveToInt(this.hue, this.chroma, paramDouble));
  }
  
  public int toInt() {
    return this.argb;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\Hct.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */