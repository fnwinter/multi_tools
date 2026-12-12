package com.luck.picture.lib.utils;

import android.content.Context;
import android.net.Uri;
import com.luck.picture.lib.basic.PictureContentResolver;
import com.luck.picture.lib.config.PictureMimeType;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;

public class SandboxTransformUtils {
  public static String copyPathToSandbox(Context paramContext, String paramString1, String paramString2) {
    return copyPathToSandbox(paramContext, paramString1, paramString2, "");
  }
  
  public static String copyPathToSandbox(Context paramContext, String paramString1, String paramString2, String paramString3) {
    try {
      InputStream inputStream;
      if (PictureMimeType.isHasHttp(paramString1))
        return null; 
      paramString2 = PictureFileUtils.createFilePath(paramContext, paramString2, paramString3);
      if (PictureMimeType.isContent(paramString1)) {
        inputStream = PictureContentResolver.openInputStream(paramContext, Uri.parse(paramString1));
      } else {
        inputStream = new FileInputStream(paramString1);
      } 
      FileOutputStream fileOutputStream = new FileOutputStream();
      this(paramString2);
      boolean bool = PictureFileUtils.writeFileFromIS(inputStream, fileOutputStream);
      if (bool)
        return paramString2; 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\SandboxTransformUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */