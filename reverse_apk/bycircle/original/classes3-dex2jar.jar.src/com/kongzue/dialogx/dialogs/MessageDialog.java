package com.kongzue.dialogx.dialogs;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Outline;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.InputFilter;
import android.text.method.LinkMovementMethod;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.Space;
import android.widget.TextView;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleRegistry;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.BaseOnDialogClickCallback;
import com.kongzue.dialogx.interfaces.DialogConvertViewInterface;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.DialogXAnimInterface;
import com.kongzue.dialogx.interfaces.DialogXStyle;
import com.kongzue.dialogx.interfaces.OnBackPressedListener;
import com.kongzue.dialogx.interfaces.OnBackgroundMaskClickListener;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.kongzue.dialogx.interfaces.OnDialogButtonClickListener;
import com.kongzue.dialogx.interfaces.OnInputDialogButtonClickListener;
import com.kongzue.dialogx.util.InputInfo;
import com.kongzue.dialogx.util.ObjectRunnable;
import com.kongzue.dialogx.util.TextInfo;
import com.kongzue.dialogx.util.views.BlurView;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;

public class MessageDialog extends BaseDialog {
  public static BaseDialog.BOOLEAN overrideCancelable;
  
  public static int overrideEnterAnimRes = 0;
  
  public static int overrideEnterDuration = -1;
  
  public static int overrideExitAnimRes = 0;
  
  public static int overrideExitDuration = -1;
  
  protected float backgroundRadius = -1.0F;
  
  protected boolean bkgInterceptTouch = true;
  
  protected int buttonOrientation;
  
  protected BaseOnDialogClickCallback cancelButtonClickListener;
  
  protected CharSequence cancelText;
  
  protected TextInfo cancelTextInfo;
  
  protected int customEnterAnimResId;
  
  protected int customExitAnimResId;
  
  protected DialogImpl dialogImpl;
  
  protected DialogLifecycleCallback<MessageDialog> dialogLifecycleCallback;
  
  protected View dialogView;
  
  protected DialogXAnimInterface<MessageDialog> dialogXAnimImpl;
  
  protected boolean hideWithExitAnim;
  
  protected String inputHintText;
  
  protected InputInfo inputInfo;
  
  protected String inputText;
  
  private boolean isHide;
  
  protected int maskColor = -1;
  
  protected MessageDialog me = this;
  
  protected CharSequence message;
  
  protected TextInfo messageTextInfo;
  
  protected BaseOnDialogClickCallback okButtonClickListener;
  
  protected CharSequence okText;
  
  protected TextInfo okTextInfo;
  
  protected OnBackPressedListener<MessageDialog> onBackPressedListener;
  
  protected OnBackgroundMaskClickListener<MessageDialog> onBackgroundMaskClickListener;
  
  protected OnBindView<MessageDialog> onBindView;
  
  protected BaseOnDialogClickCallback otherButtonClickListener;
  
  protected CharSequence otherText;
  
  protected TextInfo otherTextInfo;
  
  protected BaseDialog.BOOLEAN privateCancelable;
  
  protected CharSequence title;
  
  protected Drawable titleIcon;
  
  protected TextInfo titleTextInfo;
  
  protected MessageDialog() {}
  
  public MessageDialog(int paramInt1, int paramInt2) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
  }
  
  public MessageDialog(int paramInt1, int paramInt2, int paramInt3) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.okText = getString(paramInt3);
  }
  
  public MessageDialog(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.okText = getString(paramInt3);
    this.cancelText = getString(paramInt4);
  }
  
  public MessageDialog(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.okText = getString(paramInt3);
    this.cancelText = getString(paramInt4);
    this.otherText = getString(paramInt5);
  }
  
  public MessageDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
  }
  
  public MessageDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
  }
  
  public MessageDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
    this.cancelText = paramCharSequence4;
  }
  
  public MessageDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, CharSequence paramCharSequence5) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
    this.cancelText = paramCharSequence4;
    this.otherText = paramCharSequence5;
  }
  
  public static MessageDialog build() {
    return new MessageDialog();
  }
  
  public static MessageDialog build(DialogXStyle paramDialogXStyle) {
    return (new MessageDialog()).setStyle(paramDialogXStyle);
  }
  
  public static MessageDialog build(OnBindView<MessageDialog> paramOnBindView) {
    return (new MessageDialog()).setCustomView(paramOnBindView);
  }
  
  public static MessageDialog show(int paramInt1, int paramInt2) {
    MessageDialog messageDialog = new MessageDialog(paramInt1, paramInt2);
    messageDialog.show();
    return messageDialog;
  }
  
  public static MessageDialog show(int paramInt1, int paramInt2, int paramInt3) {
    MessageDialog messageDialog = new MessageDialog(paramInt1, paramInt2, paramInt3);
    messageDialog.show();
    return messageDialog;
  }
  
  public static MessageDialog show(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    MessageDialog messageDialog = new MessageDialog(paramInt1, paramInt2, paramInt3, paramInt4);
    messageDialog.show();
    return messageDialog;
  }
  
  public static MessageDialog show(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    MessageDialog messageDialog = new MessageDialog(paramInt1, paramInt2, paramInt3, paramInt4, paramInt5);
    messageDialog.show();
    return messageDialog;
  }
  
  public static MessageDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    MessageDialog messageDialog = new MessageDialog(paramCharSequence1, paramCharSequence2);
    messageDialog.show();
    return messageDialog;
  }
  
  public static MessageDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3) {
    MessageDialog messageDialog = new MessageDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3);
    messageDialog.show();
    return messageDialog;
  }
  
  public static MessageDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4) {
    MessageDialog messageDialog = new MessageDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3, paramCharSequence4);
    messageDialog.show();
    return messageDialog;
  }
  
  public static MessageDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, CharSequence paramCharSequence5) {
    MessageDialog messageDialog = new MessageDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3, paramCharSequence4, paramCharSequence5);
    messageDialog.show();
    return messageDialog;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void dismiss() {
    runOnMain(new Runnable() {
          final MessageDialog this$0;
          
          public void run() {
            if (MessageDialog.this.dialogImpl == null)
              return; 
            MessageDialog.this.dialogImpl.doDismiss((View)MessageDialog.this.dialogImpl.bkg);
          }
        });
  }
  
  public int getBackgroundColor() {
    return this.backgroundColor;
  }
  
  public int getButtonOrientation() {
    return this.buttonOrientation;
  }
  
  public CharSequence getCancelButton() {
    return this.cancelText;
  }
  
  public OnDialogButtonClickListener<MessageDialog> getCancelButtonClickListener() {
    return (OnDialogButtonClickListener<MessageDialog>)this.cancelButtonClickListener;
  }
  
  public TextInfo getCancelTextInfo() {
    return this.cancelTextInfo;
  }
  
  public View getCustomView() {
    OnBindView<MessageDialog> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogLifecycleCallback<MessageDialog> getDialogLifecycleCallback() {
    DialogLifecycleCallback<MessageDialog> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<MessageDialog> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<MessageDialog>() {
          final MessageDialog this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public DialogXAnimInterface<MessageDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public String getInputText() {
    return (this.dialogImpl.txtInput != null) ? this.dialogImpl.txtInput.getText().toString() : "";
  }
  
  public CharSequence getMessage() {
    return this.message;
  }
  
  public TextInfo getMessageTextInfo() {
    return this.messageTextInfo;
  }
  
  public CharSequence getOkButton() {
    return this.okText;
  }
  
  public OnDialogButtonClickListener<MessageDialog> getOkButtonClickListener() {
    return (OnDialogButtonClickListener<MessageDialog>)this.okButtonClickListener;
  }
  
  public TextInfo getOkTextInfo() {
    return this.okTextInfo;
  }
  
  public OnBackPressedListener<MessageDialog> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<MessageDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public CharSequence getOtherButton() {
    return this.otherText;
  }
  
  public OnDialogButtonClickListener<MessageDialog> getOtherButtonClickListener() {
    return (OnDialogButtonClickListener<MessageDialog>)this.otherButtonClickListener;
  }
  
  public TextInfo getOtherTextInfo() {
    return this.otherTextInfo;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
  }
  
  public CharSequence getTitle() {
    return this.title;
  }
  
  public Drawable getTitleIcon() {
    return this.titleIcon;
  }
  
  public TextInfo getTitleTextInfo() {
    return this.titleTextInfo;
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
            final MessageDialog this$0;
            
            public void run(Float param1Float) {
              (MessageDialog.this.getDialogImpl()).boxRoot.setBkgAlpha(param1Float.floatValue());
              if (param1Float.floatValue() == 0.0F && MessageDialog.this.getDialogView() != null)
                MessageDialog.this.getDialogView().setVisibility(8); 
            }
          }); 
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
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final MessageDialog this$0;
          
          public void run() {
            if (MessageDialog.this.dialogImpl != null)
              MessageDialog.this.dialogImpl.refreshView(); 
          }
        });
  }
  
  public MessageDialog removeCustomView() {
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
    int j = this.style.layout(isLightTheme());
    int i = j;
    if (j == 0)
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_material;
      } else {
        i = R.layout.layout_dialogx_material_dark;
      }  
    this.enterAnimDuration = 0L;
    this.dialogView = createView(i);
    this.dialogImpl = new DialogImpl(this.dialogView);
    view = this.dialogView;
    if (view != null)
      view.setTag(this.me); 
    show(this.dialogView);
  }
  
  public MessageDialog setAnimResId(int paramInt1, int paramInt2) {
    this.customEnterAnimResId = paramInt1;
    this.customExitAnimResId = paramInt2;
    return this;
  }
  
  public MessageDialog setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    refreshUI();
    return this;
  }
  
  public MessageDialog setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    refreshUI();
    return this;
  }
  
  public MessageDialog setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public MessageDialog setButtonOrientation(int paramInt) {
    this.buttonOrientation = paramInt;
    refreshUI();
    return this;
  }
  
  public MessageDialog setCancelButton(int paramInt) {
    this.cancelText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public MessageDialog setCancelButton(int paramInt, OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.cancelText = getString(paramInt);
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public MessageDialog setCancelButton(OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    return this;
  }
  
  public MessageDialog setCancelButton(CharSequence paramCharSequence) {
    this.cancelText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public MessageDialog setCancelButton(CharSequence paramCharSequence, OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.cancelText = paramCharSequence;
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public MessageDialog setCancelButtonClickListener(OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    return this;
  }
  
  public MessageDialog setCancelTextInfo(TextInfo paramTextInfo) {
    this.cancelTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public MessageDialog setCancelable(boolean paramBoolean) {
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
  
  public MessageDialog setCustomView(OnBindView<MessageDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public MessageDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public MessageDialog setDialogLifecycleCallback(DialogLifecycleCallback<MessageDialog> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public MessageDialog setDialogXAnimImpl(DialogXAnimInterface<MessageDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public MessageDialog setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public MessageDialog setEnterAnimResId(int paramInt) {
    this.customEnterAnimResId = paramInt;
    return this;
  }
  
  public MessageDialog setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public MessageDialog setExitAnimResId(int paramInt) {
    this.customExitAnimResId = paramInt;
    return this;
  }
  
  public MessageDialog setMaskColor(int paramInt) {
    this.maskColor = paramInt;
    refreshUI();
    return this;
  }
  
  public MessageDialog setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    refreshUI();
    return this;
  }
  
  public MessageDialog setMessage(int paramInt) {
    this.message = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public MessageDialog setMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public MessageDialog setMessageTextInfo(TextInfo paramTextInfo) {
    this.messageTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOkButton(int paramInt) {
    this.okText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public MessageDialog setOkButton(int paramInt, OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.okText = getString(paramInt);
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOkButton(OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    return this;
  }
  
  public MessageDialog setOkButton(CharSequence paramCharSequence) {
    this.okText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOkButton(CharSequence paramCharSequence, OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.okText = paramCharSequence;
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOkButtonClickListener(OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    return this;
  }
  
  public MessageDialog setOkTextInfo(TextInfo paramTextInfo) {
    this.okTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOnBackPressedListener(OnBackPressedListener<MessageDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    return this;
  }
  
  public MessageDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<MessageDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public MessageDialog setOtherButton(int paramInt) {
    this.otherText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public MessageDialog setOtherButton(int paramInt, OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.otherText = getString(paramInt);
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOtherButton(OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    return this;
  }
  
  public MessageDialog setOtherButton(CharSequence paramCharSequence) {
    this.otherText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOtherButton(CharSequence paramCharSequence, OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.otherText = paramCharSequence;
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public MessageDialog setOtherButtonClickListener(OnDialogButtonClickListener<MessageDialog> paramOnDialogButtonClickListener) {
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnDialogButtonClickListener;
    return this;
  }
  
  public MessageDialog setOtherTextInfo(TextInfo paramTextInfo) {
    this.otherTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public MessageDialog setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public MessageDialog setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public MessageDialog setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public MessageDialog setTitle(int paramInt) {
    this.title = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public MessageDialog setTitle(CharSequence paramCharSequence) {
    this.title = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public MessageDialog setTitleIcon(int paramInt) {
    this.titleIcon = getResources().getDrawable(paramInt);
    refreshUI();
    return this;
  }
  
  public MessageDialog setTitleIcon(Bitmap paramBitmap) {
    this.titleIcon = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
    refreshUI();
    return this;
  }
  
  public MessageDialog setTitleIcon(Drawable paramDrawable) {
    this.titleIcon = paramDrawable;
    refreshUI();
    return this;
  }
  
  public MessageDialog setTitleTextInfo(TextInfo paramTextInfo) {
    this.titleTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public MessageDialog show() {
    if (this.isHide && getDialogView() != null && this.isShow) {
      if (this.hideWithExitAnim && getDialogImpl() != null) {
        getDialogView().setVisibility(0);
        getDialogImpl().getDialogXAnimImpl().doShowAnim(this.me, new ObjectRunnable<Float>() {
              final MessageDialog this$0;
              
              public void run(Float param1Float) {
                (MessageDialog.this.getDialogImpl()).boxRoot.setBkgAlpha(param1Float.floatValue());
              }
            });
      } else {
        getDialogView().setVisibility(0);
      } 
      return this;
    } 
    beforeShow();
    if (getDialogView() == null) {
      int j = this.style.layout(isLightTheme());
      int i = j;
      if (j == 0)
        if (isLightTheme()) {
          i = R.layout.layout_dialogx_material;
        } else {
          i = R.layout.layout_dialogx_material_dark;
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
      int j = this.style.layout(isLightTheme());
      int i = j;
      if (j == 0)
        if (isLightTheme()) {
          i = R.layout.layout_dialogx_material;
        } else {
          i = R.layout.layout_dialogx_material_dark;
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
    
    BlurView blurView;
    
    public LinearLayout boxButton;
    
    public RelativeLayout boxCustom;
    
    public DialogXBaseRelativeLayout boxRoot;
    
    public TextView btnSelectNegative;
    
    public TextView btnSelectOther;
    
    public TextView btnSelectPositive;
    
    public View spaceOtherButton;
    
    public View splitHorizontal;
    
    final MessageDialog this$0;
    
    public TextView txtDialogTip;
    
    public TextView txtDialogTitle;
    
    public EditText txtInput;
    
    public DialogImpl(View param1View) {
      if (param1View == null)
        return; 
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.bkg = (MaxRelativeLayout)param1View.findViewById(R.id.bkg);
      this.txtDialogTitle = (TextView)param1View.findViewById(R.id.txt_dialog_title);
      this.txtDialogTip = (TextView)param1View.findViewById(R.id.txt_dialog_tip);
      this.boxCustom = (RelativeLayout)param1View.findViewById(R.id.box_custom);
      this.txtInput = (EditText)param1View.findViewById(R.id.txt_input);
      this.boxButton = (LinearLayout)param1View.findViewById(R.id.box_button);
      this.btnSelectOther = (TextView)param1View.findViewById(R.id.btn_selectOther);
      this.spaceOtherButton = param1View.findViewById(R.id.space_other_button);
      this.splitHorizontal = param1View.findViewWithTag("split");
      this.btnSelectNegative = (TextView)param1View.findViewById(R.id.btn_selectNegative);
      this.btnSelectPositive = (TextView)param1View.findViewById(R.id.btn_selectPositive);
      init();
      MessageDialog.this.dialogImpl = this;
      refreshView();
    }
    
    public void doDismiss(View param1View) {
      if (param1View != null)
        param1View.setEnabled(false); 
      if (BaseDialog.getTopActivity() == null)
        return; 
      if (!MessageDialog.this.dismissAnimFlag) {
        MessageDialog.access$5902(MessageDialog.this, true);
        getDialogXAnimImpl().doExitAnim(MessageDialog.this.me, new ObjectRunnable<Float>() {
              final MessageDialog.DialogImpl this$1;
              
              public void run(Float param2Float) {
                if (MessageDialog.DialogImpl.this.boxRoot != null)
                  MessageDialog.DialogImpl.this.boxRoot.setBkgAlpha(param2Float.floatValue()); 
                if (param2Float.floatValue() == 0.0F) {
                  if (MessageDialog.DialogImpl.this.boxRoot != null)
                    MessageDialog.DialogImpl.this.boxRoot.setVisibility(8); 
                  MessageDialog.dismiss(MessageDialog.this.dialogView);
                } 
              }
            });
      } 
    }
    
    protected DialogXAnimInterface<MessageDialog> getDialogXAnimImpl() {
      if (MessageDialog.this.dialogXAnimImpl == null)
        MessageDialog.this.dialogXAnimImpl = new DialogXAnimInterface<MessageDialog>() {
            final MessageDialog.DialogImpl this$1;
            
            public void doExitAnim(MessageDialog param2MessageDialog, final ObjectRunnable<Float> animProgress) {
              int i;
              if (MessageDialog.this.style.exitAnimResId() == 0) {
                i = R.anim.anim_dialogx_default_exit;
              } else {
                i = MessageDialog.this.style.exitAnimResId();
              } 
              if (MessageDialog.overrideExitAnimRes != 0)
                i = MessageDialog.overrideExitAnimRes; 
              if (MessageDialog.this.customExitAnimResId != 0)
                i = MessageDialog.this.customExitAnimResId; 
              Animation animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
              long l = animation.getDuration();
              animation.setInterpolator((Interpolator)new AccelerateInterpolator());
              if (MessageDialog.overrideExitDuration >= 0)
                l = MessageDialog.overrideExitDuration; 
              if (MessageDialog.this.exitAnimDuration >= 0L)
                l = MessageDialog.this.exitAnimDuration; 
              animation.setDuration(l);
              MessageDialog.DialogImpl.this.bkg.startAnimation(animation);
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
              valueAnimator.setDuration(l);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final MessageDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
            
            public void doShowAnim(MessageDialog param2MessageDialog, final ObjectRunnable<Float> animProgress) {
              int i;
              if (MessageDialog.this.style.enterAnimResId() == 0) {
                i = R.anim.anim_dialogx_default_enter;
              } else {
                i = MessageDialog.this.style.enterAnimResId();
              } 
              if (MessageDialog.overrideEnterAnimRes != 0)
                i = MessageDialog.overrideEnterAnimRes; 
              if (MessageDialog.this.customEnterAnimResId != 0)
                i = MessageDialog.this.customEnterAnimResId; 
              Animation animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
              long l = animation.getDuration();
              if (MessageDialog.overrideEnterDuration >= 0)
                l = MessageDialog.overrideEnterDuration; 
              if (MessageDialog.this.enterAnimDuration >= 0L)
                l = MessageDialog.this.enterAnimDuration; 
              animation.setDuration(l);
              animation.setInterpolator((Interpolator)new DecelerateInterpolator());
              MessageDialog.DialogImpl.this.bkg.startAnimation(animation);
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
              valueAnimator.setDuration(l);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final MessageDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
          }; 
      return MessageDialog.this.dialogXAnimImpl;
    }
    
    public void init() {
      if (MessageDialog.this.titleTextInfo == null)
        MessageDialog.this.titleTextInfo = DialogX.titleTextInfo; 
      if (MessageDialog.this.messageTextInfo == null)
        MessageDialog.this.messageTextInfo = DialogX.messageTextInfo; 
      if (MessageDialog.this.okTextInfo == null)
        MessageDialog.this.okTextInfo = DialogX.okButtonTextInfo; 
      if (MessageDialog.this.okTextInfo == null)
        MessageDialog.this.okTextInfo = DialogX.buttonTextInfo; 
      if (MessageDialog.this.cancelTextInfo == null)
        MessageDialog.this.cancelTextInfo = DialogX.buttonTextInfo; 
      if (MessageDialog.this.otherTextInfo == null)
        MessageDialog.this.otherTextInfo = DialogX.buttonTextInfo; 
      if (MessageDialog.this.inputInfo == null)
        MessageDialog.this.inputInfo = DialogX.inputInfo; 
      if (MessageDialog.this.backgroundColor == -1)
        MessageDialog.access$102(MessageDialog.this, DialogX.backgroundColor); 
      this.txtDialogTitle.getPaint().setFakeBoldText(true);
      this.btnSelectNegative.getPaint().setFakeBoldText(true);
      this.btnSelectPositive.getPaint().setFakeBoldText(true);
      this.btnSelectOther.getPaint().setFakeBoldText(true);
      this.txtDialogTip.setMovementMethod(LinkMovementMethod.getInstance());
      this.boxRoot.setBkgAlpha(0.0F);
      this.boxRoot.setParentDialog(MessageDialog.this.me);
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final MessageDialog.DialogImpl this$1;
            
            public void onDismiss() {
              MessageDialog.access$1502(MessageDialog.this, false);
              MessageDialog.this.getDialogLifecycleCallback().onDismiss(MessageDialog.this.me);
              MessageDialog.this.dialogView = null;
              MessageDialog.this.dialogLifecycleCallback = null;
              MessageDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              MessageDialog.access$202(MessageDialog.this, true);
              MessageDialog.access$302(MessageDialog.this, false);
              MessageDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              MessageDialog.this.onDialogShow();
              MessageDialog.this.getDialogLifecycleCallback().onShow(MessageDialog.this.me);
              MessageDialog.DialogImpl.this.getDialogXAnimImpl().doShowAnim(MessageDialog.this.me, new ObjectRunnable<Float>() {
                    final MessageDialog.DialogImpl.null this$2;
                    
                    public void run(Float param3Float) {
                      MessageDialog.DialogImpl.this.boxRoot.setBkgAlpha(param3Float.floatValue());
                    }
                  });
              if (MessageDialog.this.style.messageDialogBlurSettings() != null && MessageDialog.this.style.messageDialogBlurSettings().blurBackground())
                MessageDialog.DialogImpl.this.bkg.post(new Runnable() {
                      final MessageDialog.DialogImpl.null this$2;
                      
                      public void run() {
                        int i = MessageDialog.this.getResources().getColor(MessageDialog.this.style.messageDialogBlurSettings().blurForwardColorRes(MessageDialog.this.isLightTheme()));
                        MessageDialog.DialogImpl.this.blurView = new BlurView(MessageDialog.DialogImpl.this.bkg.getContext(), null);
                        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(MessageDialog.DialogImpl.this.bkg.getWidth(), MessageDialog.DialogImpl.this.bkg.getHeight());
                        layoutParams.addRule(13);
                        BlurView blurView = MessageDialog.DialogImpl.this.blurView;
                        if (MessageDialog.this.backgroundColor != -1)
                          i = MessageDialog.this.backgroundColor; 
                        blurView.setOverlayColor(i);
                        MessageDialog.DialogImpl.this.blurView.setTag("blurView");
                        MessageDialog.DialogImpl.this.blurView.setRadiusPx(MessageDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
                        MessageDialog.DialogImpl.this.bkg.addView((View)MessageDialog.DialogImpl.this.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
                        MessageDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
                      }
                    }); 
              if (MessageDialog.this.autoShowInputKeyboard) {
                MessageDialog.DialogImpl.this.txtInput.postDelayed(new Runnable() {
                      final MessageDialog.DialogImpl.null this$2;
                      
                      public void run() {
                        if (MessageDialog.DialogImpl.this.txtInput == null)
                          return; 
                        MessageDialog.DialogImpl.this.txtInput.requestFocus();
                        MessageDialog.DialogImpl.this.txtInput.setFocusableInTouchMode(true);
                        MessageDialog.this.imeShow(MessageDialog.DialogImpl.this.txtInput, true);
                        MessageDialog.DialogImpl.this.txtInput.setSelection(MessageDialog.DialogImpl.this.txtInput.getText().length());
                        if (MessageDialog.this.inputInfo != null && MessageDialog.this.inputInfo.isSelectAllText())
                          MessageDialog.DialogImpl.this.txtInput.selectAll(); 
                      }
                    }300L);
              } else if (MessageDialog.this.inputInfo != null && MessageDialog.this.inputInfo.isSelectAllText()) {
                MessageDialog.DialogImpl.this.txtInput.clearFocus();
                MessageDialog.DialogImpl.this.txtInput.requestFocus();
                MessageDialog.DialogImpl.this.txtInput.selectAll();
              } 
            }
          });
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final MessageDialog.DialogImpl this$1;
            
            public boolean onBackPressed() {
              if (MessageDialog.this.onBackPressedListener != null) {
                if (MessageDialog.this.onBackPressedListener.onBackPressed(MessageDialog.this.me))
                  MessageDialog.this.dismiss(); 
              } else if (MessageDialog.this.isCancelable()) {
                MessageDialog.this.dismiss();
              } 
              return true;
            }
          });
      this.btnSelectPositive.setOnClickListener(new View.OnClickListener() {
            final MessageDialog.DialogImpl this$1;
            
            public void onClick(View param2View) {
              if (MessageDialog.DialogImpl.this.txtInput != null)
                MessageDialog.this.imeShow(MessageDialog.DialogImpl.this.txtInput, false); 
              if (MessageDialog.this.okButtonClickListener != null) {
                if (MessageDialog.this.okButtonClickListener instanceof OnInputDialogButtonClickListener) {
                  String str;
                  if (MessageDialog.DialogImpl.this.txtInput == null) {
                    str = "";
                  } else {
                    str = MessageDialog.DialogImpl.this.txtInput.getText().toString();
                  } 
                  if (!((OnInputDialogButtonClickListener)MessageDialog.this.okButtonClickListener).onClick(MessageDialog.this.me, param2View, str))
                    MessageDialog.DialogImpl.this.doDismiss(param2View); 
                } else if (MessageDialog.this.okButtonClickListener instanceof OnDialogButtonClickListener && !((OnDialogButtonClickListener)MessageDialog.this.okButtonClickListener).onClick(MessageDialog.this.me, param2View)) {
                  MessageDialog.DialogImpl.this.doDismiss(param2View);
                } 
              } else {
                MessageDialog.DialogImpl.this.doDismiss(param2View);
              } 
            }
          });
      this.btnSelectNegative.setOnClickListener(new View.OnClickListener() {
            final MessageDialog.DialogImpl this$1;
            
            public void onClick(View param2View) {
              if (MessageDialog.DialogImpl.this.txtInput != null)
                MessageDialog.this.imeShow(MessageDialog.DialogImpl.this.txtInput, false); 
              if (MessageDialog.this.cancelButtonClickListener != null) {
                if (MessageDialog.this.cancelButtonClickListener instanceof OnInputDialogButtonClickListener) {
                  String str;
                  if (MessageDialog.DialogImpl.this.txtInput == null) {
                    str = "";
                  } else {
                    str = MessageDialog.DialogImpl.this.txtInput.getText().toString();
                  } 
                  if (!((OnInputDialogButtonClickListener)MessageDialog.this.cancelButtonClickListener).onClick(MessageDialog.this.me, param2View, str))
                    MessageDialog.DialogImpl.this.doDismiss(param2View); 
                } else if (!((OnDialogButtonClickListener)MessageDialog.this.cancelButtonClickListener).onClick(MessageDialog.this.me, param2View)) {
                  MessageDialog.DialogImpl.this.doDismiss(param2View);
                } 
              } else {
                MessageDialog.DialogImpl.this.doDismiss(param2View);
              } 
            }
          });
      this.btnSelectOther.setOnClickListener(new View.OnClickListener() {
            final MessageDialog.DialogImpl this$1;
            
            public void onClick(View param2View) {
              if (MessageDialog.DialogImpl.this.txtInput != null)
                MessageDialog.this.imeShow(MessageDialog.DialogImpl.this.txtInput, false); 
              if (MessageDialog.this.otherButtonClickListener != null) {
                if (MessageDialog.this.otherButtonClickListener instanceof OnInputDialogButtonClickListener) {
                  String str;
                  if (MessageDialog.DialogImpl.this.txtInput == null) {
                    str = "";
                  } else {
                    str = MessageDialog.DialogImpl.this.txtInput.getText().toString();
                  } 
                  if (!((OnInputDialogButtonClickListener)MessageDialog.this.otherButtonClickListener).onClick(MessageDialog.this.me, param2View, str))
                    MessageDialog.DialogImpl.this.doDismiss(param2View); 
                } else if (!((OnDialogButtonClickListener)MessageDialog.this.otherButtonClickListener).onClick(MessageDialog.this.me, param2View)) {
                  MessageDialog.DialogImpl.this.doDismiss(param2View);
                } 
              } else {
                MessageDialog.DialogImpl.this.doDismiss(param2View);
              } 
            }
          });
      MessageDialog.this.onDialogInit();
    }
    
    public void refreshView() {
      MessageDialog.log("#refreshView");
      if (this.boxRoot != null && BaseDialog.getTopActivity() != null) {
        if (MessageDialog.this.backgroundColor != -1) {
          MessageDialog messageDialog1 = MessageDialog.this;
          messageDialog1.tintColor((View)this.bkg, messageDialog1.backgroundColor);
          if (MessageDialog.this.style instanceof com.kongzue.dialogx.style.MaterialStyle) {
            messageDialog1 = MessageDialog.this;
            messageDialog1.tintColor((View)this.btnSelectOther, messageDialog1.backgroundColor);
            messageDialog1 = MessageDialog.this;
            messageDialog1.tintColor((View)this.btnSelectNegative, messageDialog1.backgroundColor);
            messageDialog1 = MessageDialog.this;
            messageDialog1.tintColor((View)this.btnSelectPositive, messageDialog1.backgroundColor);
          } 
        } 
        this.bkg.setMaxWidth(MessageDialog.this.getMaxWidth());
        View view2 = this.boxRoot.findViewWithTag("dialogx_editbox");
        if (MessageDialog.this.me instanceof InputDialog) {
          if (view2 != null)
            view2.setVisibility(0); 
          this.txtInput.setVisibility(0);
          this.boxRoot.bindFocusView((View)this.txtInput);
        } else {
          if (view2 != null)
            view2.setVisibility(8); 
          this.txtInput.setVisibility(8);
        } 
        this.boxRoot.setClickable(true);
        if (MessageDialog.this.maskColor != -1)
          this.boxRoot.setBackgroundColor(MessageDialog.this.maskColor); 
        if (MessageDialog.this.backgroundRadius > -1.0F) {
          GradientDrawable gradientDrawable = (GradientDrawable)this.bkg.getBackground();
          if (gradientDrawable != null)
            gradientDrawable.setCornerRadius(MessageDialog.this.backgroundRadius); 
          this.bkg.setOutlineProvider(new ViewOutlineProvider() {
                final MessageDialog.DialogImpl this$1;
                
                public void getOutline(View param2View, Outline param2Outline) {
                  param2Outline.setRoundRect(0, 0, param2View.getWidth(), param2View.getHeight(), MessageDialog.this.backgroundRadius);
                }
              });
          this.bkg.setClipToOutline(true);
        } 
        MessageDialog messageDialog = MessageDialog.this;
        messageDialog.showText(this.txtDialogTitle, messageDialog.title);
        messageDialog = MessageDialog.this;
        messageDialog.showText(this.txtDialogTip, messageDialog.message);
        messageDialog = MessageDialog.this;
        messageDialog.showText(this.btnSelectPositive, messageDialog.okText);
        messageDialog = MessageDialog.this;
        messageDialog.showText(this.btnSelectNegative, messageDialog.cancelText);
        messageDialog = MessageDialog.this;
        messageDialog.showText(this.btnSelectOther, messageDialog.otherText);
        this.txtInput.setText(MessageDialog.this.inputText);
        this.txtInput.setHint(MessageDialog.this.inputHintText);
        if (this.spaceOtherButton != null)
          if (MessageDialog.this.otherText == null) {
            this.spaceOtherButton.setVisibility(8);
          } else {
            this.spaceOtherButton.setVisibility(0);
          }  
        BaseDialog.useTextInfo(this.txtDialogTitle, MessageDialog.this.titleTextInfo);
        BaseDialog.useTextInfo(this.txtDialogTip, MessageDialog.this.messageTextInfo);
        BaseDialog.useTextInfo(this.btnSelectPositive, MessageDialog.this.okTextInfo);
        BaseDialog.useTextInfo(this.btnSelectNegative, MessageDialog.this.cancelTextInfo);
        BaseDialog.useTextInfo(this.btnSelectOther, MessageDialog.this.otherTextInfo);
        if (MessageDialog.this.titleIcon != null) {
          int k = (int)this.txtDialogTitle.getTextSize();
          MessageDialog.this.titleIcon.setBounds(0, 0, k, k);
          this.txtDialogTitle.setCompoundDrawablePadding(MessageDialog.this.dip2px(10.0F));
          this.txtDialogTitle.setCompoundDrawables(MessageDialog.this.titleIcon, null, null, null);
        } 
        if (MessageDialog.this.inputInfo != null) {
          if (MessageDialog.this.inputInfo.getMAX_LENGTH() != -1)
            this.txtInput.setFilters(new InputFilter[] { (InputFilter)new InputFilter.LengthFilter(this.this$0.inputInfo.getMAX_LENGTH()) }); 
          int m = MessageDialog.this.inputInfo.getInputType();
          int k = m | 0x1;
          if (MessageDialog.this.inputInfo.isMultipleLines())
            k = 0x20001 | m; 
          this.txtInput.setInputType(k);
          if (MessageDialog.this.inputInfo.getTextInfo() != null)
            BaseDialog.useTextInfo((TextView)this.txtInput, MessageDialog.this.inputInfo.getTextInfo()); 
        } 
        int j = BaseDialog.isNull(MessageDialog.this.okText) ^ true;
        int i = j;
        if (!BaseDialog.isNull(MessageDialog.this.cancelText))
          i = j + 1; 
        j = i;
        if (!BaseDialog.isNull(MessageDialog.this.otherText))
          j = i + 1; 
        View view1 = this.splitHorizontal;
        if (view1 != null) {
          MessageDialog messageDialog1 = MessageDialog.this;
          view1.setBackgroundColor(messageDialog1.getColor(messageDialog1.style.splitColorRes(MessageDialog.this.isLightTheme())));
        } 
        this.boxButton.setOrientation(MessageDialog.this.buttonOrientation);
        if (MessageDialog.this.buttonOrientation == 1) {
          if (MessageDialog.this.style.verticalButtonOrder() != null && (MessageDialog.this.style.verticalButtonOrder()).length != 0) {
            this.boxButton.removeAllViews();
            for (int k : MessageDialog.this.style.verticalButtonOrder()) {
              if (k != 1) {
                if (k != 2) {
                  if (k != 3) {
                    if (k != 4) {
                      if (k == 5) {
                        View view = new View((Context)BaseDialog.getTopActivity());
                        view.setBackgroundColor(MessageDialog.this.getResources().getColor(MessageDialog.this.style.splitColorRes(MessageDialog.this.isLightTheme())));
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, MessageDialog.this.style.splitWidthPx());
                        this.boxButton.addView(view, (ViewGroup.LayoutParams)layoutParams);
                      } 
                    } else {
                      Space space = new Space((Context)BaseDialog.getTopActivity());
                      LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -1);
                      layoutParams.weight = 1.0F;
                      this.boxButton.addView((View)space, (ViewGroup.LayoutParams)layoutParams);
                    } 
                  } else {
                    this.boxButton.addView((View)this.btnSelectOther);
                    if (MessageDialog.this.style.overrideVerticalButtonRes() != null)
                      this.btnSelectOther.setBackgroundResource(MessageDialog.this.style.overrideVerticalButtonRes().overrideVerticalOtherButtonBackgroundRes(j, MessageDialog.this.isLightTheme())); 
                  } 
                } else {
                  this.boxButton.addView((View)this.btnSelectNegative);
                  if (MessageDialog.this.style.overrideVerticalButtonRes() != null)
                    this.btnSelectNegative.setBackgroundResource(MessageDialog.this.style.overrideVerticalButtonRes().overrideVerticalCancelButtonBackgroundRes(j, MessageDialog.this.isLightTheme())); 
                } 
              } else {
                this.boxButton.addView((View)this.btnSelectPositive);
                if (MessageDialog.this.style.overrideVerticalButtonRes() != null)
                  this.btnSelectPositive.setBackgroundResource(MessageDialog.this.style.overrideVerticalButtonRes().overrideVerticalOkButtonBackgroundRes(j, MessageDialog.this.isLightTheme())); 
              } 
            } 
          } 
        } else if (MessageDialog.this.style.horizontalButtonOrder() != null && (MessageDialog.this.style.horizontalButtonOrder()).length != 0) {
          this.boxButton.removeAllViews();
          for (int k : MessageDialog.this.style.horizontalButtonOrder()) {
            if (k != 1) {
              if (k != 2) {
                if (k != 3) {
                  if (k != 4) {
                    if (k == 5 && this.boxButton.getChildCount() >= 1) {
                      LinearLayout linearLayout = this.boxButton;
                      if (linearLayout.getChildAt(linearLayout.getChildCount() - 1).getVisibility() != 8) {
                        View view = new View((Context)BaseDialog.getTopActivity());
                        view.setBackgroundColor(MessageDialog.this.getResources().getColor(MessageDialog.this.style.splitColorRes(MessageDialog.this.isLightTheme())));
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(MessageDialog.this.style.splitWidthPx(), -1);
                        this.boxButton.addView(view, (ViewGroup.LayoutParams)layoutParams);
                      } 
                    } 
                  } else if (this.boxButton.getChildCount() >= 1) {
                    LinearLayout linearLayout = this.boxButton;
                    if (linearLayout.getChildAt(linearLayout.getChildCount() - 1).getVisibility() != 8) {
                      Space space = new Space((Context)BaseDialog.getTopActivity());
                      LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                      layoutParams.weight = 1.0F;
                      this.boxButton.addView((View)space, (ViewGroup.LayoutParams)layoutParams);
                    } 
                  } 
                } else {
                  this.boxButton.addView((View)this.btnSelectOther);
                  if (MessageDialog.this.style.overrideHorizontalButtonRes() != null)
                    this.btnSelectOther.setBackgroundResource(MessageDialog.this.style.overrideHorizontalButtonRes().overrideHorizontalOtherButtonBackgroundRes(j, MessageDialog.this.isLightTheme())); 
                } 
              } else {
                this.boxButton.addView((View)this.btnSelectNegative);
                if (MessageDialog.this.style.overrideHorizontalButtonRes() != null)
                  this.btnSelectNegative.setBackgroundResource(MessageDialog.this.style.overrideHorizontalButtonRes().overrideHorizontalCancelButtonBackgroundRes(j, MessageDialog.this.isLightTheme())); 
              } 
            } else {
              this.boxButton.addView((View)this.btnSelectPositive);
              if (MessageDialog.this.style.overrideHorizontalButtonRes() != null)
                this.btnSelectPositive.setBackgroundResource(MessageDialog.this.style.overrideHorizontalButtonRes().overrideHorizontalOkButtonBackgroundRes(j, MessageDialog.this.isLightTheme())); 
            } 
          } 
        } 
        if (MessageDialog.this.bkgInterceptTouch) {
          if (MessageDialog.this.isCancelable()) {
            this.boxRoot.setOnClickListener(new View.OnClickListener() {
                  final MessageDialog.DialogImpl this$1;
                  
                  public void onClick(View param2View) {
                    if (MessageDialog.this.onBackgroundMaskClickListener == null || !MessageDialog.this.onBackgroundMaskClickListener.onClick(MessageDialog.this.me, param2View))
                      MessageDialog.DialogImpl.this.doDismiss(param2View); 
                  }
                });
          } else {
            this.boxRoot.setOnClickListener(null);
          } 
        } else {
          this.boxRoot.setClickable(false);
        } 
        if (MessageDialog.this.onBindView != null && MessageDialog.this.onBindView.getCustomView() != null) {
          MessageDialog.this.onBindView.bindParent((ViewGroup)this.boxCustom, MessageDialog.this.me);
          this.boxCustom.setVisibility(0);
        } else {
          this.boxCustom.setVisibility(8);
        } 
        MessageDialog.this.onDialogRefreshUI();
      } 
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final MessageDialog.DialogImpl this$1;
    
    public void onDismiss() {
      MessageDialog.access$1502(MessageDialog.this, false);
      MessageDialog.this.getDialogLifecycleCallback().onDismiss(MessageDialog.this.me);
      MessageDialog.this.dialogView = null;
      MessageDialog.this.dialogLifecycleCallback = null;
      MessageDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      MessageDialog.access$202(MessageDialog.this, true);
      MessageDialog.access$302(MessageDialog.this, false);
      MessageDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      MessageDialog.this.onDialogShow();
      MessageDialog.this.getDialogLifecycleCallback().onShow(MessageDialog.this.me);
      this.this$1.getDialogXAnimImpl().doShowAnim(MessageDialog.this.me, new ObjectRunnable<Float>() {
            final MessageDialog.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              this.this$2.this$1.boxRoot.setBkgAlpha(param3Float.floatValue());
            }
          });
      if (MessageDialog.this.style.messageDialogBlurSettings() != null && MessageDialog.this.style.messageDialogBlurSettings().blurBackground())
        this.this$1.bkg.post(new Runnable() {
              final MessageDialog.DialogImpl.null this$2;
              
              public void run() {
                int i = MessageDialog.this.getResources().getColor(MessageDialog.this.style.messageDialogBlurSettings().blurForwardColorRes(MessageDialog.this.isLightTheme()));
                this.this$2.this$1.blurView = new BlurView(this.this$2.this$1.bkg.getContext(), null);
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.this$2.this$1.bkg.getWidth(), this.this$2.this$1.bkg.getHeight());
                layoutParams.addRule(13);
                BlurView blurView = this.this$2.this$1.blurView;
                if (MessageDialog.this.backgroundColor != -1)
                  i = MessageDialog.this.backgroundColor; 
                blurView.setOverlayColor(i);
                this.this$2.this$1.blurView.setTag("blurView");
                this.this$2.this$1.blurView.setRadiusPx(MessageDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
                this.this$2.this$1.bkg.addView((View)this.this$2.this$1.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
                MessageDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
              }
            }); 
      if (MessageDialog.this.autoShowInputKeyboard) {
        this.this$1.txtInput.postDelayed(new Runnable() {
              final MessageDialog.DialogImpl.null this$2;
              
              public void run() {
                if (this.this$2.this$1.txtInput == null)
                  return; 
                this.this$2.this$1.txtInput.requestFocus();
                this.this$2.this$1.txtInput.setFocusableInTouchMode(true);
                MessageDialog.this.imeShow(this.this$2.this$1.txtInput, true);
                this.this$2.this$1.txtInput.setSelection(this.this$2.this$1.txtInput.getText().length());
                if (MessageDialog.this.inputInfo != null && MessageDialog.this.inputInfo.isSelectAllText())
                  this.this$2.this$1.txtInput.selectAll(); 
              }
            }300L);
      } else if (MessageDialog.this.inputInfo != null && MessageDialog.this.inputInfo.isSelectAllText()) {
        this.this$1.txtInput.clearFocus();
        this.this$1.txtInput.requestFocus();
        this.this$1.txtInput.selectAll();
      } 
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final MessageDialog.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      this.this$2.this$1.boxRoot.setBkgAlpha(param1Float.floatValue());
    }
  }
  
  class null implements Runnable {
    final MessageDialog.DialogImpl.null this$2;
    
    public void run() {
      int i = MessageDialog.this.getResources().getColor(MessageDialog.this.style.messageDialogBlurSettings().blurForwardColorRes(MessageDialog.this.isLightTheme()));
      this.this$2.this$1.blurView = new BlurView(this.this$2.this$1.bkg.getContext(), null);
      RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.this$2.this$1.bkg.getWidth(), this.this$2.this$1.bkg.getHeight());
      layoutParams.addRule(13);
      BlurView blurView = this.this$2.this$1.blurView;
      if (MessageDialog.this.backgroundColor != -1)
        i = MessageDialog.this.backgroundColor; 
      blurView.setOverlayColor(i);
      this.this$2.this$1.blurView.setTag("blurView");
      this.this$2.this$1.blurView.setRadiusPx(MessageDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
      this.this$2.this$1.bkg.addView((View)this.this$2.this$1.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
      MessageDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements Runnable {
    final MessageDialog.DialogImpl.null this$2;
    
    public void run() {
      if (this.this$2.this$1.txtInput == null)
        return; 
      this.this$2.this$1.txtInput.requestFocus();
      this.this$2.this$1.txtInput.setFocusableInTouchMode(true);
      MessageDialog.this.imeShow(this.this$2.this$1.txtInput, true);
      this.this$2.this$1.txtInput.setSelection(this.this$2.this$1.txtInput.getText().length());
      if (MessageDialog.this.inputInfo != null && MessageDialog.this.inputInfo.isSelectAllText())
        this.this$2.this$1.txtInput.selectAll(); 
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final MessageDialog.DialogImpl this$1;
    
    public boolean onBackPressed() {
      if (MessageDialog.this.onBackPressedListener != null) {
        if (MessageDialog.this.onBackPressedListener.onBackPressed(MessageDialog.this.me))
          MessageDialog.this.dismiss(); 
      } else if (MessageDialog.this.isCancelable()) {
        MessageDialog.this.dismiss();
      } 
      return true;
    }
  }
  
  class null implements View.OnClickListener {
    final MessageDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (this.this$1.txtInput != null)
        MessageDialog.this.imeShow(this.this$1.txtInput, false); 
      if (MessageDialog.this.okButtonClickListener != null) {
        if (MessageDialog.this.okButtonClickListener instanceof OnInputDialogButtonClickListener) {
          String str;
          if (this.this$1.txtInput == null) {
            str = "";
          } else {
            str = this.this$1.txtInput.getText().toString();
          } 
          if (!((OnInputDialogButtonClickListener)MessageDialog.this.okButtonClickListener).onClick(MessageDialog.this.me, param1View, str))
            this.this$1.doDismiss(param1View); 
        } else if (MessageDialog.this.okButtonClickListener instanceof OnDialogButtonClickListener && !((OnDialogButtonClickListener)MessageDialog.this.okButtonClickListener).onClick(MessageDialog.this.me, param1View)) {
          this.this$1.doDismiss(param1View);
        } 
      } else {
        this.this$1.doDismiss(param1View);
      } 
    }
  }
  
  class null implements View.OnClickListener {
    final MessageDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (this.this$1.txtInput != null)
        MessageDialog.this.imeShow(this.this$1.txtInput, false); 
      if (MessageDialog.this.cancelButtonClickListener != null) {
        if (MessageDialog.this.cancelButtonClickListener instanceof OnInputDialogButtonClickListener) {
          String str;
          if (this.this$1.txtInput == null) {
            str = "";
          } else {
            str = this.this$1.txtInput.getText().toString();
          } 
          if (!((OnInputDialogButtonClickListener)MessageDialog.this.cancelButtonClickListener).onClick(MessageDialog.this.me, param1View, str))
            this.this$1.doDismiss(param1View); 
        } else if (!((OnDialogButtonClickListener)MessageDialog.this.cancelButtonClickListener).onClick(MessageDialog.this.me, param1View)) {
          this.this$1.doDismiss(param1View);
        } 
      } else {
        this.this$1.doDismiss(param1View);
      } 
    }
  }
  
  class null implements View.OnClickListener {
    final MessageDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (this.this$1.txtInput != null)
        MessageDialog.this.imeShow(this.this$1.txtInput, false); 
      if (MessageDialog.this.otherButtonClickListener != null) {
        if (MessageDialog.this.otherButtonClickListener instanceof OnInputDialogButtonClickListener) {
          String str;
          if (this.this$1.txtInput == null) {
            str = "";
          } else {
            str = this.this$1.txtInput.getText().toString();
          } 
          if (!((OnInputDialogButtonClickListener)MessageDialog.this.otherButtonClickListener).onClick(MessageDialog.this.me, param1View, str))
            this.this$1.doDismiss(param1View); 
        } else if (!((OnDialogButtonClickListener)MessageDialog.this.otherButtonClickListener).onClick(MessageDialog.this.me, param1View)) {
          this.this$1.doDismiss(param1View);
        } 
      } else {
        this.this$1.doDismiss(param1View);
      } 
    }
  }
  
  class null extends ViewOutlineProvider {
    final MessageDialog.DialogImpl this$1;
    
    public void getOutline(View param1View, Outline param1Outline) {
      param1Outline.setRoundRect(0, 0, param1View.getWidth(), param1View.getHeight(), MessageDialog.this.backgroundRadius);
    }
  }
  
  class null implements View.OnClickListener {
    final MessageDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (MessageDialog.this.onBackgroundMaskClickListener == null || !MessageDialog.this.onBackgroundMaskClickListener.onClick(MessageDialog.this.me, param1View))
        this.this$1.doDismiss(param1View); 
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final MessageDialog.DialogImpl this$1;
    
    public void run(Float param1Float) {
      if (this.this$1.boxRoot != null)
        this.this$1.boxRoot.setBkgAlpha(param1Float.floatValue()); 
      if (param1Float.floatValue() == 0.0F) {
        if (this.this$1.boxRoot != null)
          this.this$1.boxRoot.setVisibility(8); 
        MessageDialog.dismiss(MessageDialog.this.dialogView);
      } 
    }
  }
  
  class null extends DialogXAnimInterface<MessageDialog> {
    final MessageDialog.DialogImpl this$1;
    
    public void doExitAnim(MessageDialog param1MessageDialog, final ObjectRunnable<Float> animProgress) {
      int i;
      if (MessageDialog.this.style.exitAnimResId() == 0) {
        i = R.anim.anim_dialogx_default_exit;
      } else {
        i = MessageDialog.this.style.exitAnimResId();
      } 
      if (MessageDialog.overrideExitAnimRes != 0)
        i = MessageDialog.overrideExitAnimRes; 
      if (MessageDialog.this.customExitAnimResId != 0)
        i = MessageDialog.this.customExitAnimResId; 
      Animation animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
      long l = animation.getDuration();
      animation.setInterpolator((Interpolator)new AccelerateInterpolator());
      if (MessageDialog.overrideExitDuration >= 0)
        l = MessageDialog.overrideExitDuration; 
      if (MessageDialog.this.exitAnimDuration >= 0L)
        l = MessageDialog.this.exitAnimDuration; 
      animation.setDuration(l);
      this.this$1.bkg.startAnimation(animation);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
      valueAnimator.setDuration(l);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final MessageDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
    
    public void doShowAnim(MessageDialog param1MessageDialog, final ObjectRunnable<Float> animProgress) {
      int i;
      if (MessageDialog.this.style.enterAnimResId() == 0) {
        i = R.anim.anim_dialogx_default_enter;
      } else {
        i = MessageDialog.this.style.enterAnimResId();
      } 
      if (MessageDialog.overrideEnterAnimRes != 0)
        i = MessageDialog.overrideEnterAnimRes; 
      if (MessageDialog.this.customEnterAnimResId != 0)
        i = MessageDialog.this.customEnterAnimResId; 
      Animation animation = AnimationUtils.loadAnimation((Context)BaseDialog.getTopActivity(), i);
      long l = animation.getDuration();
      if (MessageDialog.overrideEnterDuration >= 0)
        l = MessageDialog.overrideEnterDuration; 
      if (MessageDialog.this.enterAnimDuration >= 0L)
        l = MessageDialog.this.enterAnimDuration; 
      animation.setDuration(l);
      animation.setInterpolator((Interpolator)new DecelerateInterpolator());
      this.this$1.bkg.startAnimation(animation);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
      valueAnimator.setDuration(l);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final MessageDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final MessageDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final MessageDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\MessageDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */