package com.ltwoo.estep.module.device.detail_2501;

import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\"\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\b\n\002\b\005\n\002\020\016\n\002\b\021\n\002\020\002\n\000\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\006\020\034\032\0020\035R\032\020\004\032\0020\005X\016¢\006\016\n\000\032\004\b\006\020\007\"\004\b\b\020\tR\032\020\n\032\0020\013X\016¢\006\016\n\000\032\004\b\f\020\r\"\004\b\016\020\017R\032\020\020\032\0020\005X\016¢\006\016\n\000\032\004\b\021\020\007\"\004\b\022\020\tR\032\020\023\032\0020\005X\016¢\006\016\n\000\032\004\b\024\020\007\"\004\b\025\020\tR\032\020\026\032\0020\0138FX\004¢\006\f\022\004\b\027\020\003\032\004\b\030\020\rR\032\020\031\032\0020\0138FX\004¢\006\f\022\004\b\032\020\003\032\004\b\033\020\r¨\006\036"}, d2 = {"Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;", "", "<init>", "()V", "speed", "", "getSpeed", "()I", "setSpeed", "(I)V", "firmware_version", "", "getFirmware_version", "()Ljava/lang/String;", "setFirmware_version", "(Ljava/lang/String;)V", "currentBackGear", "getCurrentBackGear", "setCurrentBackGear", "currentFrontGear", "getCurrentFrontGear", "setCurrentFrontGear", "backGearDisplay", "getBackGearDisplay$annotations", "getBackGearDisplay", "frontGearDisplay", "getFrontGearDisplay$annotations", "getFrontGearDisplay", "reset", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class DeviceConfig2501 {
  public static final DeviceConfig2501 INSTANCE = new DeviceConfig2501();
  
  private static int currentBackGear;
  
  private static int currentFrontGear;
  
  private static String firmware_version;
  
  private static int speed = 12;
  
  static {
    firmware_version = "0";
    currentBackGear = 1;
    currentFrontGear = 1;
  }
  
  public static final String getBackGearDisplay() {
    return String.valueOf(speed - currentBackGear + 1);
  }
  
  public static final String getFrontGearDisplay() {
    return String.valueOf(currentFrontGear);
  }
  
  public final int getCurrentBackGear() {
    return currentBackGear;
  }
  
  public final int getCurrentFrontGear() {
    return currentFrontGear;
  }
  
  public final String getFirmware_version() {
    return firmware_version;
  }
  
  public final int getSpeed() {
    return speed;
  }
  
  public final void reset() {
    speed = 12;
    currentBackGear = 1;
    currentFrontGear = 1;
    firmware_version = "0.0.0";
  }
  
  public final void setCurrentBackGear(int paramInt) {
    currentBackGear = paramInt;
  }
  
  public final void setCurrentFrontGear(int paramInt) {
    currentFrontGear = paramInt;
  }
  
  public final void setFirmware_version(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    firmware_version = paramString;
  }
  
  public final void setSpeed(int paramInt) {
    speed = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\device\detail_2501\DeviceConfig2501.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */