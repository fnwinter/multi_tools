package com.kongzue.dialogx.dialogs;

import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.Outline;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.DecelerateInterpolator;
import android.widget.RelativeLayout;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleRegistry;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogConvertViewInterface;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.DialogXAnimInterface;
import com.kongzue.dialogx.interfaces.DialogXStyle;
import com.kongzue.dialogx.interfaces.OnBackPressedListener;
import com.kongzue.dialogx.interfaces.OnBackgroundMaskClickListener;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.kongzue.dialogx.interfaces.OnSafeInsetsChangeListener;
import com.kongzue.dialogx.interfaces.ScrollController;
import com.kongzue.dialogx.util.FullScreenDialogTouchEventInterceptor;
import com.kongzue.dialogx.util.ObjectRunnable;
import com.kongzue.dialogx.util.views.ActivityScreenShotImageView;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;

public class FullScreenDialog extends BaseDialog {
  public static BaseDialog.BOOLEAN overrideCancelable;
  
  public static int overrideEnterDuration = -1;
  
  public static int overrideExitDuration = -1;
  
  protected boolean allowInterceptTouch = true;
  
  protected float backgroundRadius = -1.0F;
  
  protected DialogImpl dialogImpl;
  
  protected DialogLifecycleCallback<FullScreenDialog> dialogLifecycleCallback;
  
  private View dialogView;
  
  protected DialogXAnimInterface<FullScreenDialog> dialogXAnimImpl;
  
  protected boolean hideWithExitAnim;
  
  protected boolean hideZoomBackground;
  
  private boolean isHide;
  
  protected FullScreenDialog me = this;
  
  protected OnBackPressedListener<FullScreenDialog> onBackPressedListener;
  
  protected OnBackgroundMaskClickListener<FullScreenDialog> onBackgroundMaskClickListener;
  
  protected OnBindView<FullScreenDialog> onBindView;
  
  protected BaseDialog.BOOLEAN privateCancelable;
  
  protected FullScreenDialog() {}
  
  public FullScreenDialog(OnBindView<FullScreenDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
  }
  
  public static FullScreenDialog build() {
    return new FullScreenDialog();
  }
  
  public static FullScreenDialog build(OnBindView<FullScreenDialog> paramOnBindView) {
    return new FullScreenDialog(paramOnBindView);
  }
  
  public static FullScreenDialog show(OnBindView<FullScreenDialog> paramOnBindView) {
    FullScreenDialog fullScreenDialog = new FullScreenDialog(paramOnBindView);
    fullScreenDialog.show();
    return fullScreenDialog;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void dismiss() {
    runOnMain(new Runnable() {
          final FullScreenDialog this$0;
          
          public void run() {
            if (FullScreenDialog.this.dialogImpl == null)
              return; 
            FullScreenDialog.this.dialogImpl.doDismiss(null);
          }
        });
  }
  
  public int getBackgroundColor() {
    return this.backgroundColor;
  }
  
  public View getCustomView() {
    OnBindView<FullScreenDialog> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogLifecycleCallback<FullScreenDialog> getDialogLifecycleCallback() {
    DialogLifecycleCallback<FullScreenDialog> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<FullScreenDialog> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<FullScreenDialog>() {
          final FullScreenDialog this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public DialogXAnimInterface<FullScreenDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public OnBackPressedListener<FullScreenDialog> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<FullScreenDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
  }
  
  public void hide() {
    this.isHide = true;
    this.hideWithExitAnim = false;
    if (getDialogView() != null)
      getDialogView().setVisibility(8); 
  }
  
  public void hideWithExitAnim() {
    this.hideWithExitAnim = true;
    this.isHide = true;
    if (getDialogImpl() != null)
      getDialogImpl().getDialogXAnimImpl().doExitAnim(this.me, new ObjectRunnable<Float>() {
            final FullScreenDialog this$0;
            
            public void run(Float param1Float) {
              (FullScreenDialog.this.getDialogImpl()).boxRoot.setBkgAlpha(param1Float.floatValue());
              if (param1Float.floatValue() == 0.0F && FullScreenDialog.this.getDialogView() != null)
                FullScreenDialog.this.getDialogView().setVisibility(8); 
            }
          }); 
  }
  
  public boolean isAllowInterceptTouch() {
    return this.allowInterceptTouch;
  }
  
  public boolean isCancelable() {
    BaseDialog.BOOLEAN bOOLEAN = this.privateCancelable;
    boolean bool2 = true;
    boolean bool1 = true;
    if (bOOLEAN != null) {
      if (bOOLEAN != BaseDialog.BOOLEAN.TRUE)
        bool1 = false; 
      return bool1;
    } 
    bOOLEAN = overrideCancelable;
    if (bOOLEAN != null) {
      if (bOOLEAN == BaseDialog.BOOLEAN.TRUE) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    return this.cancelable;
  }
  
  public boolean isHideZoomBackground() {
    return this.hideZoomBackground;
  }
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final FullScreenDialog this$0;
          
          public void run() {
            if (FullScreenDialog.this.dialogImpl != null)
              FullScreenDialog.this.dialogImpl.refreshView(); 
          }
        });
  }
  
  public FullScreenDialog removeCustomView() {
    this.onBindView.clean();
    refreshUI();
    return this;
  }
  
  public void restartDialog() {
    int i;
    View view = this.dialogView;
    if (view != null) {
      dismiss(view);
      this.isShow = false;
    } 
    if ((getDialogImpl()).boxCustom != null)
      (getDialogImpl()).boxCustom.removeAllViews(); 
    this.enterAnimDuration = 0L;
    if (isLightTheme()) {
      i = R.layout.layout_dialogx_fullscreen;
    } else {
      i = R.layout.layout_dialogx_fullscreen_dark;
    } 
    this.dialogView = createView(i);
    this.dialogImpl = new DialogImpl(this.dialogView);
    view = this.dialogView;
    if (view != null)
      view.setTag(this.me); 
    show(this.dialogView);
  }
  
  public FullScreenDialog setAllowInterceptTouch(boolean paramBoolean) {
    this.allowInterceptTouch = paramBoolean;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setCancelable(boolean paramBoolean) {
    BaseDialog.BOOLEAN bOOLEAN;
    if (paramBoolean) {
      bOOLEAN = BaseDialog.BOOLEAN.TRUE;
    } else {
      bOOLEAN = BaseDialog.BOOLEAN.FALSE;
    } 
    this.privateCancelable = bOOLEAN;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setCustomView(OnBindView<FullScreenDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public FullScreenDialog setDialogLifecycleCallback(DialogLifecycleCallback<FullScreenDialog> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public FullScreenDialog setDialogXAnimImpl(DialogXAnimInterface<FullScreenDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public FullScreenDialog setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public FullScreenDialog setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public FullScreenDialog setHideZoomBackground(boolean paramBoolean) {
    this.hideZoomBackground = paramBoolean;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setOnBackPressedListener(OnBackPressedListener<FullScreenDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<FullScreenDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public FullScreenDialog setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public FullScreenDialog setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public FullScreenDialog setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public FullScreenDialog show() {
    if (this.isHide && getDialogView() != null && this.isShow) {
      if (this.hideWithExitAnim && getDialogImpl() != null) {
        getDialogView().setVisibility(0);
        getDialogImpl().getDialogXAnimImpl().doShowAnim(this.me, null);
      } else {
        getDialogView().setVisibility(0);
      } 
      return this;
    } 
    beforeShow();
    if (getDialogView() == null) {
      int i;
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_fullscreen;
      } else {
        i = R.layout.layout_dialogx_fullscreen_dark;
      } 
      this.dialogView = createView(i);
      this.dialogImpl = new DialogImpl(this.dialogView);
      View view = this.dialogView;
      if (view != null)
        view.setTag(this.me); 
    } 
    show(this.dialogView);
    return this;
  }
  
  public void show(Activity paramActivity) {
    beforeShow();
    if (getDialogView() == null) {
      int i;
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_fullscreen;
      } else {
        i = R.layout.layout_dialogx_fullscreen_dark;
      } 
      this.dialogView = createView(i);
      this.dialogImpl = new DialogImpl(this.dialogView);
      View view = this.dialogView;
      if (view != null)
        view.setTag(this.me); 
    } 
    show(paramActivity, this.dialogView);
  }
  
  protected void shutdown() {
    dismiss();
  }
  
  public class DialogImpl implements DialogConvertViewInterface {
    public MaxRelativeLayout bkg;
    
    public float bkgEnterAimY = -1.0F;
    
    public RelativeLayout boxBkg;
    
    public RelativeLayout boxCustom;
    
    public DialogXBaseRelativeLayout boxRoot;
    
    private long enterAnimDurationTemp = 300L;
    
    private FullScreenDialogTouchEventInterceptor fullScreenDialogTouchEventInterceptor;
    
    public ActivityScreenShotImageView imgZoomActivity;
    
    public ScrollController scrollView;
    
    final FullScreenDialog this$0;
    
    public DialogImpl(View param1View) {
      if (param1View == null)
        return; 
      this.imgZoomActivity = (ActivityScreenShotImageView)param1View.findViewById(R.id.img_zoom_activity);
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.boxBkg = (RelativeLayout)param1View.findViewById(R.id.box_bkg);
      this.bkg = (MaxRelativeLayout)param1View.findViewById(R.id.bkg);
      this.boxCustom = (RelativeLayout)param1View.findViewById(R.id.box_custom);
      if (FullScreenDialog.this.hideZoomBackground) {
        FullScreenDialog.this.dialogView.setBackgroundResource(R.color.black20);
        this.imgZoomActivity.setVisibility(8);
      } else {
        FullScreenDialog.this.dialogView.setBackgroundResource(R.color.black);
        this.imgZoomActivity.setVisibility(0);
      } 
      init();
      FullScreenDialog.this.dialogImpl = this;
      refreshView();
    }
    
    private void showEnterAnim(int param1Int) {
      float f = this.boxRoot.getSafeHeight() - param1Int;
      this.bkgEnterAimY = f;
      if (f < 0.0F)
        this.bkgEnterAimY = 0.0F; 
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this.bkg, "y", new float[] { this.boxRoot.getHeight(), this.bkgEnterAimY });
      objectAnimator.setDuration(this.enterAnimDurationTemp);
      objectAnimator.setInterpolator((TimeInterpolator)new DecelerateInterpolator());
      objectAnimator.start();
      this.bkg.setVisibility(0);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.setDuration(this.enterAnimDurationTemp);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final FullScreenDialog.DialogImpl this$1;
            
            public void onAnimationUpdate(ValueAnimator param2ValueAnimator) {
              float f = ((Float)param2ValueAnimator.getAnimatedValue()).floatValue();
              FullScreenDialog.DialogImpl.this.boxRoot.setBkgAlpha(f);
            }
          });
      valueAnimator.start();
    }
    
    public void doDismiss(View param1View) {
      if (param1View != null)
        param1View.setEnabled(false); 
      if (BaseDialog.getTopActivity() == null)
        return; 
      if (!FullScreenDialog.this.dismissAnimFlag) {
        FullScreenDialog.access$1702(FullScreenDialog.this, true);
        getDialogXAnimImpl().doExitAnim(FullScreenDialog.this.me, new ObjectRunnable<Float>() {
              final FullScreenDialog.DialogImpl this$1;
              
              public void run(Float param2Float) {
                if (FullScreenDialog.DialogImpl.this.boxRoot != null)
                  FullScreenDialog.DialogImpl.this.boxRoot.setBkgAlpha(param2Float.floatValue()); 
                if (param2Float.floatValue() == 0.0F) {
                  if (FullScreenDialog.DialogImpl.this.boxRoot != null)
                    FullScreenDialog.DialogImpl.this.boxRoot.setVisibility(8); 
                  FullScreenDialog.dismiss(FullScreenDialog.this.dialogView);
                } 
              }
            });
      } 
    }
    
    protected DialogXAnimInterface<FullScreenDialog> getDialogXAnimImpl() {
      if (FullScreenDialog.this.dialogXAnimImpl == null)
        FullScreenDialog.this.dialogXAnimImpl = new DialogXAnimInterface<FullScreenDialog>() {
            final FullScreenDialog.DialogImpl this$1;
            
            private boolean isMatchParentHeightCustomView() {
              OnBindView<FullScreenDialog> onBindView = FullScreenDialog.this.onBindView;
              boolean bool2 = false;
              boolean bool1 = bool2;
              if (onBindView != null) {
                bool1 = bool2;
                if (FullScreenDialog.this.onBindView.getCustomView() != null) {
                  ViewGroup.LayoutParams layoutParams = FullScreenDialog.this.onBindView.getCustomView().getLayoutParams();
                  bool1 = bool2;
                  if (layoutParams != null) {
                    bool1 = bool2;
                    if (layoutParams.height == -1)
                      bool1 = true; 
                  } 
                } 
              } 
              return bool1;
            }
            
            public void doExitAnim(FullScreenDialog param2FullScreenDialog, final ObjectRunnable<Float> animProgress) {
              long l;
              if (FullScreenDialog.overrideExitDuration >= 0) {
                l = FullScreenDialog.overrideExitDuration;
              } else {
                l = 300L;
              } 
              if (FullScreenDialog.this.exitAnimDuration >= 0L)
                l = FullScreenDialog.this.exitAnimDuration; 
              ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(FullScreenDialog.DialogImpl.this.bkg, "y", new float[] { this.this$1.bkg.getY(), this.this$1.boxBkg.getHeight() });
              objectAnimator.setDuration(l);
              objectAnimator.start();
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
              valueAnimator.setDuration(l);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final FullScreenDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
            
            public void doShowAnim(FullScreenDialog param2FullScreenDialog, ObjectRunnable<Float> param2ObjectRunnable) {
              int i = FullScreenDialog.DialogImpl.this.boxCustom.getHeight();
              if (i == 0 || isMatchParentHeightCustomView()) {
                FullScreenDialog.DialogImpl dialogImpl = FullScreenDialog.DialogImpl.this;
                dialogImpl.showEnterAnim((int)dialogImpl.boxRoot.getSafeHeight());
                return;
              } 
              FullScreenDialog.DialogImpl.this.showEnterAnim(i);
            }
          }; 
      return FullScreenDialog.this.dialogXAnimImpl;
    }
    
    public void init() {
      this.boxRoot.setParentDialog(FullScreenDialog.this.me);
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final FullScreenDialog.DialogImpl this$1;
            
            public void onDismiss() {
              FullScreenDialog.access$502(FullScreenDialog.this, false);
              FullScreenDialog.this.getDialogLifecycleCallback().onDismiss(FullScreenDialog.this.me);
              FullScreenDialog.DialogImpl.access$602(FullScreenDialog.DialogImpl.this, null);
              FullScreenDialog.this.dialogImpl = null;
              FullScreenDialog.this.dialogLifecycleCallback = null;
              FullScreenDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              FullScreenDialog.access$102(FullScreenDialog.this, true);
              FullScreenDialog.access$202(FullScreenDialog.this, false);
              FullScreenDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              FullScreenDialog.this.onDialogShow();
              FullScreenDialog.this.getDialogLifecycleCallback().onShow(FullScreenDialog.this.me);
            }
          });
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final FullScreenDialog.DialogImpl this$1;
            
            public boolean onBackPressed() {
              if (FullScreenDialog.this.onBackPressedListener != null) {
                if (FullScreenDialog.this.onBackPressedListener.onBackPressed(FullScreenDialog.this.me))
                  FullScreenDialog.this.dismiss(); 
              } else if (FullScreenDialog.this.isCancelable()) {
                FullScreenDialog.this.dismiss();
              } 
              return true;
            }
          });
      this.fullScreenDialogTouchEventInterceptor = new FullScreenDialogTouchEventInterceptor(FullScreenDialog.this.me, FullScreenDialog.this.dialogImpl);
      this.enterAnimDurationTemp = 300L;
      if (FullScreenDialog.overrideEnterDuration >= 0)
        this.enterAnimDurationTemp = FullScreenDialog.overrideEnterDuration; 
      if (FullScreenDialog.this.enterAnimDuration >= 0L)
        this.enterAnimDurationTemp = FullScreenDialog.this.enterAnimDuration; 
      this.boxRoot.setBkgAlpha(0.0F);
      this.bkg.setY(this.boxRoot.getHeight());
      this.boxRoot.post(new Runnable() {
            final FullScreenDialog.DialogImpl this$1;
            
            public void run() {
              FullScreenDialog.DialogImpl.this.getDialogXAnimImpl().doShowAnim(FullScreenDialog.this.me, null);
              FullScreenDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
            }
          });
      this.boxRoot.setOnSafeInsetsChangeListener(new OnSafeInsetsChangeListener() {
            final FullScreenDialog.DialogImpl this$1;
            
            public void onChange(Rect param2Rect) {
              if (param2Rect.bottom > FullScreenDialog.this.dip2px(100.0F)) {
                ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(FullScreenDialog.DialogImpl.this.bkg, "y", new float[] { this.this$1.bkg.getY(), 0.0F });
                objectAnimator.setDuration(FullScreenDialog.DialogImpl.this.enterAnimDurationTemp);
                objectAnimator.start();
              } 
            }
          });
      this.bkg.setOnYChanged(new MaxRelativeLayout.OnYChanged() {
            final FullScreenDialog.DialogImpl this$1;
            
            public void y(float param2Float) {
              float f2 = FullScreenDialog.DialogImpl.this.boxRoot.getHeight();
              float f1 = 1.0F;
              f2 = 1.0F - (f2 - param2Float) * 2.0E-5F;
              if (f2 <= 1.0F)
                f1 = f2; 
              if (!FullScreenDialog.this.hideZoomBackground) {
                FullScreenDialog.DialogImpl.this.imgZoomActivity.setScaleX(f1);
                FullScreenDialog.DialogImpl.this.imgZoomActivity.setScaleY(f1);
                FullScreenDialog.DialogImpl.this.imgZoomActivity.setRadius(FullScreenDialog.this.dip2px(15.0F) * (FullScreenDialog.DialogImpl.this.boxRoot.getHeight() - param2Float) / FullScreenDialog.DialogImpl.this.boxRoot.getHeight());
              } 
            }
          });
      FullScreenDialog.this.onDialogInit();
    }
    
    public void preDismiss() {
      if (FullScreenDialog.this.isCancelable()) {
        doDismiss((View)this.boxRoot);
      } else {
        long l;
        if (FullScreenDialog.overrideExitDuration >= 0) {
          l = FullScreenDialog.overrideExitDuration;
        } else {
          l = 300L;
        } 
        if (FullScreenDialog.this.exitAnimDuration >= 0L)
          l = FullScreenDialog.this.exitAnimDuration; 
        MaxRelativeLayout maxRelativeLayout = this.bkg;
        ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(maxRelativeLayout, "y", new float[] { maxRelativeLayout.getY(), this.bkgEnterAimY });
        objectAnimator.setDuration(l);
        objectAnimator.start();
      } 
    }
    
    public void refreshView() {
      if (this.boxRoot != null && BaseDialog.getTopActivity() != null) {
        if (FullScreenDialog.this.backgroundColor != -1) {
          FullScreenDialog fullScreenDialog = FullScreenDialog.this;
          fullScreenDialog.tintColor((View)this.bkg, fullScreenDialog.backgroundColor);
        } 
        this.bkg.setMaxWidth(FullScreenDialog.this.getMaxWidth());
        if (FullScreenDialog.this.isCancelable()) {
          this.boxRoot.setOnClickListener(new View.OnClickListener() {
                final FullScreenDialog.DialogImpl this$1;
                
                public void onClick(View param2View) {
                  if (FullScreenDialog.this.onBackgroundMaskClickListener == null || !FullScreenDialog.this.onBackgroundMaskClickListener.onClick(FullScreenDialog.this.me, param2View))
                    FullScreenDialog.DialogImpl.this.doDismiss(param2View); 
                }
              });
        } else {
          this.boxRoot.setOnClickListener(null);
        } 
        if (FullScreenDialog.this.backgroundRadius > -1.0F) {
          GradientDrawable gradientDrawable = (GradientDrawable)this.bkg.getBackground();
          if (gradientDrawable != null)
            gradientDrawable.setCornerRadii(new float[] { this.this$0.backgroundRadius, this.this$0.backgroundRadius, this.this$0.backgroundRadius, this.this$0.backgroundRadius, 0.0F, 0.0F, 0.0F, 0.0F }); 
          this.bkg.setOutlineProvider(new ViewOutlineProvider() {
                final FullScreenDialog.DialogImpl this$1;
                
                public void getOutline(View param2View, Outline param2Outline) {
                  param2Outline.setRoundRect(0, 0, param2View.getWidth(), (int)(param2View.getHeight() + FullScreenDialog.this.backgroundRadius), FullScreenDialog.this.backgroundRadius);
                }
              });
          this.bkg.setClipToOutline(true);
        } 
        if (FullScreenDialog.this.onBindView != null) {
          FullScreenDialog.this.onBindView.bindParent((ViewGroup)this.boxCustom, FullScreenDialog.this.me);
          if (FullScreenDialog.this.onBindView.getCustomView() instanceof ScrollController) {
            this.scrollView = (ScrollController)FullScreenDialog.this.onBindView.getCustomView();
          } else {
            View view = FullScreenDialog.this.onBindView.getCustomView().findViewWithTag("ScrollController");
            if (view instanceof ScrollController)
              this.scrollView = (ScrollController)view; 
          } 
        } 
        if (FullScreenDialog.this.hideZoomBackground) {
          FullScreenDialog.this.dialogView.setBackgroundResource(R.color.black20);
          this.imgZoomActivity.setVisibility(8);
        } else {
          FullScreenDialog.this.dialogView.setBackgroundResource(R.color.black);
          this.imgZoomActivity.setVisibility(0);
        } 
        this.fullScreenDialogTouchEventInterceptor.refresh(FullScreenDialog.this.me, this);
        FullScreenDialog.this.onDialogRefreshUI();
      } 
    }
    
    public DialogImpl setScrollView(ScrollController param1ScrollController) {
      this.scrollView = param1ScrollController;
      return this;
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final FullScreenDialog.DialogImpl this$1;
    
    public void onDismiss() {
      FullScreenDialog.access$502(FullScreenDialog.this, false);
      FullScreenDialog.this.getDialogLifecycleCallback().onDismiss(FullScreenDialog.this.me);
      FullScreenDialog.DialogImpl.access$602(this.this$1, null);
      FullScreenDialog.this.dialogImpl = null;
      FullScreenDialog.this.dialogLifecycleCallback = null;
      FullScreenDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      FullScreenDialog.access$102(FullScreenDialog.this, true);
      FullScreenDialog.access$202(FullScreenDialog.this, false);
      FullScreenDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      FullScreenDialog.this.onDialogShow();
      FullScreenDialog.this.getDialogLifecycleCallback().onShow(FullScreenDialog.this.me);
    }
  }
  
  class null extends DialogXAnimInterface<FullScreenDialog> {
    final FullScreenDialog.DialogImpl this$1;
    
    private boolean isMatchParentHeightCustomView() {
      OnBindView<FullScreenDialog> onBindView = FullScreenDialog.this.onBindView;
      boolean bool2 = false;
      boolean bool1 = bool2;
      if (onBindView != null) {
        bool1 = bool2;
        if (FullScreenDialog.this.onBindView.getCustomView() != null) {
          ViewGroup.LayoutParams layoutParams = FullScreenDialog.this.onBindView.getCustomView().getLayoutParams();
          bool1 = bool2;
          if (layoutParams != null) {
            bool1 = bool2;
            if (layoutParams.height == -1)
              bool1 = true; 
          } 
        } 
      } 
      return bool1;
    }
    
    public void doExitAnim(FullScreenDialog param1FullScreenDialog, final ObjectRunnable<Float> animProgress) {
      long l;
      if (FullScreenDialog.overrideExitDuration >= 0) {
        l = FullScreenDialog.overrideExitDuration;
      } else {
        l = 300L;
      } 
      if (FullScreenDialog.this.exitAnimDuration >= 0L)
        l = FullScreenDialog.this.exitAnimDuration; 
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this.this$1.bkg, "y", new float[] { this.this$1.bkg.getY(), this.this$1.boxBkg.getHeight() });
      objectAnimator.setDuration(l);
      objectAnimator.start();
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
      valueAnimator.setDuration(l);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final FullScreenDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
    
    public void doShowAnim(FullScreenDialog param1FullScreenDialog, ObjectRunnable<Float> param1ObjectRunnable) {
      int i = this.this$1.boxCustom.getHeight();
      if (i == 0 || isMatchParentHeightCustomView()) {
        FullScreenDialog.DialogImpl dialogImpl = this.this$1;
        dialogImpl.showEnterAnim((int)dialogImpl.boxRoot.getSafeHeight());
        return;
      } 
      this.this$1.showEnterAnim(i);
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final FullScreenDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final FullScreenDialog.DialogImpl this$1;
    
    public boolean onBackPressed() {
      if (FullScreenDialog.this.onBackPressedListener != null) {
        if (FullScreenDialog.this.onBackPressedListener.onBackPressed(FullScreenDialog.this.me))
          FullScreenDialog.this.dismiss(); 
      } else if (FullScreenDialog.this.isCancelable()) {
        FullScreenDialog.this.dismiss();
      } 
      return true;
    }
  }
  
  class null implements Runnable {
    final FullScreenDialog.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doShowAnim(FullScreenDialog.this.me, null);
      FullScreenDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements OnSafeInsetsChangeListener {
    final FullScreenDialog.DialogImpl this$1;
    
    public void onChange(Rect param1Rect) {
      if (param1Rect.bottom > FullScreenDialog.this.dip2px(100.0F)) {
        ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this.this$1.bkg, "y", new float[] { this.this$1.bkg.getY(), 0.0F });
        objectAnimator.setDuration(this.this$1.enterAnimDurationTemp);
        objectAnimator.start();
      } 
    }
  }
  
  class null implements MaxRelativeLayout.OnYChanged {
    final FullScreenDialog.DialogImpl this$1;
    
    public void y(float param1Float) {
      float f2 = this.this$1.boxRoot.getHeight();
      float f1 = 1.0F;
      f2 = 1.0F - (f2 - param1Float) * 2.0E-5F;
      if (f2 <= 1.0F)
        f1 = f2; 
      if (!FullScreenDialog.this.hideZoomBackground) {
        this.this$1.imgZoomActivity.setScaleX(f1);
        this.this$1.imgZoomActivity.setScaleY(f1);
        this.this$1.imgZoomActivity.setRadius(FullScreenDialog.this.dip2px(15.0F) * (this.this$1.boxRoot.getHeight() - param1Float) / this.this$1.boxRoot.getHeight());
      } 
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final FullScreenDialog.DialogImpl this$1;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      float f = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
      this.this$1.boxRoot.setBkgAlpha(f);
    }
  }
  
  class null implements View.OnClickListener {
    final FullScreenDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (FullScreenDialog.this.onBackgroundMaskClickListener == null || !FullScreenDialog.this.onBackgroundMaskClickListener.onClick(FullScreenDialog.this.me, param1View))
        this.this$1.doDismiss(param1View); 
    }
  }
  
  class null extends ViewOutlineProvider {
    final FullScreenDialog.DialogImpl this$1;
    
    public void getOutline(View param1View, Outline param1Outline) {
      param1Outline.setRoundRect(0, 0, param1View.getWidth(), (int)(param1View.getHeight() + FullScreenDialog.this.backgroundRadius), FullScreenDialog.this.backgroundRadius);
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final FullScreenDialog.DialogImpl this$1;
    
    public void run(Float param1Float) {
      if (this.this$1.boxRoot != null)
        this.this$1.boxRoot.setBkgAlpha(param1Float.floatValue()); 
      if (param1Float.floatValue() == 0.0F) {
        if (this.this$1.boxRoot != null)
          this.this$1.boxRoot.setVisibility(8); 
        FullScreenDialog.dismiss(FullScreenDialog.this.dialogView);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\FullScreenDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */