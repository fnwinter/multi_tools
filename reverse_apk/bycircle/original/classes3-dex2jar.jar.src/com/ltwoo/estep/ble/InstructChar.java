package com.ltwoo.estep.ble;

import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\016\n\002\b\030\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003R\024\020\004\032\0020\005XD¢\006\b\n\000\032\004\b\006\020\007R\024\020\b\032\0020\005XD¢\006\b\n\000\032\004\b\t\020\007R\032\020\n\032\0020\005X\016¢\006\016\n\000\032\004\b\013\020\007\"\004\b\f\020\rR\032\020\016\032\0020\005X\016¢\006\016\n\000\032\004\b\017\020\007\"\004\b\020\020\rR\032\020\021\032\0020\0058FX\004¢\006\f\022\004\b\022\020\003\032\004\b\023\020\007R\032\020\024\032\0020\0058FX\004¢\006\f\022\004\b\025\020\003\032\004\b\026\020\007R\032\020\027\032\0020\0058FX\004¢\006\f\022\004\b\030\020\003\032\004\b\031\020\007R\032\020\032\032\0020\0058FX\004¢\006\f\022\004\b\033\020\003\032\004\b\034\020\007¨\006\035"}, d2 = {"Lcom/ltwoo/estep/ble/InstructChar;", "", "<init>", "()V", "SEND_FLAG", "", "getSEND_FLAG", "()Ljava/lang/String;", "ANSWER_FLAG", "getANSWER_FLAG", "CHAR_DEVICE_ID", "getCHAR_DEVICE_ID", "setCHAR_DEVICE_ID", "(Ljava/lang/String;)V", "SEND_PASSWORD", "getSEND_PASSWORD", "setSEND_PASSWORD", "SEND_HEAD", "getSEND_HEAD$annotations", "getSEND_HEAD", "SEND_HEAD_2501", "getSEND_HEAD_2501$annotations", "getSEND_HEAD_2501", "ANSWER_HEAD", "getANSWER_HEAD$annotations", "getANSWER_HEAD", "ANSWER_HEAD_2501", "getANSWER_HEAD_2501$annotations", "getANSWER_HEAD_2501", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class InstructChar {
  private static final String ANSWER_FLAG;
  
  private static String CHAR_DEVICE_ID;
  
  public static final InstructChar INSTANCE = new InstructChar();
  
  private static final String SEND_FLAG = "A5";
  
  private static String SEND_PASSWORD;
  
  static {
    ANSWER_FLAG = "5A";
    CHAR_DEVICE_ID = "464646";
    SEND_PASSWORD = "303030";
  }
  
  public static final String getANSWER_HEAD() {
    String str2 = ANSWER_FLAG;
    String str1 = CHAR_DEVICE_ID;
    return str2 + str1;
  }
  
  public static final String getANSWER_HEAD_2501() {
    return "464646";
  }
  
  public static final String getSEND_HEAD() {
    String str2 = SEND_FLAG;
    String str1 = CHAR_DEVICE_ID;
    return str2 + str1;
  }
  
  public static final String getSEND_HEAD_2501() {
    String str1 = SEND_FLAG;
    String str3 = SEND_PASSWORD;
    String str2 = CHAR_DEVICE_ID;
    return str1 + str3 + str2;
  }
  
  public final String getANSWER_FLAG() {
    return ANSWER_FLAG;
  }
  
  public final String getCHAR_DEVICE_ID() {
    return CHAR_DEVICE_ID;
  }
  
  public final String getSEND_FLAG() {
    return SEND_FLAG;
  }
  
  public final String getSEND_PASSWORD() {
    return SEND_PASSWORD;
  }
  
  public final void setCHAR_DEVICE_ID(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    CHAR_DEVICE_ID = paramString;
  }
  
  public final void setSEND_PASSWORD(String paramString) {
    Intrinsics.checkNotNullParameter(paramString, "<set-?>");
    SEND_PASSWORD = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\ble\InstructChar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */