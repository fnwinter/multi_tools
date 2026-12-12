package com.baidu.trace.model;

public class ProcessOption {
  private boolean a = true;
  
  private boolean b = true;
  
  private boolean c = false;
  
  private int d = 0;
  
  private TransportMode e;
  
  private int f;
  
  private int g;
  
  public ProcessOption() {
    this.e = TransportMode.driving;
    this.f = 1;
    this.g = 1;
  }
  
  public ProcessOption(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, int paramInt, TransportMode paramTransportMode) {
    TransportMode transportMode = TransportMode.driving;
    this.f = 1;
    this.g = 1;
    this.a = paramBoolean1;
    this.b = paramBoolean2;
    this.c = paramBoolean3;
    this.d = paramInt;
    this.e = paramTransportMode;
  }
  
  public ProcessOption(boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, int paramInt1, TransportMode paramTransportMode, int paramInt2, int paramInt3) {
    TransportMode transportMode = TransportMode.driving;
    this.a = paramBoolean1;
    this.b = paramBoolean2;
    this.c = paramBoolean3;
    this.d = paramInt1;
    this.e = paramTransportMode;
    this.f = paramInt2;
    this.g = paramInt3;
  }
  
  public int getDenoiseStrength() {
    return this.f;
  }
  
  public int getRadiusThreshold() {
    return this.d;
  }
  
  public TransportMode getTransportMode() {
    return this.e;
  }
  
  public int getVacuateStrength() {
    return this.g;
  }
  
  public boolean isNeedDenoise() {
    return this.a;
  }
  
  public boolean isNeedMapMatch() {
    return this.c;
  }
  
  public boolean isNeedVacuate() {
    return this.b;
  }
  
  public ProcessOption setDenoiseStrength(int paramInt) {
    this.f = paramInt;
    return this;
  }
  
  public ProcessOption setNeedDenoise(boolean paramBoolean) {
    this.a = paramBoolean;
    return this;
  }
  
  public ProcessOption setNeedMapMatch(boolean paramBoolean) {
    this.c = paramBoolean;
    return this;
  }
  
  public ProcessOption setNeedVacuate(boolean paramBoolean) {
    this.b = paramBoolean;
    return this;
  }
  
  public ProcessOption setRadiusThreshold(int paramInt) {
    this.d = paramInt;
    return this;
  }
  
  public ProcessOption setTransportMode(TransportMode paramTransportMode) {
    this.e = paramTransportMode;
    return this;
  }
  
  public void setVacuateStrength(int paramInt) {
    this.g = paramInt;
  }
  
  public String toString() {
    boolean bool1 = this.a;
    boolean bool3 = this.b;
    boolean bool2 = this.c;
    int k = this.d;
    TransportMode transportMode = this.e;
    int j = this.f;
    int i = this.g;
    return "ProcessOption [needDenoise=" + bool1 + ", needVacuate=" + bool3 + ", needMapMatch=" + bool2 + ", radiusThreshold=" + k + ", transportMode=" + transportMode + ", denoiseStrength=" + j + ", vacuateStrength=" + i + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\ProcessOption.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */