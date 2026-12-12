package com.blankj.utilcode.util;

import android.app.Activity;
import android.content.Intent;

public class UtilsTransActivity4MainProcess extends UtilsTransActivity {
  public static void start(Activity paramActivity, Utils.Consumer<Intent> paramConsumer, UtilsTransActivity.TransActivityDelegate paramTransActivityDelegate) {
    start(paramActivity, paramConsumer, paramTransActivityDelegate, UtilsTransActivity4MainProcess.class);
  }
  
  public static void start(Activity paramActivity, UtilsTransActivity.TransActivityDelegate paramTransActivityDelegate) {
    start(paramActivity, null, paramTransActivityDelegate, UtilsTransActivity4MainProcess.class);
  }
  
  public static void start(Utils.Consumer<Intent> paramConsumer, UtilsTransActivity.TransActivityDelegate paramTransActivityDelegate) {
    start(null, paramConsumer, paramTransActivityDelegate, UtilsTransActivity4MainProcess.class);
  }
  
  public static void start(UtilsTransActivity.TransActivityDelegate paramTransActivityDelegate) {
    start(null, null, paramTransActivityDelegate, UtilsTransActivity4MainProcess.class);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\UtilsTransActivity4MainProcess.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */