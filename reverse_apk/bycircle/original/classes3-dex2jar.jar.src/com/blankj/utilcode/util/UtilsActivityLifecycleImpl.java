package com.blankj.utilcode.util;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Application;
import android.os.Bundle;
import android.util.Log;
import android.view.Window;
import androidx.lifecycle.Lifecycle;
import java.lang.reflect.Field;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;

final class UtilsActivityLifecycleImpl implements Application.ActivityLifecycleCallbacks {
  static final UtilsActivityLifecycleImpl INSTANCE = new UtilsActivityLifecycleImpl();
  
  private static final Activity STUB = new Activity();
  
  private final Map<Activity, List<Utils.ActivityLifecycleCallbacks>> mActivityLifecycleCallbacksMap = new ConcurrentHashMap<>();
  
  private final LinkedList<Activity> mActivityList = new LinkedList<>();
  
  private int mConfigCount = 0;
  
  private int mForegroundCount = 0;
  
  private boolean mIsBackground = false;
  
  private final List<Utils.OnAppStatusChangedListener> mStatusListeners = new CopyOnWriteArrayList<>();
  
  private void addActivityLifecycleCallbacksInner(Activity paramActivity, Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    List<Utils.ActivityLifecycleCallbacks> list1;
    List<Utils.ActivityLifecycleCallbacks> list2 = this.mActivityLifecycleCallbacksMap.get(paramActivity);
    if (list2 == null) {
      list2 = new CopyOnWriteArrayList();
      this.mActivityLifecycleCallbacksMap.put(paramActivity, list2);
      list1 = list2;
    } else {
      list1 = list2;
      if (list2.contains(paramActivityLifecycleCallbacks))
        return; 
    } 
    list1.add(paramActivityLifecycleCallbacks);
  }
  
  private void consumeActivityLifecycleCallbacks(Activity paramActivity, Lifecycle.Event paramEvent) {
    consumeLifecycle(paramActivity, paramEvent, this.mActivityLifecycleCallbacksMap.get(paramActivity));
    consumeLifecycle(paramActivity, paramEvent, this.mActivityLifecycleCallbacksMap.get(STUB));
  }
  
  private void consumeLifecycle(Activity paramActivity, Lifecycle.Event paramEvent, List<Utils.ActivityLifecycleCallbacks> paramList) {
    if (paramList == null)
      return; 
    for (Utils.ActivityLifecycleCallbacks activityLifecycleCallbacks : paramList) {
      activityLifecycleCallbacks.onLifecycleChanged(paramActivity, paramEvent);
      if (paramEvent.equals(Lifecycle.Event.ON_CREATE)) {
        activityLifecycleCallbacks.onActivityCreated(paramActivity);
        continue;
      } 
      if (paramEvent.equals(Lifecycle.Event.ON_START)) {
        activityLifecycleCallbacks.onActivityStarted(paramActivity);
        continue;
      } 
      if (paramEvent.equals(Lifecycle.Event.ON_RESUME)) {
        activityLifecycleCallbacks.onActivityResumed(paramActivity);
        continue;
      } 
      if (paramEvent.equals(Lifecycle.Event.ON_PAUSE)) {
        activityLifecycleCallbacks.onActivityPaused(paramActivity);
        continue;
      } 
      if (paramEvent.equals(Lifecycle.Event.ON_STOP)) {
        activityLifecycleCallbacks.onActivityStopped(paramActivity);
        continue;
      } 
      if (paramEvent.equals(Lifecycle.Event.ON_DESTROY))
        activityLifecycleCallbacks.onActivityDestroyed(paramActivity); 
    } 
    if (paramEvent.equals(Lifecycle.Event.ON_DESTROY))
      this.mActivityLifecycleCallbacksMap.remove(paramActivity); 
  }
  
  private List<Activity> getActivitiesByReflect() {
    Activity activity1;
    Activity activity2;
    LinkedList<Activity> linkedList = new LinkedList();
    Field field3 = null;
    Field field1 = null;
    Field field2 = field3;
    try {
      Object object = getActivityThread();
      if (object == null)
        return linkedList; 
      field2 = field3;
      Field field = object.getClass().getDeclaredField("mActivities");
      field2 = field3;
      field.setAccessible(true);
      field2 = field3;
      object = field.get(object);
      field2 = field3;
      if (!(object instanceof Map))
        return linkedList; 
      field2 = field3;
      object = ((Map)object).values().iterator();
      while (true) {
        field2 = field1;
        field3 = field1;
        if (object.hasNext()) {
          Activity activity;
          field2 = field1;
          field = object.next();
          field2 = field1;
          Class<?> clazz = field.getClass();
          field2 = field1;
          field3 = clazz.getDeclaredField("activity");
          field2 = field1;
          field3.setAccessible(true);
          field2 = field1;
          activity2 = (Activity)field3.get(field);
          if (field1 == null) {
            field2 = field1;
            Field field4 = clazz.getDeclaredField("paused");
            field2 = field1;
            field4.setAccessible(true);
            field2 = field1;
            if (!field4.getBoolean(field)) {
              activity = activity2;
              continue;
            } 
            Activity activity3 = activity;
            linkedList.addFirst(activity2);
            continue;
          } 
          activity1 = activity;
          linkedList.addFirst(activity2);
          continue;
        } 
        break;
      } 
    } catch (Exception exception) {
      Log.e("UtilsActivityLifecycle", "getActivitiesByReflect: " + exception.getMessage());
      activity2 = activity1;
    } 
    if (activity2 != null)
      linkedList.addFirst(activity2); 
    return linkedList;
  }
  
  private Object getActivityThread() {
    Object object = getActivityThreadInActivityThreadStaticField();
    return (object != null) ? object : getActivityThreadInActivityThreadStaticMethod();
  }
  
  private Object getActivityThreadInActivityThreadStaticField() {
    try {
      Field field = Class.forName("android.app.ActivityThread").getDeclaredField("sCurrentActivityThread");
      field.setAccessible(true);
      return field.get(null);
    } catch (Exception exception) {
      Log.e("UtilsActivityLifecycle", "getActivityThreadInActivityThreadStaticField: " + exception.getMessage());
      return null;
    } 
  }
  
  private Object getActivityThreadInActivityThreadStaticMethod() {
    try {
      return Class.forName("android.app.ActivityThread").getMethod("currentActivityThread", new Class[0]).invoke(null, new Object[0]);
    } catch (Exception exception) {
      Log.e("UtilsActivityLifecycle", "getActivityThreadInActivityThreadStaticMethod: " + exception.getMessage());
      return null;
    } 
  }
  
  private void postStatus(Activity paramActivity, boolean paramBoolean) {
    if (this.mStatusListeners.isEmpty())
      return; 
    for (Utils.OnAppStatusChangedListener onAppStatusChangedListener : this.mStatusListeners) {
      if (paramBoolean) {
        onAppStatusChangedListener.onForeground(paramActivity);
        continue;
      } 
      onAppStatusChangedListener.onBackground(paramActivity);
    } 
  }
  
  private void processHideSoftInputOnActivityDestroy(Activity paramActivity, boolean paramBoolean) {
    if (paramBoolean) {
      try {
        Window window = paramActivity.getWindow();
        int i = (window.getAttributes()).softInputMode;
        window.getDecorView().setTag(-123, Integer.valueOf(i));
        window.setSoftInputMode(3);
      } catch (Exception exception) {}
    } else {
      Object object = exception.getWindow().getDecorView().getTag(-123);
      if (!(object instanceof Integer))
        return; 
      Runnable runnable = new Runnable() {
          final UtilsActivityLifecycleImpl this$0;
          
          final Activity val$activity;
          
          final Object val$tag;
          
          public void run() {
            try {
              Window window = activity.getWindow();
              if (window != null)
                window.setSoftInputMode(((Integer)tag).intValue()); 
            } catch (Exception exception) {}
          }
        };
      super(this, (Activity)exception, object);
      UtilsBridge.runOnUiThreadDelayed(runnable, 100L);
    } 
  }
  
  private void removeActivityLifecycleCallbacksInner(Activity paramActivity, Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    List list = this.mActivityLifecycleCallbacksMap.get(paramActivity);
    if (list != null && !list.isEmpty())
      list.remove(paramActivityLifecycleCallbacks); 
  }
  
  private static void setAnimatorsEnabled() {
    if (ValueAnimator.areAnimatorsEnabled())
      return; 
    try {
      Field field = ValueAnimator.class.getDeclaredField("sDurationScale");
      field.setAccessible(true);
      if (((Float)field.get(null)).floatValue() == 0.0F) {
        field.set(null, Float.valueOf(1.0F));
        Log.i("UtilsActivityLifecycle", "setAnimatorsEnabled: Animators are enabled now!");
      } 
    } catch (NoSuchFieldException noSuchFieldException) {
      noSuchFieldException.printStackTrace();
    } catch (IllegalAccessException illegalAccessException) {
      illegalAccessException.printStackTrace();
    } 
  }
  
  private void setTopActivity(Activity paramActivity) {
    if (this.mActivityList.contains(paramActivity)) {
      if (!((Activity)this.mActivityList.getFirst()).equals(paramActivity)) {
        this.mActivityList.remove(paramActivity);
        this.mActivityList.addFirst(paramActivity);
      } 
    } else {
      this.mActivityList.addFirst(paramActivity);
    } 
  }
  
  void addActivityLifecycleCallbacks(final Activity activity, final Utils.ActivityLifecycleCallbacks listener) {
    if (activity != null && listener != null)
      UtilsBridge.runOnUiThread(new Runnable() {
            final UtilsActivityLifecycleImpl this$0;
            
            final Activity val$activity;
            
            final Utils.ActivityLifecycleCallbacks val$listener;
            
            public void run() {
              UtilsActivityLifecycleImpl.this.addActivityLifecycleCallbacksInner(activity, listener);
            }
          }); 
  }
  
  void addActivityLifecycleCallbacks(Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    addActivityLifecycleCallbacks(STUB, paramActivityLifecycleCallbacks);
  }
  
  void addOnAppStatusChangedListener(Utils.OnAppStatusChangedListener paramOnAppStatusChangedListener) {
    this.mStatusListeners.add(paramOnAppStatusChangedListener);
  }
  
  List<Activity> getActivityList() {
    if (!this.mActivityList.isEmpty())
      return new LinkedList<>(this.mActivityList); 
    List<Activity> list = getActivitiesByReflect();
    this.mActivityList.addAll(list);
    return new LinkedList<>(this.mActivityList);
  }
  
  Application getApplicationByReflect() {
    try {
      Class<?> clazz = Class.forName("android.app.ActivityThread");
      Object object = getActivityThread();
      if (object == null)
        return null; 
      null = clazz.getMethod("getApplication", new Class[0]).invoke(object, new Object[0]);
      return (null == null) ? null : (Application)null;
    } catch (Exception exception) {
      exception.printStackTrace();
      return null;
    } 
  }
  
  Activity getTopActivity() {
    for (Activity activity : getActivityList()) {
      if (!UtilsBridge.isActivityAlive(activity))
        continue; 
      return activity;
    } 
    return null;
  }
  
  void init(Application paramApplication) {
    paramApplication.registerActivityLifecycleCallbacks(this);
  }
  
  boolean isAppForeground() {
    return this.mIsBackground ^ true;
  }
  
  public void onActivityCreated(Activity paramActivity, Bundle paramBundle) {
    if (this.mActivityList.size() == 0)
      postStatus(paramActivity, true); 
    LanguageUtils.applyLanguage(paramActivity);
    setAnimatorsEnabled();
    setTopActivity(paramActivity);
    consumeActivityLifecycleCallbacks(paramActivity, Lifecycle.Event.ON_CREATE);
  }
  
  public void onActivityDestroyed(Activity paramActivity) {
    this.mActivityList.remove(paramActivity);
    UtilsBridge.fixSoftInputLeaks(paramActivity);
    consumeActivityLifecycleCallbacks(paramActivity, Lifecycle.Event.ON_DESTROY);
  }
  
  public void onActivityPaused(Activity paramActivity) {
    consumeActivityLifecycleCallbacks(paramActivity, Lifecycle.Event.ON_PAUSE);
  }
  
  public void onActivityPostCreated(Activity paramActivity, Bundle paramBundle) {}
  
  public void onActivityPostDestroyed(Activity paramActivity) {}
  
  public void onActivityPostPaused(Activity paramActivity) {}
  
  public void onActivityPostResumed(Activity paramActivity) {}
  
  public void onActivityPostSaveInstanceState(Activity paramActivity, Bundle paramBundle) {}
  
  public void onActivityPostStarted(Activity paramActivity) {}
  
  public void onActivityPostStopped(Activity paramActivity) {}
  
  public void onActivityPreCreated(Activity paramActivity, Bundle paramBundle) {}
  
  public void onActivityPreDestroyed(Activity paramActivity) {}
  
  public void onActivityPrePaused(Activity paramActivity) {}
  
  public void onActivityPreResumed(Activity paramActivity) {}
  
  public void onActivityPreSaveInstanceState(Activity paramActivity, Bundle paramBundle) {}
  
  public void onActivityPreStarted(Activity paramActivity) {}
  
  public void onActivityPreStopped(Activity paramActivity) {}
  
  public void onActivityResumed(Activity paramActivity) {
    setTopActivity(paramActivity);
    if (this.mIsBackground) {
      this.mIsBackground = false;
      postStatus(paramActivity, true);
    } 
    processHideSoftInputOnActivityDestroy(paramActivity, false);
    consumeActivityLifecycleCallbacks(paramActivity, Lifecycle.Event.ON_RESUME);
  }
  
  public void onActivitySaveInstanceState(Activity paramActivity, Bundle paramBundle) {}
  
  public void onActivityStarted(Activity paramActivity) {
    if (!this.mIsBackground)
      setTopActivity(paramActivity); 
    int i = this.mConfigCount;
    if (i < 0) {
      this.mConfigCount = i + 1;
    } else {
      this.mForegroundCount++;
    } 
    consumeActivityLifecycleCallbacks(paramActivity, Lifecycle.Event.ON_START);
  }
  
  public void onActivityStopped(Activity paramActivity) {
    if (paramActivity.isChangingConfigurations()) {
      this.mConfigCount--;
    } else {
      int i = this.mForegroundCount - 1;
      this.mForegroundCount = i;
      if (i <= 0) {
        this.mIsBackground = true;
        postStatus(paramActivity, false);
      } 
    } 
    processHideSoftInputOnActivityDestroy(paramActivity, true);
    consumeActivityLifecycleCallbacks(paramActivity, Lifecycle.Event.ON_STOP);
  }
  
  void removeActivityLifecycleCallbacks(final Activity activity) {
    if (activity == null)
      return; 
    UtilsBridge.runOnUiThread(new Runnable() {
          final UtilsActivityLifecycleImpl this$0;
          
          final Activity val$activity;
          
          public void run() {
            UtilsActivityLifecycleImpl.this.mActivityLifecycleCallbacksMap.remove(activity);
          }
        });
  }
  
  void removeActivityLifecycleCallbacks(final Activity activity, final Utils.ActivityLifecycleCallbacks callbacks) {
    if (activity != null && callbacks != null)
      UtilsBridge.runOnUiThread(new Runnable() {
            final UtilsActivityLifecycleImpl this$0;
            
            final Activity val$activity;
            
            final Utils.ActivityLifecycleCallbacks val$callbacks;
            
            public void run() {
              UtilsActivityLifecycleImpl.this.removeActivityLifecycleCallbacksInner(activity, callbacks);
            }
          }); 
  }
  
  void removeActivityLifecycleCallbacks(Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    removeActivityLifecycleCallbacks(STUB, paramActivityLifecycleCallbacks);
  }
  
  void removeOnAppStatusChangedListener(Utils.OnAppStatusChangedListener paramOnAppStatusChangedListener) {
    this.mStatusListeners.remove(paramOnAppStatusChangedListener);
  }
  
  void unInit(Application paramApplication) {
    this.mActivityList.clear();
    paramApplication.unregisterActivityLifecycleCallbacks(this);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\UtilsActivityLifecycleImpl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */