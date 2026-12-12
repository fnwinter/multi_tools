package com.ltwoo.estep.module.dfu;

import android.app.Activity;
import android.content.Context;
import com.hjq.language.MultiLanguages;
import no.nordicsemi.android.dfu.DfuBaseService;

public class DfuService extends DfuBaseService {
  protected void attachBaseContext(Context paramContext) {
    super.attachBaseContext(MultiLanguages.attach(paramContext));
  }
  
  protected Class<? extends Activity> getNotificationTarget() {
    return (Class)NotificationActivity.class;
  }
  
  protected boolean isDebug() {
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\DfuService.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */