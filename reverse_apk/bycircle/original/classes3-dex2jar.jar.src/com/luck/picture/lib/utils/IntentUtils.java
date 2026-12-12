package com.luck.picture.lib.utils;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.luck.picture.lib.basic.PictureFileProvider;
import com.luck.picture.lib.config.PictureMimeType;
import java.io.File;

public class IntentUtils {
  public static void startSystemPlayerVideo(Context paramContext, String paramString) {
    Uri uri;
    boolean bool;
    Intent intent = new Intent("android.intent.action.VIEW");
    if (PictureMimeType.isContent(paramString) || PictureMimeType.isHasHttp(paramString)) {
      bool = true;
    } else {
      bool = false;
    } 
    if (SdkVersionUtils.isQ()) {
      if (bool) {
        uri = Uri.parse(paramString);
      } else {
        uri = Uri.fromFile(new File((String)uri));
      } 
    } else if (SdkVersionUtils.isMaxN()) {
      if (bool) {
        uri = Uri.parse((String)uri);
      } else {
        uri = PictureFileProvider.getUriForFile(paramContext, paramContext.getPackageName() + ".luckProvider", new File((String)uri));
      } 
    } else if (bool) {
      uri = Uri.parse((String)uri);
    } else {
      uri = Uri.fromFile(new File((String)uri));
    } 
    intent.addFlags(268468224);
    intent.addFlags(1);
    intent.setDataAndType(uri, "video/*");
    paramContext.startActivity(intent);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\IntentUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */