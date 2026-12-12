package com.kongzue.dialogx.dialogs;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.graphics.Outline;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewPropertyAnimator;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.ImageView;
import android.widget.LinearLayout;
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
import com.kongzue.dialogx.interfaces.NoTouchInterface;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.kongzue.dialogx.interfaces.OnDialogButtonClickListener;
import com.kongzue.dialogx.interfaces.OnSafeInsetsChangeListener;
import com.kongzue.dialogx.util.ObjectRunnable;
import com.kongzue.dialogx.util.TextInfo;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.CopyOnWriteArrayList;

public class PopTip extends BaseDialog implements NoTouchInterface {
  public static final int TIME_NO_AUTO_DISMISS_DELAY = -1;
  
  public static int overrideEnterAnimRes = 0;
  
  public static long overrideEnterDuration = -1L;
  
  public static int overrideExitAnimRes = 0;
  
  public static long overrideExitDuration = -1L;
  
  protected static List<PopTip> popTipList;
  
  protected DialogXStyle.PopTipSettings.ALIGN align;
  
  protected long autoDismissDelay;
  
  protected Timer autoDismissTimer;
  
  protected float backgroundRadius = -1.0F;
  
  protected int[] bodyMargin = new int[] { -1, -1, -1, -1 };
  
  protected CharSequence buttonText;
  
  protected TextInfo buttonTextInfo = (new TextInfo()).setBold(true);
  
  protected DialogImpl dialogImpl;
  
  protected DialogLifecycleCallback<PopTip> dialogLifecycleCallback;
  
  private View dialogView;
  
  protected DialogXAnimInterface<PopTip> dialogXAnimImpl;
  
  protected int enterAnimResId = 0;
  
  protected int exitAnimResId = 0;
  
  protected int iconResId;
  
  private boolean isHide;
  
  protected PopTip me = this;
  
  protected CharSequence message;
  
  protected TextInfo messageTextInfo;
  
  protected OnBindView<PopTip> onBindView;
  
  protected OnDialogButtonClickListener<PopTip> onButtonClickListener;
  
  protected OnDialogButtonClickListener<PopTip> onPopTipClickListener;
  
  protected boolean preRecycle = false;
  
  protected BaseDialog.BOOLEAN tintIcon;
  
  protected PopTip() {}
  
  public PopTip(int paramInt) {
    this.message = getString(paramInt);
  }
  
  public PopTip(int paramInt1, int paramInt2) {
    this.message = getString(paramInt1);
    this.buttonText = getString(paramInt2);
  }
  
  public PopTip(int paramInt1, int paramInt2, int paramInt3) {
    this.iconResId = paramInt1;
    this.message = getString(paramInt2);
    this.buttonText = getString(paramInt3);
  }
  
  public PopTip(int paramInt1, int paramInt2, int paramInt3, OnBindView<PopTip> paramOnBindView) {
    this.iconResId = paramInt1;
    this.message = getString(paramInt2);
    this.buttonText = getString(paramInt3);
    this.onBindView = paramOnBindView;
  }
  
  public PopTip(int paramInt1, int paramInt2, OnBindView<PopTip> paramOnBindView) {
    this.message = getString(paramInt1);
    this.buttonText = getString(paramInt2);
    this.onBindView = paramOnBindView;
  }
  
  public PopTip(int paramInt, OnBindView<PopTip> paramOnBindView) {
    this.message = getString(paramInt);
    this.onBindView = paramOnBindView;
  }
  
  public PopTip(int paramInt, CharSequence paramCharSequence) {
    this.iconResId = paramInt;
    this.message = paramCharSequence;
  }
  
  public PopTip(int paramInt, CharSequence paramCharSequence, OnBindView<PopTip> paramOnBindView) {
    this.iconResId = paramInt;
    this.message = paramCharSequence;
    this.onBindView = paramOnBindView;
  }
  
  public PopTip(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    this.iconResId = paramInt;
    this.message = paramCharSequence1;
    this.buttonText = paramCharSequence2;
  }
  
  public PopTip(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopTip> paramOnBindView) {
    this.iconResId = paramInt;
    this.message = paramCharSequence1;
    this.buttonText = paramCharSequence2;
    this.onBindView = paramOnBindView;
  }
  
  public PopTip(OnBindView<PopTip> paramOnBindView) {
    this.onBindView = paramOnBindView;
  }
  
  public PopTip(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
  }
  
  public PopTip(CharSequence paramCharSequence, OnBindView<PopTip> paramOnBindView) {
    this.message = paramCharSequence;
    this.onBindView = paramOnBindView;
  }
  
  public PopTip(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    this.message = paramCharSequence1;
    this.buttonText = paramCharSequence2;
  }
  
  public PopTip(CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopTip> paramOnBindView) {
    this.message = paramCharSequence1;
    this.buttonText = paramCharSequence2;
    this.onBindView = paramOnBindView;
  }
  
  public static PopTip build() {
    return new PopTip();
  }
  
  public static PopTip build(DialogXStyle paramDialogXStyle) {
    return (new PopTip()).setStyle(paramDialogXStyle);
  }
  
  public static PopTip build(OnBindView<PopTip> paramOnBindView) {
    return (new PopTip()).setCustomView(paramOnBindView);
  }
  
  private void moveUp() {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    //   4: ifnull -> 288
    //   7: aload_0
    //   8: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    //   11: getfield boxBody : Landroid/widget/LinearLayout;
    //   14: ifnull -> 288
    //   17: aload_0
    //   18: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    //   21: getfield boxBody : Landroid/widget/LinearLayout;
    //   24: astore #5
    //   26: aload_0
    //   27: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    //   30: ifnull -> 288
    //   33: aload #5
    //   35: ifnonnull -> 41
    //   38: goto -> 288
    //   41: aload_0
    //   42: getfield style : Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   45: invokevirtual popTipSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    //   48: ifnull -> 65
    //   51: aload_0
    //   52: aload_0
    //   53: getfield style : Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   56: invokevirtual popTipSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
    //   59: invokevirtual align : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    //   62: putfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    //   65: aload_0
    //   66: getfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    //   69: ifnonnull -> 79
    //   72: aload_0
    //   73: getstatic com/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN.TOP : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    //   76: putfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    //   79: getstatic com/kongzue/dialogx/dialogs/PopTip$6.$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopTipSettings$ALIGN : [I
    //   82: aload_0
    //   83: getfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    //   86: invokevirtual ordinal : ()I
    //   89: iaload
    //   90: istore_2
    //   91: iload_2
    //   92: iconst_1
    //   93: if_icmpeq -> 164
    //   96: iload_2
    //   97: iconst_2
    //   98: if_icmpeq -> 144
    //   101: iload_2
    //   102: iconst_3
    //   103: if_icmpeq -> 144
    //   106: iload_2
    //   107: iconst_4
    //   108: if_icmpeq -> 121
    //   111: iload_2
    //   112: iconst_5
    //   113: if_icmpeq -> 144
    //   116: fconst_0
    //   117: fstore_1
    //   118: goto -> 181
    //   121: aload #5
    //   123: invokevirtual getY : ()F
    //   126: aload #5
    //   128: invokevirtual getHeight : ()I
    //   131: i2f
    //   132: fadd
    //   133: aload #5
    //   135: invokevirtual getPaddingTop : ()I
    //   138: i2f
    //   139: fsub
    //   140: fstore_1
    //   141: goto -> 181
    //   144: aload #5
    //   146: invokevirtual getY : ()F
    //   149: aload #5
    //   151: invokevirtual getHeight : ()I
    //   154: i2f
    //   155: ldc_w 1.3
    //   158: fmul
    //   159: fsub
    //   160: fstore_1
    //   161: goto -> 181
    //   164: aload #5
    //   166: invokevirtual getY : ()F
    //   169: aload #5
    //   171: invokevirtual getHeight : ()I
    //   174: i2f
    //   175: ldc_w 1.3
    //   178: fmul
    //   179: fadd
    //   180: fstore_1
    //   181: aload #5
    //   183: invokevirtual getTag : ()Ljava/lang/Object;
    //   186: instanceof android/animation/ValueAnimator
    //   189: ifeq -> 203
    //   192: aload #5
    //   194: invokevirtual getTag : ()Ljava/lang/Object;
    //   197: checkcast android/animation/ValueAnimator
    //   200: invokevirtual end : ()V
    //   203: iconst_2
    //   204: newarray float
    //   206: dup
    //   207: iconst_0
    //   208: aload #5
    //   210: invokevirtual getY : ()F
    //   213: fastore
    //   214: dup
    //   215: iconst_1
    //   216: fload_1
    //   217: fastore
    //   218: invokestatic ofFloat : ([F)Landroid/animation/ValueAnimator;
    //   221: astore #6
    //   223: aload #5
    //   225: aload #6
    //   227: invokevirtual setTag : (Ljava/lang/Object;)V
    //   230: aload #6
    //   232: new com/kongzue/dialogx/dialogs/PopTip$2
    //   235: dup
    //   236: aload_0
    //   237: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopTip;)V
    //   240: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    //   243: aload_0
    //   244: getfield enterAnimDuration : J
    //   247: ldc2_w -1
    //   250: lcmp
    //   251: ifne -> 261
    //   254: ldc2_w 300
    //   257: lstore_3
    //   258: goto -> 266
    //   261: aload_0
    //   262: getfield enterAnimDuration : J
    //   265: lstore_3
    //   266: aload #6
    //   268: lload_3
    //   269: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
    //   272: new android/view/animation/DecelerateInterpolator
    //   275: dup
    //   276: fconst_2
    //   277: invokespecial <init> : (F)V
    //   280: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)V
    //   283: aload #6
    //   285: invokevirtual start : ()V
    //   288: return
  }
  
  public static PopTip show(int paramInt) {
    PopTip popTip = new PopTip(paramInt);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt1, int paramInt2) {
    PopTip popTip = new PopTip(paramInt1, paramInt2);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt1, int paramInt2, int paramInt3, OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramInt1, paramInt2, paramInt3, paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt1, int paramInt2, OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramInt1, paramInt2, paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt, OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramInt, paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt, CharSequence paramCharSequence) {
    PopTip popTip = new PopTip(paramInt, paramCharSequence);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt, CharSequence paramCharSequence, OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramInt, paramCharSequence, paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    PopTip popTip = new PopTip(paramInt, paramCharSequence1, paramCharSequence2);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramInt, paramCharSequence1, paramCharSequence2, paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(CharSequence paramCharSequence) {
    PopTip popTip = new PopTip(paramCharSequence);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(CharSequence paramCharSequence, OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramCharSequence, paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    PopTip popTip = new PopTip(paramCharSequence1, paramCharSequence2);
    popTip.show();
    return popTip;
  }
  
  public static PopTip show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopTip> paramOnBindView) {
    PopTip popTip = new PopTip(paramCharSequence1, paramCharSequence2, paramOnBindView);
    popTip.show();
    return popTip;
  }
  
  private void waitForDismiss() {
    this.preRecycle = true;
    List<PopTip> list = popTipList;
    if (list != null) {
      Iterator<PopTip> iterator = list.iterator();
      while (iterator.hasNext()) {
        if (!((PopTip)iterator.next()).preRecycle)
          return; 
      } 
      iterator = (new CopyOnWriteArrayList<>(popTipList)).iterator();
      while (iterator.hasNext())
        dismiss(((PopTip)iterator.next()).dialogView); 
    } 
  }
  
  public PopTip autoDismiss(long paramLong) {
    this.autoDismissDelay = paramLong;
    Timer timer = this.autoDismissTimer;
    if (timer != null)
      timer.cancel(); 
    if (paramLong < 0L)
      return this; 
    timer = new Timer();
    this.autoDismissTimer = timer;
    timer.schedule(new TimerTask() {
          final PopTip this$0;
          
          public void run() {
            PopTip.this.dismiss();
          }
        },  paramLong);
    return this;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void dismiss() {
    runOnMain(new Runnable() {
          final PopTip this$0;
          
          public void run() {
            if (PopTip.this.dialogImpl == null)
              return; 
            PopTip.this.dialogImpl.doDismiss(null);
          }
        });
  }
  
  public DialogXStyle.PopTipSettings.ALIGN getAlign() {
    return this.align;
  }
  
  public int getBackgroundColor() {
    return this.backgroundColor;
  }
  
  public CharSequence getButtonText() {
    return this.buttonText;
  }
  
  public TextInfo getButtonTextInfo() {
    return this.buttonTextInfo;
  }
  
  public View getCustomView() {
    OnBindView<PopTip> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogLifecycleCallback<PopTip> getDialogLifecycleCallback() {
    DialogLifecycleCallback<PopTip> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<PopTip> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<PopTip>() {
          final PopTip this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public DialogXAnimInterface<PopTip> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public int getIconResId() {
    return this.iconResId;
  }
  
  public int getMarginBottom() {
    return this.bodyMargin[3];
  }
  
  public int getMarginLeft() {
    return this.bodyMargin[0];
  }
  
  public int getMarginRight() {
    return this.bodyMargin[2];
  }
  
  public int getMarginTop() {
    return this.bodyMargin[1];
  }
  
  public CharSequence getMessage() {
    return this.message;
  }
  
  public TextInfo getMessageTextInfo() {
    return this.messageTextInfo;
  }
  
  public OnDialogButtonClickListener<PopTip> getOnButtonClickListener() {
    return this.onButtonClickListener;
  }
  
  public OnDialogButtonClickListener<PopTip> getOnPopTipClickListener() {
    return this.onPopTipClickListener;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
  }
  
  public void hide() {
    this.isHide = true;
    if (getDialogView() != null)
      getDialogView().setVisibility(8); 
  }
  
  public PopTip iconError() {
    setTintIcon(false);
    int j = R.mipmap.ico_dialogx_error;
    int i = j;
    if (getStyle().popTipSettings() != null) {
      i = j;
      if (getStyle().popTipSettings().defaultIconError() != 0)
        i = getStyle().popTipSettings().defaultIconError(); 
    } 
    setIconResId(i);
    return this;
  }
  
  public PopTip iconSuccess() {
    setTintIcon(false);
    int j = R.mipmap.ico_dialogx_success;
    int i = j;
    if (getStyle().popTipSettings() != null) {
      i = j;
      if (getStyle().popTipSettings().defaultIconSuccess() != 0)
        i = getStyle().popTipSettings().defaultIconSuccess(); 
    } 
    setIconResId(i);
    return this;
  }
  
  public PopTip iconWarning() {
    setTintIcon(false);
    int j = R.mipmap.ico_dialogx_warning;
    int i = j;
    if (getStyle().popTipSettings() != null) {
      i = j;
      if (getStyle().popTipSettings().defaultIconWarning() != 0)
        i = getStyle().popTipSettings().defaultIconWarning(); 
    } 
    setIconResId(i);
    return this;
  }
  
  @Deprecated
  public boolean isAutoTintIconInLightOrDarkMode() {
    return isTintIcon();
  }
  
  public boolean isCancelable() {
    return false;
  }
  
  public boolean isTintIcon() {
    boolean bool;
    if (this.tintIcon == null && getStyle().popTipSettings() != null)
      return getStyle().popTipSettings().tintIcon(); 
    if (this.tintIcon == BaseDialog.BOOLEAN.TRUE) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public PopTip noAutoDismiss() {
    autoDismiss(-1L);
    return this;
  }
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final PopTip this$0;
          
          public void run() {
            if (PopTip.this.dialogImpl != null)
              PopTip.this.dialogImpl.refreshView(); 
          }
        });
  }
  
  public PopTip removeCustomView() {
    this.onBindView.clean();
    refreshUI();
    return this;
  }
  
  public void resetAutoDismissTimer() {
    autoDismiss(this.autoDismissDelay);
  }
  
  public void restartDialog() {
    View view = this.dialogView;
    int i = 0;
    if (view != null) {
      dismiss(view);
      this.isShow = false;
    } 
    if ((getDialogImpl()).boxCustom != null)
      (getDialogImpl()).boxCustom.removeAllViews(); 
    if (DialogX.onlyOnePopTip) {
      List<PopTip> list = popTipList;
      if (list != null && !list.isEmpty()) {
        list = popTipList;
        PopTip popTip = list.get(list.size() - 1);
      } else {
        list = null;
      } 
      if (list != null)
        list.dismiss(); 
    } else if (popTipList != null) {
      while (i < popTipList.size()) {
        ((PopTip)popTipList.get(i)).moveUp();
        i++;
      } 
    } 
    if (popTipList == null)
      popTipList = new ArrayList<>(); 
    popTipList.add(this);
    if (isLightTheme()) {
      i = R.layout.layout_dialogx_poptip_material;
    } else {
      i = R.layout.layout_dialogx_poptip_material_dark;
    } 
    int j = i;
    if (this.style.popTipSettings() != null) {
      long l;
      if (this.style.popTipSettings().layout(isLightTheme()) != 0)
        i = this.style.popTipSettings().layout(isLightTheme()); 
      if (this.align == null)
        if (this.style.popTipSettings().align() == null) {
          this.align = DialogXStyle.PopTipSettings.ALIGN.BOTTOM;
        } else {
          this.align = this.style.popTipSettings().align();
        }  
      int m = this.style.popTipSettings().enterAnimResId(isLightTheme());
      int k = this.style.popTipSettings().exitAnimResId(isLightTheme());
      int n = this.enterAnimResId;
      j = n;
      if (n == 0) {
        n = overrideEnterAnimRes;
        j = n;
        if (n == 0)
          if (m != 0) {
            j = m;
          } else {
            j = R.anim.anim_dialogx_default_enter;
          }  
      } 
      this.enterAnimResId = j;
      m = this.exitAnimResId;
      j = m;
      if (m == 0) {
        m = overrideExitAnimRes;
        j = m;
        if (m == 0)
          if (k != 0) {
            j = k;
          } else {
            j = R.anim.anim_dialogx_default_exit;
          }  
      } 
      this.exitAnimResId = j;
      if (this.enterAnimDuration == -1L) {
        l = overrideEnterDuration;
      } else {
        l = this.enterAnimDuration;
      } 
      this.enterAnimDuration = l;
      if (this.exitAnimDuration == -1L) {
        l = overrideExitDuration;
      } else {
        l = this.exitAnimDuration;
      } 
      this.exitAnimDuration = l;
      j = i;
    } 
    this.enterAnimDuration = 0L;
    this.dialogView = createView(j);
    this.dialogImpl = new DialogImpl(this.dialogView);
    view = this.dialogView;
    if (view != null)
      view.setTag(this.me); 
    show(this.dialogView);
  }
  
  @Deprecated
  public PopTip setAlign(DialogXStyle.PopTipSettings.ALIGN paramALIGN) {
    this.align = paramALIGN;
    return this;
  }
  
  public PopTip setAnimResId(int paramInt1, int paramInt2) {
    this.enterAnimResId = paramInt1;
    this.exitAnimResId = paramInt2;
    return this;
  }
  
  @Deprecated
  public PopTip setAutoTintIconInLightOrDarkMode(boolean paramBoolean) {
    setTintIcon(paramBoolean);
    return this;
  }
  
  public PopTip setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    refreshUI();
    return this;
  }
  
  public PopTip setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    refreshUI();
    return this;
  }
  
  public PopTip setButton(int paramInt) {
    this.buttonText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public PopTip setButton(int paramInt, OnDialogButtonClickListener<PopTip> paramOnDialogButtonClickListener) {
    this.buttonText = getString(paramInt);
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public PopTip setButton(OnDialogButtonClickListener<PopTip> paramOnDialogButtonClickListener) {
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public PopTip setButton(CharSequence paramCharSequence) {
    this.buttonText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public PopTip setButton(CharSequence paramCharSequence, OnDialogButtonClickListener<PopTip> paramOnDialogButtonClickListener) {
    this.buttonText = paramCharSequence;
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public PopTip setButtonTextInfo(TextInfo paramTextInfo) {
    this.buttonTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public PopTip setCustomView(OnBindView<PopTip> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public PopTip setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public PopTip setDialogLifecycleCallback(DialogLifecycleCallback<PopTip> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public PopTip setDialogXAnimImpl(DialogXAnimInterface<PopTip> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public PopTip setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public PopTip setEnterAnimResId(int paramInt) {
    this.enterAnimResId = paramInt;
    return this;
  }
  
  public PopTip setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public PopTip setExitAnimResId(int paramInt) {
    this.exitAnimResId = paramInt;
    return this;
  }
  
  public PopTip setIconResId(int paramInt) {
    this.iconResId = paramInt;
    refreshUI();
    return this;
  }
  
  public PopTip setMargin(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int[] arrayOfInt = this.bodyMargin;
    arrayOfInt[0] = paramInt1;
    arrayOfInt[1] = paramInt2;
    arrayOfInt[2] = paramInt3;
    arrayOfInt[3] = paramInt4;
    refreshUI();
    return this;
  }
  
  public PopTip setMarginBottom(int paramInt) {
    this.bodyMargin[3] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopTip setMarginLeft(int paramInt) {
    this.bodyMargin[0] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopTip setMarginRight(int paramInt) {
    this.bodyMargin[2] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopTip setMarginTop(int paramInt) {
    this.bodyMargin[1] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopTip setMessage(int paramInt) {
    this.message = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public PopTip setMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public PopTip setMessageTextInfo(TextInfo paramTextInfo) {
    this.messageTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public PopTip setOnButtonClickListener(OnDialogButtonClickListener<PopTip> paramOnDialogButtonClickListener) {
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public PopTip setOnPopTipClickListener(OnDialogButtonClickListener<PopTip> paramOnDialogButtonClickListener) {
    this.onPopTipClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public PopTip setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public PopTip setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public PopTip setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public PopTip setTintIcon(boolean paramBoolean) {
    BaseDialog.BOOLEAN bOOLEAN;
    if (paramBoolean) {
      bOOLEAN = BaseDialog.BOOLEAN.TRUE;
    } else {
      bOOLEAN = BaseDialog.BOOLEAN.FALSE;
    } 
    this.tintIcon = bOOLEAN;
    refreshUI();
    return this;
  }
  
  public PopTip show() {
    boolean bool = this.isHide;
    int i = 0;
    if (bool && getDialogView() != null) {
      getDialogView().setVisibility(0);
      return this;
    } 
    beforeShow();
    if (getDialogView() == null) {
      if (DialogX.onlyOnePopTip) {
        List<PopTip> list = popTipList;
        if (list != null && !list.isEmpty()) {
          list = popTipList;
          PopTip popTip = list.get(list.size() - 1);
        } else {
          list = null;
        } 
        if (list != null)
          list.dismiss(); 
      } else if (popTipList != null) {
        while (i < popTipList.size()) {
          ((PopTip)popTipList.get(i)).moveUp();
          i++;
        } 
      } 
      if (popTipList == null)
        popTipList = new ArrayList<>(); 
      popTipList.add(this);
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_poptip_material;
      } else {
        i = R.layout.layout_dialogx_poptip_material_dark;
      } 
      int j = i;
      if (this.style.popTipSettings() != null) {
        long l;
        if (this.style.popTipSettings().layout(isLightTheme()) != 0)
          i = this.style.popTipSettings().layout(isLightTheme()); 
        if (this.align == null)
          if (this.style.popTipSettings().align() == null) {
            this.align = DialogXStyle.PopTipSettings.ALIGN.BOTTOM;
          } else {
            this.align = this.style.popTipSettings().align();
          }  
        int m = this.style.popTipSettings().enterAnimResId(isLightTheme());
        int k = this.style.popTipSettings().exitAnimResId(isLightTheme());
        int n = this.enterAnimResId;
        j = n;
        if (n == 0) {
          n = overrideEnterAnimRes;
          j = n;
          if (n == 0)
            if (m != 0) {
              j = m;
            } else {
              j = R.anim.anim_dialogx_default_enter;
            }  
        } 
        this.enterAnimResId = j;
        m = this.exitAnimResId;
        j = m;
        if (m == 0) {
          m = overrideExitAnimRes;
          j = m;
          if (m == 0)
            if (k != 0) {
              j = k;
            } else {
              j = R.anim.anim_dialogx_default_exit;
            }  
        } 
        this.exitAnimResId = j;
        if (this.enterAnimDuration == -1L) {
          l = overrideEnterDuration;
        } else {
          l = this.enterAnimDuration;
        } 
        this.enterAnimDuration = l;
        if (this.exitAnimDuration == -1L) {
          l = overrideExitDuration;
        } else {
          l = this.exitAnimDuration;
        } 
        this.exitAnimDuration = l;
        j = i;
      } 
      this.dialogView = createView(j);
      this.dialogImpl = new DialogImpl(this.dialogView);
      View view = this.dialogView;
      if (view != null)
        view.setTag(this.me); 
    } 
    show(this.dialogView);
    return this;
  }
  
  public PopTip show(Activity paramActivity) {
    beforeShow();
    if (this.dialogView != null) {
      int i;
      if (DialogX.onlyOnePopTip) {
        List<PopTip> list = popTipList;
        if (list != null && !list.isEmpty()) {
          list = popTipList;
          PopTip popTip = list.get(list.size() - 1);
        } else {
          list = null;
        } 
        if (list != null)
          list.dismiss(); 
      } else if (popTipList != null) {
        for (i = 0; i < popTipList.size(); i++)
          ((PopTip)popTipList.get(i)).moveUp(); 
      } 
      if (popTipList == null)
        popTipList = new ArrayList<>(); 
      popTipList.add(this);
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_poptip_material;
      } else {
        i = R.layout.layout_dialogx_poptip_material_dark;
      } 
      int j = i;
      if (this.style.popTipSettings() != null) {
        long l;
        if (this.style.popTipSettings().layout(isLightTheme()) != 0)
          i = this.style.popTipSettings().layout(isLightTheme()); 
        if (this.align == null)
          if (this.style.popTipSettings().align() == null) {
            this.align = DialogXStyle.PopTipSettings.ALIGN.BOTTOM;
          } else {
            this.align = this.style.popTipSettings().align();
          }  
        int m = this.style.popTipSettings().enterAnimResId(isLightTheme());
        int k = this.style.popTipSettings().exitAnimResId(isLightTheme());
        int n = this.enterAnimResId;
        j = n;
        if (n == 0) {
          n = overrideEnterAnimRes;
          j = n;
          if (n == 0)
            if (m != 0) {
              j = m;
            } else {
              j = R.anim.anim_dialogx_default_enter;
            }  
        } 
        this.enterAnimResId = j;
        m = this.exitAnimResId;
        j = m;
        if (m == 0) {
          m = overrideExitAnimRes;
          j = m;
          if (m == 0)
            if (k != 0) {
              j = k;
            } else {
              j = R.anim.anim_dialogx_default_exit;
            }  
        } 
        this.exitAnimResId = j;
        if (this.enterAnimDuration == -1L) {
          l = overrideEnterDuration;
        } else {
          l = this.enterAnimDuration;
        } 
        this.enterAnimDuration = l;
        if (this.exitAnimDuration == -1L) {
          l = overrideExitDuration;
        } else {
          l = this.exitAnimDuration;
        } 
        this.exitAnimDuration = l;
        j = i;
      } 
      this.dialogView = createView(j);
      this.dialogImpl = new DialogImpl(this.dialogView);
      View view = this.dialogView;
      if (view != null)
        view.setTag(this.me); 
    } 
    show(paramActivity, this.dialogView);
    return this;
  }
  
  public PopTip showAlways() {
    return noAutoDismiss();
  }
  
  public PopTip showLong() {
    autoDismiss(3500L);
    if (!this.preShow && !this.isShow)
      show(); 
    return this;
  }
  
  public PopTip showShort() {
    autoDismiss(2000L);
    if (!this.preShow && !this.isShow)
      show(); 
    return this;
  }
  
  protected void shutdown() {
    dismiss();
  }
  
  public class DialogImpl implements DialogConvertViewInterface {
    public LinearLayout boxBody;
    
    public RelativeLayout boxCustom;
    
    public DialogXBaseRelativeLayout boxRoot;
    
    public ImageView imgDialogxPopIcon;
    
    final PopTip this$0;
    
    public TextView txtDialogxButton;
    
    public TextView txtDialogxPopText;
    
    public DialogImpl(View param1View) {
      if (param1View == null)
        return; 
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.boxBody = (LinearLayout)param1View.findViewById(R.id.box_body);
      this.imgDialogxPopIcon = (ImageView)param1View.findViewById(R.id.img_dialogx_pop_icon);
      this.txtDialogxPopText = (TextView)param1View.findViewById(R.id.txt_dialogx_pop_text);
      this.boxCustom = (RelativeLayout)param1View.findViewById(R.id.box_custom);
      this.txtDialogxButton = (TextView)param1View.findViewById(R.id.txt_dialogx_button);
      init();
      PopTip.this.dialogImpl = this;
      refreshView();
    }
    
    public void doDismiss(View param1View) {
      if (param1View != null)
        param1View.setEnabled(false); 
      if (!PopTip.this.dismissAnimFlag) {
        PopTip.access$1602(PopTip.this, true);
        this.boxRoot.post(new Runnable() {
              final PopTip.DialogImpl this$1;
              
              public void run() {
                PopTip.DialogImpl.this.getDialogXAnimImpl().doExitAnim(PopTip.this.me, null);
              }
            });
      } 
    }
    
    protected DialogXAnimInterface<PopTip> getDialogXAnimImpl() {
      if (PopTip.this.dialogXAnimImpl == null)
        PopTip.this.dialogXAnimImpl = new DialogXAnimInterface<PopTip>() {
            final PopTip.DialogImpl this$1;
            
            public void doExitAnim(PopTip param2PopTip, ObjectRunnable<Float> param2ObjectRunnable) {
              Activity activity;
              int i;
              long l;
              if (BaseDialog.getTopActivity() == null) {
                Context context = PopTip.DialogImpl.this.boxRoot.getContext();
              } else {
                activity = BaseDialog.getTopActivity();
              } 
              if (PopTip.this.exitAnimResId == 0) {
                i = R.anim.anim_dialogx_default_exit;
              } else {
                i = PopTip.this.exitAnimResId;
              } 
              Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
              if (PopTip.this.exitAnimDuration != -1L)
                animation.setDuration(PopTip.this.exitAnimDuration); 
              animation.setFillAfter(true);
              PopTip.DialogImpl.this.boxBody.startAnimation(animation);
              ViewPropertyAnimator viewPropertyAnimator = PopTip.DialogImpl.this.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
              if (PopTip.this.exitAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopTip.this.exitAnimDuration;
              } 
              viewPropertyAnimator.setDuration(l);
              Handler handler = new Handler(Looper.getMainLooper());
              Runnable runnable = new Runnable() {
                  final PopTip.DialogImpl.null this$2;
                  
                  public void run() {
                    PopTip.this.waitForDismiss();
                  }
                };
              if (PopTip.this.exitAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopTip.this.exitAnimDuration;
              } 
              handler.postDelayed(runnable, l);
            }
            
            public void doShowAnim(PopTip param2PopTip, ObjectRunnable<Float> param2ObjectRunnable) {
              int i;
              long l;
              Activity activity = BaseDialog.getTopActivity();
              if (PopTip.this.enterAnimResId == 0) {
                i = R.anim.anim_dialogx_default_enter;
              } else {
                i = PopTip.this.enterAnimResId;
              } 
              Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
              animation.setInterpolator((Interpolator)new DecelerateInterpolator(2.0F));
              if (PopTip.this.enterAnimDuration != -1L)
                animation.setDuration(PopTip.this.enterAnimDuration); 
              animation.setFillAfter(true);
              PopTip.DialogImpl.this.boxBody.startAnimation(animation);
              ViewPropertyAnimator viewPropertyAnimator = PopTip.DialogImpl.this.boxRoot.animate();
              if (PopTip.this.enterAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopTip.this.enterAnimDuration;
              } 
              viewPropertyAnimator.setDuration(l).alpha(1.0F).setInterpolator((TimeInterpolator)new DecelerateInterpolator()).setListener(null);
            }
          }; 
      return PopTip.this.dialogXAnimImpl;
    }
    
    public void init() {
      if (PopTip.this.messageTextInfo == null)
        PopTip.this.messageTextInfo = DialogX.popTextInfo; 
      if (PopTip.this.buttonTextInfo == null)
        PopTip.this.buttonTextInfo = DialogX.buttonTextInfo; 
      if (PopTip.this.backgroundColor == -1)
        PopTip.access$102(PopTip.this, DialogX.backgroundColor); 
      if (PopTip.this.autoDismissTimer == null)
        PopTip.this.showShort(); 
      this.boxRoot.setParentDialog(PopTip.this.me);
      this.boxRoot.setAutoUnsafePlacePadding(false);
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final PopTip.DialogImpl this$1;
            
            public void onDismiss() {
              if (PopTip.popTipList != null)
                PopTip.popTipList.remove(PopTip.this); 
              PopTip.access$602(PopTip.this, false);
              PopTip.this.getDialogLifecycleCallback().onDismiss(PopTip.this.me);
              PopTip.this.dialogImpl = null;
              PopTip.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              PopTip.access$202(PopTip.this, true);
              PopTip.access$302(PopTip.this, false);
              PopTip.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              PopTip.DialogImpl.this.boxRoot.setAlpha(0.0F);
              PopTip.this.onDialogShow();
              PopTip.this.getDialogLifecycleCallback().onShow(PopTip.this.me);
            }
          });
      RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)this.boxBody.getLayoutParams();
      if (PopTip.this.align == null)
        PopTip.this.align = DialogXStyle.PopTipSettings.ALIGN.BOTTOM; 
      int i = PopTip.null.$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopTipSettings$ALIGN[PopTip.this.align.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i == 3) {
            layoutParams.removeRule(10);
            layoutParams.removeRule(12);
            layoutParams.addRule(13);
          } 
        } else {
          layoutParams.removeRule(13);
          layoutParams.addRule(12);
          this.boxRoot.setAutoUnsafePlacePadding(true);
        } 
      } else {
        layoutParams.removeRule(13);
        layoutParams.addRule(10);
      } 
      this.boxBody.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      this.boxRoot.setOnSafeInsetsChangeListener(new OnSafeInsetsChangeListener() {
            final PopTip.DialogImpl this$1;
            
            public void onChange(Rect param2Rect) {
              if (PopTip.this.align == DialogXStyle.PopTipSettings.ALIGN.TOP) {
                PopTip.DialogImpl.this.boxBody.setY((param2Rect.top + PopTip.this.bodyMargin[1]));
              } else if (PopTip.this.align == DialogXStyle.PopTipSettings.ALIGN.TOP_INSIDE) {
                PopTip.DialogImpl.this.boxBody.setPadding(0, param2Rect.top, 0, 0);
              } 
            }
          });
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final PopTip.DialogImpl this$1;
            
            public boolean onBackPressed() {
              return false;
            }
          });
      this.boxRoot.post(new Runnable() {
            final PopTip.DialogImpl this$1;
            
            public void run() {
              PopTip.DialogImpl.this.getDialogXAnimImpl().doShowAnim(PopTip.this.me, null);
              PopTip.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
            }
          });
      this.txtDialogxButton.setOnClickListener(new View.OnClickListener() {
            final PopTip.DialogImpl this$1;
            
            public void onClick(View param2View) {
              if (PopTip.this.onButtonClickListener != null) {
                if (!PopTip.this.onButtonClickListener.onClick(PopTip.this.me, param2View))
                  PopTip.DialogImpl.this.doDismiss(param2View); 
              } else {
                PopTip.DialogImpl.this.doDismiss(param2View);
              } 
            }
          });
      PopTip.this.onDialogInit();
    }
    
    public void refreshView() {
      if (this.boxRoot != null && BaseDialog.getTopActivity() != null) {
        if (PopTip.this.backgroundColor != -1) {
          PopTip popTip1 = PopTip.this;
          popTip1.tintColor((View)this.boxBody, popTip1.backgroundColor);
        } 
        if (PopTip.this.onBindView != null && PopTip.this.onBindView.getCustomView() != null) {
          PopTip.this.onBindView.bindParent((ViewGroup)this.boxCustom, PopTip.this.me);
          this.boxCustom.setVisibility(0);
        } else {
          this.boxCustom.setVisibility(8);
        } 
        PopTip popTip = PopTip.this;
        popTip.showText(this.txtDialogxPopText, popTip.message);
        popTip = PopTip.this;
        popTip.showText(this.txtDialogxButton, popTip.buttonText);
        BaseDialog.useTextInfo(this.txtDialogxPopText, PopTip.this.messageTextInfo);
        BaseDialog.useTextInfo(this.txtDialogxButton, PopTip.this.buttonTextInfo);
        if (PopTip.this.iconResId != 0) {
          this.imgDialogxPopIcon.setVisibility(0);
          this.imgDialogxPopIcon.setImageResource(PopTip.this.iconResId);
          if (PopTip.this.isTintIcon()) {
            this.imgDialogxPopIcon.setImageTintList(this.txtDialogxPopText.getTextColors());
          } else {
            this.imgDialogxPopIcon.setImageTintList(null);
          } 
        } else {
          this.imgDialogxPopIcon.setVisibility(8);
        } 
        if (PopTip.this.backgroundRadius > -1.0F) {
          GradientDrawable gradientDrawable = (GradientDrawable)this.boxBody.getBackground();
          if (gradientDrawable != null)
            gradientDrawable.setCornerRadius(PopTip.this.backgroundRadius); 
          this.boxBody.setOutlineProvider(new ViewOutlineProvider() {
                final PopTip.DialogImpl this$1;
                
                public void getOutline(View param2View, Outline param2Outline) {
                  param2Outline.setRoundRect(0, 0, param2View.getWidth(), param2View.getHeight(), PopTip.this.backgroundRadius);
                }
              });
          this.boxBody.setClipToOutline(true);
        } 
        if (PopTip.this.onPopTipClickListener != null) {
          this.boxBody.setOnClickListener(new View.OnClickListener() {
                final PopTip.DialogImpl this$1;
                
                public void onClick(View param2View) {
                  if (!PopTip.this.onPopTipClickListener.onClick(PopTip.this.me, param2View))
                    PopTip.this.dismiss(); 
                }
              });
        } else {
          this.boxBody.setOnClickListener(null);
          this.boxBody.setClickable(false);
        } 
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)this.boxBody.getLayoutParams();
        if (PopTip.this.bodyMargin[0] != -1)
          layoutParams.leftMargin = PopTip.this.bodyMargin[0]; 
        if (PopTip.this.bodyMargin[1] != -1)
          layoutParams.topMargin = PopTip.this.bodyMargin[1]; 
        if (PopTip.this.bodyMargin[2] != -1)
          layoutParams.rightMargin = PopTip.this.bodyMargin[2]; 
        if (PopTip.this.bodyMargin[3] != -1)
          layoutParams.bottomMargin = PopTip.this.bodyMargin[3]; 
        this.boxBody.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
        PopTip.this.onDialogRefreshUI();
      } 
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final PopTip.DialogImpl this$1;
    
    public void onDismiss() {
      if (PopTip.popTipList != null)
        PopTip.popTipList.remove(PopTip.this); 
      PopTip.access$602(PopTip.this, false);
      PopTip.this.getDialogLifecycleCallback().onDismiss(PopTip.this.me);
      PopTip.this.dialogImpl = null;
      PopTip.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      PopTip.access$202(PopTip.this, true);
      PopTip.access$302(PopTip.this, false);
      PopTip.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      this.this$1.boxRoot.setAlpha(0.0F);
      PopTip.this.onDialogShow();
      PopTip.this.getDialogLifecycleCallback().onShow(PopTip.this.me);
    }
  }
  
  class null implements OnSafeInsetsChangeListener {
    final PopTip.DialogImpl this$1;
    
    public void onChange(Rect param1Rect) {
      if (PopTip.this.align == DialogXStyle.PopTipSettings.ALIGN.TOP) {
        this.this$1.boxBody.setY((param1Rect.top + PopTip.this.bodyMargin[1]));
      } else if (PopTip.this.align == DialogXStyle.PopTipSettings.ALIGN.TOP_INSIDE) {
        this.this$1.boxBody.setPadding(0, param1Rect.top, 0, 0);
      } 
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final PopTip.DialogImpl this$1;
    
    public boolean onBackPressed() {
      return false;
    }
  }
  
  class null implements Runnable {
    final PopTip.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doShowAnim(PopTip.this.me, null);
      PopTip.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements View.OnClickListener {
    final PopTip.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (PopTip.this.onButtonClickListener != null) {
        if (!PopTip.this.onButtonClickListener.onClick(PopTip.this.me, param1View))
          this.this$1.doDismiss(param1View); 
      } else {
        this.this$1.doDismiss(param1View);
      } 
    }
  }
  
  class null extends ViewOutlineProvider {
    final PopTip.DialogImpl this$1;
    
    public void getOutline(View param1View, Outline param1Outline) {
      param1Outline.setRoundRect(0, 0, param1View.getWidth(), param1View.getHeight(), PopTip.this.backgroundRadius);
    }
  }
  
  class null implements View.OnClickListener {
    final PopTip.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (!PopTip.this.onPopTipClickListener.onClick(PopTip.this.me, param1View))
        PopTip.this.dismiss(); 
    }
  }
  
  class null implements Runnable {
    final PopTip.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doExitAnim(PopTip.this.me, null);
    }
  }
  
  class null extends DialogXAnimInterface<PopTip> {
    final PopTip.DialogImpl this$1;
    
    public void doExitAnim(PopTip param1PopTip, ObjectRunnable<Float> param1ObjectRunnable) {
      Activity activity;
      int i;
      long l;
      if (BaseDialog.getTopActivity() == null) {
        Context context = this.this$1.boxRoot.getContext();
      } else {
        activity = BaseDialog.getTopActivity();
      } 
      if (PopTip.this.exitAnimResId == 0) {
        i = R.anim.anim_dialogx_default_exit;
      } else {
        i = PopTip.this.exitAnimResId;
      } 
      Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
      if (PopTip.this.exitAnimDuration != -1L)
        animation.setDuration(PopTip.this.exitAnimDuration); 
      animation.setFillAfter(true);
      this.this$1.boxBody.startAnimation(animation);
      ViewPropertyAnimator viewPropertyAnimator = this.this$1.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
      if (PopTip.this.exitAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopTip.this.exitAnimDuration;
      } 
      viewPropertyAnimator.setDuration(l);
      Handler handler = new Handler(Looper.getMainLooper());
      Runnable runnable = new Runnable() {
          final PopTip.DialogImpl.null this$2;
          
          public void run() {
            PopTip.this.waitForDismiss();
          }
        };
      if (PopTip.this.exitAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopTip.this.exitAnimDuration;
      } 
      handler.postDelayed(runnable, l);
    }
    
    public void doShowAnim(PopTip param1PopTip, ObjectRunnable<Float> param1ObjectRunnable) {
      int i;
      long l;
      Activity activity = BaseDialog.getTopActivity();
      if (PopTip.this.enterAnimResId == 0) {
        i = R.anim.anim_dialogx_default_enter;
      } else {
        i = PopTip.this.enterAnimResId;
      } 
      Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
      animation.setInterpolator((Interpolator)new DecelerateInterpolator(2.0F));
      if (PopTip.this.enterAnimDuration != -1L)
        animation.setDuration(PopTip.this.enterAnimDuration); 
      animation.setFillAfter(true);
      this.this$1.boxBody.startAnimation(animation);
      ViewPropertyAnimator viewPropertyAnimator = this.this$1.boxRoot.animate();
      if (PopTip.this.enterAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopTip.this.enterAnimDuration;
      } 
      viewPropertyAnimator.setDuration(l).alpha(1.0F).setInterpolator((TimeInterpolator)new DecelerateInterpolator()).setListener(null);
    }
  }
  
  class null implements Runnable {
    final PopTip.DialogImpl.null this$2;
    
    public void run() {
      PopTip.this.waitForDismiss();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\PopTip.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */