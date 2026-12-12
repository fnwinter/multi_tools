package com.google.android.material.color.utilities;

public final class ToneDeltaPair {
  private final double delta;
  
  private final TonePolarity polarity;
  
  private final DynamicColor roleA;
  
  private final DynamicColor roleB;
  
  private final boolean stayTogether;
  
  public ToneDeltaPair(DynamicColor paramDynamicColor1, DynamicColor paramDynamicColor2, double paramDouble, TonePolarity paramTonePolarity, boolean paramBoolean) {
    this.roleA = paramDynamicColor1;
    this.roleB = paramDynamicColor2;
    this.delta = paramDouble;
    this.polarity = paramTonePolarity;
    this.stayTogether = paramBoolean;
  }
  
  public double getDelta() {
    return this.delta;
  }
  
  public TonePolarity getPolarity() {
    return this.polarity;
  }
  
  public DynamicColor getRoleA() {
    return this.roleA;
  }
  
  public DynamicColor getRoleB() {
    return this.roleB;
  }
  
  public boolean getStayTogether() {
    return this.stayTogether;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\ToneDeltaPair.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */