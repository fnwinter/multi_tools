package com.blankj.utilcode.util;

import android.app.Application;
import androidx.core.content.FileProvider;

public class UtilsFileProvider extends FileProvider {
  public boolean onCreate() {
    Utils.init((Application)getContext().getApplicationContext());
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\UtilsFileProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */