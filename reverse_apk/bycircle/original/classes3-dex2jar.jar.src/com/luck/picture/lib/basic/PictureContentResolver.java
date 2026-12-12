package com.luck.picture.lib.basic;

import android.content.Context;
import android.net.Uri;
import java.io.InputStream;
import java.io.OutputStream;

public final class PictureContentResolver {
  public static InputStream openInputStream(Context paramContext, Uri paramUri) {
    try {
      return paramContext.getContentResolver().openInputStream(paramUri);
    } catch (Exception exception) {
      exception.printStackTrace();
      return null;
    } 
  }
  
  public static OutputStream openOutputStream(Context paramContext, Uri paramUri) {
    try {
      return paramContext.getContentResolver().openOutputStream(paramUri);
    } catch (Exception exception) {
      exception.printStackTrace();
      return null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\basic\PictureContentResolver.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */