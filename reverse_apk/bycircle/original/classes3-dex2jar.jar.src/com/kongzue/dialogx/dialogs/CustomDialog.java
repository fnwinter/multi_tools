package com.kongzue.dialogx.dialogs;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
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
import com.kongzue.dialogx.util.ObjectRunnable;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;

public class CustomDialog extends BaseDialog {
  public static BaseDialog.BOOLEAN overrideCancelable;
  
  public static int overrideEnterAnimRes = 0;
  
  public static int overrideEnterDuration = -1;
  
  public static int overrideExitAnimRes = 0;
  
  public static int overrideExitDuration = -1;
  
  protected ALIGN align = ALIGN.CENTER;
  
  protected int alignViewGravity = -1;
  
  protected boolean autoUnsafePlacePadding = true;
  
  protected View baseView;
  
  protected int[] baseViewLoc;
  
  protected boolean bkgInterceptTouch = true;
  
  protected DialogImpl dialogImpl;
  
  protected DialogLifecycleCallback<CustomDialog> dialogLifecycleCallback;
  
  private View dialogView;
  
  protected DialogXAnimInterface<CustomDialog> dialogXAnimImpl;
  
  protected int enterAnimResId = R.anim.anim_dialogx_default_enter;
  
  protected int exitAnimResId = R.anim.anim_dialogx_default_exit;
  
  protected int height = -1;
  
  protected boolean hideWithExitAnim;
  
  private boolean isHide;
  
  protected int[] marginRelativeBaseView = new int[4];
  
  protected int maskColor = 0;
  
  protected CustomDialog me = this;
  
  protected OnBackPressedListener<CustomDialog> onBackPressedListener;
  
  protected OnBackgroundMaskClickListener<CustomDialog> onBackgroundMaskClickListener;
  
  protected OnBindView<CustomDialog> onBindView;
  
  protected BaseDialog.BOOLEAN privateCancelable;
  
  protected int width = -1;
  
  protected CustomDialog() {}
  
  public CustomDialog(OnBindView<CustomDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
  }
  
  public static CustomDialog build() {
    return new CustomDialog();
  }
  
  public static CustomDialog build(OnBindView<CustomDialog> paramOnBindView) {
    return (new CustomDialog()).setCustomView(paramOnBindView);
  }
  
  public static CustomDialog show(OnBindView<CustomDialog> paramOnBindView) {
    CustomDialog customDialog = new CustomDialog(paramOnBindView);
    customDialog.show();
    return customDialog;
  }
  
  public static CustomDialog show(OnBindView<CustomDialog> paramOnBindView, ALIGN paramALIGN) {
    CustomDialog customDialog = new CustomDialog(paramOnBindView);
    customDialog.align = paramALIGN;
    customDialog.show();
    return customDialog;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void dismiss() {
    runOnMain(new Runnable() {
          final CustomDialog this$0;
          
          public void run() {
            if (CustomDialog.this.dialogImpl == null)
              return; 
            CustomDialog.this.dialogImpl.doDismiss(null);
          }
        });
  }
  
  public ALIGN getAlign() {
    return this.align;
  }
  
  public int getAlignBaseViewGravity() {
    return this.alignViewGravity;
  }
  
  public View getBaseView() {
    return this.baseView;
  }
  
  public int[] getBaseViewMargin() {
    return this.marginRelativeBaseView;
  }
  
  public int getBaseViewMarginBottom(int paramInt) {
    return this.marginRelativeBaseView[3];
  }
  
  public int getBaseViewMarginLeft(int paramInt) {
    return this.marginRelativeBaseView[0];
  }
  
  public int getBaseViewMarginRight(int paramInt) {
    return this.marginRelativeBaseView[2];
  }
  
  public int getBaseViewMarginTop(int paramInt) {
    return this.marginRelativeBaseView[1];
  }
  
  public View getCustomView() {
    OnBindView<CustomDialog> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogLifecycleCallback<CustomDialog> getDialogLifecycleCallback() {
    DialogLifecycleCallback<CustomDialog> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<CustomDialog> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<CustomDialog>() {
          final CustomDialog this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public DialogXAnimInterface<CustomDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public int getEnterAnimResId() {
    return this.enterAnimResId;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public int getExitAnimResId() {
    return this.exitAnimResId;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public int getMaskColor() {
    return this.maskColor;
  }
  
  public OnBackPressedListener<CustomDialog> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<CustomDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public int getWidth() {
    return this.width;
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
      getDialogImpl().getDialogXAnimImpl().doExitAnim(this, new ObjectRunnable<Float>() {
            final CustomDialog this$0;
            
            public void run(Float param1Float) {
              float f = param1Float.floatValue();
              if ((CustomDialog.this.getDialogImpl()).boxRoot != null)
                (CustomDialog.this.getDialogImpl()).boxRoot.setBkgAlpha(f); 
              if (f == 0.0F && CustomDialog.this.getDialogView() != null)
                CustomDialog.this.getDialogView().setVisibility(8); 
            }
          }); 
  }
  
  public boolean isAlignBaseViewGravity(int paramInt) {
    boolean bool;
    if ((this.alignViewGravity & paramInt) == paramInt) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isAutoUnsafePlacePadding() {
    return this.autoUnsafePlacePadding;
  }
  
  public boolean isBkgInterceptTouch() {
    return this.bkgInterceptTouch;
  }
  
  public boolean isCancelable() {
    BaseDialog.BOOLEAN bOOLEAN = this.privateCancelable;
    boolean bool1 = true;
    boolean bool2 = true;
    if (bOOLEAN != null) {
      if (bOOLEAN == BaseDialog.BOOLEAN.TRUE) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    bOOLEAN = overrideCancelable;
    if (bOOLEAN != null) {
      if (bOOLEAN != BaseDialog.BOOLEAN.TRUE)
        bool1 = false; 
      return bool1;
    } 
    return this.cancelable;
  }
  
  protected void onGetBaseViewLoc(int[] paramArrayOfint) {}
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final CustomDialog this$0;
          
          public void run() {
            if (CustomDialog.this.dialogImpl != null)
              CustomDialog.this.dialogImpl.refreshView(); 
          }
        });
  }
  
  public CustomDialog removeCustomView() {
    this.onBindView.clean();
    refreshUI();
    return this;
  }
  
  public void restartDialog() {
    View view = this.dialogView;
    if (view != null) {
      dismiss(view);
      this.isShow = false;
    } 
    if ((getDialogImpl()).boxCustom != null)
      (getDialogImpl()).boxCustom.removeAllViews(); 
    this.enterAnimDuration = 0L;
    this.dialogView = createView(R.layout.layout_dialogx_custom);
    this.dialogImpl = new DialogImpl(this.dialogView);
    view = this.dialogView;
    if (view != null)
      view.setTag(this.me); 
    show(this.dialogView);
  }
  
  public CustomDialog setAlign(ALIGN paramALIGN) {
    this.align = paramALIGN;
    refreshUI();
    return this;
  }
  
  public CustomDialog setAlignBaseView(View paramView) {
    this.baseView = paramView;
    int[] arrayOfInt = new int[4];
    this.baseViewLoc = arrayOfInt;
    paramView.getLocationOnScreen(arrayOfInt);
    setFullScreen(true);
    return this;
  }
  
  public CustomDialog setAlignBaseViewGravity(int paramInt) {
    this.alignViewGravity = paramInt;
    View view = this.baseView;
    if (view != null) {
      int[] arrayOfInt = new int[4];
      this.baseViewLoc = arrayOfInt;
      view.getLocationOnScreen(arrayOfInt);
    } 
    setFullScreen(true);
    return this;
  }
  
  public CustomDialog setAlignBaseViewGravity(View paramView, int paramInt) {
    this.baseView = paramView;
    this.alignViewGravity = paramInt;
    int[] arrayOfInt = new int[4];
    this.baseViewLoc = arrayOfInt;
    paramView.getLocationOnScreen(arrayOfInt);
    setFullScreen(true);
    return this;
  }
  
  public CustomDialog setAlignBaseViewGravity(View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    this.marginRelativeBaseView = new int[] { paramInt2, paramInt3, paramInt4, paramInt5 };
    refreshUI();
    return setAlignBaseViewGravity(paramView, paramInt1);
  }
  
  public CustomDialog setAnimResId(int paramInt1, int paramInt2) {
    this.enterAnimResId = paramInt1;
    this.exitAnimResId = paramInt2;
    return this;
  }
  
  public CustomDialog setAutoUnsafePlacePadding(boolean paramBoolean) {
    this.autoUnsafePlacePadding = paramBoolean;
    refreshUI();
    return this;
  }
  
  public CustomDialog setBaseViewMargin(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.marginRelativeBaseView = new int[] { paramInt1, paramInt2, paramInt3, paramInt4 };
    refreshUI();
    return this;
  }
  
  public CustomDialog setBaseViewMargin(int[] paramArrayOfint) {
    this.marginRelativeBaseView = paramArrayOfint;
    refreshUI();
    return this;
  }
  
  public CustomDialog setBaseViewMarginBottom(int paramInt) {
    this.marginRelativeBaseView[3] = paramInt;
    refreshUI();
    return this;
  }
  
  public CustomDialog setBaseViewMarginLeft(int paramInt) {
    this.marginRelativeBaseView[0] = paramInt;
    refreshUI();
    return this;
  }
  
  public CustomDialog setBaseViewMarginRight(int paramInt) {
    this.marginRelativeBaseView[2] = paramInt;
    refreshUI();
    return this;
  }
  
  public CustomDialog setBaseViewMarginTop(int paramInt) {
    this.marginRelativeBaseView[1] = paramInt;
    refreshUI();
    return this;
  }
  
  public CustomDialog setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    refreshUI();
    return this;
  }
  
  public CustomDialog setCancelable(boolean paramBoolean) {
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
  
  public CustomDialog setCustomView(OnBindView<CustomDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public CustomDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public CustomDialog setDialogLifecycleCallback(DialogLifecycleCallback<CustomDialog> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public CustomDialog setDialogXAnimImpl(DialogXAnimInterface<CustomDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public CustomDialog setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public CustomDialog setEnterAnimResId(int paramInt) {
    this.enterAnimResId = paramInt;
    return this;
  }
  
  public CustomDialog setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public CustomDialog setExitAnimResId(int paramInt) {
    this.exitAnimResId = paramInt;
    return this;
  }
  
  public CustomDialog setFullScreen(boolean paramBoolean) {
    this.autoUnsafePlacePadding ^= 0x1;
    refreshUI();
    return this;
  }
  
  public CustomDialog setHeight(int paramInt) {
    this.height = paramInt;
    refreshUI();
    return this;
  }
  
  public CustomDialog setMaskColor(int paramInt) {
    this.maskColor = paramInt;
    refreshUI();
    return this;
  }
  
  public CustomDialog setOnBackPressedListener(OnBackPressedListener<CustomDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    refreshUI();
    return this;
  }
  
  public CustomDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<CustomDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public CustomDialog setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public CustomDialog setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public CustomDialog setWidth(int paramInt) {
    this.width = paramInt;
    refreshUI();
    return this;
  }
  
  public CustomDialog show() {
    if (this.isHide && getDialogView() != null && this.isShow) {
      if (this.hideWithExitAnim && getDialogImpl() != null) {
        getDialogView().setVisibility(0);
        getDialogImpl().getDialogXAnimImpl().doShowAnim(this, new ObjectRunnable<Float>() {
              final CustomDialog this$0;
              
              public void run(Float param1Float) {
                float f = param1Float.floatValue();
                (CustomDialog.this.getDialogImpl()).boxRoot.setBkgAlpha(f);
              }
            });
        (getDialogImpl()).boxCustom.setVisibility(0);
      } else {
        getDialogView().setVisibility(0);
      } 
      return this;
    } 
    beforeShow();
    if (getDialogView() == null) {
      this.dialogView = createView(R.layout.layout_dialogx_custom);
      this.dialogImpl = new DialogImpl(this.dialogView);
      View view = this.dialogView;
      if (view != null)
        view.setTag(this.me); 
    } 
    show(this.dialogView);
    return this;
  }
  
  public CustomDialog show(Activity paramActivity) {
    beforeShow();
    if (getDialogView() == null) {
      this.dialogView = createView(R.layout.layout_dialogx_custom);
      this.dialogImpl = new DialogImpl(this.dialogView);
      View view = this.dialogView;
      if (view != null)
        view.setTag(this.me); 
    } 
    show(paramActivity, this.dialogView);
    return this;
  }
  
  protected void shutdown() {
    dismiss();
  }
  
  public enum ALIGN {
    BOTTOM, BOTTOM_CENTER, BOTTOM_LEFT, BOTTOM_RIGHT, CENTER, LEFT, LEFT_BOTTOM, LEFT_CENTER, LEFT_TOP, RIGHT, RIGHT_BOTTOM, RIGHT_CENTER, RIGHT_TOP, TOP, TOP_CENTER, TOP_LEFT, TOP_RIGHT;
    
    private static final ALIGN[] $VALUES;
    
    static {
      ALIGN aLIGN1 = new ALIGN("CENTER", 0);
      CENTER = aLIGN1;
      ALIGN aLIGN12 = new ALIGN("TOP", 1);
      TOP = aLIGN12;
      ALIGN aLIGN7 = new ALIGN("TOP_CENTER", 2);
      TOP_CENTER = aLIGN7;
      ALIGN aLIGN5 = new ALIGN("TOP_LEFT", 3);
      TOP_LEFT = aLIGN5;
      ALIGN aLIGN10 = new ALIGN("TOP_RIGHT", 4);
      TOP_RIGHT = aLIGN10;
      ALIGN aLIGN17 = new ALIGN("BOTTOM", 5);
      BOTTOM = aLIGN17;
      ALIGN aLIGN8 = new ALIGN("BOTTOM_CENTER", 6);
      BOTTOM_CENTER = aLIGN8;
      ALIGN aLIGN13 = new ALIGN("BOTTOM_LEFT", 7);
      BOTTOM_LEFT = aLIGN13;
      ALIGN aLIGN15 = new ALIGN("BOTTOM_RIGHT", 8);
      BOTTOM_RIGHT = aLIGN15;
      ALIGN aLIGN11 = new ALIGN("LEFT", 9);
      LEFT = aLIGN11;
      ALIGN aLIGN4 = new ALIGN("LEFT_CENTER", 10);
      LEFT_CENTER = aLIGN4;
      ALIGN aLIGN2 = new ALIGN("LEFT_TOP", 11);
      LEFT_TOP = aLIGN2;
      ALIGN aLIGN9 = new ALIGN("LEFT_BOTTOM", 12);
      LEFT_BOTTOM = aLIGN9;
      ALIGN aLIGN14 = new ALIGN("RIGHT", 13);
      RIGHT = aLIGN14;
      ALIGN aLIGN3 = new ALIGN("RIGHT_CENTER", 14);
      RIGHT_CENTER = aLIGN3;
      ALIGN aLIGN6 = new ALIGN("RIGHT_TOP", 15);
      RIGHT_TOP = aLIGN6;
      ALIGN aLIGN16 = new ALIGN("RIGHT_BOTTOM", 16);
      RIGHT_BOTTOM = aLIGN16;
      $VALUES = new ALIGN[] { 
          aLIGN1, aLIGN12, aLIGN7, aLIGN5, aLIGN10, aLIGN17, aLIGN8, aLIGN13, aLIGN15, aLIGN11, 
          aLIGN4, aLIGN2, aLIGN9, aLIGN14, aLIGN3, aLIGN6, aLIGN16 };
    }
  }
  
  public class DialogImpl implements DialogConvertViewInterface {
    CustomDialog.ALIGN alignCache;
    
    public MaxRelativeLayout boxCustom;
    
    public DialogXBaseRelativeLayout boxRoot;
    
    long exitAnimDurationTemp = -1L;
    
    boolean initSetCustomViewLayoutListener = false;
    
    final CustomDialog this$0;
    
    public DialogImpl(View param1View) {
      if (param1View == null)
        return; 
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.boxCustom = (MaxRelativeLayout)param1View.findViewById(R.id.box_custom);
      init();
      CustomDialog.this.dialogImpl = this;
      refreshView();
    }
    
    public void doDismiss(View param1View) {
      if (param1View != null)
        param1View.setEnabled(false); 
      if (!CustomDialog.this.dismissAnimFlag) {
        CustomDialog.access$1002(CustomDialog.this, true);
        this.boxCustom.post(new Runnable() {
              final CustomDialog.DialogImpl this$1;
              
              public void run() {
                CustomDialog.DialogImpl.this.getDialogXAnimImpl().doExitAnim(CustomDialog.this, new ObjectRunnable<Float>() {
                      final CustomDialog.DialogImpl.null this$2;
                      
                      public void run(Float param3Float) {
                        float f = param3Float.floatValue();
                        if (CustomDialog.DialogImpl.this.boxRoot != null)
                          CustomDialog.DialogImpl.this.boxRoot.setBkgAlpha(f); 
                        if (f == 0.0F) {
                          if (CustomDialog.DialogImpl.this.boxRoot != null)
                            CustomDialog.DialogImpl.this.boxRoot.setVisibility(8); 
                          CustomDialog.dismiss(CustomDialog.this.dialogView);
                        } 
                      }
                    });
              }
            });
      } 
    }
    
    protected DialogXAnimInterface<CustomDialog> getDialogXAnimImpl() {
      if (CustomDialog.this.dialogXAnimImpl == null)
        CustomDialog.this.dialogXAnimImpl = new DialogXAnimInterface<CustomDialog>() {
            final CustomDialog.DialogImpl this$1;
            
            public void doExitAnim(CustomDialog param2CustomDialog, final ObjectRunnable<Float> animProgress) {
              Activity activity;
              int i = R.anim.anim_dialogx_default_exit;
              if (CustomDialog.overrideExitAnimRes != 0)
                i = CustomDialog.overrideExitAnimRes; 
              if (CustomDialog.this.exitAnimResId != 0)
                i = CustomDialog.this.exitAnimResId; 
              if (BaseDialog.getTopActivity() == null) {
                Context context = CustomDialog.DialogImpl.this.boxCustom.getContext();
              } else {
                activity = BaseDialog.getTopActivity();
              } 
              Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
              CustomDialog.DialogImpl.this.exitAnimDurationTemp = animation.getDuration();
              if (CustomDialog.overrideExitDuration >= 0)
                CustomDialog.DialogImpl.this.exitAnimDurationTemp = CustomDialog.overrideExitDuration; 
              if (CustomDialog.this.exitAnimDuration >= 0L) {
                CustomDialog.DialogImpl dialogImpl = CustomDialog.DialogImpl.this;
                dialogImpl.exitAnimDurationTemp = CustomDialog.this.exitAnimDuration;
              } 
              animation.setDuration(CustomDialog.DialogImpl.this.exitAnimDurationTemp);
              CustomDialog.DialogImpl.this.boxCustom.startAnimation(animation);
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
              valueAnimator.setDuration(CustomDialog.DialogImpl.this.exitAnimDurationTemp);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final CustomDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
            
            public void doShowAnim(CustomDialog param2CustomDialog, final ObjectRunnable<Float> animProgress) {
              Animation animation;
              if (CustomDialog.this.enterAnimResId == R.anim.anim_dialogx_default_enter && CustomDialog.this.exitAnimResId == R.anim.anim_dialogx_default_exit && CustomDialog.this.baseView == null) {
                switch (CustomDialog.this.align) {
                  case null:
                  case null:
                  case null:
                  case null:
                    CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_bottom_enter;
                    CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_bottom_exit;
                    break;
                  case null:
                  case null:
                  case null:
                  case null:
                    CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_right_enter;
                    CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_right_exit;
                    break;
                  case null:
                  case null:
                  case null:
                  case null:
                    CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_left_enter;
                    CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_left_exit;
                    break;
                  case null:
                  case null:
                  case null:
                  case null:
                    CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_top_enter;
                    CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_top_exit;
                    break;
                } 
                animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), CustomDialog.this.enterAnimResId);
                animation.setInterpolator((Interpolator)new DecelerateInterpolator(2.0F));
              } else {
                int i = R.anim.anim_dialogx_default_enter;
                if (CustomDialog.overrideEnterAnimRes != 0)
                  i = CustomDialog.overrideEnterAnimRes; 
                if (CustomDialog.this.enterAnimResId != 0)
                  i = CustomDialog.this.enterAnimResId; 
                animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
              } 
              long l = animation.getDuration();
              if (CustomDialog.overrideEnterDuration >= 0)
                l = CustomDialog.overrideEnterDuration; 
              if (CustomDialog.this.enterAnimDuration >= 0L)
                l = CustomDialog.this.enterAnimDuration; 
              animation.setDuration(l);
              CustomDialog.DialogImpl.this.boxCustom.setVisibility(0);
              CustomDialog.DialogImpl.this.boxCustom.startAnimation(animation);
              CustomDialog.DialogImpl.this.boxRoot.setBackgroundColor(CustomDialog.this.maskColor);
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
              valueAnimator.setDuration(l);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final CustomDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
          }; 
      return CustomDialog.this.dialogXAnimImpl;
    }
    
    public void init() {
      if (CustomDialog.this.baseViewLoc == null && CustomDialog.this.baseView != null) {
        CustomDialog.this.baseViewLoc = new int[4];
        CustomDialog.this.baseView.getLocationOnScreen(CustomDialog.this.baseViewLoc);
      } 
      this.boxRoot.setParentDialog(CustomDialog.this.me);
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final CustomDialog.DialogImpl this$1;
            
            public void onDismiss() {
              CustomDialog.access$402(CustomDialog.this, false);
              CustomDialog.this.getDialogLifecycleCallback().onDismiss(CustomDialog.this.me);
              CustomDialog.this.dialogImpl = null;
              CustomDialog.this.dialogLifecycleCallback = null;
              CustomDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              CustomDialog.access$002(CustomDialog.this, true);
              CustomDialog.access$102(CustomDialog.this, false);
              CustomDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              CustomDialog.this.getDialogLifecycleCallback().onShow(CustomDialog.this.me);
              CustomDialog.this.onDialogShow();
              CustomDialog.DialogImpl.this.boxCustom.setVisibility(8);
            }
          });
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final CustomDialog.DialogImpl this$1;
            
            public boolean onBackPressed() {
              if (CustomDialog.this.onBackPressedListener != null) {
                if (CustomDialog.this.onBackPressedListener.onBackPressed(CustomDialog.this.me))
                  CustomDialog.this.dismiss(); 
              } else if (CustomDialog.this.isCancelable()) {
                CustomDialog.this.dismiss();
              } 
              return true;
            }
          });
      this.boxRoot.post(new Runnable() {
            final CustomDialog.DialogImpl this$1;
            
            public void run() {
              CustomDialog.DialogImpl.this.getDialogXAnimImpl().doShowAnim(CustomDialog.this, new ObjectRunnable<Float>() {
                    final CustomDialog.DialogImpl.null this$2;
                    
                    public void run(Float param3Float) {
                      float f = param3Float.floatValue();
                      CustomDialog.DialogImpl.this.boxRoot.setBkgAlpha(f);
                    }
                  });
              (CustomDialog.this.getDialogImpl()).boxCustom.setVisibility(0);
              CustomDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
            }
          });
      CustomDialog.this.onDialogInit();
    }
    
    public void refreshView() {
      // Byte code:
      //   0: aload_0
      //   1: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   4: ifnull -> 655
      //   7: invokestatic getTopActivity : ()Landroid/app/Activity;
      //   10: ifnonnull -> 16
      //   13: goto -> 655
      //   16: aload_0
      //   17: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   20: getfield baseView : Landroid/view/View;
      //   23: ifnull -> 89
      //   26: aload_0
      //   27: getfield initSetCustomViewLayoutListener : Z
      //   30: ifne -> 438
      //   33: new android/widget/RelativeLayout$LayoutParams
      //   36: dup
      //   37: bipush #-2
      //   39: bipush #-2
      //   41: invokespecial <init> : (II)V
      //   44: astore_1
      //   45: aload_0
      //   46: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   49: aload_1
      //   50: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
      //   53: new com/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4
      //   56: dup
      //   57: aload_0
      //   58: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
      //   61: astore_1
      //   62: aload_0
      //   63: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   66: invokevirtual getViewTreeObserver : ()Landroid/view/ViewTreeObserver;
      //   69: new com/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$5
      //   72: dup
      //   73: aload_0
      //   74: aload_1
      //   75: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;Ljava/lang/Runnable;)V
      //   78: invokevirtual addOnGlobalLayoutListener : (Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
      //   81: aload_0
      //   82: iconst_1
      //   83: putfield initSetCustomViewLayoutListener : Z
      //   86: goto -> 438
      //   89: aload_0
      //   90: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   93: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   96: checkcast android/widget/RelativeLayout$LayoutParams
      //   99: astore_2
      //   100: aload_2
      //   101: ifnull -> 128
      //   104: aload_0
      //   105: getfield alignCache : Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
      //   108: astore_3
      //   109: aload_2
      //   110: astore_1
      //   111: aload_3
      //   112: ifnull -> 140
      //   115: aload_2
      //   116: astore_1
      //   117: aload_3
      //   118: aload_0
      //   119: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   122: getfield align : Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
      //   125: if_acmpeq -> 140
      //   128: new android/widget/RelativeLayout$LayoutParams
      //   131: dup
      //   132: bipush #-2
      //   134: bipush #-2
      //   136: invokespecial <init> : (II)V
      //   139: astore_1
      //   140: getstatic com/kongzue/dialogx/dialogs/CustomDialog$6.$SwitchMap$com$kongzue$dialogx$dialogs$CustomDialog$ALIGN : [I
      //   143: aload_0
      //   144: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   147: getfield align : Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
      //   150: invokevirtual ordinal : ()I
      //   153: iaload
      //   154: tableswitch default -> 236, 1 -> 401, 2 -> 401, 3 -> 380, 4 -> 380, 5 -> 359, 6 -> 359, 7 -> 344, 8 -> 344, 9 -> 323, 10 -> 323, 11 -> 302, 12 -> 302, 13 -> 281, 14 -> 260, 15 -> 260, 16 -> 239, 17 -> 239
      //   236: goto -> 419
      //   239: aload_1
      //   240: bipush #13
      //   242: invokevirtual removeRule : (I)V
      //   245: aload_1
      //   246: bipush #11
      //   248: invokevirtual addRule : (I)V
      //   251: aload_1
      //   252: bipush #15
      //   254: invokevirtual addRule : (I)V
      //   257: goto -> 419
      //   260: aload_1
      //   261: bipush #13
      //   263: invokevirtual removeRule : (I)V
      //   266: aload_1
      //   267: bipush #10
      //   269: invokevirtual addRule : (I)V
      //   272: aload_1
      //   273: bipush #15
      //   275: invokevirtual addRule : (I)V
      //   278: goto -> 419
      //   281: aload_1
      //   282: bipush #10
      //   284: invokevirtual removeRule : (I)V
      //   287: aload_1
      //   288: bipush #12
      //   290: invokevirtual removeRule : (I)V
      //   293: aload_1
      //   294: bipush #13
      //   296: invokevirtual addRule : (I)V
      //   299: goto -> 419
      //   302: aload_1
      //   303: bipush #13
      //   305: invokevirtual removeRule : (I)V
      //   308: aload_1
      //   309: bipush #12
      //   311: invokevirtual addRule : (I)V
      //   314: aload_1
      //   315: bipush #11
      //   317: invokevirtual addRule : (I)V
      //   320: goto -> 419
      //   323: aload_1
      //   324: bipush #13
      //   326: invokevirtual removeRule : (I)V
      //   329: aload_1
      //   330: bipush #12
      //   332: invokevirtual addRule : (I)V
      //   335: aload_1
      //   336: bipush #14
      //   338: invokevirtual addRule : (I)V
      //   341: goto -> 419
      //   344: aload_1
      //   345: bipush #13
      //   347: invokevirtual removeRule : (I)V
      //   350: aload_1
      //   351: bipush #12
      //   353: invokevirtual addRule : (I)V
      //   356: goto -> 419
      //   359: aload_1
      //   360: bipush #13
      //   362: invokevirtual removeRule : (I)V
      //   365: aload_1
      //   366: bipush #10
      //   368: invokevirtual addRule : (I)V
      //   371: aload_1
      //   372: bipush #11
      //   374: invokevirtual addRule : (I)V
      //   377: goto -> 419
      //   380: aload_1
      //   381: bipush #13
      //   383: invokevirtual removeRule : (I)V
      //   386: aload_1
      //   387: bipush #10
      //   389: invokevirtual addRule : (I)V
      //   392: aload_1
      //   393: bipush #14
      //   395: invokevirtual addRule : (I)V
      //   398: goto -> 419
      //   401: aload_1
      //   402: bipush #13
      //   404: invokevirtual removeRule : (I)V
      //   407: aload_1
      //   408: bipush #10
      //   410: invokevirtual addRule : (I)V
      //   413: aload_1
      //   414: bipush #9
      //   416: invokevirtual addRule : (I)V
      //   419: aload_0
      //   420: aload_0
      //   421: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   424: getfield align : Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
      //   427: putfield alignCache : Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
      //   430: aload_0
      //   431: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   434: aload_1
      //   435: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
      //   438: aload_0
      //   439: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   442: aload_0
      //   443: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   446: getfield autoUnsafePlacePadding : Z
      //   449: invokevirtual setAutoUnsafePlacePadding : (Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   452: pop
      //   453: aload_0
      //   454: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   457: getfield bkgInterceptTouch : Z
      //   460: ifeq -> 502
      //   463: aload_0
      //   464: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   467: invokevirtual isCancelable : ()Z
      //   470: ifeq -> 491
      //   473: aload_0
      //   474: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   477: new com/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$6
      //   480: dup
      //   481: aload_0
      //   482: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
      //   485: invokevirtual setOnClickListener : (Landroid/view/View$OnClickListener;)V
      //   488: goto -> 510
      //   491: aload_0
      //   492: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   495: aconst_null
      //   496: invokevirtual setOnClickListener : (Landroid/view/View$OnClickListener;)V
      //   499: goto -> 510
      //   502: aload_0
      //   503: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   506: iconst_0
      //   507: invokevirtual setClickable : (Z)V
      //   510: aload_0
      //   511: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   514: getfield onBindView : Lcom/kongzue/dialogx/interfaces/OnBindView;
      //   517: ifnull -> 554
      //   520: aload_0
      //   521: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   524: getfield onBindView : Lcom/kongzue/dialogx/interfaces/OnBindView;
      //   527: invokevirtual getCustomView : ()Landroid/view/View;
      //   530: ifnull -> 554
      //   533: aload_0
      //   534: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   537: getfield onBindView : Lcom/kongzue/dialogx/interfaces/OnBindView;
      //   540: aload_0
      //   541: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   544: aload_0
      //   545: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   548: getfield me : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   551: invokevirtual bindParent : (Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
      //   554: aload_0
      //   555: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   558: getfield width : I
      //   561: iconst_m1
      //   562: if_icmpeq -> 594
      //   565: aload_0
      //   566: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   569: aload_0
      //   570: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   573: getfield width : I
      //   576: invokevirtual setMaxWidth : (I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   579: pop
      //   580: aload_0
      //   581: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   584: aload_0
      //   585: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   588: getfield width : I
      //   591: invokevirtual setMinimumWidth : (I)V
      //   594: aload_0
      //   595: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   598: getfield height : I
      //   601: iconst_m1
      //   602: if_icmpeq -> 634
      //   605: aload_0
      //   606: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   609: aload_0
      //   610: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   613: getfield height : I
      //   616: invokevirtual setMaxHeight : (I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   619: pop
      //   620: aload_0
      //   621: getfield boxCustom : Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   624: aload_0
      //   625: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   628: getfield height : I
      //   631: invokevirtual setMinimumHeight : (I)V
      //   634: aload_0
      //   635: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   638: aload_0
      //   639: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   642: invokevirtual getMaskColor : ()I
      //   645: invokevirtual setBackgroundColor : (I)V
      //   648: aload_0
      //   649: getfield this$0 : Lcom/kongzue/dialogx/dialogs/CustomDialog;
      //   652: invokestatic access$800 : (Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
      //   655: return
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final CustomDialog.DialogImpl this$1;
    
    public void onDismiss() {
      CustomDialog.access$402(CustomDialog.this, false);
      CustomDialog.this.getDialogLifecycleCallback().onDismiss(CustomDialog.this.me);
      CustomDialog.this.dialogImpl = null;
      CustomDialog.this.dialogLifecycleCallback = null;
      CustomDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      CustomDialog.access$002(CustomDialog.this, true);
      CustomDialog.access$102(CustomDialog.this, false);
      CustomDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      CustomDialog.this.getDialogLifecycleCallback().onShow(CustomDialog.this.me);
      CustomDialog.this.onDialogShow();
      this.this$1.boxCustom.setVisibility(8);
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final CustomDialog.DialogImpl this$1;
    
    public boolean onBackPressed() {
      if (CustomDialog.this.onBackPressedListener != null) {
        if (CustomDialog.this.onBackPressedListener.onBackPressed(CustomDialog.this.me))
          CustomDialog.this.dismiss(); 
      } else if (CustomDialog.this.isCancelable()) {
        CustomDialog.this.dismiss();
      } 
      return true;
    }
  }
  
  class null implements Runnable {
    final CustomDialog.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doShowAnim(CustomDialog.this, new ObjectRunnable<Float>() {
            final CustomDialog.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              float f = param3Float.floatValue();
              this.this$2.this$1.boxRoot.setBkgAlpha(f);
            }
          });
      (CustomDialog.this.getDialogImpl()).boxCustom.setVisibility(0);
      CustomDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final CustomDialog.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      float f = param1Float.floatValue();
      this.this$2.this$1.boxRoot.setBkgAlpha(f);
    }
  }
  
  class null implements Runnable {
    final CustomDialog.DialogImpl this$1;
    
    public void run() {
      int j = CustomDialog.this.baseViewLoc[0];
      int i = CustomDialog.this.baseViewLoc[1];
      if (CustomDialog.this.alignViewGravity != -1) {
        int k;
        int m;
        if (CustomDialog.this.isAlignBaseViewGravity(16)) {
          k = CustomDialog.this.baseView.getMeasuredHeight() / 2 + i - this.this$1.boxCustom.getHeight() / 2;
        } else {
          k = 0;
        } 
        if (CustomDialog.this.isAlignBaseViewGravity(1)) {
          m = CustomDialog.this.baseView.getMeasuredWidth() / 2 + j - this.this$1.boxCustom.getWidth() / 2;
        } else {
          m = 0;
        } 
        if (CustomDialog.this.isAlignBaseViewGravity(17)) {
          m = CustomDialog.this.baseView.getMeasuredWidth() / 2 + j - this.this$1.boxCustom.getWidth() / 2;
          k = CustomDialog.this.baseView.getMeasuredHeight() / 2 + i - this.this$1.boxCustom.getHeight() / 2;
        } 
        if (CustomDialog.this.isAlignBaseViewGravity(48))
          k = i - this.this$1.boxCustom.getHeight() - CustomDialog.this.marginRelativeBaseView[3]; 
        if (CustomDialog.this.isAlignBaseViewGravity(3))
          m = j - this.this$1.boxCustom.getWidth() - CustomDialog.this.marginRelativeBaseView[2]; 
        if (CustomDialog.this.isAlignBaseViewGravity(5))
          m = j + CustomDialog.this.baseView.getWidth() + CustomDialog.this.marginRelativeBaseView[0]; 
        if (CustomDialog.this.isAlignBaseViewGravity(80))
          k = i + CustomDialog.this.baseView.getHeight() + CustomDialog.this.marginRelativeBaseView[1]; 
        CustomDialog.this.baseViewLoc[2] = CustomDialog.this.baseView.getWidth();
        CustomDialog.this.baseViewLoc[3] = CustomDialog.this.baseView.getHeight();
        if (m != 0)
          this.this$1.boxCustom.setX(m); 
        if (k != 0)
          this.this$1.boxCustom.setY(k); 
        CustomDialog.this.onGetBaseViewLoc(CustomDialog.this.baseViewLoc);
      } 
    }
  }
  
  class null implements ViewTreeObserver.OnGlobalLayoutListener {
    final CustomDialog.DialogImpl this$1;
    
    final Runnable val$onLayoutChangeRunnable;
    
    public void onGlobalLayout() {
      onLayoutChangeRunnable.run();
    }
  }
  
  class null implements View.OnClickListener {
    final CustomDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (CustomDialog.this.onBackgroundMaskClickListener == null || !CustomDialog.this.onBackgroundMaskClickListener.onClick(CustomDialog.this.me, param1View))
        this.this$1.doDismiss(param1View); 
    }
  }
  
  class null implements Runnable {
    final CustomDialog.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doExitAnim(CustomDialog.this, new ObjectRunnable<Float>() {
            final CustomDialog.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              float f = param3Float.floatValue();
              if (this.this$2.this$1.boxRoot != null)
                this.this$2.this$1.boxRoot.setBkgAlpha(f); 
              if (f == 0.0F) {
                if (this.this$2.this$1.boxRoot != null)
                  this.this$2.this$1.boxRoot.setVisibility(8); 
                CustomDialog.dismiss(CustomDialog.this.dialogView);
              } 
            }
          });
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final CustomDialog.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      float f = param1Float.floatValue();
      if (this.this$2.this$1.boxRoot != null)
        this.this$2.this$1.boxRoot.setBkgAlpha(f); 
      if (f == 0.0F) {
        if (this.this$2.this$1.boxRoot != null)
          this.this$2.this$1.boxRoot.setVisibility(8); 
        CustomDialog.dismiss(CustomDialog.this.dialogView);
      } 
    }
  }
  
  class null extends DialogXAnimInterface<CustomDialog> {
    final CustomDialog.DialogImpl this$1;
    
    public void doExitAnim(CustomDialog param1CustomDialog, final ObjectRunnable<Float> animProgress) {
      Activity activity;
      int i = R.anim.anim_dialogx_default_exit;
      if (CustomDialog.overrideExitAnimRes != 0)
        i = CustomDialog.overrideExitAnimRes; 
      if (CustomDialog.this.exitAnimResId != 0)
        i = CustomDialog.this.exitAnimResId; 
      if (BaseDialog.getTopActivity() == null) {
        Context context = this.this$1.boxCustom.getContext();
      } else {
        activity = BaseDialog.getTopActivity();
      } 
      Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
      this.this$1.exitAnimDurationTemp = animation.getDuration();
      if (CustomDialog.overrideExitDuration >= 0)
        this.this$1.exitAnimDurationTemp = CustomDialog.overrideExitDuration; 
      if (CustomDialog.this.exitAnimDuration >= 0L) {
        CustomDialog.DialogImpl dialogImpl = this.this$1;
        dialogImpl.exitAnimDurationTemp = CustomDialog.this.exitAnimDuration;
      } 
      animation.setDuration(this.this$1.exitAnimDurationTemp);
      this.this$1.boxCustom.startAnimation(animation);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
      valueAnimator.setDuration(this.this$1.exitAnimDurationTemp);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final CustomDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
    
    public void doShowAnim(CustomDialog param1CustomDialog, final ObjectRunnable<Float> animProgress) {
      Animation animation;
      if (CustomDialog.this.enterAnimResId == R.anim.anim_dialogx_default_enter && CustomDialog.this.exitAnimResId == R.anim.anim_dialogx_default_exit && CustomDialog.this.baseView == null) {
        switch (CustomDialog.this.align) {
          case null:
          case null:
          case null:
          case null:
            CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_bottom_enter;
            CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_bottom_exit;
            break;
          case null:
          case null:
          case null:
          case null:
            CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_right_enter;
            CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_right_exit;
            break;
          case null:
          case null:
          case null:
          case null:
            CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_left_enter;
            CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_left_exit;
            break;
          case null:
          case null:
          case null:
          case null:
            CustomDialog.this.enterAnimResId = R.anim.anim_dialogx_top_enter;
            CustomDialog.this.exitAnimResId = R.anim.anim_dialogx_top_exit;
            break;
        } 
        animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), CustomDialog.this.enterAnimResId);
        animation.setInterpolator((Interpolator)new DecelerateInterpolator(2.0F));
      } else {
        int i = R.anim.anim_dialogx_default_enter;
        if (CustomDialog.overrideEnterAnimRes != 0)
          i = CustomDialog.overrideEnterAnimRes; 
        if (CustomDialog.this.enterAnimResId != 0)
          i = CustomDialog.this.enterAnimResId; 
        animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
      } 
      long l = animation.getDuration();
      if (CustomDialog.overrideEnterDuration >= 0)
        l = CustomDialog.overrideEnterDuration; 
      if (CustomDialog.this.enterAnimDuration >= 0L)
        l = CustomDialog.this.enterAnimDuration; 
      animation.setDuration(l);
      this.this$1.boxCustom.setVisibility(0);
      this.this$1.boxCustom.startAnimation(animation);
      this.this$1.boxRoot.setBackgroundColor(CustomDialog.this.maskColor);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.setDuration(l);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final CustomDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final CustomDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final CustomDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\CustomDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */