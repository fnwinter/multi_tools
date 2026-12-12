package com.blankj.utilcode.constant;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public final class PermissionConstants {
  public static final String ACTIVITY_RECOGNITION = "ACTIVITY_RECOGNITION";
  
  public static final String CALENDAR = "CALENDAR";
  
  public static final String CAMERA = "CAMERA";
  
  public static final String CONTACTS = "CONTACTS";
  
  private static final String[] GROUP_ACTIVITY_RECOGNITION;
  
  private static final String[] GROUP_CALENDAR = new String[] { "android.permission.READ_CALENDAR", "android.permission.WRITE_CALENDAR" };
  
  private static final String[] GROUP_CAMERA = new String[] { "android.permission.CAMERA" };
  
  private static final String[] GROUP_CONTACTS = new String[] { "android.permission.READ_CONTACTS", "android.permission.WRITE_CONTACTS", "android.permission.GET_ACCOUNTS" };
  
  private static final String[] GROUP_LOCATION = new String[] { "android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION", "android.permission.ACCESS_BACKGROUND_LOCATION" };
  
  private static final String[] GROUP_MICROPHONE = new String[] { "android.permission.RECORD_AUDIO" };
  
  private static final String[] GROUP_PHONE = new String[] { "android.permission.READ_PHONE_STATE", "android.permission.READ_PHONE_NUMBERS", "android.permission.CALL_PHONE", "android.permission.READ_CALL_LOG", "android.permission.WRITE_CALL_LOG", "com.android.voicemail.permission.ADD_VOICEMAIL", "android.permission.USE_SIP", "android.permission.PROCESS_OUTGOING_CALLS", "android.permission.ANSWER_PHONE_CALLS" };
  
  private static final String[] GROUP_PHONE_BELOW_O = new String[] { "android.permission.READ_PHONE_STATE", "android.permission.READ_PHONE_NUMBERS", "android.permission.CALL_PHONE", "android.permission.READ_CALL_LOG", "android.permission.WRITE_CALL_LOG", "com.android.voicemail.permission.ADD_VOICEMAIL", "android.permission.USE_SIP", "android.permission.PROCESS_OUTGOING_CALLS" };
  
  private static final String[] GROUP_SENSORS = new String[] { "android.permission.BODY_SENSORS" };
  
  private static final String[] GROUP_SMS = new String[] { "android.permission.SEND_SMS", "android.permission.RECEIVE_SMS", "android.permission.READ_SMS", "android.permission.RECEIVE_WAP_PUSH", "android.permission.RECEIVE_MMS" };
  
  private static final String[] GROUP_STORAGE = new String[] { "android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE" };
  
  public static final String LOCATION = "LOCATION";
  
  public static final String MICROPHONE = "MICROPHONE";
  
  public static final String PHONE = "PHONE";
  
  public static final String SENSORS = "SENSORS";
  
  public static final String SMS = "SMS";
  
  public static final String STORAGE = "STORAGE";
  
  static {
    GROUP_ACTIVITY_RECOGNITION = new String[] { "android.permission.ACTIVITY_RECOGNITION" };
  }
  
  public static String[] getPermissions(String paramString) {
    if (paramString == null)
      return new String[0]; 
    paramString.hashCode();
    int i = paramString.hashCode();
    byte b = -1;
    switch (i) {
      case 1980544805:
        if (!paramString.equals("CAMERA"))
          break; 
        b = 9;
        break;
      case 1856013610:
        if (!paramString.equals("MICROPHONE"))
          break; 
        b = 8;
        break;
      case 604302142:
        if (!paramString.equals("CALENDAR"))
          break; 
        b = 7;
        break;
      case 215175251:
        if (!paramString.equals("CONTACTS"))
          break; 
        b = 6;
        break;
      case 140654183:
        if (!paramString.equals("ACTIVITY_RECOGNITION"))
          break; 
        b = 5;
        break;
      case 76105038:
        if (!paramString.equals("PHONE"))
          break; 
        b = 4;
        break;
      case 82233:
        if (!paramString.equals("SMS"))
          break; 
        b = 3;
        break;
      case -1166291365:
        if (!paramString.equals("STORAGE"))
          break; 
        b = 2;
        break;
      case -1596608551:
        if (!paramString.equals("SENSORS"))
          break; 
        b = 1;
        break;
      case -1611296843:
        if (!paramString.equals("LOCATION"))
          break; 
        b = 0;
        break;
    } 
    switch (b) {
      default:
        return new String[] { paramString };
      case 9:
        return GROUP_CAMERA;
      case 8:
        return GROUP_MICROPHONE;
      case 7:
        return GROUP_CALENDAR;
      case 6:
        return GROUP_CONTACTS;
      case 5:
        return GROUP_ACTIVITY_RECOGNITION;
      case 4:
        return GROUP_PHONE;
      case 3:
        return GROUP_SMS;
      case 2:
        return GROUP_STORAGE;
      case 1:
        return GROUP_SENSORS;
      case 0:
        break;
    } 
    return GROUP_LOCATION;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface PermissionGroup {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcode\constant\PermissionConstants.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */