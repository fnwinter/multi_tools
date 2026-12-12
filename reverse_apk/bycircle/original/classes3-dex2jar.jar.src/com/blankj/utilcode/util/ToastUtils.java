package com.blankj.utilcode.util;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Message;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.app.NotificationManagerCompat;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import com.blankj.utilcode.R;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.Iterator;

public final class ToastUtils {
  private static final int COLOR_DEFAULT = -16777217;
  
  private static final ToastUtils DEFAULT_MAKER = make();
  
  private static final String NOTHING = "toast nothing";
  
  private static final String NULL = "toast null";
  
  private static final String TAG_TOAST = "TAG_TOAST";
  
  private static WeakReference<IToast> sWeakToast;
  
  private boolean isLong = false;
  
  private boolean isNotUseSystemToast = false;
  
  private int mBgColor = -16777217;
  
  private int mBgResource = -1;
  
  private int mGravity = -1;
  
  private Drawable[] mIcons = new Drawable[4];
  
  private String mMode;
  
  private int mTextColor = -16777217;
  
  private int mTextSize = -1;
  
  private int mXOffset = -1;
  
  private int mYOffset = -1;
  
  public static void cancel() {
    UtilsBridge.runOnUiThread(new Runnable() {
          public void run() {
            if (ToastUtils.sWeakToast != null) {
              ToastUtils.IToast iToast = ToastUtils.sWeakToast.get();
              if (iToast != null)
                iToast.cancel(); 
              ToastUtils.access$002(null);
            } 
          }
        });
  }
  
  public static ToastUtils getDefaultMaker() {
    return DEFAULT_MAKER;
  }
  
  private int getDuration() {
    return this.isLong;
  }
  
  private static CharSequence getToastFriendlyText(CharSequence paramCharSequence) {
    CharSequence charSequence;
    if (paramCharSequence == null) {
      charSequence = "toast null";
    } else {
      charSequence = paramCharSequence;
      if (paramCharSequence.length() == 0)
        charSequence = "toast nothing"; 
    } 
    return charSequence;
  }
  
  public static ToastUtils make() {
    return new ToastUtils();
  }
  
  private static IToast newToast(ToastUtils paramToastUtils) {
    return (IToast)((!paramToastUtils.isNotUseSystemToast && NotificationManagerCompat.from((Context)Utils.getApp()).areNotificationsEnabled() && !UtilsBridge.isGrantedDrawOverlays()) ? new SystemToast(paramToastUtils) : (UtilsBridge.isGrantedDrawOverlays() ? new WindowManagerToast(paramToastUtils, 2038) : new ActivityToast(paramToastUtils)));
  }
  
  private static void show(View paramView, int paramInt, ToastUtils paramToastUtils) {
    show(paramView, null, paramInt, paramToastUtils);
  }
  
  private static void show(final View view, final CharSequence text, final int duration, final ToastUtils utils) {
    UtilsBridge.runOnUiThread(new Runnable() {
          final int val$duration;
          
          final CharSequence val$text;
          
          final ToastUtils val$utils;
          
          final View val$view;
          
          public void run() {
            ToastUtils.cancel();
            ToastUtils.IToast iToast = ToastUtils.newToast(utils);
            ToastUtils.access$002(new WeakReference<>(iToast));
            View view = view;
            if (view != null) {
              iToast.setToastView(view);
            } else {
              iToast.setToastView(text);
            } 
            iToast.show(duration);
          }
        });
  }
  
  private static void show(CharSequence paramCharSequence, int paramInt, ToastUtils paramToastUtils) {
    show(null, getToastFriendlyText(paramCharSequence), paramInt, paramToastUtils);
  }
  
  public static void showLong(int paramInt) {
    show(UtilsBridge.getString(paramInt), 1, DEFAULT_MAKER);
  }
  
  public static void showLong(int paramInt, Object... paramVarArgs) {
    show(UtilsBridge.getString(paramInt, paramVarArgs), 1, DEFAULT_MAKER);
  }
  
  public static void showLong(CharSequence paramCharSequence) {
    show(paramCharSequence, 1, DEFAULT_MAKER);
  }
  
  public static void showLong(String paramString, Object... paramVarArgs) {
    show(UtilsBridge.format(paramString, paramVarArgs), 1, DEFAULT_MAKER);
  }
  
  public static void showShort(int paramInt) {
    show(UtilsBridge.getString(paramInt), 0, DEFAULT_MAKER);
  }
  
  public static void showShort(int paramInt, Object... paramVarArgs) {
    show(UtilsBridge.getString(paramInt, paramVarArgs), 0, DEFAULT_MAKER);
  }
  
  public static void showShort(CharSequence paramCharSequence) {
    show(paramCharSequence, 0, DEFAULT_MAKER);
  }
  
  public static void showShort(String paramString, Object... paramVarArgs) {
    show(UtilsBridge.format(paramString, paramVarArgs), 0, DEFAULT_MAKER);
  }
  
  private View tryApplyUtilsToastView(CharSequence paramCharSequence) {
    if (!"dark".equals(this.mMode) && !"light".equals(this.mMode)) {
      Drawable[] arrayOfDrawable = this.mIcons;
      if (arrayOfDrawable[0] == null && arrayOfDrawable[1] == null && arrayOfDrawable[2] == null && arrayOfDrawable[3] == null)
        return null; 
    } 
    View view = UtilsBridge.layoutId2View(R.layout.utils_toast_view);
    TextView textView = (TextView)view.findViewById(16908299);
    if ("dark".equals(this.mMode)) {
      ((GradientDrawable)view.getBackground().mutate()).setColor(Color.parseColor("#BB000000"));
      textView.setTextColor(-1);
    } 
    textView.setText(paramCharSequence);
    if (this.mIcons[0] != null) {
      View view1 = view.findViewById(R.id.utvLeftIconView);
      ViewCompat.setBackground(view1, this.mIcons[0]);
      view1.setVisibility(0);
    } 
    if (this.mIcons[1] != null) {
      View view1 = view.findViewById(R.id.utvTopIconView);
      ViewCompat.setBackground(view1, this.mIcons[1]);
      view1.setVisibility(0);
    } 
    if (this.mIcons[2] != null) {
      View view1 = view.findViewById(R.id.utvRightIconView);
      ViewCompat.setBackground(view1, this.mIcons[2]);
      view1.setVisibility(0);
    } 
    if (this.mIcons[3] != null) {
      View view1 = view.findViewById(R.id.utvBottomIconView);
      ViewCompat.setBackground(view1, this.mIcons[3]);
      view1.setVisibility(0);
    } 
    return view;
  }
  
  public final ToastUtils setBgColor(int paramInt) {
    this.mBgColor = paramInt;
    return this;
  }
  
  public final ToastUtils setBgResource(int paramInt) {
    this.mBgResource = paramInt;
    return this;
  }
  
  public final ToastUtils setBottomIcon(int paramInt) {
    return setBottomIcon(ContextCompat.getDrawable((Context)Utils.getApp(), paramInt));
  }
  
  public final ToastUtils setBottomIcon(Drawable paramDrawable) {
    this.mIcons[3] = paramDrawable;
    return this;
  }
  
  public final ToastUtils setDurationIsLong(boolean paramBoolean) {
    this.isLong = paramBoolean;
    return this;
  }
  
  public final ToastUtils setGravity(int paramInt1, int paramInt2, int paramInt3) {
    this.mGravity = paramInt1;
    this.mXOffset = paramInt2;
    this.mYOffset = paramInt3;
    return this;
  }
  
  public final ToastUtils setLeftIcon(int paramInt) {
    return setLeftIcon(ContextCompat.getDrawable((Context)Utils.getApp(), paramInt));
  }
  
  public final ToastUtils setLeftIcon(Drawable paramDrawable) {
    this.mIcons[0] = paramDrawable;
    return this;
  }
  
  public final ToastUtils setMode(String paramString) {
    this.mMode = paramString;
    return this;
  }
  
  public final ToastUtils setNotUseSystemToast() {
    this.isNotUseSystemToast = true;
    return this;
  }
  
  public final ToastUtils setRightIcon(int paramInt) {
    return setRightIcon(ContextCompat.getDrawable((Context)Utils.getApp(), paramInt));
  }
  
  public final ToastUtils setRightIcon(Drawable paramDrawable) {
    this.mIcons[2] = paramDrawable;
    return this;
  }
  
  public final ToastUtils setTextColor(int paramInt) {
    this.mTextColor = paramInt;
    return this;
  }
  
  public final ToastUtils setTextSize(int paramInt) {
    this.mTextSize = paramInt;
    return this;
  }
  
  public final ToastUtils setTopIcon(int paramInt) {
    return setTopIcon(ContextCompat.getDrawable((Context)Utils.getApp(), paramInt));
  }
  
  public final ToastUtils setTopIcon(Drawable paramDrawable) {
    this.mIcons[1] = paramDrawable;
    return this;
  }
  
  public final void show(int paramInt) {
    show(UtilsBridge.getString(paramInt), getDuration(), this);
  }
  
  public final void show(int paramInt, Object... paramVarArgs) {
    show(UtilsBridge.getString(paramInt, paramVarArgs), getDuration(), this);
  }
  
  public final void show(View paramView) {
    show(paramView, getDuration(), this);
  }
  
  public final void show(CharSequence paramCharSequence) {
    show(paramCharSequence, getDuration(), this);
  }
  
  public final void show(String paramString, Object... paramVarArgs) {
    show(UtilsBridge.format(paramString, paramVarArgs), getDuration(), this);
  }
  
  static abstract class AbsToast implements IToast {
    protected Toast mToast = new Toast((Context)Utils.getApp());
    
    protected ToastUtils mToastUtils;
    
    protected View mToastView;
    
    AbsToast(ToastUtils param1ToastUtils) {
      this.mToastUtils = param1ToastUtils;
      if (param1ToastUtils.mGravity != -1 || this.mToastUtils.mXOffset != -1 || this.mToastUtils.mYOffset != -1)
        this.mToast.setGravity(this.mToastUtils.mGravity, this.mToastUtils.mXOffset, this.mToastUtils.mYOffset); 
    }
    
    private void processRtlIfNeed() {
      if (UtilsBridge.isLayoutRtl())
        setToastView(getToastViewSnapshot(-1)); 
    }
    
    private void setBg(TextView param1TextView) {
      if (this.mToastUtils.mBgResource != -1) {
        this.mToastView.setBackgroundResource(this.mToastUtils.mBgResource);
        param1TextView.setBackgroundColor(0);
      } else if (this.mToastUtils.mBgColor != -16777217) {
        Drawable drawable1 = this.mToastView.getBackground();
        Drawable drawable2 = param1TextView.getBackground();
        if (drawable1 != null && drawable2 != null) {
          drawable1.mutate().setColorFilter((ColorFilter)new PorterDuffColorFilter(this.mToastUtils.mBgColor, PorterDuff.Mode.SRC_IN));
          param1TextView.setBackgroundColor(0);
        } else if (drawable1 != null) {
          drawable1.mutate().setColorFilter((ColorFilter)new PorterDuffColorFilter(this.mToastUtils.mBgColor, PorterDuff.Mode.SRC_IN));
        } else if (drawable2 != null) {
          drawable2.mutate().setColorFilter((ColorFilter)new PorterDuffColorFilter(this.mToastUtils.mBgColor, PorterDuff.Mode.SRC_IN));
        } else {
          this.mToastView.setBackgroundColor(this.mToastUtils.mBgColor);
        } 
      } 
    }
    
    public void cancel() {
      Toast toast = this.mToast;
      if (toast != null)
        toast.cancel(); 
      this.mToast = null;
      this.mToastView = null;
    }
    
    View getToastViewSnapshot(int param1Int) {
      Bitmap bitmap = UtilsBridge.view2Bitmap(this.mToastView);
      ImageView imageView = new ImageView((Context)Utils.getApp());
      imageView.setTag("TAG_TOAST" + param1Int);
      imageView.setImageBitmap(bitmap);
      return (View)imageView;
    }
    
    public void setToastView(View param1View) {
      this.mToastView = param1View;
      this.mToast.setView(param1View);
    }
    
    public void setToastView(CharSequence param1CharSequence) {
      View view = this.mToastUtils.tryApplyUtilsToastView(param1CharSequence);
      if (view != null) {
        setToastView(view);
        processRtlIfNeed();
        return;
      } 
      view = this.mToast.getView();
      this.mToastView = view;
      if (view == null || view.findViewById(16908299) == null)
        setToastView(UtilsBridge.layoutId2View(R.layout.utils_toast_view)); 
      TextView textView = (TextView)this.mToastView.findViewById(16908299);
      textView.setText(param1CharSequence);
      if (this.mToastUtils.mTextColor != -16777217)
        textView.setTextColor(this.mToastUtils.mTextColor); 
      if (this.mToastUtils.mTextSize != -1)
        textView.setTextSize(this.mToastUtils.mTextSize); 
      setBg(textView);
      processRtlIfNeed();
    }
  }
  
  static final class ActivityToast extends AbsToast {
    private static int sShowingIndex;
    
    private ToastUtils.IToast iToast;
    
    private Utils.ActivityLifecycleCallbacks mActivityLifecycleCallbacks;
    
    ActivityToast(ToastUtils param1ToastUtils) {
      super(param1ToastUtils);
    }
    
    private boolean isShowing() {
      boolean bool;
      if (this.mActivityLifecycleCallbacks != null) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private void registerLifecycleCallback() {
      Utils.ActivityLifecycleCallbacks activityLifecycleCallbacks = new Utils.ActivityLifecycleCallbacks() {
          final ToastUtils.ActivityToast this$0;
          
          final int val$index;
          
          public void onActivityCreated(Activity param2Activity) {
            if (ToastUtils.ActivityToast.this.isShowing())
              ToastUtils.ActivityToast.this.showWithActivityView(param2Activity, index, false); 
          }
        };
      this.mActivityLifecycleCallbacks = activityLifecycleCallbacks;
      UtilsBridge.addActivityLifecycleCallbacks(activityLifecycleCallbacks);
    }
    
    private ToastUtils.IToast showSystemToast(int param1Int) {
      ToastUtils.SystemToast systemToast = new ToastUtils.SystemToast(this.mToastUtils);
      systemToast.mToast = this.mToast;
      systemToast.show(param1Int);
      return systemToast;
    }
    
    private void showWithActivityView(Activity param1Activity, int param1Int, boolean param1Boolean) {
      Window window = param1Activity.getWindow();
      if (window != null) {
        ViewGroup viewGroup = (ViewGroup)window.getDecorView();
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
        layoutParams.gravity = this.mToast.getGravity();
        layoutParams.bottomMargin = this.mToast.getYOffset() + UtilsBridge.getNavBarHeight();
        layoutParams.topMargin = this.mToast.getYOffset() + UtilsBridge.getStatusBarHeight();
        layoutParams.leftMargin = this.mToast.getXOffset();
        View view = getToastViewSnapshot(param1Int);
        if (param1Boolean) {
          view.setAlpha(0.0F);
          view.animate().alpha(1.0F).setDuration(200L).start();
        } 
        viewGroup.addView(view, (ViewGroup.LayoutParams)layoutParams);
      } 
    }
    
    private ToastUtils.IToast showWithActivityWindow(Activity param1Activity, int param1Int) {
      ToastUtils.WindowManagerToast windowManagerToast = new ToastUtils.WindowManagerToast(this.mToastUtils, param1Activity.getWindowManager(), 99);
      windowManagerToast.mToastView = getToastViewSnapshot(-1);
      windowManagerToast.mToast = this.mToast;
      windowManagerToast.show(param1Int);
      return windowManagerToast;
    }
    
    private void unregisterLifecycleCallback() {
      UtilsBridge.removeActivityLifecycleCallbacks(this.mActivityLifecycleCallbacks);
      this.mActivityLifecycleCallbacks = null;
    }
    
    public void cancel() {
      // Byte code:
      //   0: aload_0
      //   1: invokespecial isShowing : ()Z
      //   4: ifeq -> 103
      //   7: aload_0
      //   8: invokespecial unregisterLifecycleCallback : ()V
      //   11: invokestatic getActivityList : ()Ljava/util/List;
      //   14: invokeinterface iterator : ()Ljava/util/Iterator;
      //   19: astore_1
      //   20: aload_1
      //   21: invokeinterface hasNext : ()Z
      //   26: ifeq -> 103
      //   29: aload_1
      //   30: invokeinterface next : ()Ljava/lang/Object;
      //   35: checkcast android/app/Activity
      //   38: astore_2
      //   39: aload_2
      //   40: invokestatic isActivityAlive : (Landroid/app/Activity;)Z
      //   43: ifne -> 49
      //   46: goto -> 20
      //   49: aload_2
      //   50: invokevirtual getWindow : ()Landroid/view/Window;
      //   53: astore_2
      //   54: aload_2
      //   55: ifnull -> 20
      //   58: aload_2
      //   59: invokevirtual getDecorView : ()Landroid/view/View;
      //   62: checkcast android/view/ViewGroup
      //   65: astore_3
      //   66: aload_3
      //   67: new java/lang/StringBuilder
      //   70: dup
      //   71: ldc 'TAG_TOAST'
      //   73: invokespecial <init> : (Ljava/lang/String;)V
      //   76: getstatic com/blankj/utilcode/util/ToastUtils$ActivityToast.sShowingIndex : I
      //   79: iconst_1
      //   80: isub
      //   81: invokevirtual append : (I)Ljava/lang/StringBuilder;
      //   84: invokevirtual toString : ()Ljava/lang/String;
      //   87: invokevirtual findViewWithTag : (Ljava/lang/Object;)Landroid/view/View;
      //   90: astore_2
      //   91: aload_2
      //   92: ifnull -> 20
      //   95: aload_3
      //   96: aload_2
      //   97: invokevirtual removeView : (Landroid/view/View;)V
      //   100: goto -> 20
      //   103: aload_0
      //   104: getfield iToast : Lcom/blankj/utilcode/util/ToastUtils$IToast;
      //   107: astore_1
      //   108: aload_1
      //   109: ifnull -> 123
      //   112: aload_1
      //   113: invokeinterface cancel : ()V
      //   118: aload_0
      //   119: aconst_null
      //   120: putfield iToast : Lcom/blankj/utilcode/util/ToastUtils$IToast;
      //   123: aload_0
      //   124: invokespecial cancel : ()V
      //   127: return
      //   128: astore_2
      //   129: goto -> 20
      // Exception table:
      //   from	to	target	type
      //   95	100	128	java/lang/Exception
    }
    
    public void show(int param1Int) {
      if (this.mToast == null)
        return; 
      if (!UtilsBridge.isAppForeground()) {
        this.iToast = showSystemToast(param1Int);
        return;
      } 
      Iterator<Activity> iterator = UtilsBridge.getActivityList().iterator();
      boolean bool = false;
      while (iterator.hasNext()) {
        Activity activity = iterator.next();
        if (!UtilsBridge.isActivityAlive(activity))
          continue; 
        if (!bool) {
          this.iToast = showWithActivityWindow(activity, param1Int);
          bool = true;
          continue;
        } 
        showWithActivityView(activity, sShowingIndex, true);
      } 
      if (bool) {
        long l;
        registerLifecycleCallback();
        Runnable runnable = new Runnable() {
            final ToastUtils.ActivityToast this$0;
            
            public void run() {
              ToastUtils.ActivityToast.this.cancel();
            }
          };
        if (param1Int == 0) {
          l = 2000L;
        } else {
          l = 3500L;
        } 
        UtilsBridge.runOnUiThreadDelayed(runnable, l);
        sShowingIndex++;
      } else {
        this.iToast = showSystemToast(param1Int);
      } 
    }
  }
  
  class null implements Runnable {
    final ToastUtils.ActivityToast this$0;
    
    public void run() {
      this.this$0.cancel();
    }
  }
  
  class null extends Utils.ActivityLifecycleCallbacks {
    final ToastUtils.ActivityToast this$0;
    
    final int val$index;
    
    public void onActivityCreated(Activity param1Activity) {
      if (this.this$0.isShowing())
        this.this$0.showWithActivityView(param1Activity, index, false); 
    }
  }
  
  static interface IToast {
    void cancel();
    
    void setToastView(View param1View);
    
    void setToastView(CharSequence param1CharSequence);
    
    void show(int param1Int);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface MODE {
    public static final String DARK = "dark";
    
    public static final String LIGHT = "light";
  }
  
  static final class SystemToast extends AbsToast {
    SystemToast(ToastUtils param1ToastUtils) {
      super(param1ToastUtils);
    }
    
    public void show(int param1Int) {
      if (this.mToast == null)
        return; 
      this.mToast.setDuration(param1Int);
      this.mToast.show();
    }
    
    static class SafeHandler extends Handler {
      private Handler impl;
      
      SafeHandler(Handler param2Handler) {
        this.impl = param2Handler;
      }
      
      public void dispatchMessage(Message param2Message) {
        try {
          this.impl.dispatchMessage(param2Message);
        } catch (Exception exception) {
          exception.printStackTrace();
        } 
      }
      
      public void handleMessage(Message param2Message) {
        this.impl.handleMessage(param2Message);
      }
    }
  }
  
  static class SafeHandler extends Handler {
    private Handler impl;
    
    SafeHandler(Handler param1Handler) {
      this.impl = param1Handler;
    }
    
    public void dispatchMessage(Message param1Message) {
      try {
        this.impl.dispatchMessage(param1Message);
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
    }
    
    public void handleMessage(Message param1Message) {
      this.impl.handleMessage(param1Message);
    }
  }
  
  public static final class UtilsMaxWidthRelativeLayout extends RelativeLayout {
    private static final int SPACING = UtilsBridge.dp2px(80.0F);
    
    public UtilsMaxWidthRelativeLayout(Context param1Context) {
      super(param1Context);
    }
    
    public UtilsMaxWidthRelativeLayout(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
    }
    
    public UtilsMaxWidthRelativeLayout(Context param1Context, AttributeSet param1AttributeSet, int param1Int) {
      super(param1Context, param1AttributeSet, param1Int);
    }
    
    protected void onMeasure(int param1Int1, int param1Int2) {
      super.onMeasure(View.MeasureSpec.makeMeasureSpec(UtilsBridge.getAppScreenWidth() - SPACING, -2147483648), param1Int2);
    }
  }
  
  static final class WindowManagerToast extends AbsToast {
    private WindowManager.LayoutParams mParams;
    
    private WindowManager mWM;
    
    WindowManagerToast(ToastUtils param1ToastUtils, int param1Int) {
      super(param1ToastUtils);
      this.mParams = new WindowManager.LayoutParams();
      this.mWM = (WindowManager)Utils.getApp().getSystemService("window");
      this.mParams.type = param1Int;
    }
    
    WindowManagerToast(ToastUtils param1ToastUtils, WindowManager param1WindowManager, int param1Int) {
      super(param1ToastUtils);
      WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
      this.mParams = layoutParams;
      this.mWM = param1WindowManager;
      layoutParams.type = param1Int;
    }
    
    public void cancel() {
      try {
        WindowManager windowManager = this.mWM;
        if (windowManager != null) {
          windowManager.removeViewImmediate(this.mToastView);
          this.mWM = null;
        } 
      } catch (Exception exception) {}
      super.cancel();
    }
    
    public void show(int param1Int) {
      long l;
      if (this.mToast == null)
        return; 
      this.mParams.height = -2;
      this.mParams.width = -2;
      this.mParams.format = -3;
      this.mParams.windowAnimations = 16973828;
      this.mParams.setTitle("ToastWithoutNotification");
      this.mParams.flags = 152;
      this.mParams.packageName = Utils.getApp().getPackageName();
      this.mParams.gravity = this.mToast.getGravity();
      if ((this.mParams.gravity & 0x7) == 7)
        this.mParams.horizontalWeight = 1.0F; 
      if ((this.mParams.gravity & 0x70) == 112)
        this.mParams.verticalWeight = 1.0F; 
      this.mParams.x = this.mToast.getXOffset();
      this.mParams.y = this.mToast.getYOffset();
      this.mParams.horizontalMargin = this.mToast.getHorizontalMargin();
      this.mParams.verticalMargin = this.mToast.getVerticalMargin();
      try {
        WindowManager windowManager = this.mWM;
        if (windowManager != null)
          windowManager.addView(this.mToastView, (ViewGroup.LayoutParams)this.mParams); 
      } catch (Exception exception) {}
      Runnable runnable = new Runnable() {
          final ToastUtils.WindowManagerToast this$0;
          
          public void run() {
            ToastUtils.WindowManagerToast.this.cancel();
          }
        };
      if (param1Int == 0) {
        l = 2000L;
      } else {
        l = 3500L;
      } 
      UtilsBridge.runOnUiThreadDelayed(runnable, l);
    }
  }
  
  class null implements Runnable {
    final ToastUtils.WindowManagerToast this$0;
    
    public void run() {
      this.this$0.cancel();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ToastUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */