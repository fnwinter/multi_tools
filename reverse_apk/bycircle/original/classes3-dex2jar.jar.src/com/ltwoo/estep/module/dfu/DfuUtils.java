package com.ltwoo.estep.module.dfu;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import no.nordicsemi.android.dfu.DfuProgressListener;
import no.nordicsemi.android.dfu.DfuServiceController;
import no.nordicsemi.android.dfu.DfuServiceInitiator;
import no.nordicsemi.android.dfu.DfuServiceListenerHelper;

public class DfuUtils {
  private static DfuUtils dfuUtils;
  
  private DfuServiceController serviceController;
  
  private DfuServiceInitiator starter;
  
  public static DfuUtils getInstance() {
    // Byte code:
    //   0: getstatic com/ltwoo/estep/module/dfu/DfuUtils.dfuUtils : Lcom/ltwoo/estep/module/dfu/DfuUtils;
    //   3: ifnonnull -> 39
    //   6: ldc com/ltwoo/estep/module/dfu/DfuUtils
    //   8: monitorenter
    //   9: getstatic com/ltwoo/estep/module/dfu/DfuUtils.dfuUtils : Lcom/ltwoo/estep/module/dfu/DfuUtils;
    //   12: ifnonnull -> 27
    //   15: new com/ltwoo/estep/module/dfu/DfuUtils
    //   18: astore_0
    //   19: aload_0
    //   20: invokespecial <init> : ()V
    //   23: aload_0
    //   24: putstatic com/ltwoo/estep/module/dfu/DfuUtils.dfuUtils : Lcom/ltwoo/estep/module/dfu/DfuUtils;
    //   27: ldc com/ltwoo/estep/module/dfu/DfuUtils
    //   29: monitorexit
    //   30: goto -> 39
    //   33: astore_0
    //   34: ldc com/ltwoo/estep/module/dfu/DfuUtils
    //   36: monitorexit
    //   37: aload_0
    //   38: athrow
    //   39: getstatic com/ltwoo/estep/module/dfu/DfuUtils.dfuUtils : Lcom/ltwoo/estep/module/dfu/DfuUtils;
    //   42: areturn
    // Exception table:
    //   from	to	target	type
    //   9	27	33	finally
    //   27	30	33	finally
    //   34	37	33	finally
  }
  
  private boolean isDfuServiceRunning(Context paramContext) {
    for (ActivityManager.RunningServiceInfo runningServiceInfo : ((ActivityManager)paramContext.getSystemService("activity")).getRunningServices(2147483647)) {
      if (DfuService.class.getName().equals(runningServiceInfo.service.getClassName()))
        return true; 
    } 
    return false;
  }
  
  public void abortDevice(Context paramContext) {
    if (isDfuServiceRunning(paramContext)) {
      DfuServiceController dfuServiceController = this.serviceController;
      if (dfuServiceController != null)
        dfuServiceController.abort(); 
    } 
  }
  
  public void dispose(Context paramContext, DfuProgressListener paramDfuProgressListener) {
    DfuServiceListenerHelper.unregisterProgressListener(paramContext, paramDfuProgressListener);
    if (isDfuServiceRunning(paramContext)) {
      DfuServiceController dfuServiceController = this.serviceController;
      if (dfuServiceController != null) {
        dfuServiceController.abort();
        paramContext.stopService(new Intent(paramContext, DfuService.class));
      } 
    } 
    if (this.starter != null)
      this.starter = null; 
    if (this.serviceController != null)
      this.serviceController = null; 
  }
  
  public void pauseDevice(Context paramContext) {
    if (isDfuServiceRunning(paramContext)) {
      DfuServiceController dfuServiceController = this.serviceController;
      if (dfuServiceController != null)
        dfuServiceController.pause(); 
    } 
  }
  
  public void setDfuProgressListener(Context paramContext, DfuProgressListener paramDfuProgressListener) {
    DfuServiceListenerHelper.registerProgressListener(paramContext, paramDfuProgressListener);
  }
  
  public void startUpdate(Context paramContext, String paramString1, String paramString2, String paramString3) {
    if (paramString3 == null)
      return; 
    DfuServiceInitiator.createDfuNotificationChannel(paramContext);
    DfuServiceInitiator dfuServiceInitiator = (new DfuServiceInitiator(paramString1)).setDeviceName(paramString2).setKeepBond(false).setForceDfu(false).setNumberOfRetries(2).setPacketsReceiptNotificationsEnabled(false).setPacketsReceiptNotificationsValue(12).setUnsafeExperimentalButtonlessServiceInSecureDfuEnabled(true);
    this.starter = dfuServiceInitiator;
    dfuServiceInitiator.setZip(paramString3);
    this.serviceController = this.starter.start(paramContext, DfuService.class);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\module\dfu\DfuUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */