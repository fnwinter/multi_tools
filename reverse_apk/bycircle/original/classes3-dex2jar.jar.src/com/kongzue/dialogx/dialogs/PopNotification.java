package com.kongzue.dialogx.dialogs;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Outline;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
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
import com.kongzue.dialogx.util.views.BlurView;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.CopyOnWriteArrayList;

public class PopNotification extends BaseDialog implements NoTouchInterface {
  public static final int TIME_NO_AUTO_DISMISS_DELAY = -1;
  
  public static int overrideEnterAnimRes = 0;
  
  public static long overrideEnterDuration = -1L;
  
  public static int overrideExitAnimRes = 0;
  
  public static long overrideExitDuration = -1L;
  
  protected static List<PopNotification> popNotificationList;
  
  protected DialogXStyle.PopNotificationSettings.ALIGN align;
  
  protected long autoDismissDelay;
  
  protected Timer autoDismissTimer;
  
  protected boolean autoTintIconInLightOrDarkMode = true;
  
  protected float backgroundRadius = -1.0F;
  
  protected int[] bodyMargin = new int[] { -1, -1, -1, -1 };
  
  protected CharSequence buttonText;
  
  protected TextInfo buttonTextInfo = (new TextInfo()).setBold(true);
  
  protected DialogImpl dialogImpl;
  
  protected DialogLifecycleCallback<PopNotification> dialogLifecycleCallback;
  
  private View dialogView;
  
  protected DialogXAnimInterface<PopNotification> dialogXAnimImpl;
  
  protected int enterAnimResId = 0;
  
  protected int exitAnimResId = 0;
  
  protected Bitmap iconBitmap;
  
  protected Drawable iconDrawable;
  
  protected int iconResId;
  
  protected int iconSize;
  
  private boolean isHide;
  
  protected PopNotification me = this;
  
  protected CharSequence message;
  
  protected TextInfo messageTextInfo;
  
  protected OnBindView<PopNotification> onBindView;
  
  protected OnDialogButtonClickListener<PopNotification> onButtonClickListener;
  
  protected OnDialogButtonClickListener<PopNotification> onPopNotificationClickListener;
  
  protected boolean preRecycle = false;
  
  protected BaseDialog.BOOLEAN tintIcon;
  
  protected CharSequence title;
  
  protected TextInfo titleTextInfo;
  
  protected PopNotification() {}
  
  public PopNotification(int paramInt) {
    this.title = getString(paramInt);
  }
  
  public PopNotification(int paramInt1, int paramInt2) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
  }
  
  public PopNotification(int paramInt1, int paramInt2, int paramInt3) {
    this.iconResId = paramInt1;
    this.title = getString(paramInt2);
    this.message = getString(paramInt3);
  }
  
  public PopNotification(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.iconResId = paramInt1;
    this.title = getString(paramInt2);
    this.message = getString(paramInt3);
    this.buttonText = getString(paramInt4);
  }
  
  public PopNotification(int paramInt1, int paramInt2, int paramInt3, int paramInt4, OnBindView<PopNotification> paramOnBindView) {
    this.iconResId = paramInt1;
    this.title = getString(paramInt2);
    this.message = getString(paramInt3);
    this.buttonText = getString(paramInt4);
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(int paramInt1, int paramInt2, int paramInt3, OnBindView<PopNotification> paramOnBindView) {
    this.iconResId = paramInt1;
    this.title = getString(paramInt2);
    this.message = getString(paramInt3);
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(int paramInt1, int paramInt2, OnBindView<PopNotification> paramOnBindView) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(int paramInt, OnBindView<PopNotification> paramOnBindView) {
    this.title = getString(paramInt);
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(int paramInt, CharSequence paramCharSequence) {
    this.iconResId = paramInt;
    this.title = paramCharSequence;
  }
  
  public PopNotification(int paramInt, CharSequence paramCharSequence, OnBindView<PopNotification> paramOnBindView) {
    this.iconResId = paramInt;
    this.title = paramCharSequence;
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    this.iconResId = paramInt;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
  }
  
  public PopNotification(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopNotification> paramOnBindView) {
    this.iconResId = paramInt;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3) {
    this.iconResId = paramInt;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.buttonText = paramCharSequence3;
  }
  
  public PopNotification(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, OnBindView<PopNotification> paramOnBindView) {
    this.iconResId = paramInt;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.buttonText = paramCharSequence3;
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(OnBindView<PopNotification> paramOnBindView) {
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(CharSequence paramCharSequence) {
    this.title = paramCharSequence;
  }
  
  public PopNotification(CharSequence paramCharSequence, OnBindView<PopNotification> paramOnBindView) {
    this.title = paramCharSequence;
    this.onBindView = paramOnBindView;
  }
  
  public PopNotification(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
  }
  
  public PopNotification(CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopNotification> paramOnBindView) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.onBindView = paramOnBindView;
  }
  
  public static PopNotification build() {
    return new PopNotification();
  }
  
  public static PopNotification build(DialogXStyle paramDialogXStyle) {
    return (new PopNotification()).setStyle(paramDialogXStyle);
  }
  
  public static PopNotification build(OnBindView<PopNotification> paramOnBindView) {
    return (new PopNotification()).setCustomView(paramOnBindView);
  }
  
  private void moveUp(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    //   4: ifnull -> 293
    //   7: aload_0
    //   8: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    //   11: invokestatic access$900 : (Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    //   14: ifnull -> 293
    //   17: aload_0
    //   18: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    //   21: invokestatic access$900 : (Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    //   24: astore #8
    //   26: aload_0
    //   27: invokevirtual getDialogImpl : ()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    //   30: ifnull -> 293
    //   33: aload #8
    //   35: ifnonnull -> 41
    //   38: goto -> 293
    //   41: aload_0
    //   42: getfield style : Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   45: invokevirtual popNotificationSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    //   48: ifnull -> 65
    //   51: aload_0
    //   52: aload_0
    //   53: getfield style : Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    //   56: invokevirtual popNotificationSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    //   59: invokevirtual align : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    //   62: putfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    //   65: aload_0
    //   66: getfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    //   69: ifnonnull -> 79
    //   72: aload_0
    //   73: getstatic com/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN.TOP : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    //   76: putfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    //   79: aload #8
    //   81: invokevirtual getY : ()F
    //   84: fstore_2
    //   85: aload #8
    //   87: invokevirtual getTag : ()Ljava/lang/Object;
    //   90: instanceof com/kongzue/dialogx/util/PopValueAnimator
    //   93: ifeq -> 119
    //   96: aload #8
    //   98: invokevirtual getTag : ()Ljava/lang/Object;
    //   101: checkcast com/kongzue/dialogx/util/PopValueAnimator
    //   104: invokevirtual end : ()V
    //   107: aload #8
    //   109: invokevirtual getTag : ()Ljava/lang/Object;
    //   112: checkcast com/kongzue/dialogx/util/PopValueAnimator
    //   115: invokevirtual getEndValue : ()F
    //   118: fstore_2
    //   119: getstatic com/kongzue/dialogx/dialogs/PopNotification$6.$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopNotificationSettings$ALIGN : [I
    //   122: aload_0
    //   123: getfield align : Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    //   126: invokevirtual ordinal : ()I
    //   129: iaload
    //   130: istore #4
    //   132: iload #4
    //   134: iconst_1
    //   135: if_icmpeq -> 196
    //   138: iload #4
    //   140: iconst_2
    //   141: if_icmpeq -> 182
    //   144: iload #4
    //   146: iconst_3
    //   147: if_icmpeq -> 182
    //   150: iload #4
    //   152: iconst_4
    //   153: if_icmpeq -> 167
    //   156: iload #4
    //   158: iconst_5
    //   159: if_icmpeq -> 182
    //   162: fconst_0
    //   163: fstore_2
    //   164: goto -> 205
    //   167: fload_2
    //   168: iload_1
    //   169: i2f
    //   170: fadd
    //   171: fstore_2
    //   172: aload #8
    //   174: invokevirtual getPaddingTop : ()I
    //   177: i2f
    //   178: fstore_3
    //   179: goto -> 189
    //   182: iload_1
    //   183: i2f
    //   184: ldc_w 1.1
    //   187: fmul
    //   188: fstore_3
    //   189: fload_2
    //   190: fload_3
    //   191: fsub
    //   192: fstore_2
    //   193: goto -> 205
    //   196: iload_1
    //   197: i2f
    //   198: ldc_w 1.1
    //   201: fmul
    //   202: fload_2
    //   203: fadd
    //   204: fstore_2
    //   205: iconst_2
    //   206: newarray float
    //   208: dup
    //   209: iconst_0
    //   210: aload #8
    //   212: invokevirtual getY : ()F
    //   215: fastore
    //   216: dup
    //   217: iconst_1
    //   218: fload_2
    //   219: fastore
    //   220: invokestatic ofFloat : ([F)Lcom/kongzue/dialogx/util/PopValueAnimator;
    //   223: astore #7
    //   225: aload #8
    //   227: aload #7
    //   229: invokevirtual setTag : (Ljava/lang/Object;)V
    //   232: aload #7
    //   234: new com/kongzue/dialogx/dialogs/PopNotification$2
    //   237: dup
    //   238: aload_0
    //   239: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopNotification;)V
    //   242: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    //   245: aload_0
    //   246: getfield enterAnimDuration : J
    //   249: ldc2_w -1
    //   252: lcmp
    //   253: ifne -> 264
    //   256: ldc2_w 300
    //   259: lstore #5
    //   261: goto -> 270
    //   264: aload_0
    //   265: getfield enterAnimDuration : J
    //   268: lstore #5
    //   270: aload #7
    //   272: lload #5
    //   274: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
    //   277: new android/view/animation/DecelerateInterpolator
    //   280: dup
    //   281: fconst_2
    //   282: invokespecial <init> : (F)V
    //   285: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)V
    //   288: aload #7
    //   290: invokevirtual start : ()V
    //   293: return
  }
  
  public static PopNotification show(int paramInt) {
    PopNotification popNotification = new PopNotification(paramInt);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt1, int paramInt2) {
    PopNotification popNotification = new PopNotification(paramInt1, paramInt2);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt1, int paramInt2, int paramInt3) {
    PopNotification popNotification = new PopNotification(paramInt1, paramInt2, paramInt3);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    PopNotification popNotification = new PopNotification(paramInt1, paramInt2, paramInt3, paramInt4);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt1, int paramInt2, int paramInt3, int paramInt4, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramInt1, paramInt2, paramInt3, paramInt4, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt1, int paramInt2, int paramInt3, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramInt1, paramInt2, paramInt3, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt1, int paramInt2, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramInt1, paramInt2, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramInt, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt, CharSequence paramCharSequence) {
    PopNotification popNotification = new PopNotification(paramInt, paramCharSequence);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt, CharSequence paramCharSequence, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramInt, paramCharSequence, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    PopNotification popNotification = new PopNotification(paramInt, paramCharSequence1, paramCharSequence2);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramInt, paramCharSequence1, paramCharSequence2, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3) {
    PopNotification popNotification = new PopNotification(paramInt, paramCharSequence1, paramCharSequence2, paramCharSequence3);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(int paramInt, CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramInt, paramCharSequence1, paramCharSequence2, paramCharSequence3, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(CharSequence paramCharSequence) {
    PopNotification popNotification = new PopNotification(paramCharSequence);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(CharSequence paramCharSequence, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramCharSequence, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    PopNotification popNotification = new PopNotification(paramCharSequence1, paramCharSequence2);
    popNotification.show();
    return popNotification;
  }
  
  public static PopNotification show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<PopNotification> paramOnBindView) {
    PopNotification popNotification = new PopNotification(paramCharSequence1, paramCharSequence2, paramOnBindView);
    popNotification.show();
    return popNotification;
  }
  
  private void waitForDismiss() {
    this.preRecycle = true;
    List<PopNotification> list = popNotificationList;
    if (list != null) {
      Iterator<PopNotification> iterator = list.iterator();
      while (iterator.hasNext()) {
        if (!((PopNotification)iterator.next()).preRecycle)
          return; 
      } 
      iterator = (new CopyOnWriteArrayList<>(popNotificationList)).iterator();
      while (iterator.hasNext())
        dismiss(((PopNotification)iterator.next()).dialogView); 
    } 
  }
  
  public PopNotification autoDismiss(long paramLong) {
    this.autoDismissDelay = paramLong;
    Timer timer = this.autoDismissTimer;
    if (timer != null)
      timer.cancel(); 
    if (paramLong < 0L)
      return this; 
    timer = new Timer();
    this.autoDismissTimer = timer;
    timer.schedule(new TimerTask() {
          final PopNotification this$0;
          
          public void run() {
            PopNotification.this.dismiss();
          }
        },  paramLong);
    return this;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void dismiss() {
    runOnMain(new Runnable() {
          final PopNotification this$0;
          
          public void run() {
            if (PopNotification.this.dialogImpl == null)
              return; 
            PopNotification.this.dialogImpl.doDismiss(null);
          }
        });
  }
  
  public DialogXStyle.PopNotificationSettings.ALIGN getAlign() {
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
    OnBindView<PopNotification> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogLifecycleCallback<PopNotification> getDialogLifecycleCallback() {
    DialogLifecycleCallback<PopNotification> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<PopNotification> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<PopNotification>() {
          final PopNotification this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public DialogXAnimInterface<PopNotification> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public Bitmap getIconBitmap() {
    return this.iconBitmap;
  }
  
  public Drawable getIconDrawable() {
    return this.iconDrawable;
  }
  
  public int getIconResId() {
    return this.iconResId;
  }
  
  public int getIconSize() {
    return this.iconSize;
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
  
  public OnDialogButtonClickListener<PopNotification> getOnButtonClickListener() {
    return this.onButtonClickListener;
  }
  
  public OnDialogButtonClickListener<PopNotification> getOnPopNotificationClickListener() {
    return this.onPopNotificationClickListener;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
  }
  
  public boolean getTintIcon() {
    boolean bool;
    if (this.tintIcon == BaseDialog.BOOLEAN.TRUE) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public CharSequence getTitle() {
    return this.title;
  }
  
  public TextInfo getTitleTextInfo() {
    return this.titleTextInfo;
  }
  
  public void hide() {
    this.isHide = true;
    if (getDialogView() != null)
      getDialogView().setVisibility(8); 
  }
  
  public PopNotification iconError() {
    setTintIcon(false);
    int j = R.mipmap.ico_dialogx_error;
    int i = j;
    if (getStyle().popNotificationSettings() != null) {
      i = j;
      if (getStyle().popNotificationSettings().defaultIconError() != 0)
        i = getStyle().popNotificationSettings().defaultIconError(); 
    } 
    setIconSize(dip2px(26.0F));
    setIconResId(i);
    return this;
  }
  
  public PopNotification iconSuccess() {
    setTintIcon(false);
    int j = R.mipmap.ico_dialogx_success;
    int i = j;
    if (getStyle().popNotificationSettings() != null) {
      i = j;
      if (getStyle().popNotificationSettings().defaultIconSuccess() != 0)
        i = getStyle().popNotificationSettings().defaultIconSuccess(); 
    } 
    setIconSize(dip2px(26.0F));
    setIconResId(i);
    return this;
  }
  
  public PopNotification iconWarning() {
    setTintIcon(false);
    int j = R.mipmap.ico_dialogx_warning;
    int i = j;
    if (getStyle().popNotificationSettings() != null) {
      i = j;
      if (getStyle().popNotificationSettings().defaultIconWarning() != 0)
        i = getStyle().popNotificationSettings().defaultIconWarning(); 
    } 
    setIconSize(dip2px(26.0F));
    setIconResId(i);
    return this;
  }
  
  public boolean isAutoTintIconInLightOrDarkMode() {
    return this.autoTintIconInLightOrDarkMode;
  }
  
  public boolean isCancelable() {
    return false;
  }
  
  public PopNotification noAutoDismiss() {
    autoDismiss(-1L);
    return this;
  }
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final PopNotification this$0;
          
          public void run() {
            if (PopNotification.this.dialogImpl != null)
              PopNotification.this.dialogImpl.refreshView(); 
          }
        });
  }
  
  public PopNotification removeCustomView() {
    this.onBindView.clean();
    refreshUI();
    return this;
  }
  
  public void resetAutoDismissTimer() {
    autoDismiss(this.autoDismissDelay);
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
    if (DialogX.onlyOnePopNotification) {
      List<PopNotification> list = popNotificationList;
      if (list != null && !list.isEmpty()) {
        list = popNotificationList;
        PopNotification popNotification = list.get(list.size() - 1);
      } else {
        list = null;
      } 
      if (list != null)
        list.dismiss(); 
    } 
    if (popNotificationList == null)
      popNotificationList = new ArrayList<>(); 
    popNotificationList.add(this);
    if (isLightTheme()) {
      i = R.layout.layout_dialogx_popnotification_material;
    } else {
      i = R.layout.layout_dialogx_popnotification_material_dark;
    } 
    int j = i;
    if (this.style.popNotificationSettings() != null) {
      long l;
      if (this.style.popNotificationSettings().layout(isLightTheme()) != 0)
        i = this.style.popNotificationSettings().layout(isLightTheme()); 
      DialogXStyle.PopNotificationSettings.ALIGN aLIGN = this.style.popNotificationSettings().align();
      this.align = aLIGN;
      if (aLIGN == null)
        this.align = DialogXStyle.PopNotificationSettings.ALIGN.TOP; 
      int m = this.style.popNotificationSettings().enterAnimResId(isLightTheme());
      int k = this.style.popNotificationSettings().exitAnimResId(isLightTheme());
      int n = this.enterAnimResId;
      j = n;
      if (n == 0) {
        n = overrideEnterAnimRes;
        j = n;
        if (n == 0)
          if (m != 0) {
            j = m;
          } else {
            j = R.anim.anim_dialogx_notification_enter;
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
            j = R.anim.anim_dialogx_notification_exit;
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
  
  public PopNotification setAlign(DialogXStyle.PopNotificationSettings.ALIGN paramALIGN) {
    this.align = paramALIGN;
    return this;
  }
  
  public PopNotification setAnimResId(int paramInt1, int paramInt2) {
    this.enterAnimResId = paramInt1;
    this.exitAnimResId = paramInt2;
    return this;
  }
  
  public PopNotification setAutoTintIconInLightOrDarkMode(boolean paramBoolean) {
    this.autoTintIconInLightOrDarkMode = paramBoolean;
    refreshUI();
    return this;
  }
  
  public PopNotification setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    refreshUI();
    return this;
  }
  
  public PopNotification setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    refreshUI();
    return this;
  }
  
  public PopNotification setButton(int paramInt) {
    this.buttonText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public PopNotification setButton(int paramInt, OnDialogButtonClickListener<PopNotification> paramOnDialogButtonClickListener) {
    this.buttonText = getString(paramInt);
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public PopNotification setButton(OnDialogButtonClickListener<PopNotification> paramOnDialogButtonClickListener) {
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public PopNotification setButton(CharSequence paramCharSequence) {
    this.buttonText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public PopNotification setButton(CharSequence paramCharSequence, OnDialogButtonClickListener<PopNotification> paramOnDialogButtonClickListener) {
    this.buttonText = paramCharSequence;
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public PopNotification setButtonTextInfo(TextInfo paramTextInfo) {
    this.buttonTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public PopNotification setCustomView(OnBindView<PopNotification> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public PopNotification setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public PopNotification setDialogLifecycleCallback(DialogLifecycleCallback<PopNotification> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public PopNotification setDialogXAnimImpl(DialogXAnimInterface<PopNotification> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public PopNotification setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public PopNotification setEnterAnimResId(int paramInt) {
    this.enterAnimResId = paramInt;
    return this;
  }
  
  public PopNotification setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public PopNotification setExitAnimResId(int paramInt) {
    this.exitAnimResId = paramInt;
    return this;
  }
  
  public PopNotification setIcon(Bitmap paramBitmap) {
    this.iconBitmap = paramBitmap;
    refreshUI();
    return this;
  }
  
  public PopNotification setIcon(Drawable paramDrawable) {
    this.iconDrawable = paramDrawable;
    return this;
  }
  
  public PopNotification setIconResId(int paramInt) {
    this.iconResId = paramInt;
    refreshUI();
    return this;
  }
  
  public PopNotification setIconSize(int paramInt) {
    this.iconSize = paramInt;
    refreshUI();
    return this;
  }
  
  public PopNotification setMargin(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int[] arrayOfInt = this.bodyMargin;
    arrayOfInt[0] = paramInt1;
    arrayOfInt[1] = paramInt2;
    arrayOfInt[2] = paramInt3;
    arrayOfInt[3] = paramInt4;
    refreshUI();
    return this;
  }
  
  public PopNotification setMarginBottom(int paramInt) {
    this.bodyMargin[3] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopNotification setMarginLeft(int paramInt) {
    this.bodyMargin[0] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopNotification setMarginRight(int paramInt) {
    this.bodyMargin[2] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopNotification setMarginTop(int paramInt) {
    this.bodyMargin[1] = paramInt;
    refreshUI();
    return this;
  }
  
  public PopNotification setMessage(int paramInt) {
    this.message = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public PopNotification setMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public PopNotification setMessageTextInfo(TextInfo paramTextInfo) {
    this.messageTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public PopNotification setOnButtonClickListener(OnDialogButtonClickListener<PopNotification> paramOnDialogButtonClickListener) {
    this.onButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public PopNotification setOnPopNotificationClickListener(OnDialogButtonClickListener<PopNotification> paramOnDialogButtonClickListener) {
    this.onPopNotificationClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public PopNotification setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public PopNotification setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public PopNotification setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public PopNotification setTintIcon(boolean paramBoolean) {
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
  
  public PopNotification setTitle(CharSequence paramCharSequence) {
    this.title = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public PopNotification setTitleTextInfo(TextInfo paramTextInfo) {
    this.titleTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public PopNotification show() {
    if (this.isHide && getDialogView() != null) {
      getDialogView().setVisibility(0);
      return this;
    } 
    beforeShow();
    if (getDialogView() == null) {
      int i;
      if (DialogX.onlyOnePopNotification) {
        List<PopNotification> list = popNotificationList;
        if (list != null && !list.isEmpty()) {
          list = popNotificationList;
          PopNotification popNotification = list.get(list.size() - 1);
        } else {
          list = null;
        } 
        if (list != null)
          list.dismiss(); 
      } 
      if (popNotificationList == null)
        popNotificationList = new ArrayList<>(); 
      popNotificationList.add(this);
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_popnotification_material;
      } else {
        i = R.layout.layout_dialogx_popnotification_material_dark;
      } 
      int j = i;
      if (this.style.popNotificationSettings() != null) {
        long l;
        if (this.style.popNotificationSettings().layout(isLightTheme()) != 0)
          i = this.style.popNotificationSettings().layout(isLightTheme()); 
        DialogXStyle.PopNotificationSettings.ALIGN aLIGN = this.style.popNotificationSettings().align();
        this.align = aLIGN;
        if (aLIGN == null)
          this.align = DialogXStyle.PopNotificationSettings.ALIGN.TOP; 
        int m = this.style.popNotificationSettings().enterAnimResId(isLightTheme());
        int k = this.style.popNotificationSettings().exitAnimResId(isLightTheme());
        int n = this.enterAnimResId;
        j = n;
        if (n == 0) {
          n = overrideEnterAnimRes;
          j = n;
          if (n == 0)
            if (m != 0) {
              j = m;
            } else {
              j = R.anim.anim_dialogx_notification_enter;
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
              j = R.anim.anim_dialogx_notification_exit;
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
  
  public PopNotification show(Activity paramActivity) {
    beforeShow();
    if (this.dialogView != null) {
      int i;
      if (DialogX.onlyOnePopNotification) {
        List<PopNotification> list = popNotificationList;
        if (list != null && !list.isEmpty()) {
          list = popNotificationList;
          PopNotification popNotification = list.get(list.size() - 1);
        } else {
          list = null;
        } 
        if (list != null)
          list.dismiss(); 
      } 
      if (popNotificationList == null)
        popNotificationList = new ArrayList<>(); 
      popNotificationList.add(this);
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_popnotification_material;
      } else {
        i = R.layout.layout_dialogx_popnotification_material_dark;
      } 
      int j = i;
      if (this.style.popNotificationSettings() != null) {
        long l;
        if (this.style.popNotificationSettings().layout(isLightTheme()) != 0)
          i = this.style.popNotificationSettings().layout(isLightTheme()); 
        DialogXStyle.PopNotificationSettings.ALIGN aLIGN = this.style.popNotificationSettings().align();
        this.align = aLIGN;
        if (aLIGN == null)
          this.align = DialogXStyle.PopNotificationSettings.ALIGN.TOP; 
        int m = this.style.popNotificationSettings().enterAnimResId(isLightTheme());
        int k = this.style.popNotificationSettings().exitAnimResId(isLightTheme());
        int n = this.enterAnimResId;
        j = n;
        if (n == 0) {
          n = overrideEnterAnimRes;
          j = n;
          if (n == 0)
            if (m != 0) {
              j = m;
            } else {
              j = R.anim.anim_dialogx_notification_enter;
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
              j = R.anim.anim_dialogx_notification_exit;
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
  
  public PopNotification showAlways() {
    return noAutoDismiss();
  }
  
  public PopNotification showLong() {
    autoDismiss(3500L);
    if (!this.preShow && !this.isShow)
      show(); 
    return this;
  }
  
  public PopNotification showShort() {
    autoDismiss(2000L);
    if (!this.preShow && !this.isShow)
      show(); 
    return this;
  }
  
  protected void shutdown() {
    dismiss();
  }
  
  public class DialogImpl implements DialogConvertViewInterface {
    public BlurView blurView;
    
    private ViewGroup boxBody;
    
    private RelativeLayout boxCustom;
    
    private DialogXBaseRelativeLayout boxRoot;
    
    private ImageView imgDialogxPopIcon;
    
    final PopNotification this$0;
    
    private TextView txtDialogxButton;
    
    private TextView txtDialogxPopMessage;
    
    private TextView txtDialogxPopTitle;
    
    public DialogImpl(View param1View) {
      if (param1View == null)
        return; 
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.boxBody = (ViewGroup)param1View.findViewById(R.id.box_body);
      this.imgDialogxPopIcon = (ImageView)param1View.findViewById(R.id.img_dialogx_pop_icon);
      this.txtDialogxPopTitle = (TextView)param1View.findViewById(R.id.txt_dialogx_pop_title);
      this.txtDialogxPopMessage = (TextView)param1View.findViewById(R.id.txt_dialogx_pop_message);
      this.txtDialogxButton = (TextView)param1View.findViewById(R.id.txt_dialogx_button);
      this.boxCustom = (RelativeLayout)param1View.findViewById(R.id.box_custom);
      init();
      PopNotification.this.dialogImpl = this;
      refreshView();
    }
    
    public void doDismiss(View param1View) {
      if (param1View != null)
        param1View.setEnabled(false); 
      if (!PopNotification.this.dismissAnimFlag) {
        PopNotification.access$2202(PopNotification.this, true);
        this.boxRoot.post(new Runnable() {
              final PopNotification.DialogImpl this$1;
              
              public void run() {
                PopNotification.DialogImpl.this.getDialogXAnimImpl().doExitAnim(PopNotification.this.me, new ObjectRunnable<Float>() {
                      final PopNotification.DialogImpl.null this$2;
                      
                      public void run(Float param3Float) {
                        if (param3Float.floatValue() == 0.0F)
                          PopNotification.this.waitForDismiss(); 
                      }
                    });
              }
            });
      } 
    }
    
    protected DialogXAnimInterface<PopNotification> getDialogXAnimImpl() {
      if (PopNotification.this.dialogXAnimImpl == null)
        PopNotification.this.dialogXAnimImpl = new DialogXAnimInterface<PopNotification>() {
            final PopNotification.DialogImpl this$1;
            
            public void doExitAnim(PopNotification param2PopNotification, final ObjectRunnable<Float> animProgress) {
              Activity activity;
              int i;
              long l;
              if (BaseDialog.getTopActivity() == null) {
                Context context = PopNotification.DialogImpl.this.boxRoot.getContext();
              } else {
                activity = BaseDialog.getTopActivity();
              } 
              if (PopNotification.this.exitAnimResId == 0) {
                i = R.anim.anim_dialogx_notification_exit;
              } else {
                i = PopNotification.this.exitAnimResId;
              } 
              Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
              if (PopNotification.this.exitAnimDuration != -1L)
                animation.setDuration(PopNotification.this.exitAnimDuration); 
              animation.setFillAfter(true);
              PopNotification.DialogImpl.this.boxBody.startAnimation(animation);
              ViewPropertyAnimator viewPropertyAnimator = PopNotification.DialogImpl.this.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
              if (PopNotification.this.exitAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopNotification.this.exitAnimDuration;
              } 
              viewPropertyAnimator.setDuration(l);
              Runnable runnable = new Runnable() {
                  final PopNotification.DialogImpl.null this$2;
                  
                  final ObjectRunnable val$animProgress;
                  
                  public void run() {
                    animProgress.run(Float.valueOf(0.0F));
                  }
                };
              if (PopNotification.this.exitAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopNotification.this.exitAnimDuration;
              } 
              PopNotification.runOnMainDelay(runnable, l);
            }
            
            public void doShowAnim(PopNotification param2PopNotification, ObjectRunnable<Float> param2ObjectRunnable) {
              int i;
              long l;
              Activity activity = BaseDialog.getTopActivity();
              if (PopNotification.this.enterAnimResId == 0) {
                i = R.anim.anim_dialogx_notification_enter;
              } else {
                i = PopNotification.this.enterAnimResId;
              } 
              Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
              animation.setInterpolator((Interpolator)new DecelerateInterpolator(2.0F));
              if (PopNotification.this.enterAnimDuration != -1L)
                animation.setDuration(PopNotification.this.enterAnimDuration); 
              animation.setFillAfter(true);
              PopNotification.DialogImpl.this.boxBody.startAnimation(animation);
              ViewPropertyAnimator viewPropertyAnimator = PopNotification.DialogImpl.this.boxRoot.animate();
              if (PopNotification.this.enterAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopNotification.this.enterAnimDuration;
              } 
              viewPropertyAnimator.setDuration(l).alpha(1.0F).setInterpolator((TimeInterpolator)new DecelerateInterpolator()).setListener(null);
            }
          }; 
      return PopNotification.this.dialogXAnimImpl;
    }
    
    public void init() {
      if (PopNotification.this.titleTextInfo == null)
        PopNotification.this.titleTextInfo = DialogX.titleTextInfo; 
      if (PopNotification.this.messageTextInfo == null)
        PopNotification.this.messageTextInfo = DialogX.messageTextInfo; 
      if (PopNotification.this.buttonTextInfo == null)
        PopNotification.this.buttonTextInfo = DialogX.buttonTextInfo; 
      if (PopNotification.this.backgroundColor == -1)
        PopNotification.access$102(PopNotification.this, DialogX.backgroundColor); 
      if (PopNotification.this.autoDismissTimer == null)
        PopNotification.this.showShort(); 
      this.boxRoot.setClickable(false);
      this.boxRoot.setFocusable(false);
      this.boxRoot.setParentDialog(PopNotification.this.me);
      this.boxRoot.setAutoUnsafePlacePadding(false);
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final PopNotification.DialogImpl this$1;
            
            public void onDismiss() {
              if (PopNotification.popNotificationList != null)
                PopNotification.popNotificationList.remove(PopNotification.this); 
              PopNotification.access$702(PopNotification.this, false);
              PopNotification.this.getDialogLifecycleCallback().onDismiss(PopNotification.this.me);
              PopNotification.this.dialogImpl = null;
              PopNotification.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              PopNotification.access$202(PopNotification.this, true);
              PopNotification.access$302(PopNotification.this, false);
              PopNotification.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              PopNotification.DialogImpl.this.boxRoot.setAlpha(0.0F);
              PopNotification.this.onDialogShow();
              PopNotification.this.getDialogLifecycleCallback().onShow(PopNotification.this.me);
            }
          });
      RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)this.boxBody.getLayoutParams();
      if (PopNotification.this.align == null)
        PopNotification.this.align = DialogXStyle.PopNotificationSettings.ALIGN.TOP; 
      int i = PopNotification.null.$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopNotificationSettings$ALIGN[PopNotification.this.align.ordinal()];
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
            final PopNotification.DialogImpl this$1;
            
            public void onChange(Rect param2Rect) {
              if (PopNotification.this.align == DialogXStyle.PopNotificationSettings.ALIGN.TOP) {
                PopNotification.DialogImpl.this.boxBody.setY((param2Rect.top + PopNotification.this.bodyMargin[1]));
              } else if (PopNotification.this.align == DialogXStyle.PopNotificationSettings.ALIGN.TOP_INSIDE) {
                PopNotification.DialogImpl.this.boxBody.setPadding(0, param2Rect.top, 0, 0);
              } 
            }
          });
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final PopNotification.DialogImpl this$1;
            
            public boolean onBackPressed() {
              return false;
            }
          });
      this.boxRoot.post(new Runnable() {
            final PopNotification.DialogImpl this$1;
            
            public void run() {
              PopNotification.DialogImpl.this.getDialogXAnimImpl().doShowAnim(PopNotification.this.me, new ObjectRunnable<Float>() {
                    final PopNotification.DialogImpl.null this$2;
                    
                    public void run(Float param3Float) {}
                  });
              if (!DialogX.onlyOnePopNotification && PopNotification.popNotificationList != null)
                for (byte b = 0; b < PopNotification.popNotificationList.size() - 1; b++)
                  ((PopNotification)PopNotification.popNotificationList.get(b)).moveUp(PopNotification.DialogImpl.this.boxBody.getHeight());  
              if (PopNotification.this.getStyle().popNotificationSettings() != null && PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings() != null && PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings().blurBackground()) {
                MaxRelativeLayout maxRelativeLayout = (MaxRelativeLayout)PopNotification.DialogImpl.this.boxRoot.findViewWithTag("blurBody");
                int i = PopNotification.this.getResources().getColor(PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings().blurForwardColorRes(PopNotification.this.isLightTheme()));
                PopNotification.DialogImpl.this.blurView = new BlurView(maxRelativeLayout.getContext(), null);
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(PopNotification.DialogImpl.this.boxBody.getWidth(), PopNotification.DialogImpl.this.boxBody.getHeight());
                BlurView blurView = PopNotification.DialogImpl.this.blurView;
                if (PopNotification.this.backgroundColor != -1)
                  i = PopNotification.this.backgroundColor; 
                blurView.setOverlayColor(i);
                PopNotification.DialogImpl.this.blurView.setTag("blurView");
                PopNotification.DialogImpl.this.blurView.setRadiusPx(PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings().blurBackgroundRoundRadiusPx());
                maxRelativeLayout.setContentView((View)PopNotification.DialogImpl.this.boxBody);
                maxRelativeLayout.addView((View)PopNotification.DialogImpl.this.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
              } 
              PopNotification.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
            }
          });
      this.txtDialogxButton.setOnClickListener(new View.OnClickListener() {
            final PopNotification.DialogImpl this$1;
            
            public void onClick(View param2View) {
              if (PopNotification.this.onButtonClickListener != null) {
                if (!PopNotification.this.onButtonClickListener.onClick(PopNotification.this.me, param2View))
                  PopNotification.DialogImpl.this.doDismiss(param2View); 
              } else {
                PopNotification.DialogImpl.this.doDismiss(param2View);
              } 
            }
          });
      PopNotification.this.onDialogInit();
    }
    
    public void refreshView() {
      if (this.boxRoot != null && BaseDialog.getTopActivity() != null) {
        if (PopNotification.this.backgroundColor != -1) {
          PopNotification popNotification1 = PopNotification.this;
          popNotification1.tintColor((View)this.boxBody, popNotification1.backgroundColor);
        } 
        if (PopNotification.this.onBindView != null && PopNotification.this.onBindView.getCustomView() != null) {
          PopNotification.this.onBindView.bindParent((ViewGroup)this.boxCustom, PopNotification.this.me);
          this.boxCustom.setVisibility(0);
        } else {
          this.boxCustom.setVisibility(8);
        } 
        if (PopNotification.this.backgroundRadius > -1.0F) {
          GradientDrawable gradientDrawable = (GradientDrawable)this.boxBody.getBackground();
          if (gradientDrawable != null)
            gradientDrawable.setCornerRadius(PopNotification.this.backgroundRadius); 
          this.boxBody.setOutlineProvider(new ViewOutlineProvider() {
                final PopNotification.DialogImpl this$1;
                
                public void getOutline(View param2View, Outline param2Outline) {
                  param2Outline.setRoundRect(0, 0, param2View.getWidth(), param2View.getHeight(), PopNotification.this.backgroundRadius);
                }
              });
          this.boxBody.setClipToOutline(true);
        } 
        PopNotification popNotification = PopNotification.this;
        popNotification.showText(this.txtDialogxPopTitle, popNotification.title);
        popNotification = PopNotification.this;
        popNotification.showText(this.txtDialogxPopMessage, popNotification.message);
        popNotification = PopNotification.this;
        popNotification.showText(this.txtDialogxButton, popNotification.buttonText);
        BaseDialog.useTextInfo(this.txtDialogxPopTitle, PopNotification.this.titleTextInfo);
        BaseDialog.useTextInfo(this.txtDialogxPopMessage, PopNotification.this.messageTextInfo);
        BaseDialog.useTextInfo(this.txtDialogxButton, PopNotification.this.buttonTextInfo);
        if (PopNotification.this.iconBitmap != null && !PopNotification.this.iconBitmap.isRecycled()) {
          this.imgDialogxPopIcon.setVisibility(0);
          this.imgDialogxPopIcon.setImageBitmap(PopNotification.this.iconBitmap);
        } else if (PopNotification.this.iconDrawable != null) {
          this.imgDialogxPopIcon.setVisibility(0);
          this.imgDialogxPopIcon.setImageDrawable(PopNotification.this.iconDrawable);
        } else if (PopNotification.this.iconResId != 0) {
          this.imgDialogxPopIcon.setVisibility(0);
          this.imgDialogxPopIcon.setImageResource(PopNotification.this.iconResId);
        } else {
          this.imgDialogxPopIcon.setVisibility(8);
        } 
        if (PopNotification.this.tintIcon == BaseDialog.BOOLEAN.TRUE) {
          if (PopNotification.this.autoTintIconInLightOrDarkMode) {
            this.imgDialogxPopIcon.setImageTintList(this.txtDialogxPopTitle.getTextColors());
          } else {
            this.imgDialogxPopIcon.setImageTintList(null);
          } 
        } else {
          this.imgDialogxPopIcon.setImageTintList(null);
        } 
        if (PopNotification.this.iconSize > 0) {
          ViewGroup.LayoutParams layoutParams1 = this.imgDialogxPopIcon.getLayoutParams();
          layoutParams1.width = PopNotification.this.iconSize;
          layoutParams1.height = PopNotification.this.iconSize;
          this.imgDialogxPopIcon.setLayoutParams(layoutParams1);
        } 
        this.boxBody.setOnClickListener(new View.OnClickListener() {
              final PopNotification.DialogImpl this$1;
              
              public void onClick(View param2View) {
                if (PopNotification.this.onPopNotificationClickListener != null) {
                  if (!PopNotification.this.onPopNotificationClickListener.onClick(PopNotification.this.me, param2View))
                    PopNotification.this.dismiss(); 
                } else {
                  PopNotification.this.dismiss();
                } 
              }
            });
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)this.boxBody.getLayoutParams();
        if (PopNotification.this.bodyMargin[0] != -1)
          layoutParams.leftMargin = PopNotification.this.bodyMargin[0]; 
        if (PopNotification.this.bodyMargin[1] != -1)
          layoutParams.topMargin = PopNotification.this.bodyMargin[1]; 
        if (PopNotification.this.bodyMargin[2] != -1)
          layoutParams.rightMargin = PopNotification.this.bodyMargin[2]; 
        if (PopNotification.this.bodyMargin[3] != -1)
          layoutParams.bottomMargin = PopNotification.this.bodyMargin[3]; 
        this.boxBody.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
        PopNotification.this.onDialogRefreshUI();
      } 
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final PopNotification.DialogImpl this$1;
    
    public void onDismiss() {
      if (PopNotification.popNotificationList != null)
        PopNotification.popNotificationList.remove(PopNotification.this); 
      PopNotification.access$702(PopNotification.this, false);
      PopNotification.this.getDialogLifecycleCallback().onDismiss(PopNotification.this.me);
      PopNotification.this.dialogImpl = null;
      PopNotification.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      PopNotification.access$202(PopNotification.this, true);
      PopNotification.access$302(PopNotification.this, false);
      PopNotification.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      this.this$1.boxRoot.setAlpha(0.0F);
      PopNotification.this.onDialogShow();
      PopNotification.this.getDialogLifecycleCallback().onShow(PopNotification.this.me);
    }
  }
  
  class null implements OnSafeInsetsChangeListener {
    final PopNotification.DialogImpl this$1;
    
    public void onChange(Rect param1Rect) {
      if (PopNotification.this.align == DialogXStyle.PopNotificationSettings.ALIGN.TOP) {
        this.this$1.boxBody.setY((param1Rect.top + PopNotification.this.bodyMargin[1]));
      } else if (PopNotification.this.align == DialogXStyle.PopNotificationSettings.ALIGN.TOP_INSIDE) {
        this.this$1.boxBody.setPadding(0, param1Rect.top, 0, 0);
      } 
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final PopNotification.DialogImpl this$1;
    
    public boolean onBackPressed() {
      return false;
    }
  }
  
  class null implements Runnable {
    final PopNotification.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doShowAnim(PopNotification.this.me, new ObjectRunnable<Float>() {
            final PopNotification.DialogImpl.null this$2;
            
            public void run(Float param3Float) {}
          });
      if (!DialogX.onlyOnePopNotification && PopNotification.popNotificationList != null)
        for (byte b = 0; b < PopNotification.popNotificationList.size() - 1; b++)
          ((PopNotification)PopNotification.popNotificationList.get(b)).moveUp(this.this$1.boxBody.getHeight());  
      if (PopNotification.this.getStyle().popNotificationSettings() != null && PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings() != null && PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings().blurBackground()) {
        MaxRelativeLayout maxRelativeLayout = (MaxRelativeLayout)this.this$1.boxRoot.findViewWithTag("blurBody");
        int i = PopNotification.this.getResources().getColor(PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings().blurForwardColorRes(PopNotification.this.isLightTheme()));
        this.this$1.blurView = new BlurView(maxRelativeLayout.getContext(), null);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.this$1.boxBody.getWidth(), this.this$1.boxBody.getHeight());
        BlurView blurView = this.this$1.blurView;
        if (PopNotification.this.backgroundColor != -1)
          i = PopNotification.this.backgroundColor; 
        blurView.setOverlayColor(i);
        this.this$1.blurView.setTag("blurView");
        this.this$1.blurView.setRadiusPx(PopNotification.this.getStyle().popNotificationSettings().blurBackgroundSettings().blurBackgroundRoundRadiusPx());
        maxRelativeLayout.setContentView((View)this.this$1.boxBody);
        maxRelativeLayout.addView((View)this.this$1.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
      } 
      PopNotification.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final PopNotification.DialogImpl.null this$2;
    
    public void run(Float param1Float) {}
  }
  
  class null implements View.OnClickListener {
    final PopNotification.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (PopNotification.this.onButtonClickListener != null) {
        if (!PopNotification.this.onButtonClickListener.onClick(PopNotification.this.me, param1View))
          this.this$1.doDismiss(param1View); 
      } else {
        this.this$1.doDismiss(param1View);
      } 
    }
  }
  
  class null extends ViewOutlineProvider {
    final PopNotification.DialogImpl this$1;
    
    public void getOutline(View param1View, Outline param1Outline) {
      param1Outline.setRoundRect(0, 0, param1View.getWidth(), param1View.getHeight(), PopNotification.this.backgroundRadius);
    }
  }
  
  class null implements View.OnClickListener {
    final PopNotification.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (PopNotification.this.onPopNotificationClickListener != null) {
        if (!PopNotification.this.onPopNotificationClickListener.onClick(PopNotification.this.me, param1View))
          PopNotification.this.dismiss(); 
      } else {
        PopNotification.this.dismiss();
      } 
    }
  }
  
  class null implements Runnable {
    final PopNotification.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doExitAnim(PopNotification.this.me, new ObjectRunnable<Float>() {
            final PopNotification.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              if (param3Float.floatValue() == 0.0F)
                PopNotification.this.waitForDismiss(); 
            }
          });
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final PopNotification.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      if (param1Float.floatValue() == 0.0F)
        PopNotification.this.waitForDismiss(); 
    }
  }
  
  class null extends DialogXAnimInterface<PopNotification> {
    final PopNotification.DialogImpl this$1;
    
    public void doExitAnim(PopNotification param1PopNotification, final ObjectRunnable<Float> animProgress) {
      Activity activity;
      int i;
      long l;
      if (BaseDialog.getTopActivity() == null) {
        Context context = this.this$1.boxRoot.getContext();
      } else {
        activity = BaseDialog.getTopActivity();
      } 
      if (PopNotification.this.exitAnimResId == 0) {
        i = R.anim.anim_dialogx_notification_exit;
      } else {
        i = PopNotification.this.exitAnimResId;
      } 
      Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
      if (PopNotification.this.exitAnimDuration != -1L)
        animation.setDuration(PopNotification.this.exitAnimDuration); 
      animation.setFillAfter(true);
      this.this$1.boxBody.startAnimation(animation);
      ViewPropertyAnimator viewPropertyAnimator = this.this$1.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
      if (PopNotification.this.exitAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopNotification.this.exitAnimDuration;
      } 
      viewPropertyAnimator.setDuration(l);
      Runnable runnable = new Runnable() {
          final PopNotification.DialogImpl.null this$2;
          
          final ObjectRunnable val$animProgress;
          
          public void run() {
            animProgress.run(Float.valueOf(0.0F));
          }
        };
      if (PopNotification.this.exitAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopNotification.this.exitAnimDuration;
      } 
      PopNotification.runOnMainDelay(runnable, l);
    }
    
    public void doShowAnim(PopNotification param1PopNotification, ObjectRunnable<Float> param1ObjectRunnable) {
      int i;
      long l;
      Activity activity = BaseDialog.getTopActivity();
      if (PopNotification.this.enterAnimResId == 0) {
        i = R.anim.anim_dialogx_notification_enter;
      } else {
        i = PopNotification.this.enterAnimResId;
      } 
      Animation animation = AnimationUtils.loadAnimation((Context)activity, i);
      animation.setInterpolator((Interpolator)new DecelerateInterpolator(2.0F));
      if (PopNotification.this.enterAnimDuration != -1L)
        animation.setDuration(PopNotification.this.enterAnimDuration); 
      animation.setFillAfter(true);
      this.this$1.boxBody.startAnimation(animation);
      ViewPropertyAnimator viewPropertyAnimator = this.this$1.boxRoot.animate();
      if (PopNotification.this.enterAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopNotification.this.enterAnimDuration;
      } 
      viewPropertyAnimator.setDuration(l).alpha(1.0F).setInterpolator((TimeInterpolator)new DecelerateInterpolator()).setListener(null);
    }
  }
  
  class null implements Runnable {
    final PopNotification.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void run() {
      animProgress.run(Float.valueOf(0.0F));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\PopNotification.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */