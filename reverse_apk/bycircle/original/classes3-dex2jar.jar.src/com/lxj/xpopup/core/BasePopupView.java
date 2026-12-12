package com.lxj.xpopup.core;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.EditText;
import android.widget.FrameLayout;
import androidx.core.view.ViewCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import androidx.lifecycle.OnLifecycleEvent;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.animator.BlurAnimator;
import com.lxj.xpopup.animator.EmptyAnimator;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.ScaleAlphaAnimator;
import com.lxj.xpopup.animator.ScrollScaleAnimator;
import com.lxj.xpopup.animator.ShadowBgAnimator;
import com.lxj.xpopup.animator.TranslateAlphaAnimator;
import com.lxj.xpopup.animator.TranslateAnimator;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.enums.PopupStatus;
import com.lxj.xpopup.util.KeyboardUtils;
import com.lxj.xpopup.util.XPopupUtils;
import java.util.ArrayList;
import java.util.List;

public abstract class BasePopupView extends FrameLayout implements LifecycleObserver, LifecycleOwner, ViewCompat.OnUnhandledKeyEventListenerCompat {
  protected BlurAnimator blurAnimator;
  
  public FullScreenDialog dialog;
  
  Runnable dismissWithRunnable;
  
  protected Runnable doAfterDismissTask = new Runnable() {
      final BasePopupView this$0;
      
      public void run() {
        BasePopupView.this.popupStatus = PopupStatus.Dismiss;
        BasePopupView.this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_STOP);
        if (BasePopupView.this.popupInfo == null)
          return; 
        if (BasePopupView.this.popupInfo.autoOpenSoftInput.booleanValue()) {
          BasePopupView basePopupView = BasePopupView.this;
          if (basePopupView instanceof com.lxj.xpopup.impl.PartShadowPopupView)
            KeyboardUtils.hideSoftInput((View)basePopupView); 
        } 
        BasePopupView.this.onDismiss();
        XPopup.longClickPoint = null;
        if (BasePopupView.this.popupInfo.xPopupCallback != null)
          BasePopupView.this.popupInfo.xPopupCallback.onDismiss(BasePopupView.this); 
        if (BasePopupView.this.dismissWithRunnable != null) {
          BasePopupView.this.dismissWithRunnable.run();
          BasePopupView.this.dismissWithRunnable = null;
        } 
        if (BasePopupView.this.popupInfo.isRequestFocus && BasePopupView.this.popupInfo.isViewMode && BasePopupView.this.getWindowDecorView() != null) {
          View view = BasePopupView.this.getWindowDecorView().findViewById(16908290);
          if (view != null) {
            view.setFocusable(true);
            view.setFocusableInTouchMode(true);
          } 
        } 
        BasePopupView.this.detachFromHost();
      }
    };
  
  protected Runnable doAfterShowTask = new Runnable() {
      final BasePopupView this$0;
      
      public void run() {
        BasePopupView.this.popupStatus = PopupStatus.Show;
        BasePopupView.this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_RESUME);
        BasePopupView.this.onShow();
        BasePopupView basePopupView = BasePopupView.this;
        if (basePopupView instanceof com.lxj.xpopup.impl.FullScreenPopupView)
          basePopupView.focusAndProcessBackPress(); 
        if (BasePopupView.this.popupInfo != null && BasePopupView.this.popupInfo.xPopupCallback != null)
          BasePopupView.this.popupInfo.xPopupCallback.onShow(BasePopupView.this); 
        if (BasePopupView.this.getHostWindow() != null && XPopupUtils.getDecorViewInvisibleHeight(BasePopupView.this.getHostWindow()) > 0 && !BasePopupView.this.hasMoveUp)
          XPopupUtils.moveUpToKeyboard(XPopupUtils.getDecorViewInvisibleHeight(BasePopupView.this.getHostWindow()), BasePopupView.this); 
      }
    };
  
  protected Handler handler = new Handler(Looper.getMainLooper());
  
  private boolean hasModifySoftMode = false;
  
  public boolean hasMoveUp = false;
  
  private final Runnable initTask = new Runnable() {
      final BasePopupView this$0;
      
      public void run() {
        if (BasePopupView.this.getHostWindow() == null)
          return; 
        if (BasePopupView.this.popupInfo != null && BasePopupView.this.popupInfo.xPopupCallback != null)
          BasePopupView.this.popupInfo.xPopupCallback.beforeShow(BasePopupView.this); 
        BasePopupView.this.beforeShow();
        BasePopupView.this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_START);
        BasePopupView basePopupView = BasePopupView.this;
        if (!(basePopupView instanceof com.lxj.xpopup.impl.FullScreenPopupView))
          basePopupView.focusAndProcessBackPress(); 
        basePopupView = BasePopupView.this;
        if (!(basePopupView instanceof AttachPopupView) && !(basePopupView instanceof BubbleAttachPopupView) && !(basePopupView instanceof PositionPopupView) && !(basePopupView instanceof com.lxj.xpopup.impl.PartShadowPopupView)) {
          basePopupView.initAnimator();
          BasePopupView.this.doShowAnimation();
          BasePopupView.this.doAfterShow();
        } 
      }
    };
  
  protected boolean isCreated = false;
  
  protected LifecycleRegistry lifecycleRegistry;
  
  protected PopupAnimator popupContentAnimator;
  
  public PopupInfo popupInfo;
  
  public PopupStatus popupStatus = PopupStatus.Dismiss;
  
  private int preSoftMode = -1;
  
  protected ShadowBgAnimator shadowBgAnimator;
  
  private ShowSoftInputTask showSoftInputTask;
  
  private final int touchSlop;
  
  private float x;
  
  private float y;
  
  public BasePopupView(Context paramContext) {
    super(paramContext);
    if (!(paramContext instanceof android.app.Application)) {
      this.lifecycleRegistry = new LifecycleRegistry(this);
      this.touchSlop = ViewConfiguration.get(paramContext).getScaledTouchSlop();
      setId(View.generateViewId());
      View view = LayoutInflater.from(paramContext).inflate(getInnerLayoutId(), (ViewGroup)this, false);
      view.setAlpha(0.0F);
      addView(view);
      return;
    } 
    throw new IllegalArgumentException("XPopup的Context必须是Activity类型！");
  }
  
  private void attachToHost() {
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null) {
      if (popupInfo.hostLifecycle != null) {
        this.popupInfo.hostLifecycle.addObserver(this);
      } else if (getContext() instanceof FragmentActivity) {
        ((FragmentActivity)getContext()).getLifecycle().addObserver(this);
      } 
      doMeasure();
      if (this.popupInfo.isViewMode) {
        ViewGroup viewGroup = (ViewGroup)getActivity().getWindow().getDecorView();
        if (getParent() != null)
          ((ViewGroup)getParent()).removeView((View)this); 
        viewGroup.addView((View)this, getLayoutParams());
      } else {
        if (this.dialog == null)
          this.dialog = (new FullScreenDialog(getContext())).setContent(this); 
        Activity activity = getActivity();
        if (activity != null && !activity.isFinishing() && !this.dialog.isShowing())
          this.dialog.show(); 
      } 
      KeyboardUtils.registerSoftInputChangedListener(getHostWindow(), this, new KeyboardUtils.OnSoftInputChangedListener() {
            final BasePopupView this$0;
            
            public void onSoftInputChanged(int param1Int) {
              BasePopupView.this.onKeyboardHeightChange(param1Int);
              if (BasePopupView.this.popupInfo != null && BasePopupView.this.popupInfo.xPopupCallback != null)
                BasePopupView.this.popupInfo.xPopupCallback.onKeyBoardStateChanged(BasePopupView.this, param1Int); 
              if (param1Int == 0) {
                BasePopupView.this.post(new Runnable() {
                      final BasePopupView.null this$1;
                      
                      public void run() {
                        XPopupUtils.moveDown(BasePopupView.this);
                      }
                    });
                BasePopupView.this.hasMoveUp = false;
              } else {
                BasePopupView basePopupView = BasePopupView.this;
                if (basePopupView instanceof com.lxj.xpopup.impl.PartShadowPopupView && basePopupView.popupStatus == PopupStatus.Showing)
                  return; 
                XPopupUtils.moveUpToKeyboard(param1Int, BasePopupView.this);
                BasePopupView.this.hasMoveUp = true;
              } 
            }
          });
      return;
    } 
    throw new IllegalArgumentException("如果弹窗对象是复用的，则不要设置isDestroyOnDismiss(true)");
  }
  
  private void checkDismissArea(MotionEvent paramMotionEvent) {
    // Byte code:
    //   0: aload_0
    //   1: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   4: getfield notDismissWhenTouchInArea : Ljava/util/ArrayList;
    //   7: astore_2
    //   8: aload_2
    //   9: ifnull -> 68
    //   12: aload_2
    //   13: invokevirtual size : ()I
    //   16: ifle -> 68
    //   19: aload_2
    //   20: invokevirtual iterator : ()Ljava/util/Iterator;
    //   23: astore_3
    //   24: aload_3
    //   25: invokeinterface hasNext : ()Z
    //   30: ifeq -> 61
    //   33: aload_3
    //   34: invokeinterface next : ()Ljava/lang/Object;
    //   39: checkcast android/graphics/Rect
    //   42: astore_2
    //   43: aload_1
    //   44: invokevirtual getX : ()F
    //   47: aload_1
    //   48: invokevirtual getY : ()F
    //   51: aload_2
    //   52: invokestatic isInRect : (FFLandroid/graphics/Rect;)Z
    //   55: ifeq -> 24
    //   58: goto -> 72
    //   61: aload_0
    //   62: invokevirtual dismiss : ()V
    //   65: goto -> 72
    //   68: aload_0
    //   69: invokevirtual dismiss : ()V
    //   72: return
  }
  
  private void detachFromHost() {
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.isViewMode) {
      ViewGroup viewGroup = (ViewGroup)getParent();
      if (viewGroup != null)
        viewGroup.removeView((View)this); 
    } else {
      FullScreenDialog fullScreenDialog = this.dialog;
      if (fullScreenDialog != null)
        fullScreenDialog.dismiss(); 
    } 
  }
  
  protected void addOnUnhandledKeyListener(View paramView) {
    ViewCompat.removeOnUnhandledKeyEventListener(paramView, this);
    ViewCompat.addOnUnhandledKeyEventListener(paramView, this);
  }
  
  protected void applyDarkTheme() {}
  
  protected void applyLightTheme() {}
  
  protected void beforeDismiss() {}
  
  protected void beforeShow() {}
  
  public void delayDismiss(long paramLong) {
    long l = paramLong;
    if (paramLong < 0L)
      l = 0L; 
    this.handler.postDelayed(new Runnable() {
          final BasePopupView this$0;
          
          public void run() {
            BasePopupView.this.dismiss();
          }
        },  l);
  }
  
  public void delayDismissWith(long paramLong, Runnable paramRunnable) {
    this.dismissWithRunnable = paramRunnable;
    delayDismiss(paramLong);
  }
  
  public void destroy() {
    ViewCompat.removeOnUnhandledKeyEventListener((View)this, this);
    if (this.isCreated)
      this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_DESTROY); 
    this.lifecycleRegistry.removeObserver(this);
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null) {
      popupInfo.atView = null;
      this.popupInfo.xPopupCallback = null;
      if (this.popupInfo.hostLifecycle != null) {
        this.popupInfo.hostLifecycle.removeObserver(this);
        this.popupInfo.hostLifecycle = null;
      } 
      if (this.popupInfo.customAnimator != null) {
        if (this.popupInfo.customAnimator.targetView != null) {
          this.popupInfo.customAnimator.targetView.animate().cancel();
          this.popupInfo.customAnimator.targetView = null;
        } 
        this.popupInfo.customAnimator = null;
      } 
      if (this.popupInfo.isViewMode)
        tryRemoveFragments(); 
      this.popupInfo = null;
    } 
    FullScreenDialog fullScreenDialog = this.dialog;
    if (fullScreenDialog != null) {
      if (fullScreenDialog.isShowing())
        this.dialog.dismiss(); 
      this.dialog.contentView = null;
      this.dialog = null;
    } 
    ShadowBgAnimator shadowBgAnimator = this.shadowBgAnimator;
    if (shadowBgAnimator != null && shadowBgAnimator.targetView != null)
      this.shadowBgAnimator.targetView.animate().cancel(); 
    BlurAnimator blurAnimator = this.blurAnimator;
    if (blurAnimator != null && blurAnimator.targetView != null) {
      this.blurAnimator.targetView.animate().cancel();
      if (this.blurAnimator.decorBitmap != null && !this.blurAnimator.decorBitmap.isRecycled()) {
        this.blurAnimator.decorBitmap.recycle();
        this.blurAnimator.decorBitmap = null;
      } 
    } 
  }
  
  public void dismiss() {
    this.handler.removeCallbacks(this.initTask);
    if (this.popupStatus != PopupStatus.Dismissing && this.popupStatus != PopupStatus.Dismiss) {
      this.popupStatus = PopupStatus.Dismissing;
      clearFocus();
      PopupInfo popupInfo = this.popupInfo;
      if (popupInfo != null && popupInfo.xPopupCallback != null)
        this.popupInfo.xPopupCallback.beforeDismiss(this); 
      beforeDismiss();
      this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_PAUSE);
      doDismissAnimation();
      doAfterDismiss();
    } 
  }
  
  public void dismissOrHideSoftInput() {
    if (XPopupUtils.getDecorViewInvisibleHeight(getHostWindow()) == 0) {
      dismiss();
    } else {
      KeyboardUtils.hideSoftInput((View)this);
    } 
  }
  
  public void dismissWith(Runnable paramRunnable) {
    this.dismissWithRunnable = paramRunnable;
    dismiss();
  }
  
  protected void doAfterDismiss() {
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.autoOpenSoftInput.booleanValue() && !(this instanceof com.lxj.xpopup.impl.PartShadowPopupView))
      KeyboardUtils.hideSoftInput((View)this); 
    this.handler.removeCallbacks(this.doAfterDismissTask);
    this.handler.postDelayed(this.doAfterDismissTask, getAnimationDuration());
  }
  
  protected void doAfterShow() {
    this.handler.removeCallbacks(this.doAfterShowTask);
    this.handler.postDelayed(this.doAfterShowTask, getAnimationDuration());
  }
  
  protected void doDismissAnimation() {
    // Byte code:
    //   0: aload_0
    //   1: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   4: astore_1
    //   5: aload_1
    //   6: ifnonnull -> 10
    //   9: return
    //   10: aload_1
    //   11: getfield hasShadowBg : Ljava/lang/Boolean;
    //   14: invokevirtual booleanValue : ()Z
    //   17: ifeq -> 49
    //   20: aload_0
    //   21: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   24: getfield hasBlurBg : Ljava/lang/Boolean;
    //   27: invokevirtual booleanValue : ()Z
    //   30: ifne -> 49
    //   33: aload_0
    //   34: getfield shadowBgAnimator : Lcom/lxj/xpopup/animator/ShadowBgAnimator;
    //   37: astore_1
    //   38: aload_1
    //   39: ifnull -> 49
    //   42: aload_1
    //   43: invokevirtual animateDismiss : ()V
    //   46: goto -> 75
    //   49: aload_0
    //   50: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   53: getfield hasBlurBg : Ljava/lang/Boolean;
    //   56: invokevirtual booleanValue : ()Z
    //   59: ifeq -> 75
    //   62: aload_0
    //   63: getfield blurAnimator : Lcom/lxj/xpopup/animator/BlurAnimator;
    //   66: astore_1
    //   67: aload_1
    //   68: ifnull -> 75
    //   71: aload_1
    //   72: invokevirtual animateDismiss : ()V
    //   75: aload_0
    //   76: getfield popupContentAnimator : Lcom/lxj/xpopup/animator/PopupAnimator;
    //   79: astore_1
    //   80: aload_1
    //   81: ifnull -> 88
    //   84: aload_1
    //   85: invokevirtual animateDismiss : ()V
    //   88: return
  }
  
  protected void doMeasure() {
    boolean bool;
    if (getActivity() == null)
      return; 
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)getLayoutParams();
    View view = getActivityContentView();
    if (marginLayoutParams == null) {
      marginLayoutParams = new ViewGroup.MarginLayoutParams(view.getWidth(), view.getHeight());
    } else {
      marginLayoutParams.width = view.getWidth();
      marginLayoutParams.height = view.getHeight();
    } 
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.isViewMode) {
      bool = view.getLeft();
    } else {
      bool = false;
    } 
    marginLayoutParams.leftMargin = bool;
    marginLayoutParams.topMargin = view.getTop();
    setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams);
  }
  
  protected void doShowAnimation() {
    // Byte code:
    //   0: aload_0
    //   1: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   4: astore_1
    //   5: aload_1
    //   6: ifnonnull -> 10
    //   9: return
    //   10: aload_1
    //   11: getfield hasShadowBg : Ljava/lang/Boolean;
    //   14: invokevirtual booleanValue : ()Z
    //   17: ifeq -> 49
    //   20: aload_0
    //   21: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   24: getfield hasBlurBg : Ljava/lang/Boolean;
    //   27: invokevirtual booleanValue : ()Z
    //   30: ifne -> 49
    //   33: aload_0
    //   34: getfield shadowBgAnimator : Lcom/lxj/xpopup/animator/ShadowBgAnimator;
    //   37: astore_1
    //   38: aload_1
    //   39: ifnull -> 49
    //   42: aload_1
    //   43: invokevirtual animateShow : ()V
    //   46: goto -> 75
    //   49: aload_0
    //   50: getfield popupInfo : Lcom/lxj/xpopup/core/PopupInfo;
    //   53: getfield hasBlurBg : Ljava/lang/Boolean;
    //   56: invokevirtual booleanValue : ()Z
    //   59: ifeq -> 75
    //   62: aload_0
    //   63: getfield blurAnimator : Lcom/lxj/xpopup/animator/BlurAnimator;
    //   66: astore_1
    //   67: aload_1
    //   68: ifnull -> 75
    //   71: aload_1
    //   72: invokevirtual animateShow : ()V
    //   75: aload_0
    //   76: getfield popupContentAnimator : Lcom/lxj/xpopup/animator/PopupAnimator;
    //   79: astore_1
    //   80: aload_1
    //   81: ifnull -> 88
    //   84: aload_1
    //   85: invokevirtual animateShow : ()V
    //   88: return
  }
  
  public void focusAndProcessBackPress() {
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.isRequestFocus) {
      setFocusableInTouchMode(true);
      setFocusable(true);
      if (Build.VERSION.SDK_INT >= 28) {
        addOnUnhandledKeyListener((View)this);
      } else {
        setOnKeyListener(new BackPressListener());
      } 
      ArrayList<EditText> arrayList = new ArrayList();
      XPopupUtils.findAllEditText(arrayList, (ViewGroup)getPopupContentView());
      if (arrayList.size() > 0) {
        this.preSoftMode = (getHostWindow().getAttributes()).softInputMode;
        if (this.popupInfo.isViewMode) {
          getHostWindow().setSoftInputMode(16);
          this.hasModifySoftMode = true;
        } 
        for (byte b = 0; b < arrayList.size(); b++) {
          EditText editText = arrayList.get(b);
          if (Build.VERSION.SDK_INT >= 28) {
            addOnUnhandledKeyListener((View)editText);
          } else if (!XPopupUtils.hasSetKeyListener((View)editText)) {
            editText.setOnKeyListener(new BackPressListener());
          } 
          if (b == 0)
            if (this.popupInfo.autoFocusEditText) {
              editText.setFocusable(true);
              editText.setFocusableInTouchMode(true);
              editText.requestFocus();
              if (this.popupInfo.autoOpenSoftInput.booleanValue())
                showSoftInput((View)editText); 
            } else if (this.popupInfo.autoOpenSoftInput.booleanValue()) {
              showSoftInput((View)this);
            }  
        } 
      } else if (this.popupInfo.autoOpenSoftInput.booleanValue()) {
        showSoftInput((View)this);
      } 
    } 
  }
  
  protected PopupAnimator genAnimatorByPopupType() {
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo == null || popupInfo.popupAnimation == null)
      return null; 
    switch (this.popupInfo.popupAnimation) {
      default:
        return null;
      case null:
        return (PopupAnimator)new EmptyAnimator(getPopupContentView(), getAnimationDuration());
      case null:
      case null:
      case null:
      case null:
      case null:
      case null:
      case null:
      case null:
        return (PopupAnimator)new ScrollScaleAnimator(getPopupContentView(), getAnimationDuration(), this.popupInfo.popupAnimation);
      case null:
      case null:
      case null:
      case null:
        return (PopupAnimator)new TranslateAnimator(getPopupContentView(), getAnimationDuration(), this.popupInfo.popupAnimation);
      case null:
      case null:
      case null:
      case null:
        return (PopupAnimator)new TranslateAlphaAnimator(getPopupContentView(), getAnimationDuration(), this.popupInfo.popupAnimation);
      case null:
      case null:
      case null:
      case null:
      case null:
        break;
    } 
    return (PopupAnimator)new ScaleAlphaAnimator(getPopupContentView(), getAnimationDuration(), this.popupInfo.popupAnimation);
  }
  
  protected Activity getActivity() {
    return XPopupUtils.context2Activity(getContext());
  }
  
  protected int getActivityContentLeft() {
    return 0;
  }
  
  public View getActivityContentView() {
    return ((ViewGroup)getActivity().getWindow().getDecorView()).getChildAt(0);
  }
  
  public int getAnimationDuration() {
    int i;
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo == null)
      return 0; 
    if (popupInfo.popupAnimation == PopupAnimation.NoAnimation)
      return 1; 
    if (this.popupInfo.animationDuration >= 0) {
      i = this.popupInfo.animationDuration;
    } else {
      i = XPopup.getAnimationDuration() + 1;
    } 
    return i;
  }
  
  public Window getHostWindow() {
    Activity activity1;
    Window window1;
    PopupInfo popupInfo = this.popupInfo;
    Activity activity2 = null;
    Window window2 = null;
    if (popupInfo != null && popupInfo.isViewMode) {
      activity2 = getActivity();
      if (activity2 != null)
        window2 = activity2.getWindow(); 
      return window2;
    } 
    FullScreenDialog fullScreenDialog = this.dialog;
    if (fullScreenDialog == null) {
      activity1 = activity2;
    } else {
      window1 = activity1.getWindow();
    } 
    return window1;
  }
  
  protected int getImplLayoutId() {
    return -1;
  }
  
  protected abstract int getInnerLayoutId();
  
  protected List<String> getInternalFragmentNames() {
    return null;
  }
  
  public Lifecycle getLifecycle() {
    return (Lifecycle)this.lifecycleRegistry;
  }
  
  protected int getMaxHeight() {
    int i;
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo == null) {
      i = 0;
    } else {
      i = popupInfo.maxHeight;
    } 
    return i;
  }
  
  protected int getMaxWidth() {
    int i;
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo == null) {
      i = 0;
    } else {
      i = popupInfo.maxWidth;
    } 
    return i;
  }
  
  protected int getNavBarHeight() {
    return XPopupUtils.getNavBarHeight(getHostWindow());
  }
  
  protected PopupAnimator getPopupAnimator() {
    return null;
  }
  
  public View getPopupContentView() {
    return getChildAt(0);
  }
  
  protected int getPopupHeight() {
    int i;
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo == null) {
      i = 0;
    } else {
      i = popupInfo.popupHeight;
    } 
    return i;
  }
  
  public View getPopupImplView() {
    return ((ViewGroup)getPopupContentView()).getChildAt(0);
  }
  
  protected int getPopupWidth() {
    int i;
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo == null) {
      i = 0;
    } else {
      i = popupInfo.popupWidth;
    } 
    return i;
  }
  
  public int getShadowBgColor() {
    int i;
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.shadowBgColor != 0) {
      i = this.popupInfo.shadowBgColor;
    } else {
      i = XPopup.getShadowBgColor();
    } 
    return i;
  }
  
  public int getStatusBarBgColor() {
    int i;
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.statusBarBgColor != 0) {
      i = this.popupInfo.statusBarBgColor;
    } else {
      i = XPopup.getStatusBarBgColor();
    } 
    return i;
  }
  
  protected int getStatusBarHeight() {
    return XPopupUtils.getStatusBarHeight(getHostWindow());
  }
  
  protected View getWindowDecorView() {
    return (View)((getHostWindow() == null) ? null : (ViewGroup)getHostWindow().getDecorView());
  }
  
  protected void init() {
    if (this.shadowBgAnimator == null)
      this.shadowBgAnimator = new ShadowBgAnimator((View)this, getAnimationDuration(), getShadowBgColor()); 
    if (this.popupInfo.hasBlurBg.booleanValue()) {
      BlurAnimator blurAnimator = new BlurAnimator((View)this, getShadowBgColor());
      this.blurAnimator = blurAnimator;
      blurAnimator.hasShadowBg = this.popupInfo.hasShadowBg.booleanValue();
      this.blurAnimator.decorBitmap = XPopupUtils.view2Bitmap(getActivity().getWindow().getDecorView(), getActivityContentView().getHeight(), 5);
    } 
    if (this instanceof AttachPopupView || this instanceof BubbleAttachPopupView || this instanceof com.lxj.xpopup.impl.PartShadowPopupView || this instanceof PositionPopupView) {
      initPopupContent();
    } else if (!this.isCreated) {
      initPopupContent();
    } 
    if (!this.isCreated) {
      this.isCreated = true;
      onCreate();
      this.lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_CREATE);
      if (this.popupInfo.xPopupCallback != null)
        this.popupInfo.xPopupCallback.onCreated(this); 
    } 
    this.handler.post(this.initTask);
  }
  
  protected void initAnimator() {
    getPopupContentView().setAlpha(1.0F);
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.customAnimator != null) {
      PopupAnimator popupAnimator1 = this.popupInfo.customAnimator;
      this.popupContentAnimator = popupAnimator1;
      if (popupAnimator1.targetView == null)
        this.popupContentAnimator.targetView = getPopupContentView(); 
    } else {
      PopupAnimator popupAnimator1 = genAnimatorByPopupType();
      this.popupContentAnimator = popupAnimator1;
      if (popupAnimator1 == null)
        this.popupContentAnimator = getPopupAnimator(); 
    } 
    popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.hasShadowBg.booleanValue())
      this.shadowBgAnimator.initAnimator(); 
    popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.hasBlurBg.booleanValue()) {
      BlurAnimator blurAnimator = this.blurAnimator;
      if (blurAnimator != null)
        blurAnimator.initAnimator(); 
    } 
    PopupAnimator popupAnimator = this.popupContentAnimator;
    if (popupAnimator != null)
      popupAnimator.initAnimator(); 
  }
  
  protected void initPopupContent() {}
  
  public boolean isDismiss() {
    boolean bool;
    if (this.popupStatus == PopupStatus.Dismiss) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isShow() {
    boolean bool;
    if (this.popupStatus != PopupStatus.Dismiss) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public WindowInsets onApplyWindowInsets(WindowInsets paramWindowInsets) {
    getActivityContentView().post(new Runnable() {
          final BasePopupView this$0;
          
          public void run() {
            BasePopupView.this.doMeasure();
          }
        });
    return super.onApplyWindowInsets(paramWindowInsets);
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    init();
  }
  
  protected boolean onBackPressed() {
    return false;
  }
  
  protected void onConfigurationChanged(Configuration paramConfiguration) {
    super.onConfigurationChanged(paramConfiguration);
    getActivityContentView().post(new Runnable() {
          final BasePopupView this$0;
          
          public void run() {
            BasePopupView.this.doMeasure();
          }
        });
  }
  
  protected void onCreate() {}
  
  @OnLifecycleEvent(Lifecycle.Event.ON_DESTROY)
  public void onDestroy() {
    onDetachedFromWindow();
    detachFromHost();
    destroy();
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    if (getWindowDecorView() != null)
      KeyboardUtils.removeLayoutChangeListener(getHostWindow(), this); 
    this.handler.removeCallbacksAndMessages(null);
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null) {
      if (popupInfo.isViewMode && this.hasModifySoftMode) {
        getHostWindow().setSoftInputMode(this.preSoftMode);
        this.hasModifySoftMode = false;
      } 
      if (this.popupInfo.isDestroyOnDismiss)
        destroy(); 
    } 
    popupInfo = this.popupInfo;
    if (popupInfo != null && popupInfo.hostLifecycle != null) {
      this.popupInfo.hostLifecycle.removeObserver(this);
    } else if (getContext() != null && getContext() instanceof FragmentActivity) {
      ((FragmentActivity)getContext()).getLifecycle().removeObserver(this);
    } 
    this.popupStatus = PopupStatus.Dismiss;
    this.showSoftInputTask = null;
    this.hasMoveUp = false;
  }
  
  protected void onDismiss() {}
  
  protected void onKeyboardHeightChange(int paramInt) {}
  
  protected void onShow() {}
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    Rect rect = new Rect();
    getPopupImplView().getGlobalVisibleRect(rect);
    if (!XPopupUtils.isInRect(paramMotionEvent.getX(), paramMotionEvent.getY(), rect)) {
      int i = paramMotionEvent.getAction();
      if (i != 0) {
        if (i != 1)
          if (i != 2) {
            if (i != 3)
              return true; 
          } else {
            PopupInfo popupInfo = this.popupInfo;
            if (popupInfo != null) {
              if (popupInfo.isDismissOnTouchOutside.booleanValue())
                checkDismissArea(paramMotionEvent); 
              if (this.popupInfo.isTouchThrough)
                passTouchThrough(paramMotionEvent); 
            } 
            return true;
          }  
        float f2 = paramMotionEvent.getX();
        float f3 = this.x;
        float f1 = paramMotionEvent.getY();
        float f4 = this.y;
        f1 = (float)Math.sqrt(Math.pow((f2 - f3), 2.0D) + Math.pow((f1 - f4), 2.0D));
        passTouchThrough(paramMotionEvent);
        if (f1 < this.touchSlop) {
          PopupInfo popupInfo = this.popupInfo;
          if (popupInfo != null && popupInfo.isDismissOnTouchOutside.booleanValue())
            checkDismissArea(paramMotionEvent); 
        } 
        this.x = 0.0F;
        this.y = 0.0F;
      } else {
        this.x = paramMotionEvent.getX();
        this.y = paramMotionEvent.getY();
        PopupInfo popupInfo = this.popupInfo;
        if (popupInfo != null && popupInfo.xPopupCallback != null)
          this.popupInfo.xPopupCallback.onClickOutside(this); 
        passTouchThrough(paramMotionEvent);
      } 
    } 
    return true;
  }
  
  public boolean onUnhandledKeyEvent(View paramView, KeyEvent paramKeyEvent) {
    return processKeyEvent(paramKeyEvent.getKeyCode(), paramKeyEvent);
  }
  
  public void passTouchThrough(MotionEvent paramMotionEvent) {
    PopupInfo popupInfo = this.popupInfo;
    if (popupInfo != null && (popupInfo.isClickThrough || this.popupInfo.isTouchThrough))
      if (this.popupInfo.isViewMode) {
        ViewGroup viewGroup = (ViewGroup)getActivity().getWindow().getDecorView();
        for (byte b = 0; b < viewGroup.getChildCount(); b++) {
          View view = viewGroup.getChildAt(b);
          if (!(view instanceof BasePopupView))
            view.dispatchTouchEvent(paramMotionEvent); 
        } 
      } else {
        getActivity().dispatchTouchEvent(paramMotionEvent);
      }  
  }
  
  protected boolean processKeyEvent(int paramInt, KeyEvent paramKeyEvent) {
    if (paramInt == 4 && paramKeyEvent.getAction() == 1 && this.popupInfo != null) {
      if (onBackPressed())
        return true; 
      if (this.popupInfo.isDismissOnBackPressed.booleanValue() && (this.popupInfo.xPopupCallback == null || !this.popupInfo.xPopupCallback.onBackPressed(this)))
        dismissOrHideSoftInput(); 
      return true;
    } 
    return false;
  }
  
  public BasePopupView show() {
    Activity activity = getActivity();
    if (activity == null || activity.isFinishing())
      return this; 
    if (this.popupInfo != null) {
      if (this.popupStatus != PopupStatus.Showing && this.popupStatus != PopupStatus.Dismissing) {
        this.popupStatus = PopupStatus.Showing;
        if (!this.popupInfo.isViewMode) {
          FullScreenDialog fullScreenDialog = this.dialog;
          if (fullScreenDialog != null && fullScreenDialog.isShowing())
            return this; 
        } 
        activity.getWindow().getDecorView().findViewById(16908290).post(new Runnable() {
              final BasePopupView this$0;
              
              public void run() {
                BasePopupView.this.attachToHost();
              }
            });
      } 
      return this;
    } 
    throw new IllegalArgumentException("popupInfo is null, if your popup object is reused, do not set isDestroyOnDismiss(true) !");
  }
  
  protected void showSoftInput(View paramView) {
    if (this.popupInfo != null) {
      ShowSoftInputTask showSoftInputTask = this.showSoftInputTask;
      if (showSoftInputTask == null) {
        this.showSoftInputTask = new ShowSoftInputTask(paramView);
      } else {
        this.handler.removeCallbacks(showSoftInputTask);
      } 
      this.handler.postDelayed(this.showSoftInputTask, 10L);
    } 
  }
  
  public void smartDismiss() {
    this.handler.post(new Runnable() {
          final BasePopupView this$0;
          
          public void run() {
            BasePopupView basePopupView = BasePopupView.this;
            basePopupView.delayDismiss((basePopupView.getAnimationDuration() + 50));
          }
        });
  }
  
  public void toggle() {
    if (isShow()) {
      dismiss();
    } else {
      show();
    } 
  }
  
  protected void tryRemoveFragments() {
    if (getContext() instanceof FragmentActivity) {
      FragmentManager fragmentManager = ((FragmentActivity)getContext()).getSupportFragmentManager();
      List<Fragment> list = fragmentManager.getFragments();
      List<String> list1 = getInternalFragmentNames();
      if (list != null && list.size() > 0 && list1 != null)
        for (byte b = 0; b < list.size(); b++) {
          if (list1.contains(((Fragment)list.get(b)).getClass().getSimpleName()))
            fragmentManager.beginTransaction().remove(list.get(b)).commitAllowingStateLoss(); 
        }  
    } 
  }
  
  class BackPressListener implements View.OnKeyListener {
    final BasePopupView this$0;
    
    public boolean onKey(View param1View, int param1Int, KeyEvent param1KeyEvent) {
      return BasePopupView.this.processKeyEvent(param1Int, param1KeyEvent);
    }
  }
  
  static class ShowSoftInputTask implements Runnable {
    View focusView;
    
    public ShowSoftInputTask(View param1View) {
      this.focusView = param1View;
    }
    
    public void run() {
      View view = this.focusView;
      if (view != null)
        KeyboardUtils.showSoftInput(view); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\BasePopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */