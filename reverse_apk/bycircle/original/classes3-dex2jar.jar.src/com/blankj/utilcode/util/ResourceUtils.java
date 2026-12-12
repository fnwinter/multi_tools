package com.blankj.utilcode.util;

import android.content.Context;
import android.graphics.drawable.Drawable;
import androidx.core.content.ContextCompat;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.util.Collections;
import java.util.List;

public final class ResourceUtils {
  private static final int BUFFER_SIZE = 8192;
  
  private ResourceUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static boolean copyFileFromAssets(String paramString1, String paramString2) {
    boolean bool1;
    boolean bool2 = false;
    try {
      String[] arrayOfString = Utils.getApp().getAssets().list(paramString1);
      if (arrayOfString != null && arrayOfString.length > 0) {
        int i = arrayOfString.length;
        bool1 = true;
        for (byte b = 0; b < i; b++) {
          String str1 = arrayOfString[b];
          StringBuilder stringBuilder = new StringBuilder();
          this();
          String str2 = stringBuilder.append(paramString1).append("/").append(str1).toString();
          stringBuilder = new StringBuilder();
          this();
          bool1 &= copyFileFromAssets(str2, stringBuilder.append(paramString2).append("/").append(str1).toString());
        } 
      } else {
        bool1 = UtilsBridge.writeFileFromIS(paramString2, Utils.getApp().getAssets().open(paramString1));
      } 
    } catch (IOException iOException) {
      iOException.printStackTrace();
      bool1 = bool2;
    } 
    return bool1;
  }
  
  public static boolean copyFileFromRaw(int paramInt, String paramString) {
    return UtilsBridge.writeFileFromIS(paramString, Utils.getApp().getResources().openRawResource(paramInt));
  }
  
  public static int getAnimIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "anim", Utils.getApp().getPackageName());
  }
  
  public static int getColorIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "color", Utils.getApp().getPackageName());
  }
  
  public static int getDimenIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "dimen", Utils.getApp().getPackageName());
  }
  
  public static Drawable getDrawable(int paramInt) {
    return ContextCompat.getDrawable((Context)Utils.getApp(), paramInt);
  }
  
  public static int getDrawableIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "drawable", Utils.getApp().getPackageName());
  }
  
  public static int getIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "id", Utils.getApp().getPackageName());
  }
  
  public static int getLayoutIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "layout", Utils.getApp().getPackageName());
  }
  
  public static int getMenuIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "menu", Utils.getApp().getPackageName());
  }
  
  public static int getMipmapIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "mipmap", Utils.getApp().getPackageName());
  }
  
  public static int getStringIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "string", Utils.getApp().getPackageName());
  }
  
  public static int getStyleIdByName(String paramString) {
    return Utils.getApp().getResources().getIdentifier(paramString, "style", Utils.getApp().getPackageName());
  }
  
  public static List<String> readAssets2List(String paramString) {
    return readAssets2List(paramString, "");
  }
  
  public static List<String> readAssets2List(String paramString1, String paramString2) {
    try {
      return UtilsBridge.inputStream2Lines(Utils.getApp().getResources().getAssets().open(paramString1), paramString2);
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return Collections.emptyList();
    } 
  }
  
  public static String readAssets2String(String paramString) {
    return readAssets2String(paramString, null);
  }
  
  public static String readAssets2String(String paramString1, String paramString2) {
    try {
      byte[] arrayOfByte = UtilsBridge.inputStream2Bytes(Utils.getApp().getAssets().open(paramString1));
      if (arrayOfByte == null)
        return ""; 
      if (UtilsBridge.isSpace(paramString2))
        return new String(arrayOfByte); 
      try {
        return new String(arrayOfByte, paramString2);
      } catch (UnsupportedEncodingException unsupportedEncodingException) {
        unsupportedEncodingException.printStackTrace();
        return "";
      } 
    } catch (IOException iOException) {
      iOException.printStackTrace();
      return "";
    } 
  }
  
  public static List<String> readRaw2List(int paramInt) {
    return readRaw2List(paramInt, "");
  }
  
  public static List<String> readRaw2List(int paramInt, String paramString) {
    return UtilsBridge.inputStream2Lines(Utils.getApp().getResources().openRawResource(paramInt), paramString);
  }
  
  public static String readRaw2String(int paramInt) {
    return readRaw2String(paramInt, null);
  }
  
  public static String readRaw2String(int paramInt, String paramString) {
    byte[] arrayOfByte = UtilsBridge.inputStream2Bytes(Utils.getApp().getResources().openRawResource(paramInt));
    if (arrayOfByte == null)
      return null; 
    if (UtilsBridge.isSpace(paramString))
      return new String(arrayOfByte); 
    try {
      return new String(arrayOfByte, paramString);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      unsupportedEncodingException.printStackTrace();
      return "";
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ResourceUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */