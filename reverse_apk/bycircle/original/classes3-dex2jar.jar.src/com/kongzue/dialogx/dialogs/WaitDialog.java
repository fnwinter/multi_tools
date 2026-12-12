package com.kongzue.dialogx.dialogs;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.graphics.Outline;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.RelativeLayout;
import android.widget.TextView;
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
import com.kongzue.dialogx.interfaces.ProgressViewInterface;
import com.kongzue.dialogx.util.ObjectRunnable;
import com.kongzue.dialogx.util.TextInfo;
import com.kongzue.dialogx.util.views.BlurView;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;
import com.kongzue.dialogx.util.views.ProgressView;
import java.lang.ref.WeakReference;

public class WaitDialog extends BaseDialog {
  protected static WeakReference<WaitDialog> me;
  
  public static BaseDialog.BOOLEAN overrideCancelable;
  
  public static int overrideEnterAnimRes = 0;
  
  public static int overrideEnterDuration = -1;
  
  public static int overrideExitAnimRes = 0;
  
  public static int overrideExitDuration = -1;
  
  protected float backgroundRadius = -1.0F;
  
  protected boolean bkgInterceptTouch = true;
  
  protected int customEnterAnimResId;
  
  protected int customExitAnimResId;
  
  protected WeakReference<DialogImpl> dialogImpl;
  
  protected DialogLifecycleCallback<WaitDialog> dialogLifecycleCallback;
  
  private WeakReference<View> dialogView;
  
  protected DialogXAnimInterface<WaitDialog> dialogXAnimImpl;
  
  protected int maskColor = -1;
  
  protected CharSequence message;
  
  protected TextInfo messageTextInfo;
  
  protected OnBackPressedListener<WaitDialog> onBackPressedListener;
  
  protected OnBackgroundMaskClickListener<WaitDialog> onBackgroundMaskClickListener;
  
  protected OnBindView<WaitDialog> onBindView;
  
  protected BaseDialog.BOOLEAN privateCancelable;
  
  protected TYPE readyTipType;
  
  protected int showType = -1;
  
  protected long tipShowDuration = 1500L;
  
  protected float waitProgress = -1.0F;
  
  public static WaitDialog build() {
    return new WaitDialog();
  }
  
  public static void dismiss() {
    me().doDismiss();
  }
  
  public static void dismiss(Activity paramActivity) {
    WaitDialog waitDialog = getInstance(paramActivity);
    if (waitDialog != null)
      waitDialog.doDismiss(); 
  }
  
  public static WaitDialog getInstance() {
    return me();
  }
  
  public static WaitDialog getInstance(Activity paramActivity) {
    for (BaseDialog baseDialog : getRunningDialogList()) {
      if (baseDialog instanceof WaitDialog && baseDialog.isShow() && baseDialog.getOwnActivity() == paramActivity)
        return (WaitDialog)baseDialog; 
    } 
    return null;
  }
  
  public static WaitDialog getInstanceNotNull(Activity paramActivity) {
    for (BaseDialog baseDialog : getRunningDialogList()) {
      if (baseDialog instanceof WaitDialog && baseDialog.isShow() && baseDialog.getOwnActivity() == paramActivity)
        return (WaitDialog)baseDialog; 
    } 
    return instanceBuild();
  }
  
  public static CharSequence getMessage() {
    return (me()).message;
  }
  
  public static int getType() {
    return (me()).showType;
  }
  
  protected static WaitDialog instanceBuild() {
    WeakReference<WaitDialog> weakReference = new WeakReference<>(new WaitDialog());
    me = weakReference;
    return weakReference.get();
  }
  
  protected static WaitDialog me() {
    for (BaseDialog baseDialog : getRunningDialogList()) {
      if (baseDialog instanceof WaitDialog && baseDialog.isShow() && baseDialog.getOwnActivity() == getTopActivity())
        return (WaitDialog)baseDialog; 
    } 
    WeakReference<WaitDialog> weakReference = me;
    return (weakReference == null || weakReference.get() == null) ? instanceBuild() : me.get();
  }
  
  protected static boolean noInstance() {
    Activity activity = getTopActivity();
    boolean bool = false;
    if (activity != null && getTopActivity() instanceof Activity && getInstance(getTopActivity()) != null)
      return false; 
    WeakReference<WaitDialog> weakReference = me;
    if (weakReference == null || weakReference.get() == null || ((WaitDialog)me.get()).getOwnActivity() == null || ((WaitDialog)me.get()).getOwnActivity() != getTopActivity())
      bool = true; 
    return bool;
  }
  
  protected static boolean noInstance(Activity paramActivity) {
    Activity activity = getTopActivity();
    boolean bool = false;
    if (activity != null && getInstance(paramActivity) != null)
      return false; 
    WeakReference<WaitDialog> weakReference = me;
    if (weakReference == null || weakReference.get() == null || ((WaitDialog)me.get()).getOwnActivity() == null || ((WaitDialog)me.get()).getOwnActivity() != paramActivity)
      bool = true; 
    return bool;
  }
  
  private void setDialogImpl(DialogImpl paramDialogImpl) {
    WeakReference<DialogImpl> weakReference = this.dialogImpl;
    if (weakReference != null && weakReference.get() != paramDialogImpl)
      this.dialogImpl = new WeakReference<>(paramDialogImpl); 
  }
  
  public static WaitDialog setMessage(int paramInt) {
    me().preMessage(paramInt);
    me().refreshUI();
    return me();
  }
  
  public static WaitDialog setMessage(CharSequence paramCharSequence) {
    me().preMessage(paramCharSequence);
    me().refreshUI();
    return me();
  }
  
  public static WaitDialog show(float paramFloat) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(TYPE.NONE);
    me().setProgress(paramFloat);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(int paramInt) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramInt, TYPE.NONE);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(int paramInt, float paramFloat) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramInt, TYPE.NONE);
    me().setProgress(paramFloat);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(Activity paramActivity, float paramFloat) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(TYPE.NONE);
    waitDialog.setProgress(paramFloat);
    if (bool)
      showWithInstance(waitDialog, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, int paramInt) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramInt, TYPE.NONE);
    if (bool)
      showWithInstance(waitDialog, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, int paramInt, float paramFloat) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramInt, TYPE.NONE);
    waitDialog.setProgress(paramFloat);
    if (bool)
      showWithInstance(waitDialog, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, CharSequence paramCharSequence) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramCharSequence, TYPE.NONE);
    if (bool)
      showWithInstance(waitDialog, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, CharSequence paramCharSequence, float paramFloat) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramCharSequence, TYPE.NONE);
    waitDialog.setProgress(paramFloat);
    if (bool)
      showWithInstance(waitDialog, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(CharSequence paramCharSequence) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramCharSequence, TYPE.NONE);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(CharSequence paramCharSequence, float paramFloat) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramCharSequence, TYPE.NONE);
    me().setProgress(paramFloat);
    showWithInstance(bool);
    return me();
  }
  
  protected static void showWithInstance(WaitDialog paramWaitDialog, Activity paramActivity) {
    if (paramActivity == null) {
      paramWaitDialog.show();
    } else {
      paramWaitDialog.show(paramActivity);
    } 
  }
  
  protected static void showWithInstance(boolean paramBoolean) {
    if (paramBoolean) {
      me().show();
    } else {
      me().refreshUI();
    } 
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void doDismiss() {
    runOnMain(new Runnable() {
          final WaitDialog this$0;
          
          public void run() {
            if (WaitDialog.this.getDialogImpl() != null)
              WaitDialog.this.getDialogImpl().doDismiss(null); 
          }
        });
  }
  
  public int getBackgroundColor() {
    return this.backgroundColor;
  }
  
  public View getCustomView() {
    OnBindView<WaitDialog> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    WeakReference<DialogImpl> weakReference = this.dialogImpl;
    return (weakReference == null) ? null : weakReference.get();
  }
  
  public DialogLifecycleCallback<WaitDialog> getDialogLifecycleCallback() {
    DialogLifecycleCallback<WaitDialog> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<WaitDialog> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<WaitDialog>() {
          final WaitDialog this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public DialogXAnimInterface<WaitDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public CharSequence getMessageContent() {
    return this.message;
  }
  
  public TextInfo getMessageTextInfo() {
    return this.messageTextInfo;
  }
  
  public OnBackPressedListener<WaitDialog> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<WaitDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public float getProgress() {
    return this.waitProgress;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
  }
  
  protected View getWaitDialogView() {
    WeakReference<View> weakReference = this.dialogView;
    return (weakReference == null) ? null : weakReference.get();
  }
  
  public boolean isBkgInterceptTouch() {
    return this.bkgInterceptTouch;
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
    return DialogX.cancelableTipDialog;
  }
  
  public boolean isLightTheme() {
    boolean bool;
    if (DialogX.tipTheme == null)
      return super.isLightTheme(); 
    if (DialogX.tipTheme == DialogX.THEME.LIGHT) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected WaitDialog preMessage(int paramInt) {
    this.message = getString(paramInt);
    return this;
  }
  
  protected WaitDialog preMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    return this;
  }
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final WaitDialog this$0;
          
          public void run() {
            if (WaitDialog.this.getDialogImpl() != null)
              WaitDialog.this.getDialogImpl().refreshView(); 
          }
        });
  }
  
  public WaitDialog removeCustomView() {
    this.onBindView.clean();
    refreshUI();
    return this;
  }
  
  public void restartDialog() {
    refreshUI();
  }
  
  public WaitDialog setAnimResId(int paramInt1, int paramInt2) {
    this.customEnterAnimResId = paramInt1;
    this.customExitAnimResId = paramInt2;
    return this;
  }
  
  public WaitDialog setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    refreshUI();
    return this;
  }
  
  public WaitDialog setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    refreshUI();
    return this;
  }
  
  public WaitDialog setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public WaitDialog setCancelable(boolean paramBoolean) {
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
  
  public WaitDialog setCustomView(OnBindView<WaitDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public WaitDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public WaitDialog setDialogLifecycleCallback(DialogLifecycleCallback<WaitDialog> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(me()); 
    return this;
  }
  
  public WaitDialog setDialogXAnimImpl(DialogXAnimInterface<WaitDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public WaitDialog setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public WaitDialog setEnterAnimResId(int paramInt) {
    this.customEnterAnimResId = paramInt;
    return this;
  }
  
  public WaitDialog setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public WaitDialog setExitAnimResId(int paramInt) {
    this.customExitAnimResId = paramInt;
    return this;
  }
  
  public WaitDialog setMaskColor(int paramInt) {
    this.maskColor = paramInt;
    refreshUI();
    return this;
  }
  
  public WaitDialog setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    refreshUI();
    return this;
  }
  
  public WaitDialog setMessageContent(int paramInt) {
    this.message = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public WaitDialog setMessageContent(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public WaitDialog setMessageTextInfo(TextInfo paramTextInfo) {
    this.messageTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public WaitDialog setOnBackPressedListener(OnBackPressedListener<WaitDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    refreshUI();
    return this;
  }
  
  public WaitDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<WaitDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public WaitDialog setProgress(float paramFloat) {
    this.waitProgress = paramFloat;
    refreshUI();
    return this;
  }
  
  public WaitDialog setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public WaitDialog setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public WaitDialog setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  protected void setTip(int paramInt, TYPE paramTYPE) {
    this.message = getString(paramInt);
    showTip(paramTYPE);
    refreshUI();
  }
  
  protected void setTip(TYPE paramTYPE) {
    showTip(paramTYPE);
  }
  
  protected void setTip(CharSequence paramCharSequence, TYPE paramTYPE) {
    this.message = paramCharSequence;
    showTip(paramTYPE);
    refreshUI();
  }
  
  protected void setTipShowDuration(long paramLong) {
    this.tipShowDuration = paramLong;
    showTip(this.readyTipType);
  }
  
  public WaitDialog setTipType(TYPE paramTYPE) {
    showTip(paramTYPE);
    return this;
  }
  
  protected void setWaitDialogView(View paramView) {
    this.dialogView = new WeakReference<>(paramView);
  }
  
  public WaitDialog show() {
    beforeShow();
    runOnMain(new Runnable() {
          final WaitDialog this$0;
          
          public void run() {
            int j = R.layout.layout_dialogx_wait;
            int i = j;
            if (WaitDialog.this.style.overrideWaitTipRes() != null) {
              i = j;
              if (WaitDialog.this.style.overrideWaitTipRes().overrideWaitLayout(WaitDialog.this.isLightTheme()) != 0)
                i = WaitDialog.this.style.overrideWaitTipRes().overrideWaitLayout(WaitDialog.this.isLightTheme()); 
            } 
            WaitDialog.this.dialogImpl = new WeakReference<>(new WaitDialog.DialogImpl(i));
            if (WaitDialog.this.getDialogImpl() != null) {
              WaitDialog.this.getDialogImpl().lazyCreate();
              if (WaitDialog.this.getWaitDialogView() != null) {
                WaitDialog.this.getWaitDialogView().setTag(WaitDialog.this);
                WaitDialog.show(WaitDialog.this.getWaitDialogView());
              } 
            } 
          }
        });
    return this;
  }
  
  public WaitDialog show(final Activity activity) {
    beforeShow();
    activity.runOnUiThread(new Runnable() {
          final WaitDialog this$0;
          
          final Activity val$activity;
          
          public void run() {
            int j = R.layout.layout_dialogx_wait;
            int i = j;
            if (WaitDialog.this.style.overrideWaitTipRes() != null) {
              i = j;
              if (WaitDialog.this.style.overrideWaitTipRes().overrideWaitLayout(WaitDialog.this.isLightTheme()) != 0)
                i = WaitDialog.this.style.overrideWaitTipRes().overrideWaitLayout(WaitDialog.this.isLightTheme()); 
            } 
            WaitDialog.this.dialogImpl = new WeakReference<>(new WaitDialog.DialogImpl(i));
            if (WaitDialog.this.getDialogImpl() != null) {
              WaitDialog.this.getDialogImpl().lazyCreate();
              if (WaitDialog.this.getWaitDialogView() != null) {
                WaitDialog.this.getWaitDialogView().setTag(WaitDialog.this);
                WaitDialog.show(activity, WaitDialog.this.getWaitDialogView());
              } 
            } 
          }
        });
    return this;
  }
  
  protected void showTip(int paramInt, TYPE paramTYPE) {
    this.showType = paramTYPE.ordinal();
    this.message = getString(paramInt);
    this.readyTipType = paramTYPE;
    show();
  }
  
  protected void showTip(Activity paramActivity, int paramInt, TYPE paramTYPE) {
    this.showType = paramTYPE.ordinal();
    this.message = getString(paramInt);
    this.readyTipType = paramTYPE;
    show(paramActivity);
  }
  
  protected void showTip(Activity paramActivity, CharSequence paramCharSequence, TYPE paramTYPE) {
    this.showType = paramTYPE.ordinal();
    this.message = paramCharSequence;
    this.readyTipType = paramTYPE;
    show(paramActivity);
  }
  
  protected void showTip(TYPE paramTYPE) {
    if (this.readyTipType == paramTYPE)
      return; 
    this.showType = paramTYPE.ordinal();
    this.readyTipType = paramTYPE;
    if (getDialogImpl() != null)
      getDialogImpl().showTip(paramTYPE); 
  }
  
  protected void showTip(CharSequence paramCharSequence, TYPE paramTYPE) {
    this.showType = paramTYPE.ordinal();
    this.message = paramCharSequence;
    this.readyTipType = paramTYPE;
    show();
  }
  
  protected void shutdown() {
    dismiss();
  }
  
  public class DialogImpl implements DialogConvertViewInterface {
    public MaxRelativeLayout bkg;
    
    public BlurView blurView;
    
    public RelativeLayout boxCustomView;
    
    public RelativeLayout boxProgress;
    
    public DialogXBaseRelativeLayout boxRoot;
    
    private int layoutResId;
    
    private float oldProgress;
    
    public ProgressViewInterface progressView;
    
    final WaitDialog this$0;
    
    public TextView txtInfo;
    
    public DialogImpl(int param1Int) {
      this.layoutResId = param1Int;
    }
    
    public DialogImpl(View param1View) {
      ProgressView progressView;
      if (param1View == null)
        return; 
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.bkg = (MaxRelativeLayout)param1View.findViewById(R.id.bkg);
      this.blurView = (BlurView)param1View.findViewById(R.id.blurView);
      this.boxProgress = (RelativeLayout)param1View.findViewById(R.id.box_progress);
      View view2 = (View)WaitDialog.this.style.overrideWaitTipRes().overrideWaitView((Context)BaseDialog.getTopActivity(), WaitDialog.this.isLightTheme());
      View view1 = view2;
      if (view2 == null)
        progressView = new ProgressView((Context)BaseDialog.getTopActivity()); 
      this.progressView = (ProgressViewInterface)progressView;
      this.boxProgress.addView((View)progressView, (ViewGroup.LayoutParams)new RelativeLayout.LayoutParams(-1, -1));
      this.boxCustomView = (RelativeLayout)param1View.findViewById(R.id.box_customView);
      this.txtInfo = (TextView)param1View.findViewById(R.id.txt_info);
      init();
      WaitDialog.this.setDialogImpl(this);
      refreshView();
    }
    
    public void doDismiss(final View v) {
      if (this.boxRoot == null)
        return; 
      if (BaseDialog.getTopActivity() == null)
        return; 
      if (!WaitDialog.this.dismissAnimFlag) {
        WaitDialog.access$3802(WaitDialog.this, true);
        this.boxRoot.post(new Runnable() {
              final WaitDialog.DialogImpl this$1;
              
              final View val$v;
              
              public void run() {
                View view = v;
                if (view != null)
                  view.setEnabled(false); 
                WaitDialog.DialogImpl.this.getDialogXAnimImpl().doExitAnim(WaitDialog.this, new ObjectRunnable<Float>() {
                      final WaitDialog.DialogImpl.null this$2;
                      
                      public void run(Float param3Float) {
                        if (WaitDialog.DialogImpl.this.boxRoot != null)
                          WaitDialog.DialogImpl.this.boxRoot.setBkgAlpha(param3Float.floatValue()); 
                        if (param3Float.floatValue() == 0.0F) {
                          if (WaitDialog.DialogImpl.this.boxRoot != null)
                            WaitDialog.DialogImpl.this.boxRoot.setVisibility(8); 
                          WaitDialog.dismiss(WaitDialog.this.getWaitDialogView());
                        } 
                      }
                    });
              }
            });
      } 
    }
    
    protected DialogXAnimInterface<WaitDialog> getDialogXAnimImpl() {
      if (WaitDialog.this.dialogXAnimImpl == null)
        WaitDialog.this.dialogXAnimImpl = new DialogXAnimInterface<WaitDialog>() {
            final WaitDialog.DialogImpl this$1;
            
            public void doExitAnim(WaitDialog param2WaitDialog, final ObjectRunnable<Float> animProgress) {
              Context context;
              Activity activity2 = BaseDialog.getTopActivity();
              Activity activity1 = activity2;
              if (activity2 == null)
                context = WaitDialog.DialogImpl.this.boxRoot.getContext(); 
              if (context == null)
                return; 
              int i = R.anim.anim_dialogx_default_exit;
              if (WaitDialog.overrideExitAnimRes != 0)
                i = WaitDialog.overrideExitAnimRes; 
              if (WaitDialog.this.customExitAnimResId != 0)
                i = WaitDialog.this.customExitAnimResId; 
              Animation animation = AnimationUtils.loadAnimation(context, i);
              long l = animation.getDuration();
              if (WaitDialog.overrideExitDuration >= 0)
                l = WaitDialog.overrideExitDuration; 
              if (WaitDialog.this.exitAnimDuration != -1L)
                l = WaitDialog.this.exitAnimDuration; 
              animation.setDuration(l);
              animation.setInterpolator((Interpolator)new AccelerateInterpolator());
              WaitDialog.DialogImpl.this.bkg.startAnimation(animation);
              WaitDialog.DialogImpl.this.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator()).setDuration(l);
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
              valueAnimator.setDuration(l);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final WaitDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
            
            public void doShowAnim(WaitDialog param2WaitDialog, final ObjectRunnable<Float> animProgress) {
              int i = R.anim.anim_dialogx_default_enter;
              if (WaitDialog.overrideEnterAnimRes != 0)
                i = WaitDialog.overrideEnterAnimRes; 
              if (WaitDialog.this.customEnterAnimResId != 0)
                i = WaitDialog.this.customEnterAnimResId; 
              Animation animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
              long l = animation.getDuration();
              animation.setInterpolator((Interpolator)new DecelerateInterpolator());
              if (WaitDialog.overrideEnterDuration >= 0)
                l = WaitDialog.overrideEnterDuration; 
              if (WaitDialog.this.enterAnimDuration >= 0L)
                l = WaitDialog.this.enterAnimDuration; 
              animation.setDuration(l);
              WaitDialog.DialogImpl.this.bkg.startAnimation(animation);
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
              valueAnimator.setDuration(l);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final WaitDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
              WaitDialog.DialogImpl.this.boxRoot.animate().setDuration(l).alpha(1.0F).setInterpolator((TimeInterpolator)new DecelerateInterpolator()).setListener(null);
            }
          }; 
      return WaitDialog.this.dialogXAnimImpl;
    }
    
    public void init() {
      if (WaitDialog.this.messageTextInfo == null)
        WaitDialog.this.messageTextInfo = DialogX.tipTextInfo; 
      if (WaitDialog.this.backgroundColor == -1)
        WaitDialog.access$1202(WaitDialog.this, DialogX.tipBackgroundColor); 
      if (WaitDialog.this.style.overrideWaitTipRes() == null) {
        this.blurView.setRadiusPx(WaitDialog.this.dip2px(15.0F));
      } else {
        int i;
        BlurView blurView = this.blurView;
        if (WaitDialog.this.style.overrideWaitTipRes().overrideRadiusPx() < 0) {
          i = WaitDialog.this.dip2px(15.0F);
        } else {
          i = WaitDialog.this.style.overrideWaitTipRes().overrideRadiusPx();
        } 
        blurView.setRadiusPx(i);
      } 
      this.boxRoot.setClickable(true);
      this.boxRoot.setParentDialog(WaitDialog.me());
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final WaitDialog.DialogImpl this$1;
            
            public void onDismiss() {
              WaitDialog.access$2102(WaitDialog.this, false);
              WaitDialog.this.getDialogLifecycleCallback().onDismiss(WaitDialog.me());
              if (WaitDialog.this.dialogImpl != null)
                WaitDialog.this.dialogImpl.clear(); 
              WaitDialog.this.dialogImpl = null;
              if (WaitDialog.this.dialogView != null)
                WaitDialog.this.dialogView.clear(); 
              WaitDialog.access$2202(WaitDialog.this, (WeakReference)null);
              WaitDialog.this.dialogLifecycleCallback = null;
              if (WaitDialog.me != null)
                WaitDialog.me.clear(); 
              WaitDialog.me = null;
              WaitDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              WaitDialog.access$1602(WaitDialog.this, true);
              WaitDialog.access$1702(WaitDialog.this, false);
              WaitDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              WaitDialog.DialogImpl.this.boxRoot.setAlpha(0.0F);
              WaitDialog.DialogImpl.this.bkg.post(new Runnable() {
                    final WaitDialog.DialogImpl.null this$2;
                    
                    public void run() {
                      if (BaseDialog.getTopActivity() == null)
                        return; 
                      WaitDialog.DialogImpl.this.getDialogXAnimImpl().doShowAnim(WaitDialog.this, new ObjectRunnable<Float>() {
                            final WaitDialog.DialogImpl.null.null this$3;
                            
                            public void run(Float param4Float) {
                              WaitDialog.DialogImpl.this.boxRoot.setBkgAlpha(param4Float.floatValue());
                            }
                          });
                      WaitDialog.this.onDialogShow();
                      WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.me());
                      WaitDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
                    }
                  });
            }
          });
      if (WaitDialog.this.readyTipType != null) {
        this.progressView.noLoading();
        ((View)this.progressView).postDelayed(new Runnable() {
              final WaitDialog.DialogImpl this$1;
              
              public void run() {
                WaitDialog.DialogImpl dialogImpl = WaitDialog.DialogImpl.this;
                dialogImpl.showTip(WaitDialog.this.readyTipType);
              }
            },  100L);
      } 
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final WaitDialog.DialogImpl this$1;
            
            public boolean onBackPressed() {
              if (WaitDialog.this.onBackPressedListener != null) {
                if (WaitDialog.this.onBackPressedListener.onBackPressed(WaitDialog.this))
                  WaitDialog.dismiss(); 
              } else if (WaitDialog.this.isCancelable()) {
                WaitDialog.dismiss();
              } 
              return true;
            }
          });
      WaitDialog.this.onDialogInit();
    }
    
    public void lazyCreate() {
      ProgressView progressView;
      View view3 = WaitDialog.this.createView(this.layoutResId);
      if (view3 == null)
        return; 
      WaitDialog.this.setWaitDialogView(view3);
      this.boxRoot = (DialogXBaseRelativeLayout)view3.findViewById(R.id.box_root);
      this.bkg = (MaxRelativeLayout)view3.findViewById(R.id.bkg);
      this.blurView = (BlurView)view3.findViewById(R.id.blurView);
      this.boxProgress = (RelativeLayout)view3.findViewById(R.id.box_progress);
      View view2 = (View)WaitDialog.this.style.overrideWaitTipRes().overrideWaitView((Context)BaseDialog.getTopActivity(), WaitDialog.this.isLightTheme());
      View view1 = view2;
      if (view2 == null)
        progressView = new ProgressView((Context)BaseDialog.getTopActivity()); 
      this.progressView = (ProgressViewInterface)progressView;
      this.boxProgress.addView((View)progressView, (ViewGroup.LayoutParams)new RelativeLayout.LayoutParams(-1, -1));
      this.boxCustomView = (RelativeLayout)view3.findViewById(R.id.box_customView);
      this.txtInfo = (TextView)view3.findViewById(R.id.txt_info);
      init();
      WaitDialog.this.setDialogImpl(this);
      refreshView();
    }
    
    public void refreshView() {
      if (this.boxRoot != null && BaseDialog.getTopActivity() != null) {
        this.bkg.setMaxWidth(WaitDialog.this.getMaxWidth());
        if (WaitDialog.this.style.overrideWaitTipRes() != null) {
          int j = WaitDialog.this.style.overrideWaitTipRes().overrideBackgroundColorRes(WaitDialog.this.isLightTheme());
          int i = j;
          if (j == 0)
            if (WaitDialog.this.isLightTheme()) {
              i = R.color.dialogxWaitBkgDark;
            } else {
              i = R.color.dialogxWaitBkgLight;
            }  
          BlurView blurView = this.blurView;
          if (blurView != null) {
            if (WaitDialog.this.backgroundColor == -1) {
              i = WaitDialog.this.getResources().getColor(i);
            } else {
              i = WaitDialog.this.backgroundColor;
            } 
            blurView.setOverlayColor(i);
            this.blurView.setUseBlur(WaitDialog.this.style.overrideWaitTipRes().blurBackground());
          } 
          j = WaitDialog.this.style.overrideWaitTipRes().overrideTextColorRes(WaitDialog.this.isLightTheme());
          i = j;
          if (j == 0)
            if (WaitDialog.this.isLightTheme()) {
              i = R.color.white;
            } else {
              i = R.color.black;
            }  
          this.txtInfo.setTextColor(WaitDialog.this.getResources().getColor(i));
          this.progressView.setColor(WaitDialog.this.getResources().getColor(i));
        } else if (WaitDialog.this.isLightTheme()) {
          BlurView blurView = this.blurView;
          if (blurView != null) {
            int i;
            if (WaitDialog.this.backgroundColor == -1) {
              i = WaitDialog.this.getResources().getColor(R.color.dialogxWaitBkgDark);
            } else {
              i = WaitDialog.this.backgroundColor;
            } 
            blurView.setOverlayColor(i);
          } 
          this.progressView.setColor(-1);
          this.txtInfo.setTextColor(-1);
        } else {
          BlurView blurView = this.blurView;
          if (blurView != null) {
            int i;
            if (WaitDialog.this.backgroundColor == -1) {
              i = WaitDialog.this.getResources().getColor(R.color.dialogxWaitBkgLight);
            } else {
              i = WaitDialog.this.backgroundColor;
            } 
            blurView.setOverlayColor(i);
          } 
          this.progressView.setColor(-16777216);
          this.txtInfo.setTextColor(-16777216);
        } 
        if (DialogX.tipProgressColor != -1)
          this.progressView.setColor(DialogX.tipProgressColor); 
        if (WaitDialog.this.waitProgress >= 0.0F && WaitDialog.this.waitProgress <= 1.0F && this.oldProgress != WaitDialog.this.waitProgress) {
          this.progressView.progress(WaitDialog.this.waitProgress);
          this.oldProgress = WaitDialog.this.waitProgress;
        } 
        if (WaitDialog.this.backgroundRadius > -1.0F) {
          BlurView blurView = this.blurView;
          if (blurView != null)
            blurView.setRadiusPx(WaitDialog.this.backgroundRadius); 
          this.bkg.setOutlineProvider(new ViewOutlineProvider() {
                final WaitDialog.DialogImpl this$1;
                
                public void getOutline(View param2View, Outline param2Outline) {
                  param2Outline.setRoundRect(0, 0, param2View.getWidth(), param2View.getHeight(), WaitDialog.this.backgroundRadius);
                }
              });
          this.bkg.setClipToOutline(true);
        } 
        WaitDialog waitDialog = WaitDialog.this;
        waitDialog.showText(this.txtInfo, waitDialog.message);
        BaseDialog.useTextInfo(this.txtInfo, WaitDialog.this.messageTextInfo);
        if (WaitDialog.this.maskColor != -1)
          this.boxRoot.setBackgroundColor(WaitDialog.this.maskColor); 
        if (WaitDialog.this.onBindView != null && WaitDialog.this.onBindView.getCustomView() != null) {
          WaitDialog.this.onBindView.bindParent((ViewGroup)this.boxCustomView, WaitDialog.this);
          this.boxCustomView.setVisibility(0);
          this.boxProgress.setVisibility(8);
        } else {
          this.boxCustomView.setVisibility(8);
          this.boxProgress.setVisibility(0);
        } 
        if (WaitDialog.this.bkgInterceptTouch) {
          if (WaitDialog.this.isCancelable()) {
            this.boxRoot.setOnClickListener(new View.OnClickListener() {
                  final WaitDialog.DialogImpl this$1;
                  
                  public void onClick(View param2View) {
                    if (WaitDialog.this.onBackgroundMaskClickListener == null || !WaitDialog.this.onBackgroundMaskClickListener.onClick(WaitDialog.this, param2View))
                      WaitDialog.DialogImpl.this.doDismiss(param2View); 
                  }
                });
          } else {
            this.boxRoot.setOnClickListener(null);
          } 
        } else {
          this.boxRoot.setClickable(false);
        } 
        WaitDialog.this.onDialogRefreshUI();
      } 
    }
    
    public void showTip(final WaitDialog.TYPE tip) {
      WaitDialog.runOnMain(new Runnable() {
            final WaitDialog.DialogImpl this$1;
            
            final WaitDialog.TYPE val$tip;
            
            public void run() {
              WaitDialog.this.showType = tip.ordinal();
              if (WaitDialog.DialogImpl.this.progressView == null)
                return; 
              int i = WaitDialog.null.$SwitchMap$com$kongzue$dialogx$dialogs$WaitDialog$TYPE[tip.ordinal()];
              if (i != 1) {
                if (i != 2) {
                  if (i != 3) {
                    if (i == 4)
                      WaitDialog.DialogImpl.this.progressView.error(); 
                  } else {
                    WaitDialog.DialogImpl.this.progressView.warning();
                  } 
                } else {
                  WaitDialog.DialogImpl.this.progressView.success();
                } 
                if (WaitDialog.DialogImpl.this.boxProgress != null && WaitDialog.DialogImpl.this.boxProgress.getVisibility() == 0) {
                  WaitDialog.DialogImpl.this.progressView.whenShowTick(new Runnable() {
                        final WaitDialog.DialogImpl.null this$2;
                        
                        public void run() {
                          WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.this);
                          WaitDialog.DialogImpl.this.refreshView();
                          if (WaitDialog.this.tipShowDuration > 0L)
                            ((View)WaitDialog.DialogImpl.this.progressView).postDelayed(new Runnable() {
                                  final WaitDialog.DialogImpl.null.null this$3;
                                  
                                  public void run() {
                                    if (WaitDialog.this.showType > -1)
                                      WaitDialog.DialogImpl.this.doDismiss(null); 
                                  }
                                },  WaitDialog.this.tipShowDuration); 
                        }
                      });
                } else {
                  WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.this);
                  WaitDialog.DialogImpl.this.refreshView();
                  if (WaitDialog.this.tipShowDuration > 0L)
                    WaitDialog.runOnMainDelay(new Runnable() {
                          final WaitDialog.DialogImpl.null this$2;
                          
                          public void run() {
                            if (WaitDialog.this.showType > -1)
                              WaitDialog.DialogImpl.this.doDismiss(null); 
                          }
                        },  WaitDialog.this.tipShowDuration); 
                } 
                return;
              } 
              WaitDialog.DialogImpl.this.progressView.loading();
            }
          });
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final WaitDialog.DialogImpl this$1;
    
    public void onDismiss() {
      WaitDialog.access$2102(WaitDialog.this, false);
      WaitDialog.this.getDialogLifecycleCallback().onDismiss(WaitDialog.me());
      if (WaitDialog.this.dialogImpl != null)
        WaitDialog.this.dialogImpl.clear(); 
      WaitDialog.this.dialogImpl = null;
      if (WaitDialog.this.dialogView != null)
        WaitDialog.this.dialogView.clear(); 
      WaitDialog.access$2202(WaitDialog.this, (WeakReference)null);
      WaitDialog.this.dialogLifecycleCallback = null;
      if (WaitDialog.me != null)
        WaitDialog.me.clear(); 
      WaitDialog.me = null;
      WaitDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      WaitDialog.access$1602(WaitDialog.this, true);
      WaitDialog.access$1702(WaitDialog.this, false);
      WaitDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      this.this$1.boxRoot.setAlpha(0.0F);
      this.this$1.bkg.post(new Runnable() {
            final WaitDialog.DialogImpl.null this$2;
            
            public void run() {
              if (BaseDialog.getTopActivity() == null)
                return; 
              this.this$2.this$1.getDialogXAnimImpl().doShowAnim(WaitDialog.this, new ObjectRunnable<Float>() {
                    final WaitDialog.DialogImpl.null.null this$3;
                    
                    public void run(Float param4Float) {
                      this.this$3.this$2.this$1.boxRoot.setBkgAlpha(param4Float.floatValue());
                    }
                  });
              WaitDialog.this.onDialogShow();
              WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.me());
              WaitDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
            }
          });
    }
  }
  
  class null implements Runnable {
    final WaitDialog.DialogImpl.null this$2;
    
    public void run() {
      if (BaseDialog.getTopActivity() == null)
        return; 
      this.this$2.this$1.getDialogXAnimImpl().doShowAnim(WaitDialog.this, new ObjectRunnable<Float>() {
            final WaitDialog.DialogImpl.null.null this$3;
            
            public void run(Float param4Float) {
              this.this$3.this$2.this$1.boxRoot.setBkgAlpha(param4Float.floatValue());
            }
          });
      WaitDialog.this.onDialogShow();
      WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.me());
      WaitDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final WaitDialog.DialogImpl.null.null this$3;
    
    public void run(Float param1Float) {
      this.this$3.this$2.this$1.boxRoot.setBkgAlpha(param1Float.floatValue());
    }
  }
  
  class null implements Runnable {
    final WaitDialog.DialogImpl this$1;
    
    public void run() {
      WaitDialog.DialogImpl dialogImpl = this.this$1;
      dialogImpl.showTip(WaitDialog.this.readyTipType);
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final WaitDialog.DialogImpl this$1;
    
    public boolean onBackPressed() {
      if (WaitDialog.this.onBackPressedListener != null) {
        if (WaitDialog.this.onBackPressedListener.onBackPressed(WaitDialog.this))
          WaitDialog.dismiss(); 
      } else if (WaitDialog.this.isCancelable()) {
        WaitDialog.dismiss();
      } 
      return true;
    }
  }
  
  class null extends ViewOutlineProvider {
    final WaitDialog.DialogImpl this$1;
    
    public void getOutline(View param1View, Outline param1Outline) {
      param1Outline.setRoundRect(0, 0, param1View.getWidth(), param1View.getHeight(), WaitDialog.this.backgroundRadius);
    }
  }
  
  class null implements View.OnClickListener {
    final WaitDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (WaitDialog.this.onBackgroundMaskClickListener == null || !WaitDialog.this.onBackgroundMaskClickListener.onClick(WaitDialog.this, param1View))
        this.this$1.doDismiss(param1View); 
    }
  }
  
  class null implements Runnable {
    final WaitDialog.DialogImpl this$1;
    
    final View val$v;
    
    public void run() {
      View view = v;
      if (view != null)
        view.setEnabled(false); 
      this.this$1.getDialogXAnimImpl().doExitAnim(WaitDialog.this, new ObjectRunnable<Float>() {
            final WaitDialog.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              if (this.this$2.this$1.boxRoot != null)
                this.this$2.this$1.boxRoot.setBkgAlpha(param3Float.floatValue()); 
              if (param3Float.floatValue() == 0.0F) {
                if (this.this$2.this$1.boxRoot != null)
                  this.this$2.this$1.boxRoot.setVisibility(8); 
                WaitDialog.dismiss(WaitDialog.this.getWaitDialogView());
              } 
            }
          });
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final WaitDialog.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      if (this.this$2.this$1.boxRoot != null)
        this.this$2.this$1.boxRoot.setBkgAlpha(param1Float.floatValue()); 
      if (param1Float.floatValue() == 0.0F) {
        if (this.this$2.this$1.boxRoot != null)
          this.this$2.this$1.boxRoot.setVisibility(8); 
        WaitDialog.dismiss(WaitDialog.this.getWaitDialogView());
      } 
    }
  }
  
  class null extends DialogXAnimInterface<WaitDialog> {
    final WaitDialog.DialogImpl this$1;
    
    public void doExitAnim(WaitDialog param1WaitDialog, final ObjectRunnable<Float> animProgress) {
      Context context;
      Activity activity2 = BaseDialog.getTopActivity();
      Activity activity1 = activity2;
      if (activity2 == null)
        context = this.this$1.boxRoot.getContext(); 
      if (context == null)
        return; 
      int i = R.anim.anim_dialogx_default_exit;
      if (WaitDialog.overrideExitAnimRes != 0)
        i = WaitDialog.overrideExitAnimRes; 
      if (WaitDialog.this.customExitAnimResId != 0)
        i = WaitDialog.this.customExitAnimResId; 
      Animation animation = AnimationUtils.loadAnimation(context, i);
      long l = animation.getDuration();
      if (WaitDialog.overrideExitDuration >= 0)
        l = WaitDialog.overrideExitDuration; 
      if (WaitDialog.this.exitAnimDuration != -1L)
        l = WaitDialog.this.exitAnimDuration; 
      animation.setDuration(l);
      animation.setInterpolator((Interpolator)new AccelerateInterpolator());
      this.this$1.bkg.startAnimation(animation);
      this.this$1.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator()).setDuration(l);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
      valueAnimator.setDuration(l);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final WaitDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
    
    public void doShowAnim(WaitDialog param1WaitDialog, final ObjectRunnable<Float> animProgress) {
      int i = R.anim.anim_dialogx_default_enter;
      if (WaitDialog.overrideEnterAnimRes != 0)
        i = WaitDialog.overrideEnterAnimRes; 
      if (WaitDialog.this.customEnterAnimResId != 0)
        i = WaitDialog.this.customEnterAnimResId; 
      Animation animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
      long l = animation.getDuration();
      animation.setInterpolator((Interpolator)new DecelerateInterpolator());
      if (WaitDialog.overrideEnterDuration >= 0)
        l = WaitDialog.overrideEnterDuration; 
      if (WaitDialog.this.enterAnimDuration >= 0L)
        l = WaitDialog.this.enterAnimDuration; 
      animation.setDuration(l);
      this.this$1.bkg.startAnimation(animation);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.setDuration(l);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final WaitDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
      this.this$1.boxRoot.animate().setDuration(l).alpha(1.0F).setInterpolator((TimeInterpolator)new DecelerateInterpolator()).setListener(null);
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final WaitDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final WaitDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements Runnable {
    final WaitDialog.DialogImpl this$1;
    
    final WaitDialog.TYPE val$tip;
    
    public void run() {
      WaitDialog.this.showType = tip.ordinal();
      if (this.this$1.progressView == null)
        return; 
      int i = WaitDialog.null.$SwitchMap$com$kongzue$dialogx$dialogs$WaitDialog$TYPE[tip.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i == 4)
              this.this$1.progressView.error(); 
          } else {
            this.this$1.progressView.warning();
          } 
        } else {
          this.this$1.progressView.success();
        } 
        if (this.this$1.boxProgress != null && this.this$1.boxProgress.getVisibility() == 0) {
          this.this$1.progressView.whenShowTick(new Runnable() {
                final WaitDialog.DialogImpl.null this$2;
                
                public void run() {
                  WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.this);
                  this.this$2.this$1.refreshView();
                  if (WaitDialog.this.tipShowDuration > 0L)
                    ((View)this.this$2.this$1.progressView).postDelayed(new Runnable() {
                          final WaitDialog.DialogImpl.null.null this$3;
                          
                          public void run() {
                            if (WaitDialog.this.showType > -1)
                              this.this$3.this$2.this$1.doDismiss(null); 
                          }
                        },  WaitDialog.this.tipShowDuration); 
                }
              });
        } else {
          WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.this);
          this.this$1.refreshView();
          if (WaitDialog.this.tipShowDuration > 0L)
            WaitDialog.runOnMainDelay(new Runnable() {
                  final WaitDialog.DialogImpl.null this$2;
                  
                  public void run() {
                    if (WaitDialog.this.showType > -1)
                      this.this$2.this$1.doDismiss(null); 
                  }
                },  WaitDialog.this.tipShowDuration); 
        } 
        return;
      } 
      this.this$1.progressView.loading();
    }
  }
  
  class null implements Runnable {
    final WaitDialog.DialogImpl.null this$2;
    
    public void run() {
      WaitDialog.this.getDialogLifecycleCallback().onShow(WaitDialog.this);
      this.this$2.this$1.refreshView();
      if (WaitDialog.this.tipShowDuration > 0L)
        ((View)this.this$2.this$1.progressView).postDelayed(new Runnable() {
              final WaitDialog.DialogImpl.null.null this$3;
              
              public void run() {
                if (WaitDialog.this.showType > -1)
                  this.this$3.this$2.this$1.doDismiss(null); 
              }
            },  WaitDialog.this.tipShowDuration); 
    }
  }
  
  class null implements Runnable {
    final WaitDialog.DialogImpl.null.null this$3;
    
    public void run() {
      if (WaitDialog.this.showType > -1)
        this.this$3.this$2.this$1.doDismiss(null); 
    }
  }
  
  class null implements Runnable {
    final WaitDialog.DialogImpl.null this$2;
    
    public void run() {
      if (WaitDialog.this.showType > -1)
        this.this$2.this$1.doDismiss(null); 
    }
  }
  
  public enum TYPE {
    ERROR, NONE, SUCCESS, WARNING;
    
    private static final TYPE[] $VALUES;
    
    static {
      TYPE tYPE2 = new TYPE("NONE", 0);
      NONE = tYPE2;
      TYPE tYPE3 = new TYPE("SUCCESS", 1);
      SUCCESS = tYPE3;
      TYPE tYPE4 = new TYPE("WARNING", 2);
      WARNING = tYPE4;
      TYPE tYPE1 = new TYPE("ERROR", 3);
      ERROR = tYPE1;
      $VALUES = new TYPE[] { tYPE2, tYPE3, tYPE4, tYPE1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\WaitDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */