package com.ltwoo.estep.module.dfu;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import com.ltwoo.estep.module.main.MainActivity;

public class NotificationActivity extends Activity {
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    if (isTaskRoot()) {
      Intent intent1 = new Intent((Context)this, MainActivity.class);
      intent1.addFlags(268435456);
      Intent intent2 = new Intent((Context)this, UpdatingActivity.class);
      if (getIntent() != null && getIntent().getExtras() != null)
        intent2.putExtras(getIntent().getExtras()); 
      startActivities(new Intent[] { intent1, intent2 });
    } 
    finish();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\NotificationActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */