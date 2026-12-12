package com.luck.picture.lib.utils;

import android.content.Context;
import android.text.TextUtils;
import android.widget.Toast;
import com.luck.picture.lib.app.PictureAppMaster;
import com.luck.picture.lib.thread.PictureThreadUtils;

public class ToastUtils {
  private static final long TIME = 1000L;
  
  private static long lastClickTime;
  
  private static String mLastText;
  
  public static boolean isFastDoubleClick() {
    long l = System.currentTimeMillis();
    if (l - lastClickTime < 1000L)
      return true; 
    lastClickTime = l;
    return false;
  }
  
  public static void showToast(final Context context, final String text) {
    if (isFastDoubleClick() && TextUtils.equals(text, mLastText))
      return; 
    Context context2 = PictureAppMaster.getInstance().getAppContext();
    Context context1 = context2;
    if (context2 == null)
      context1 = context.getApplicationContext(); 
    if (PictureThreadUtils.isInUiThread()) {
      Toast.makeText(context1, text, 0).show();
      mLastText = text;
    } else {
      PictureThreadUtils.runOnUiThread(new Runnable() {
            final Context val$context;
            
            final String val$text;
            
            public void run() {
              Context context2 = PictureAppMaster.getInstance().getAppContext();
              Context context1 = context2;
              if (context2 == null)
                context1 = context.getApplicationContext(); 
              Toast.makeText(context1, text, 0).show();
              ToastUtils.access$002(text);
            }
          });
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\ToastUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */