package com.luck.picture.lib.app;

import android.content.Context;
import com.luck.picture.lib.engine.PictureSelectorEngine;

public class PictureAppMaster implements IApp {
  private static PictureAppMaster mInstance;
  
  private IApp app;
  
  public static PictureAppMaster getInstance() {
    // Byte code:
    //   0: getstatic com/luck/picture/lib/app/PictureAppMaster.mInstance : Lcom/luck/picture/lib/app/PictureAppMaster;
    //   3: ifnonnull -> 39
    //   6: ldc com/luck/picture/lib/app/PictureAppMaster
    //   8: monitorenter
    //   9: getstatic com/luck/picture/lib/app/PictureAppMaster.mInstance : Lcom/luck/picture/lib/app/PictureAppMaster;
    //   12: ifnonnull -> 27
    //   15: new com/luck/picture/lib/app/PictureAppMaster
    //   18: astore_0
    //   19: aload_0
    //   20: invokespecial <init> : ()V
    //   23: aload_0
    //   24: putstatic com/luck/picture/lib/app/PictureAppMaster.mInstance : Lcom/luck/picture/lib/app/PictureAppMaster;
    //   27: ldc com/luck/picture/lib/app/PictureAppMaster
    //   29: monitorexit
    //   30: goto -> 39
    //   33: astore_0
    //   34: ldc com/luck/picture/lib/app/PictureAppMaster
    //   36: monitorexit
    //   37: aload_0
    //   38: athrow
    //   39: getstatic com/luck/picture/lib/app/PictureAppMaster.mInstance : Lcom/luck/picture/lib/app/PictureAppMaster;
    //   42: areturn
    // Exception table:
    //   from	to	target	type
    //   9	27	33	finally
    //   27	30	33	finally
    //   34	37	33	finally
  }
  
  public IApp getApp() {
    return this.app;
  }
  
  public Context getAppContext() {
    IApp iApp = this.app;
    return (iApp == null) ? null : iApp.getAppContext();
  }
  
  public PictureSelectorEngine getPictureSelectorEngine() {
    IApp iApp = this.app;
    return (iApp == null) ? null : iApp.getPictureSelectorEngine();
  }
  
  public void setApp(IApp paramIApp) {
    this.app = paramIApp;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\app\PictureAppMaster.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */