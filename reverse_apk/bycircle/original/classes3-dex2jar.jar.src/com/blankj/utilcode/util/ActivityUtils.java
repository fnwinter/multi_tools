package com.blankj.utilcode.util;

import android.app.Activity;
import android.app.Application;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import androidx.core.app.ActivityOptionsCompat;
import androidx.core.util.Pair;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public final class ActivityUtils {
  private ActivityUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void addActivityLifecycleCallbacks(Activity paramActivity, Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsBridge.addActivityLifecycleCallbacks(paramActivity, paramActivityLifecycleCallbacks);
  }
  
  public static void addActivityLifecycleCallbacks(Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsBridge.addActivityLifecycleCallbacks(paramActivityLifecycleCallbacks);
  }
  
  public static void finishActivity(Activity paramActivity) {
    finishActivity(paramActivity, false);
  }
  
  public static void finishActivity(Activity paramActivity, int paramInt1, int paramInt2) {
    paramActivity.finish();
    paramActivity.overridePendingTransition(paramInt1, paramInt2);
  }
  
  public static void finishActivity(Activity paramActivity, boolean paramBoolean) {
    paramActivity.finish();
    if (!paramBoolean)
      paramActivity.overridePendingTransition(0, 0); 
  }
  
  public static void finishActivity(Class<? extends Activity> paramClass) {
    finishActivity(paramClass, false);
  }
  
  public static void finishActivity(Class<? extends Activity> paramClass, int paramInt1, int paramInt2) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (activity.getClass().equals(paramClass)) {
        activity.finish();
        activity.overridePendingTransition(paramInt1, paramInt2);
      } 
    } 
  }
  
  public static void finishActivity(Class<? extends Activity> paramClass, boolean paramBoolean) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (activity.getClass().equals(paramClass)) {
        activity.finish();
        if (!paramBoolean)
          activity.overridePendingTransition(0, 0); 
      } 
    } 
  }
  
  public static void finishAllActivities() {
    finishAllActivities(false);
  }
  
  public static void finishAllActivities(int paramInt1, int paramInt2) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      activity.finish();
      activity.overridePendingTransition(paramInt1, paramInt2);
    } 
  }
  
  public static void finishAllActivities(boolean paramBoolean) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      activity.finish();
      if (!paramBoolean)
        activity.overridePendingTransition(0, 0); 
    } 
  }
  
  public static void finishAllActivitiesExceptNewest() {
    finishAllActivitiesExceptNewest(false);
  }
  
  public static void finishAllActivitiesExceptNewest(int paramInt1, int paramInt2) {
    List<Activity> list = UtilsBridge.getActivityList();
    for (byte b = 1; b < list.size(); b++)
      finishActivity(list.get(b), paramInt1, paramInt2); 
  }
  
  public static void finishAllActivitiesExceptNewest(boolean paramBoolean) {
    List<Activity> list = UtilsBridge.getActivityList();
    for (byte b = 1; b < list.size(); b++)
      finishActivity(list.get(b), paramBoolean); 
  }
  
  public static void finishOtherActivities(Class<? extends Activity> paramClass) {
    finishOtherActivities(paramClass, false);
  }
  
  public static void finishOtherActivities(Class<? extends Activity> paramClass, int paramInt1, int paramInt2) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (!activity.getClass().equals(paramClass))
        finishActivity(activity, paramInt1, paramInt2); 
    } 
  }
  
  public static void finishOtherActivities(Class<? extends Activity> paramClass, boolean paramBoolean) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (!activity.getClass().equals(paramClass))
        finishActivity(activity, paramBoolean); 
    } 
  }
  
  public static boolean finishToActivity(Activity paramActivity, boolean paramBoolean) {
    return finishToActivity(paramActivity, paramBoolean, false);
  }
  
  public static boolean finishToActivity(Activity paramActivity, boolean paramBoolean, int paramInt1, int paramInt2) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (activity.equals(paramActivity)) {
        if (paramBoolean)
          finishActivity(activity, paramInt1, paramInt2); 
        return true;
      } 
      finishActivity(activity, paramInt1, paramInt2);
    } 
    return false;
  }
  
  public static boolean finishToActivity(Activity paramActivity, boolean paramBoolean1, boolean paramBoolean2) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (activity.equals(paramActivity)) {
        if (paramBoolean1)
          finishActivity(activity, paramBoolean2); 
        return true;
      } 
      finishActivity(activity, paramBoolean2);
    } 
    return false;
  }
  
  public static boolean finishToActivity(Class<? extends Activity> paramClass, boolean paramBoolean) {
    return finishToActivity(paramClass, paramBoolean, false);
  }
  
  public static boolean finishToActivity(Class<? extends Activity> paramClass, boolean paramBoolean, int paramInt1, int paramInt2) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (activity.getClass().equals(paramClass)) {
        if (paramBoolean)
          finishActivity(activity, paramInt1, paramInt2); 
        return true;
      } 
      finishActivity(activity, paramInt1, paramInt2);
    } 
    return false;
  }
  
  public static boolean finishToActivity(Class<? extends Activity> paramClass, boolean paramBoolean1, boolean paramBoolean2) {
    for (Activity activity : UtilsBridge.getActivityList()) {
      if (activity.getClass().equals(paramClass)) {
        if (paramBoolean1)
          finishActivity(activity, paramBoolean2); 
        return true;
      } 
      finishActivity(activity, paramBoolean2);
    } 
    return false;
  }
  
  public static Activity getActivityByContext(Context paramContext) {
    if (paramContext == null)
      return null; 
    Activity activity = getActivityByContextInner(paramContext);
    return !isActivityAlive(activity) ? null : activity;
  }
  
  private static Activity getActivityByContextInner(Context paramContext) {
    if (paramContext == null)
      return null; 
    ArrayList<Context> arrayList = new ArrayList();
    while (paramContext instanceof ContextWrapper) {
      if (paramContext instanceof Activity)
        return (Activity)paramContext; 
      Activity activity = getActivityFromDecorContext(paramContext);
      if (activity != null)
        return activity; 
      arrayList.add(paramContext);
      Context context = ((ContextWrapper)paramContext).getBaseContext();
      if (context == null)
        return null; 
      paramContext = context;
      if (arrayList.contains(context))
        break; 
    } 
    return null;
  }
  
  private static Activity getActivityFromDecorContext(Context paramContext) {
    if (paramContext == null)
      return null; 
    if (paramContext.getClass().getName().equals("com.android.internal.policy.DecorContext"))
      try {
        Field field = paramContext.getClass().getDeclaredField("mActivityContext");
        field.setAccessible(true);
        return ((WeakReference<Activity>)field.get(paramContext)).get();
      } catch (Exception exception) {} 
    return null;
  }
  
  public static Drawable getActivityIcon(Activity paramActivity) {
    return getActivityIcon(paramActivity.getComponentName());
  }
  
  public static Drawable getActivityIcon(ComponentName paramComponentName) {
    PackageManager packageManager = Utils.getApp().getPackageManager();
    try {
      return packageManager.getActivityIcon(paramComponentName);
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return null;
    } 
  }
  
  public static Drawable getActivityIcon(Class<? extends Activity> paramClass) {
    return getActivityIcon(new ComponentName((Context)Utils.getApp(), paramClass));
  }
  
  public static List<Activity> getActivityList() {
    return UtilsBridge.getActivityList();
  }
  
  public static Drawable getActivityLogo(Activity paramActivity) {
    return getActivityLogo(paramActivity.getComponentName());
  }
  
  public static Drawable getActivityLogo(ComponentName paramComponentName) {
    PackageManager packageManager = Utils.getApp().getPackageManager();
    try {
      return packageManager.getActivityLogo(paramComponentName);
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return null;
    } 
  }
  
  public static Drawable getActivityLogo(Class<? extends Activity> paramClass) {
    return getActivityLogo(new ComponentName((Context)Utils.getApp(), paramClass));
  }
  
  public static String getLauncherActivity() {
    return getLauncherActivity(Utils.getApp().getPackageName());
  }
  
  public static String getLauncherActivity(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return ""; 
    Intent intent = new Intent("android.intent.action.MAIN", null);
    intent.addCategory("android.intent.category.LAUNCHER");
    intent.setPackage(paramString);
    List list = Utils.getApp().getPackageManager().queryIntentActivities(intent, 0);
    return (list == null || list.size() == 0) ? "" : ((ResolveInfo)list.get(0)).activityInfo.name;
  }
  
  public static List<String> getMainActivities() {
    return getMainActivities(Utils.getApp().getPackageName());
  }
  
  public static List<String> getMainActivities(String paramString) {
    ArrayList<String> arrayList = new ArrayList();
    Intent intent = new Intent("android.intent.action.MAIN", null);
    intent.setPackage(paramString);
    PackageManager packageManager = Utils.getApp().getPackageManager();
    byte b = 0;
    List<ResolveInfo> list = packageManager.queryIntentActivities(intent, 0);
    int i = list.size();
    if (i == 0)
      return arrayList; 
    while (b < i) {
      ResolveInfo resolveInfo = list.get(b);
      if (resolveInfo.activityInfo.processName.equals(paramString))
        arrayList.add(resolveInfo.activityInfo.name); 
      b++;
    } 
    return arrayList;
  }
  
  private static Bundle getOptionsBundle(Activity paramActivity, View[] paramArrayOfView) {
    if (paramArrayOfView == null)
      return null; 
    int i = paramArrayOfView.length;
    if (i <= 0)
      return null; 
    Pair[] arrayOfPair = new Pair[i];
    for (byte b = 0; b < i; b++) {
      View view = paramArrayOfView[b];
      arrayOfPair[b] = Pair.create(view, view.getTransitionName());
    } 
    return ActivityOptionsCompat.makeSceneTransitionAnimation(paramActivity, arrayOfPair).toBundle();
  }
  
  private static Bundle getOptionsBundle(Context paramContext, int paramInt1, int paramInt2) {
    return ActivityOptionsCompat.makeCustomAnimation(paramContext, paramInt1, paramInt2).toBundle();
  }
  
  private static Bundle getOptionsBundle(Fragment paramFragment, int paramInt1, int paramInt2) {
    FragmentActivity fragmentActivity = paramFragment.getActivity();
    return (fragmentActivity == null) ? null : ActivityOptionsCompat.makeCustomAnimation((Context)fragmentActivity, paramInt1, paramInt2).toBundle();
  }
  
  private static Bundle getOptionsBundle(Fragment paramFragment, View[] paramArrayOfView) {
    FragmentActivity fragmentActivity = paramFragment.getActivity();
    return (fragmentActivity == null) ? null : getOptionsBundle((Activity)fragmentActivity, paramArrayOfView);
  }
  
  public static Activity getTopActivity() {
    return UtilsBridge.getTopActivity();
  }
  
  private static Context getTopActivityOrApp() {
    if (UtilsBridge.isAppForeground()) {
      Application application;
      Activity activity2 = getTopActivity();
      Activity activity1 = activity2;
      if (activity2 == null)
        application = Utils.getApp(); 
      return (Context)application;
    } 
    return (Context)Utils.getApp();
  }
  
  public static boolean isActivityAlive(Activity paramActivity) {
    boolean bool;
    if (paramActivity != null && !paramActivity.isFinishing() && !paramActivity.isDestroyed()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isActivityAlive(Context paramContext) {
    return isActivityAlive(getActivityByContext(paramContext));
  }
  
  public static boolean isActivityExists(String paramString1, String paramString2) {
    Intent intent = new Intent();
    intent.setClassName(paramString1, paramString2);
    PackageManager packageManager = Utils.getApp().getPackageManager();
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (packageManager.resolveActivity(intent, 0) != null) {
      bool1 = bool2;
      if (intent.resolveActivity(packageManager) != null) {
        bool1 = bool2;
        if (packageManager.queryIntentActivities(intent, 0).size() != 0)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  public static boolean isActivityExistsInStack(Activity paramActivity) {
    Iterator<Activity> iterator = UtilsBridge.getActivityList().iterator();
    while (iterator.hasNext()) {
      if (((Activity)iterator.next()).equals(paramActivity))
        return true; 
    } 
    return false;
  }
  
  public static boolean isActivityExistsInStack(Class<? extends Activity> paramClass) {
    Iterator<Activity> iterator = UtilsBridge.getActivityList().iterator();
    while (iterator.hasNext()) {
      if (((Activity)iterator.next()).getClass().equals(paramClass))
        return true; 
    } 
    return false;
  }
  
  private static boolean isIntentAvailable(Intent paramIntent) {
    return true;
  }
  
  public static void removeActivityLifecycleCallbacks(Activity paramActivity) {
    UtilsBridge.removeActivityLifecycleCallbacks(paramActivity);
  }
  
  public static void removeActivityLifecycleCallbacks(Activity paramActivity, Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsBridge.removeActivityLifecycleCallbacks(paramActivity, paramActivityLifecycleCallbacks);
  }
  
  public static void removeActivityLifecycleCallbacks(Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsBridge.removeActivityLifecycleCallbacks(paramActivityLifecycleCallbacks);
  }
  
  public static void startActivities(Activity paramActivity, Intent[] paramArrayOfIntent) {
    startActivities(paramArrayOfIntent, (Context)paramActivity, (Bundle)null);
  }
  
  public static void startActivities(Activity paramActivity, Intent[] paramArrayOfIntent, int paramInt1, int paramInt2) {
    startActivities(paramArrayOfIntent, (Context)paramActivity, getOptionsBundle((Context)paramActivity, paramInt1, paramInt2));
  }
  
  public static void startActivities(Activity paramActivity, Intent[] paramArrayOfIntent, Bundle paramBundle) {
    startActivities(paramArrayOfIntent, (Context)paramActivity, paramBundle);
  }
  
  public static void startActivities(Intent[] paramArrayOfIntent) {
    startActivities(paramArrayOfIntent, getTopActivityOrApp(), (Bundle)null);
  }
  
  public static void startActivities(Intent[] paramArrayOfIntent, int paramInt1, int paramInt2) {
    Context context = getTopActivityOrApp();
    startActivities(paramArrayOfIntent, context, getOptionsBundle(context, paramInt1, paramInt2));
  }
  
  private static void startActivities(Intent[] paramArrayOfIntent, Context paramContext, Bundle paramBundle) {
    if (!(paramContext instanceof Activity)) {
      int i = paramArrayOfIntent.length;
      for (byte b = 0; b < i; b++)
        paramArrayOfIntent[b].addFlags(268435456); 
    } 
    if (paramBundle != null) {
      paramContext.startActivities(paramArrayOfIntent, paramBundle);
    } else {
      paramContext.startActivities(paramArrayOfIntent);
    } 
  }
  
  public static void startActivities(Intent[] paramArrayOfIntent, Bundle paramBundle) {
    startActivities(paramArrayOfIntent, getTopActivityOrApp(), paramBundle);
  }
  
  public static void startActivity(Activity paramActivity, Intent paramIntent) {
    startActivity(paramIntent, (Context)paramActivity, (Bundle)null);
  }
  
  public static void startActivity(Activity paramActivity, Intent paramIntent, int paramInt1, int paramInt2) {
    startActivity(paramIntent, (Context)paramActivity, getOptionsBundle((Context)paramActivity, paramInt1, paramInt2));
  }
  
  public static void startActivity(Activity paramActivity, Intent paramIntent, Bundle paramBundle) {
    startActivity(paramIntent, (Context)paramActivity, paramBundle);
  }
  
  public static void startActivity(Activity paramActivity, Intent paramIntent, View... paramVarArgs) {
    startActivity(paramIntent, (Context)paramActivity, getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivity(Activity paramActivity, Class<? extends Activity> paramClass) {
    startActivity((Context)paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), (Bundle)null);
  }
  
  public static void startActivity(Activity paramActivity, Class<? extends Activity> paramClass, int paramInt1, int paramInt2) {
    startActivity((Context)paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), getOptionsBundle((Context)paramActivity, paramInt1, paramInt2));
  }
  
  public static void startActivity(Activity paramActivity, Class<? extends Activity> paramClass, Bundle paramBundle) {
    startActivity((Context)paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), paramBundle);
  }
  
  public static void startActivity(Activity paramActivity, Class<? extends Activity> paramClass, View... paramVarArgs) {
    startActivity((Context)paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivity(Activity paramActivity, String paramString1, String paramString2) {
    startActivity((Context)paramActivity, (Bundle)null, paramString1, paramString2, (Bundle)null);
  }
  
  public static void startActivity(Activity paramActivity, String paramString1, String paramString2, int paramInt1, int paramInt2) {
    startActivity((Context)paramActivity, (Bundle)null, paramString1, paramString2, getOptionsBundle((Context)paramActivity, paramInt1, paramInt2));
  }
  
  public static void startActivity(Activity paramActivity, String paramString1, String paramString2, Bundle paramBundle) {
    startActivity((Context)paramActivity, (Bundle)null, paramString1, paramString2, paramBundle);
  }
  
  public static void startActivity(Activity paramActivity, String paramString1, String paramString2, View... paramVarArgs) {
    startActivity((Context)paramActivity, (Bundle)null, paramString1, paramString2, getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  private static void startActivity(Context paramContext, Bundle paramBundle1, String paramString1, String paramString2, Bundle paramBundle2) {
    Intent intent = new Intent();
    if (paramBundle1 != null)
      intent.putExtras(paramBundle1); 
    intent.setComponent(new ComponentName(paramString1, paramString2));
    startActivity(intent, paramContext, paramBundle2);
  }
  
  public static void startActivity(Bundle paramBundle, Activity paramActivity, Class<? extends Activity> paramClass) {
    startActivity((Context)paramActivity, paramBundle, paramActivity.getPackageName(), paramClass.getName(), (Bundle)null);
  }
  
  public static void startActivity(Bundle paramBundle, Activity paramActivity, Class<? extends Activity> paramClass, int paramInt1, int paramInt2) {
    startActivity((Context)paramActivity, paramBundle, paramActivity.getPackageName(), paramClass.getName(), getOptionsBundle((Context)paramActivity, paramInt1, paramInt2));
  }
  
  public static void startActivity(Bundle paramBundle1, Activity paramActivity, Class<? extends Activity> paramClass, Bundle paramBundle2) {
    startActivity((Context)paramActivity, paramBundle1, paramActivity.getPackageName(), paramClass.getName(), paramBundle2);
  }
  
  public static void startActivity(Bundle paramBundle, Activity paramActivity, Class<? extends Activity> paramClass, View... paramVarArgs) {
    startActivity((Context)paramActivity, paramBundle, paramActivity.getPackageName(), paramClass.getName(), getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivity(Bundle paramBundle, Activity paramActivity, String paramString1, String paramString2) {
    startActivity((Context)paramActivity, paramBundle, paramString1, paramString2, (Bundle)null);
  }
  
  public static void startActivity(Bundle paramBundle, Activity paramActivity, String paramString1, String paramString2, int paramInt1, int paramInt2) {
    startActivity((Context)paramActivity, paramBundle, paramString1, paramString2, getOptionsBundle((Context)paramActivity, paramInt1, paramInt2));
  }
  
  public static void startActivity(Bundle paramBundle1, Activity paramActivity, String paramString1, String paramString2, Bundle paramBundle2) {
    startActivity((Context)paramActivity, paramBundle1, paramString1, paramString2, paramBundle2);
  }
  
  public static void startActivity(Bundle paramBundle, Activity paramActivity, String paramString1, String paramString2, View... paramVarArgs) {
    startActivity((Context)paramActivity, paramBundle, paramString1, paramString2, getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivity(Bundle paramBundle, Class<? extends Activity> paramClass) {
    Context context = getTopActivityOrApp();
    startActivity(context, paramBundle, context.getPackageName(), paramClass.getName(), (Bundle)null);
  }
  
  public static void startActivity(Bundle paramBundle, Class<? extends Activity> paramClass, int paramInt1, int paramInt2) {
    Context context = getTopActivityOrApp();
    startActivity(context, paramBundle, context.getPackageName(), paramClass.getName(), getOptionsBundle(context, paramInt1, paramInt2));
  }
  
  public static void startActivity(Bundle paramBundle1, Class<? extends Activity> paramClass, Bundle paramBundle2) {
    Context context = getTopActivityOrApp();
    startActivity(context, paramBundle1, context.getPackageName(), paramClass.getName(), paramBundle2);
  }
  
  public static void startActivity(Bundle paramBundle, String paramString1, String paramString2) {
    startActivity(getTopActivityOrApp(), paramBundle, paramString1, paramString2, (Bundle)null);
  }
  
  public static void startActivity(Bundle paramBundle, String paramString1, String paramString2, int paramInt1, int paramInt2) {
    Context context = getTopActivityOrApp();
    startActivity(context, paramBundle, paramString1, paramString2, getOptionsBundle(context, paramInt1, paramInt2));
  }
  
  public static void startActivity(Bundle paramBundle1, String paramString1, String paramString2, Bundle paramBundle2) {
    startActivity(getTopActivityOrApp(), paramBundle1, paramString1, paramString2, paramBundle2);
  }
  
  public static void startActivity(Class<? extends Activity> paramClass) {
    Context context = getTopActivityOrApp();
    startActivity(context, (Bundle)null, context.getPackageName(), paramClass.getName(), (Bundle)null);
  }
  
  public static void startActivity(Class<? extends Activity> paramClass, int paramInt1, int paramInt2) {
    Context context = getTopActivityOrApp();
    startActivity(context, (Bundle)null, context.getPackageName(), paramClass.getName(), getOptionsBundle(context, paramInt1, paramInt2));
  }
  
  public static void startActivity(Class<? extends Activity> paramClass, Bundle paramBundle) {
    Context context = getTopActivityOrApp();
    startActivity(context, (Bundle)null, context.getPackageName(), paramClass.getName(), paramBundle);
  }
  
  public static void startActivity(String paramString1, String paramString2) {
    startActivity(getTopActivityOrApp(), (Bundle)null, paramString1, paramString2, (Bundle)null);
  }
  
  public static void startActivity(String paramString1, String paramString2, int paramInt1, int paramInt2) {
    Context context = getTopActivityOrApp();
    startActivity(context, (Bundle)null, paramString1, paramString2, getOptionsBundle(context, paramInt1, paramInt2));
  }
  
  public static void startActivity(String paramString1, String paramString2, Bundle paramBundle) {
    startActivity(getTopActivityOrApp(), (Bundle)null, paramString1, paramString2, paramBundle);
  }
  
  public static boolean startActivity(Intent paramIntent) {
    return startActivity(paramIntent, getTopActivityOrApp(), (Bundle)null);
  }
  
  public static boolean startActivity(Intent paramIntent, int paramInt1, int paramInt2) {
    Context context = getTopActivityOrApp();
    return startActivity(paramIntent, context, getOptionsBundle(context, paramInt1, paramInt2));
  }
  
  private static boolean startActivity(Intent paramIntent, Context paramContext, Bundle paramBundle) {
    if (!isIntentAvailable(paramIntent)) {
      Log.e("ActivityUtils", "intent is unavailable");
      return false;
    } 
    if (!(paramContext instanceof Activity))
      paramIntent.addFlags(268435456); 
    if (paramBundle != null) {
      paramContext.startActivity(paramIntent, paramBundle);
    } else {
      paramContext.startActivity(paramIntent);
    } 
    return true;
  }
  
  public static boolean startActivity(Intent paramIntent, Bundle paramBundle) {
    return startActivity(paramIntent, getTopActivityOrApp(), paramBundle);
  }
  
  public static void startActivityForResult(Activity paramActivity, Intent paramIntent, int paramInt) {
    startActivityForResult(paramIntent, paramActivity, paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Activity paramActivity, Intent paramIntent, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramIntent, paramActivity, paramInt1, getOptionsBundle((Context)paramActivity, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Activity paramActivity, Intent paramIntent, int paramInt, Bundle paramBundle) {
    startActivityForResult(paramIntent, paramActivity, paramInt, paramBundle);
  }
  
  public static void startActivityForResult(Activity paramActivity, Intent paramIntent, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramIntent, paramActivity, paramInt, getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivityForResult(Activity paramActivity, Class<? extends Activity> paramClass, int paramInt) {
    startActivityForResult(paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Activity paramActivity, Class<? extends Activity> paramClass, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), paramInt1, getOptionsBundle((Context)paramActivity, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Activity paramActivity, Class<? extends Activity> paramClass, int paramInt, Bundle paramBundle) {
    startActivityForResult(paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), paramInt, paramBundle);
  }
  
  public static void startActivityForResult(Activity paramActivity, Class<? extends Activity> paramClass, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramActivity, (Bundle)null, paramActivity.getPackageName(), paramClass.getName(), paramInt, getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivityForResult(Bundle paramBundle, Activity paramActivity, Class<? extends Activity> paramClass, int paramInt) {
    startActivityForResult(paramActivity, paramBundle, paramActivity.getPackageName(), paramClass.getName(), paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Activity paramActivity, Class<? extends Activity> paramClass, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramActivity, paramBundle, paramActivity.getPackageName(), paramClass.getName(), paramInt1, getOptionsBundle((Context)paramActivity, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Bundle paramBundle1, Activity paramActivity, Class<? extends Activity> paramClass, int paramInt, Bundle paramBundle2) {
    startActivityForResult(paramActivity, paramBundle1, paramActivity.getPackageName(), paramClass.getName(), paramInt, paramBundle2);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Activity paramActivity, Class<? extends Activity> paramClass, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramActivity, paramBundle, paramActivity.getPackageName(), paramClass.getName(), paramInt, getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivityForResult(Bundle paramBundle, Activity paramActivity, String paramString1, String paramString2, int paramInt) {
    startActivityForResult(paramActivity, paramBundle, paramString1, paramString2, paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Activity paramActivity, String paramString1, String paramString2, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramActivity, paramBundle, paramString1, paramString2, paramInt1, getOptionsBundle((Context)paramActivity, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Bundle paramBundle1, Activity paramActivity, String paramString1, String paramString2, int paramInt, Bundle paramBundle2) {
    startActivityForResult(paramActivity, paramBundle1, paramString1, paramString2, paramInt, paramBundle2);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Activity paramActivity, String paramString1, String paramString2, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramActivity, paramBundle, paramString1, paramString2, paramInt, getOptionsBundle(paramActivity, paramVarArgs));
  }
  
  public static void startActivityForResult(Bundle paramBundle, Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt) {
    startActivityForResult(paramFragment, paramBundle, Utils.getApp().getPackageName(), paramClass.getName(), paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramFragment, paramBundle, Utils.getApp().getPackageName(), paramClass.getName(), paramInt1, getOptionsBundle(paramFragment, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Bundle paramBundle1, Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt, Bundle paramBundle2) {
    startActivityForResult(paramFragment, paramBundle1, Utils.getApp().getPackageName(), paramClass.getName(), paramInt, paramBundle2);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramFragment, paramBundle, Utils.getApp().getPackageName(), paramClass.getName(), paramInt, getOptionsBundle(paramFragment, paramVarArgs));
  }
  
  public static void startActivityForResult(Bundle paramBundle, Fragment paramFragment, String paramString1, String paramString2, int paramInt) {
    startActivityForResult(paramFragment, paramBundle, paramString1, paramString2, paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Fragment paramFragment, String paramString1, String paramString2, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramFragment, paramBundle, paramString1, paramString2, paramInt1, getOptionsBundle(paramFragment, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Bundle paramBundle1, Fragment paramFragment, String paramString1, String paramString2, int paramInt, Bundle paramBundle2) {
    startActivityForResult(paramFragment, paramBundle1, paramString1, paramString2, paramInt, paramBundle2);
  }
  
  public static void startActivityForResult(Bundle paramBundle, Fragment paramFragment, String paramString1, String paramString2, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramFragment, paramBundle, paramString1, paramString2, paramInt, getOptionsBundle(paramFragment, paramVarArgs));
  }
  
  public static void startActivityForResult(Fragment paramFragment, Intent paramIntent, int paramInt) {
    startActivityForResult(paramIntent, paramFragment, paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Fragment paramFragment, Intent paramIntent, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramIntent, paramFragment, paramInt1, getOptionsBundle(paramFragment, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Fragment paramFragment, Intent paramIntent, int paramInt, Bundle paramBundle) {
    startActivityForResult(paramIntent, paramFragment, paramInt, paramBundle);
  }
  
  public static void startActivityForResult(Fragment paramFragment, Intent paramIntent, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramIntent, paramFragment, paramInt, getOptionsBundle(paramFragment, paramVarArgs));
  }
  
  public static void startActivityForResult(Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt) {
    startActivityForResult(paramFragment, (Bundle)null, Utils.getApp().getPackageName(), paramClass.getName(), paramInt, (Bundle)null);
  }
  
  public static void startActivityForResult(Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt1, int paramInt2, int paramInt3) {
    startActivityForResult(paramFragment, (Bundle)null, Utils.getApp().getPackageName(), paramClass.getName(), paramInt1, getOptionsBundle(paramFragment, paramInt2, paramInt3));
  }
  
  public static void startActivityForResult(Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt, Bundle paramBundle) {
    startActivityForResult(paramFragment, (Bundle)null, Utils.getApp().getPackageName(), paramClass.getName(), paramInt, paramBundle);
  }
  
  public static void startActivityForResult(Fragment paramFragment, Class<? extends Activity> paramClass, int paramInt, View... paramVarArgs) {
    startActivityForResult(paramFragment, (Bundle)null, Utils.getApp().getPackageName(), paramClass.getName(), paramInt, getOptionsBundle(paramFragment, paramVarArgs));
  }
  
  private static boolean startActivityForResult(Activity paramActivity, Bundle paramBundle1, String paramString1, String paramString2, int paramInt, Bundle paramBundle2) {
    Intent intent = new Intent();
    if (paramBundle1 != null)
      intent.putExtras(paramBundle1); 
    intent.setComponent(new ComponentName(paramString1, paramString2));
    return startActivityForResult(intent, paramActivity, paramInt, paramBundle2);
  }
  
  private static boolean startActivityForResult(Intent paramIntent, Activity paramActivity, int paramInt, Bundle paramBundle) {
    if (!isIntentAvailable(paramIntent)) {
      Log.e("ActivityUtils", "intent is unavailable");
      return false;
    } 
    if (paramBundle != null) {
      paramActivity.startActivityForResult(paramIntent, paramInt, paramBundle);
    } else {
      paramActivity.startActivityForResult(paramIntent, paramInt);
    } 
    return true;
  }
  
  private static boolean startActivityForResult(Intent paramIntent, Fragment paramFragment, int paramInt, Bundle paramBundle) {
    if (!isIntentAvailable(paramIntent)) {
      Log.e("ActivityUtils", "intent is unavailable");
      return false;
    } 
    if (paramFragment.getActivity() == null) {
      Log.e("ActivityUtils", "Fragment " + paramFragment + " not attached to Activity");
      return false;
    } 
    if (paramBundle != null) {
      paramFragment.startActivityForResult(paramIntent, paramInt, paramBundle);
    } else {
      paramFragment.startActivityForResult(paramIntent, paramInt);
    } 
    return true;
  }
  
  private static boolean startActivityForResult(Fragment paramFragment, Bundle paramBundle1, String paramString1, String paramString2, int paramInt, Bundle paramBundle2) {
    Intent intent = new Intent();
    if (paramBundle1 != null)
      intent.putExtras(paramBundle1); 
    intent.setComponent(new ComponentName(paramString1, paramString2));
    return startActivityForResult(intent, paramFragment, paramInt, paramBundle2);
  }
  
  public static void startHomeActivity() {
    Intent intent = new Intent("android.intent.action.MAIN");
    intent.addCategory("android.intent.category.HOME");
    intent.setFlags(268435456);
    startActivity(intent);
  }
  
  public static void startLauncherActivity() {
    startLauncherActivity(Utils.getApp().getPackageName());
  }
  
  public static void startLauncherActivity(String paramString) {
    String str = getLauncherActivity(paramString);
    if (TextUtils.isEmpty(str))
      return; 
    startActivity(paramString, str);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ActivityUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */