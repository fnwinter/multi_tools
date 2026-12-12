package com.kongzue.dialogx.impl;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.interfaces.BaseDialog;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Iterator;

public class ActivityLifecycleImpl implements Application.ActivityLifecycleCallbacks {
  private static ActivityLifecycleImpl activityLifecycle;
  
  private static Application application;
  
  private onActivityResumeCallBack onActivityResumeCallBack;
  
  public ActivityLifecycleImpl(onActivityResumeCallBack paramonActivityResumeCallBack) {
    this.onActivityResumeCallBack = paramonActivityResumeCallBack;
  }
  
  public static Application getApplicationContext() {
    Application application = application;
    if (application != null)
      return application; 
    try {
      Method method = Class.forName("android.app.ActivityThread").getMethod("currentApplication", new Class[0]);
      Object[] arrayOfObject = (Object[])null;
      return (Application)method.invoke(null, null);
    } catch (Exception exception) {
      try {
        Method method = Class.forName("android.app.AppGlobals").getMethod("getInitialApplication", new Class[0]);
        Object[] arrayOfObject = (Object[])null;
        return (Application)method.invoke(null, null);
      } catch (Exception exception1) {
        return null;
      } 
    } 
  }
  
  public static Application getApplicationContext(Context paramContext) {
    if (paramContext != null)
      return (Application)paramContext.getApplicationContext(); 
    try {
      Method method = Class.forName("android.app.ActivityThread").getMethod("currentApplication", new Class[0]);
      Object[] arrayOfObject = (Object[])null;
      return (Application)method.invoke(null, null);
    } catch (Exception exception) {
      try {
        Method method = Class.forName("android.app.AppGlobals").getMethod("getInitialApplication", new Class[0]);
        Object[] arrayOfObject = (Object[])null;
        return (Application)method.invoke(null, null);
      } catch (Exception exception1) {
        DialogX.error("DialogX.init: 初始化异常，请确保init方法内传入的Context是有效的。");
        return null;
      } 
    } 
  }
  
  public static Activity getTopActivity() {
    try {
      Class<?> clazz = Class.forName("android.app.ActivityThread");
      Object object = clazz.getMethod("currentActivityThread", new Class[0]).invoke(null, new Object[0]);
      Field field = clazz.getDeclaredField("mActivities");
      field.setAccessible(true);
      object = field.get(object);
      if (object.size() < 1)
        return null; 
      Iterator iterator = object.values().iterator();
      while (iterator.hasNext()) {
        object = iterator.next();
        Class<?> clazz1 = object.getClass();
        Field field1 = clazz1.getDeclaredField("paused");
        field1.setAccessible(true);
        if (!field1.getBoolean(object)) {
          Field field2 = clazz1.getDeclaredField("activity");
          field2.setAccessible(true);
          return (Activity)field2.get(object);
        } 
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return null;
  }
  
  public static void init(Context paramContext, onActivityResumeCallBack paramonActivityResumeCallBack) {
    ActivityLifecycleImpl activityLifecycleImpl;
    if (paramContext != null) {
      Application application = getApplicationContext(paramContext);
      if (application == null) {
        DialogX.error("DialogX 未初始化。\n请检查是否在启动对话框前进行初始化操作，使用以下代码进行初始化：\nDialogX.init(context);\n\n另外建议您前往查看 DialogX 的文档进行使用：https://github.com/kongzue/DialogX");
        return;
      } 
      application = application;
      ActivityLifecycleImpl activityLifecycleImpl1 = activityLifecycle;
      if (activityLifecycleImpl1 != null)
        application.unregisterActivityLifecycleCallbacks(activityLifecycleImpl1); 
      activityLifecycleImpl = new ActivityLifecycleImpl(paramonActivityResumeCallBack);
      activityLifecycle = activityLifecycleImpl;
      application.registerActivityLifecycleCallbacks(activityLifecycleImpl);
    } else {
      Application application = application;
      if (application != null)
        init((Context)application, (onActivityResumeCallBack)activityLifecycleImpl); 
    } 
  }
  
  public void onActivityCreated(Activity paramActivity, Bundle paramBundle) {
    onActivityResumeCallBack onActivityResumeCallBack1 = this.onActivityResumeCallBack;
    if (onActivityResumeCallBack1 != null) {
      if (paramActivity instanceof com.kongzue.dialogx.util.DialogXFloatingWindowActivity)
        return; 
      onActivityResumeCallBack1.getActivity(paramActivity);
    } 
  }
  
  public void onActivityDestroyed(Activity paramActivity) {
    if (BaseDialog.getTopActivity() == paramActivity)
      BaseDialog.cleanContext(); 
  }
  
  public void onActivityPaused(Activity paramActivity) {}
  
  public void onActivityPreDestroyed(Activity paramActivity) {
    BaseDialog.recycleDialog(paramActivity);
  }
  
  public void onActivityResumed(Activity paramActivity) {
    if (!paramActivity.isDestroyed() && !paramActivity.isFinishing() && !(paramActivity instanceof com.kongzue.dialogx.util.DialogXFloatingWindowActivity)) {
      onActivityResumeCallBack onActivityResumeCallBack1 = this.onActivityResumeCallBack;
      if (onActivityResumeCallBack1 != null)
        onActivityResumeCallBack1.getActivity(paramActivity); 
      BaseDialog.onActivityResume(paramActivity);
    } 
  }
  
  public void onActivitySaveInstanceState(Activity paramActivity, Bundle paramBundle) {}
  
  public void onActivityStarted(Activity paramActivity) {
    if (application == null)
      BaseDialog.init((Context)paramActivity); 
  }
  
  public void onActivityStopped(Activity paramActivity) {}
  
  public static interface onActivityResumeCallBack {
    void getActivity(Activity param1Activity);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\impl\ActivityLifecycleImpl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */