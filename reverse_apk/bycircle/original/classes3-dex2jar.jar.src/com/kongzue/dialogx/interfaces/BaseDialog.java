package com.kongzue.dialogx.interfaces;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.FragmentManager;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.impl.ActivityLifecycleImpl;
import com.kongzue.dialogx.impl.DialogFragmentImpl;
import com.kongzue.dialogx.util.ActivityRunnable;
import com.kongzue.dialogx.util.DialogListBuilder;
import com.kongzue.dialogx.util.DialogXFloatingWindowActivity;
import com.kongzue.dialogx.util.TextInfo;
import com.kongzue.dialogx.util.WindowUtil;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

public abstract class BaseDialog implements LifecycleOwner {
  private static WeakReference<Activity> activityWeakReference;
  
  static WeakReference<Handler> mMainHandler;
  
  private static WeakReference<FrameLayout> rootFrameLayout;
  
  private static List<BaseDialog> runningDialogList;
  
  private static Thread uiThread;
  
  private static Map<String, ActivityRunnable> waitRunDialogX;
  
  protected static WindowInsets windowInsets;
  
  protected boolean autoShowInputKeyboard;
  
  protected int backgroundColor = -1;
  
  protected boolean cancelable = true;
  
  protected DialogX.IMPL_MODE dialogImplMode = DialogX.implIMPLMode;
  
  private WeakReference<DialogListBuilder> dialogListBuilder;
  
  private WeakReference<View> dialogView;
  
  protected boolean dismissAnimFlag;
  
  protected long enterAnimDuration = -1L;
  
  protected long exitAnimDuration = -1L;
  
  protected WeakReference<DialogXFloatingWindowActivity> floatingWindowActivity;
  
  protected boolean isShow;
  
  protected LifecycleRegistry lifecycle = new LifecycleRegistry(this);
  
  protected int maxWidth;
  
  protected WeakReference<Activity> ownActivity;
  
  protected WeakReference<DialogFragmentImpl> ownDialogFragmentImpl;
  
  protected boolean preShow;
  
  protected DialogXStyle style;
  
  protected DialogX.THEME theme;
  
  public BaseDialog() {
    this.cancelable = DialogX.cancelable;
    this.style = DialogX.globalStyle;
    this.theme = DialogX.globalTheme;
    this.enterAnimDuration = DialogX.enterAnimDuration;
    this.exitAnimDuration = DialogX.exitAnimDuration;
    this.autoShowInputKeyboard = DialogX.autoShowInputKeyboard;
  }
  
  private static void addDialogToRunningList(BaseDialog paramBaseDialog) {
    if (runningDialogList == null)
      runningDialogList = new CopyOnWriteArrayList<>(); 
    runningDialogList.add(paramBaseDialog);
  }
  
  public static void cleanAll() {
    if (runningDialogList != null)
      for (BaseDialog baseDialog : new CopyOnWriteArrayList(runningDialogList)) {
        if (baseDialog.isShow())
          baseDialog.shutdown(); 
        baseDialog.cleanActivityContext();
        runningDialogList.remove(baseDialog);
      }  
  }
  
  public static void cleanContext() {
    WeakReference<Activity> weakReference = activityWeakReference;
    if (weakReference != null)
      weakReference.clear(); 
    activityWeakReference = null;
    System.gc();
  }
  
  protected static void dismiss(final View dialogView) {
    WeakReference<DialogFragmentImpl> weakReference;
    if (dialogView == null)
      return; 
    BaseDialog baseDialog = (BaseDialog)dialogView.getTag();
    log(baseDialog.dialogKey() + ".dismiss");
    removeDialogToRunningList(baseDialog);
    WeakReference<View> weakReference1 = baseDialog.dialogView;
    if (weakReference1 != null)
      weakReference1.clear(); 
    int i = null.$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE[baseDialog.dialogImplMode.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          runOnMain(new Runnable() {
                final View val$dialogView;
                
                public void run() {
                  if (dialogView.getParent() == null || !(dialogView.getParent() instanceof ViewGroup)) {
                    if (BaseDialog.rootFrameLayout == null)
                      return; 
                    ((FrameLayout)BaseDialog.rootFrameLayout.get()).removeView(dialogView);
                  } else {
                    ((ViewGroup)dialogView.getParent()).removeView(dialogView);
                  } 
                  BaseDialog.requestDialogFocus();
                }
              },  true);
        } else {
          WeakReference<DialogXFloatingWindowActivity> weakReference2 = baseDialog.floatingWindowActivity;
          if (weakReference2 != null && weakReference2.get() != null) {
            FrameLayout frameLayout = (FrameLayout)((DialogXFloatingWindowActivity)baseDialog.floatingWindowActivity.get()).getWindow().getDecorView();
            if (frameLayout != null)
              frameLayout.removeView(dialogView); 
            ((DialogXFloatingWindowActivity)baseDialog.floatingWindowActivity.get()).finish(baseDialog.dialogKey());
            requestDialogFocus();
          } 
        } 
      } else {
        weakReference = baseDialog.ownDialogFragmentImpl;
        if (weakReference != null && weakReference.get() != null)
          ((DialogFragmentImpl)baseDialog.ownDialogFragmentImpl.get()).dismiss(); 
      } 
    } else {
      WindowUtil.dismiss((View)weakReference);
    } 
    if (baseDialog.getDialogListBuilder() != null && !baseDialog.getDialogListBuilder().isEmpty())
      baseDialog.getDialogListBuilder().showNext(); 
  }
  
  protected static void error(Object paramObject) {
    if (DialogX.DEBUGMODE)
      Log.e(">>>", paramObject.toString()); 
  }
  
  public static ActivityRunnable getActivityRunnable(String paramString) {
    return (paramString == null) ? null : waitRunDialogX.get(paramString);
  }
  
  public static Context getApplicationContext() {
    return (Context)ActivityLifecycleImpl.getApplicationContext();
  }
  
  public static Context getContext() {
    Context context;
    Activity activity2 = getTopActivity();
    Activity activity1 = activity2;
    if (activity2 == null) {
      Context context1 = getApplicationContext();
      context = context1;
      if (context1 == null) {
        error("DialogX 未初始化。\n请检查是否在启动对话框前进行初始化操作，使用以下代码进行初始化：\nDialogX.init(context);\n\n另外建议您前往查看 DialogX 的文档进行使用：https://github.com/kongzue/DialogX");
        context = null;
      } 
    } 
    return context;
  }
  
  private static Handler getMainHandler() {
    WeakReference<Handler> weakReference = mMainHandler;
    if (weakReference != null && weakReference.get() != null)
      return mMainHandler.get(); 
    weakReference = new WeakReference<>(new Handler(Looper.getMainLooper()));
    mMainHandler = weakReference;
    return weakReference.get();
  }
  
  public static FrameLayout getRootFrameLayout() {
    WeakReference<FrameLayout> weakReference = rootFrameLayout;
    if (weakReference == null) {
      error("DialogX 未初始化。\n请检查是否在启动对话框前进行初始化操作，使用以下代码进行初始化：\nDialogX.init(context);\n\n另外建议您前往查看 DialogX 的文档进行使用：https://github.com/kongzue/DialogX");
      return null;
    } 
    return weakReference.get();
  }
  
  public static List<BaseDialog> getRunningDialogList() {
    return (List<BaseDialog>)((runningDialogList == null) ? new ArrayList<>() : new CopyOnWriteArrayList<>(runningDialogList));
  }
  
  private static FragmentManager getSupportFragmentManager(Activity paramActivity) {
    if (paramActivity instanceof AppCompatActivity) {
      FragmentManager fragmentManager = ((AppCompatActivity)paramActivity).getSupportFragmentManager();
    } else {
      paramActivity = null;
    } 
    return (FragmentManager)paramActivity;
  }
  
  public static Activity getTopActivity() {
    WeakReference<Activity> weakReference = activityWeakReference;
    if (weakReference == null) {
      init(null);
      weakReference = activityWeakReference;
      return (weakReference == null) ? ActivityLifecycleImpl.getTopActivity() : weakReference.get();
    } 
    return weakReference.get();
  }
  
  protected static Thread getUiThread() {
    if (uiThread == null)
      uiThread = Looper.getMainLooper().getThread(); 
    return uiThread;
  }
  
  public static void init(Context paramContext) {
    Activity activity;
    Context context = paramContext;
    if (paramContext == null)
      activity = ActivityLifecycleImpl.getTopActivity(); 
    if (activity instanceof Activity)
      initActivityContext(activity); 
    ActivityLifecycleImpl.init((Context)activity, new ActivityLifecycleImpl.onActivityResumeCallBack() {
          public void getActivity(Activity param1Activity) {
            BaseDialog.initActivityContext(param1Activity);
          }
        });
  }
  
  private static void initActivityContext(Activity paramActivity) {
    try {
      uiThread = Looper.getMainLooper().getThread();
      WeakReference<Activity> weakReference = new WeakReference();
      this((T)paramActivity);
      activityWeakReference = weakReference;
      weakReference = new WeakReference<>();
      this((T)paramActivity.getWindow().getDecorView());
      rootFrameLayout = (WeakReference)weakReference;
      publicWindowInsets(((FrameLayout)rootFrameLayout.get()).getRootWindowInsets());
    } catch (Exception exception) {
      exception.printStackTrace();
      error("DialogX.init: 初始化异常，找不到Activity的根布局");
    } 
  }
  
  public static boolean isNull(CharSequence paramCharSequence) {
    String str = String.valueOf(paramCharSequence);
    return (paramCharSequence == null || str.trim().isEmpty() || "null".equals(str) || "(null)".equals(str));
  }
  
  public static boolean isNull(String paramString) {
    return (paramString == null || paramString.trim().isEmpty() || "null".equals(paramString) || "(null)".equals(paramString));
  }
  
  protected static void log(Object paramObject) {
    if (DialogX.DEBUGMODE)
      Log.i(">>>", paramObject.toString()); 
  }
  
  public static void onActivityResume(Activity paramActivity) {
    if (runningDialogList != null) {
      CopyOnWriteArrayList<BaseDialog> copyOnWriteArrayList = new CopyOnWriteArrayList<>(runningDialogList);
      for (int i = copyOnWriteArrayList.size() - 1; i >= 0; i--) {
        BaseDialog baseDialog = copyOnWriteArrayList.get(i);
        if (baseDialog.getOwnActivity() == paramActivity && baseDialog.isShow && baseDialog.getDialogView() != null) {
          View view = baseDialog.getDialogView().findViewById(R.id.box_root);
          if (view instanceof DialogXBaseRelativeLayout && ((DialogXBaseRelativeLayout)view).isBaseFocusable()) {
            view.requestFocus();
            return;
          } 
        } 
      } 
    } 
  }
  
  public static WindowInsets publicWindowInsets() {
    return windowInsets;
  }
  
  public static void publicWindowInsets(WindowInsets paramWindowInsets) {
    if (paramWindowInsets != null)
      windowInsets = paramWindowInsets; 
    if (runningDialogList != null) {
      CopyOnWriteArrayList<BaseDialog> copyOnWriteArrayList = new CopyOnWriteArrayList<>(runningDialogList);
      for (int i = copyOnWriteArrayList.size() - 1; i >= 0; i--) {
        BaseDialog baseDialog = copyOnWriteArrayList.get(i);
        if (baseDialog.isShow && baseDialog.getDialogView() != null) {
          View view = baseDialog.getDialogView().findViewById(R.id.box_root);
          if (view instanceof DialogXBaseRelativeLayout) {
            log("publicWindowInsets");
            ((DialogXBaseRelativeLayout)view).paddingView(paramWindowInsets);
          } 
        } 
      } 
    } 
  }
  
  public static void recycleDialog(Activity paramActivity) {
    int i = null.$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE[DialogX.implIMPLMode.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3 && runningDialogList != null)
          for (BaseDialog baseDialog : new CopyOnWriteArrayList(runningDialogList)) {
            if (baseDialog.getOwnActivity() == paramActivity) {
              baseDialog.cleanActivityContext();
              runningDialogList.remove(baseDialog);
            } 
          }  
      } else if (runningDialogList != null) {
        for (BaseDialog baseDialog : new CopyOnWriteArrayList(runningDialogList)) {
          if (baseDialog.getOwnActivity() == paramActivity) {
            WeakReference<DialogFragmentImpl> weakReference = baseDialog.ownDialogFragmentImpl;
            if (weakReference != null && weakReference.get() != null)
              ((DialogFragmentImpl)baseDialog.ownDialogFragmentImpl.get()).dismiss(); 
          } 
        } 
      } 
    } else if (runningDialogList != null) {
      for (BaseDialog baseDialog : new CopyOnWriteArrayList(runningDialogList)) {
        if (baseDialog.getOwnActivity() == paramActivity) {
          WeakReference<View> weakReference = baseDialog.dialogView;
          if (weakReference != null)
            WindowUtil.dismiss(weakReference.get()); 
        } 
      } 
    } 
    if (paramActivity == getTopActivity())
      cleanContext(); 
  }
  
  private static void removeDialogToRunningList(BaseDialog paramBaseDialog) {
    List<BaseDialog> list = runningDialogList;
    if (list != null)
      list.remove(paramBaseDialog); 
  }
  
  private static void requestDialogFocus() {
    if (getTopActivity() instanceof Activity)
      onActivityResume(getTopActivity()); 
  }
  
  protected static void runOnMain(Runnable paramRunnable) {
    if (!DialogX.autoRunOnUIThread || (getUiThread() != null && Thread.currentThread() == getUiThread())) {
      paramRunnable.run();
      return;
    } 
    runOnMain(paramRunnable, true);
  }
  
  protected static void runOnMain(Runnable paramRunnable, boolean paramBoolean) {
    getMainHandler().post(paramRunnable);
  }
  
  protected static void runOnMainDelay(Runnable paramRunnable, long paramLong) {
    if (paramLong < 0L)
      return; 
    if (!DialogX.autoRunOnUIThread)
      paramRunnable.run(); 
    getMainHandler().postDelayed(paramRunnable, paramLong);
  }
  
  protected static void show(Activity paramActivity, final View view) {
    if (paramActivity != null && view != null) {
      final BaseDialog baseDialog = (BaseDialog)view.getTag();
      if (baseDialog != null) {
        final FrameLayout activityRootView;
        DialogFragmentImpl dialogFragmentImpl;
        if (baseDialog.getDialogView() != null)
          baseDialog.getDialogView().setVisibility(0); 
        if (baseDialog.isShow) {
          error(((BaseDialog)view.getTag()).dialogKey() + "已处于显示状态，请勿重复执行 show() 指令。");
          return;
        } 
        if (paramActivity.isDestroyed()) {
          error(((BaseDialog)view.getTag()).dialogKey() + ".show ERROR: activity is Destroyed.");
          return;
        } 
        baseDialog.ownActivity = new WeakReference<>(paramActivity);
        baseDialog.dialogView = new WeakReference<>(view);
        log(baseDialog + ".show");
        addDialogToRunningList(baseDialog);
        int i = null.$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE[baseDialog.dialogImplMode.ordinal()];
        if (i != 1) {
          Intent intent;
          if (i != 2) {
            if (i != 3) {
              frameLayout = (FrameLayout)paramActivity.getWindow().getDecorView();
              if (frameLayout == null)
                return; 
              runOnMain(new Runnable() {
                    final FrameLayout val$activityRootView;
                    
                    final View val$view;
                    
                    public void run() {
                      if (view.getParent() == BaseDialog.rootFrameLayout.get()) {
                        BaseDialog.error(((BaseDialog)view.getTag()).dialogKey() + "已处于显示状态，请勿重复执行 show() 指令。");
                        return;
                      } 
                      if (view.getParent() != null)
                        ((ViewGroup)view.getParent()).removeView(view); 
                      activityRootView.addView(view);
                    }
                  });
            } else {
              if (waitRunDialogX == null)
                waitRunDialogX = new HashMap<>(); 
              waitRunDialogX.put(baseDialog.dialogKey(), new ActivityRunnable() {
                    final BaseDialog val$baseDialog;
                    
                    final View val$view;
                    
                    public void run(Activity param1Activity) {
                      baseDialog.floatingWindowActivity = new WeakReference<>((DialogXFloatingWindowActivity)param1Activity);
                      final FrameLayout activityRootView = (FrameLayout)param1Activity.getWindow().getDecorView();
                      if (frameLayout == null)
                        return; 
                      BaseDialog.runOnMain(new Runnable() {
                            final BaseDialog.null this$0;
                            
                            final FrameLayout val$activityRootView;
                            
                            public void run() {
                              if (view.getParent() == BaseDialog.rootFrameLayout.get()) {
                                BaseDialog.error(((BaseDialog)view.getTag()).dialogKey() + "已处于显示状态，请勿重复执行 show() 指令。");
                                return;
                              } 
                              if (view.getParent() != null)
                                ((ViewGroup)view.getParent()).removeView(view); 
                              activityRootView.addView(view);
                            }
                          });
                    }
                  });
              DialogXFloatingWindowActivity dialogXFloatingWindowActivity = DialogXFloatingWindowActivity.getDialogXFloatingWindowActivity();
              if (dialogXFloatingWindowActivity != null && dialogXFloatingWindowActivity.isSameFrom(frameLayout.hashCode())) {
                dialogXFloatingWindowActivity.showDialogX(baseDialog.dialogKey());
                return;
              } 
              intent = new Intent((Context)frameLayout, DialogXFloatingWindowActivity.class);
              intent.putExtra("dialogXKey", baseDialog.dialogKey());
              intent.putExtra("from", frameLayout.hashCode());
              intent.putExtra("fromActivityUiStatus", frameLayout.getWindow().getDecorView().getSystemUiVisibility());
              frameLayout.startActivity(intent);
              if (Integer.valueOf(Build.VERSION.SDK_INT).intValue() > 5)
                frameLayout.overridePendingTransition(0, 0); 
            } 
          } else {
            dialogFragmentImpl = new DialogFragmentImpl(baseDialog, (View)intent);
            dialogFragmentImpl.show(getSupportFragmentManager((Activity)frameLayout), "DialogX");
            baseDialog.ownDialogFragmentImpl = new WeakReference<>(dialogFragmentImpl);
          } 
        } else {
          WindowUtil.show((Activity)frameLayout, (View)dialogFragmentImpl, baseDialog instanceof NoTouchInterface ^ true);
        } 
      } 
    } 
  }
  
  protected static void show(final View view) {
    if (view == null)
      return; 
    BaseDialog baseDialog = (BaseDialog)view.getTag();
    if (baseDialog != null) {
      DialogFragmentImpl dialogFragmentImpl;
      final WeakReference<FrameLayout> baseDialog;
      if (baseDialog.isShow) {
        if (baseDialog.getDialogView() != null) {
          baseDialog.getDialogView().setVisibility(0);
          return;
        } 
        error(((BaseDialog)view.getTag()).dialogKey() + "已处于显示状态，请勿重复执行 show() 指令。");
        return;
      } 
      baseDialog.ownActivity = new WeakReference<>(getTopActivity());
      baseDialog.dialogView = new WeakReference<>(view);
      log(baseDialog.dialogKey() + ".show");
      addDialogToRunningList(baseDialog);
      int i = null.$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE[baseDialog.dialogImplMode.ordinal()];
      if (i != 1) {
        Intent intent;
        if (i != 2) {
          if (i != 3) {
            weakReference = rootFrameLayout;
            if (weakReference == null || weakReference.get() == null)
              return; 
            runOnMain(new Runnable() {
                  final View val$view;
                  
                  public void run() {
                    if (view.getParent() == BaseDialog.rootFrameLayout.get()) {
                      BaseDialog.error(((BaseDialog)view.getTag()).dialogKey() + "已处于显示状态，请勿重复执行 show() 指令。");
                      return;
                    } 
                    if (view.getParent() != null)
                      ((ViewGroup)view.getParent()).removeView(view); 
                    ((FrameLayout)BaseDialog.rootFrameLayout.get()).addView(view);
                  }
                });
          } else {
            if (waitRunDialogX == null)
              waitRunDialogX = new HashMap<>(); 
            waitRunDialogX.put(weakReference.dialogKey(), new ActivityRunnable() {
                  final BaseDialog val$baseDialog;
                  
                  final View val$view;
                  
                  public void run(Activity param1Activity) {
                    baseDialog.floatingWindowActivity = new WeakReference<>((DialogXFloatingWindowActivity)param1Activity);
                    final FrameLayout activityRootView = (FrameLayout)param1Activity.getWindow().getDecorView();
                    if (frameLayout == null)
                      return; 
                    BaseDialog.runOnMain(new Runnable() {
                          final BaseDialog.null this$0;
                          
                          final FrameLayout val$activityRootView;
                          
                          public void run() {
                            if (view.getParent() == BaseDialog.rootFrameLayout.get()) {
                              BaseDialog.error(((BaseDialog)view.getTag()).dialogKey() + "已处于显示状态，请勿重复执行 show() 指令。");
                              return;
                            } 
                            if (view.getParent() != null)
                              ((ViewGroup)view.getParent()).removeView(view); 
                            activityRootView.addView(view);
                          }
                        });
                  }
                });
            DialogXFloatingWindowActivity dialogXFloatingWindowActivity = DialogXFloatingWindowActivity.getDialogXFloatingWindowActivity();
            if (dialogXFloatingWindowActivity != null && dialogXFloatingWindowActivity.isSameFrom(getTopActivity().hashCode())) {
              dialogXFloatingWindowActivity.showDialogX(weakReference.dialogKey());
              return;
            } 
            intent = new Intent(getContext(), DialogXFloatingWindowActivity.class);
            if (getTopActivity() == null)
              intent.addFlags(268435456); 
            intent.putExtra("dialogXKey", weakReference.dialogKey());
            if (getTopActivity() == null) {
              i = 0;
            } else {
              i = getTopActivity().getWindow().getDecorView().getSystemUiVisibility();
            } 
            intent.putExtra("fromActivityUiStatus", i);
            intent.putExtra("from", getContext().hashCode());
            getContext().startActivity(intent);
            if (Integer.valueOf(Build.VERSION.SDK_INT).intValue() > 5 && getTopActivity() != null)
              getTopActivity().overridePendingTransition(0, 0); 
          } 
        } else {
          dialogFragmentImpl = new DialogFragmentImpl((BaseDialog)weakReference, (View)intent);
          dialogFragmentImpl.show(getSupportFragmentManager(getTopActivity()), "DialogX");
          ((BaseDialog)weakReference).ownDialogFragmentImpl = new WeakReference<>(dialogFragmentImpl);
        } 
      } else {
        WindowUtil.show(getTopActivity(), (View)dialogFragmentImpl, weakReference instanceof NoTouchInterface ^ true);
      } 
    } 
  }
  
  public static void useTextInfo(TextView paramTextView, TextInfo paramTextInfo) {
    if (paramTextInfo == null)
      return; 
    if (paramTextView == null)
      return; 
    if (paramTextInfo.getFontSize() > 0)
      paramTextView.setTextSize(paramTextInfo.getFontSizeComplexUnit(), paramTextInfo.getFontSize()); 
    if (paramTextInfo.getFontColor() != 1)
      paramTextView.setTextColor(paramTextInfo.getFontColor()); 
    if (paramTextInfo.getGravity() != -1)
      paramTextView.setGravity(paramTextInfo.getGravity()); 
    if (paramTextInfo.isShowEllipsis()) {
      paramTextView.setEllipsize(TextUtils.TruncateAt.END);
    } else {
      paramTextView.setEllipsize(null);
    } 
    if (paramTextInfo.getMaxLines() != -1) {
      paramTextView.setMaxLines(paramTextInfo.getMaxLines());
    } else {
      paramTextView.setMaxLines(2147483647);
    } 
    paramTextView.getPaint().setFakeBoldText(paramTextInfo.isBold());
  }
  
  protected void beforeShow() {
    this.preShow = true;
    this.dismissAnimFlag = false;
    if (getTopActivity() == null) {
      init(null);
      if (getTopActivity() == null) {
        error("DialogX 未初始化。\n请检查是否在启动对话框前进行初始化操作，使用以下代码进行初始化：\nDialogX.init(context);\n\n另外建议您前往查看 DialogX 的文档进行使用：https://github.com/kongzue/DialogX");
        return;
      } 
    } 
    if (this.dialogImplMode != DialogX.IMPL_MODE.VIEW && getTopActivity() instanceof LifecycleOwner)
      ((LifecycleOwner)getTopActivity()).getLifecycle().addObserver((LifecycleObserver)new LifecycleEventObserver() {
            final BaseDialog this$0;
            
            public void onStateChanged(LifecycleOwner param1LifecycleOwner, Lifecycle.Event param1Event) {
              if (param1Event == Lifecycle.Event.ON_DESTROY)
                BaseDialog.recycleDialog(BaseDialog.getTopActivity()); 
            }
          }); 
    View view = getTopActivity().getCurrentFocus();
    if (view != null)
      ((InputMethodManager)getTopActivity().getSystemService("input_method")).hideSoftInputFromWindow(view.getWindowToken(), 2); 
  }
  
  protected void bindFloatingActivity(DialogXFloatingWindowActivity paramDialogXFloatingWindowActivity) {
    this.floatingWindowActivity = new WeakReference<>(paramDialogXFloatingWindowActivity);
  }
  
  protected void cleanActivityContext() {
    WeakReference<Activity> weakReference = this.ownActivity;
    if (weakReference != null)
      weakReference.clear(); 
    this.ownActivity = null;
  }
  
  public void cleanDialogList() {
    this.dialogListBuilder = null;
  }
  
  public View createView(int paramInt) {
    if (getApplicationContext() == null) {
      error("DialogX 未初始化。\n请检查是否在启动对话框前进行初始化操作，使用以下代码进行初始化：\nDialogX.init(context);\n\n另外建议您前往查看 DialogX 的文档进行使用：https://github.com/kongzue/DialogX");
      return null;
    } 
    return LayoutInflater.from(getApplicationContext()).inflate(paramInt, null);
  }
  
  public abstract String dialogKey();
  
  public int dip2px(float paramFloat) {
    return (int)(paramFloat * (getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  protected int getColor(int paramInt) {
    if (getApplicationContext() == null) {
      error("DialogX 未初始化。\n请检查是否在启动对话框前进行初始化操作，使用以下代码进行初始化：\nDialogX.init(context);\n\n另外建议您前往查看 DialogX 的文档进行使用：https://github.com/kongzue/DialogX");
      return -16777216;
    } 
    return getResources().getColor(paramInt);
  }
  
  public DialogX.IMPL_MODE getDialogImplMode() {
    return this.dialogImplMode;
  }
  
  public DialogListBuilder getDialogListBuilder() {
    WeakReference<DialogListBuilder> weakReference = this.dialogListBuilder;
    return (weakReference == null) ? null : weakReference.get();
  }
  
  public View getDialogView() {
    WeakReference<View> weakReference = this.dialogView;
    return (weakReference == null) ? null : weakReference.get();
  }
  
  public Lifecycle getLifecycle() {
    return (Lifecycle)this.lifecycle;
  }
  
  public int getMaxWidth() {
    int j = this.maxWidth;
    int i = j;
    if (j == 0)
      i = DialogX.dialogMaxWidth; 
    return i;
  }
  
  public Activity getOwnActivity() {
    Activity activity;
    WeakReference<Activity> weakReference = this.ownActivity;
    if (weakReference == null) {
      weakReference = null;
    } else {
      activity = weakReference.get();
    } 
    return activity;
  }
  
  public Resources getResources() {
    return (getApplicationContext() == null) ? Resources.getSystem() : getApplicationContext().getResources();
  }
  
  protected String getString(int paramInt) {
    if (getApplicationContext() == null) {
      error("DialogX 未初始化。\n请检查是否在启动对话框前进行初始化操作，使用以下代码进行初始化：\nDialogX.init(context);\n\n另外建议您前往查看 DialogX 的文档进行使用：https://github.com/kongzue/DialogX");
      return null;
    } 
    return getResources().getString(paramInt);
  }
  
  public DialogXStyle getStyle() {
    return this.style;
  }
  
  public DialogX.THEME getTheme() {
    return this.theme;
  }
  
  protected void imeShow(EditText paramEditText, boolean paramBoolean) {
    if (getTopActivity() == null)
      return; 
    InputMethodManager inputMethodManager = (InputMethodManager)getTopActivity().getSystemService("input_method");
    if (paramBoolean) {
      inputMethodManager.showSoftInput((View)paramEditText, 0);
    } else {
      inputMethodManager.hideSoftInputFromWindow(paramEditText.getWindowToken(), 0);
    } 
  }
  
  public abstract boolean isCancelable();
  
  public boolean isLightTheme() {
    DialogX.THEME tHEME2 = this.theme;
    DialogX.THEME tHEME1 = DialogX.THEME.AUTO;
    boolean bool2 = true;
    boolean bool1 = true;
    boolean bool3 = true;
    if (tHEME2 == tHEME1) {
      if (getApplicationContext() == null) {
        if (this.theme == DialogX.THEME.LIGHT) {
          bool1 = bool3;
        } else {
          bool1 = false;
        } 
        return bool1;
      } 
      if (((getResources().getConfiguration()).uiMode & 0x30) == 16) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if (this.theme != DialogX.THEME.LIGHT)
      bool1 = false; 
    return bool1;
  }
  
  public boolean isPreShow() {
    return this.preShow;
  }
  
  public boolean isShow() {
    return this.isShow;
  }
  
  protected void onDialogInit() {}
  
  protected void onDialogRefreshUI() {}
  
  protected void onDialogShow() {}
  
  public abstract void restartDialog();
  
  public void setDialogListBuilder(DialogListBuilder paramDialogListBuilder) {
    this.dialogListBuilder = new WeakReference<>(paramDialogListBuilder);
  }
  
  public abstract <D extends BaseDialog> D show();
  
  protected void showText(TextView paramTextView, CharSequence paramCharSequence) {
    if (paramTextView == null)
      return; 
    if (isNull(paramCharSequence)) {
      paramTextView.setVisibility(8);
      paramTextView.setText("");
    } else {
      paramTextView.setVisibility(0);
      paramTextView.setText(paramCharSequence);
    } 
  }
  
  protected abstract void shutdown();
  
  public void tintColor(View paramView, int paramInt) {
    if (paramView == null)
      return; 
    paramView.setBackgroundTintList(ColorStateList.valueOf(paramInt));
  }
  
  public enum BOOLEAN {
    FALSE, TRUE;
    
    private static final BOOLEAN[] $VALUES;
    
    static {
      BOOLEAN bOOLEAN2 = new BOOLEAN("TRUE", 0);
      TRUE = bOOLEAN2;
      BOOLEAN bOOLEAN1 = new BOOLEAN("FALSE", 1);
      FALSE = bOOLEAN1;
      $VALUES = new BOOLEAN[] { bOOLEAN2, bOOLEAN1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\BaseDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */