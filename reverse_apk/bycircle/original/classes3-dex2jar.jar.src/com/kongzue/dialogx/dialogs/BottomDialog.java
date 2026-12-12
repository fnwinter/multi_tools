package com.kongzue.dialogx.dialogs;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Outline;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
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
import com.kongzue.dialogx.interfaces.OnBackPressedListener;
import com.kongzue.dialogx.interfaces.OnBackgroundMaskClickListener;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.kongzue.dialogx.interfaces.OnDialogButtonClickListener;
import com.kongzue.dialogx.interfaces.ScrollController;
import com.kongzue.dialogx.util.BottomDialogTouchEventInterceptor;
import com.kongzue.dialogx.util.ObjectRunnable;
import com.kongzue.dialogx.util.TextInfo;
import com.kongzue.dialogx.util.views.BlurView;
import com.kongzue.dialogx.util.views.BottomDialogScrollView;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;

public class BottomDialog extends BaseDialog {
  public static BaseDialog.BOOLEAN overrideCancelable;
  
  public static int overrideEnterDuration = -1;
  
  public static int overrideExitDuration = -1;
  
  protected boolean allowInterceptTouch = true;
  
  protected float backgroundRadius = -1.0F;
  
  protected boolean bkgInterceptTouch = true;
  
  protected float bottomDialogMaxHeight = 0.0F;
  
  protected OnDialogButtonClickListener<BottomDialog> cancelButtonClickListener;
  
  protected CharSequence cancelText;
  
  protected TextInfo cancelTextInfo = (new TextInfo()).setBold(true);
  
  protected DialogImpl dialogImpl;
  
  protected DialogLifecycleCallback<BottomDialog> dialogLifecycleCallback;
  
  private View dialogView;
  
  protected DialogXAnimInterface<BottomDialog> dialogXAnimImpl;
  
  protected boolean hideWithExitAnim;
  
  protected boolean isHide;
  
  protected int maskColor = -1;
  
  protected BottomDialog me = this;
  
  protected TextInfo menuTextInfo;
  
  protected CharSequence message;
  
  protected TextInfo messageTextInfo;
  
  protected OnDialogButtonClickListener<BottomDialog> okButtonClickListener;
  
  protected CharSequence okText;
  
  protected TextInfo okTextInfo = (new TextInfo()).setBold(true);
  
  protected OnBackPressedListener<BottomDialog> onBackPressedListener;
  
  protected OnBackgroundMaskClickListener<BottomDialog> onBackgroundMaskClickListener;
  
  protected OnBindView<BottomDialog> onBindView;
  
  protected OnDialogButtonClickListener<BottomDialog> otherButtonClickListener;
  
  protected CharSequence otherText;
  
  protected TextInfo otherTextInfo = (new TextInfo()).setBold(true);
  
  protected BaseDialog.BOOLEAN privateCancelable;
  
  protected CharSequence title;
  
  protected Drawable titleIcon;
  
  protected TextInfo titleTextInfo;
  
  protected BottomDialog() {}
  
  public BottomDialog(int paramInt1, int paramInt2) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
  }
  
  public BottomDialog(int paramInt1, int paramInt2, OnBindView<BottomDialog> paramOnBindView) {
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.onBindView = paramOnBindView;
  }
  
  public BottomDialog(int paramInt, OnBindView<BottomDialog> paramOnBindView) {
    this.title = getString(paramInt);
    this.onBindView = paramOnBindView;
  }
  
  public BottomDialog(OnBindView<BottomDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
  }
  
  public BottomDialog(CharSequence paramCharSequence, OnBindView<BottomDialog> paramOnBindView) {
    this.title = paramCharSequence;
    this.onBindView = paramOnBindView;
  }
  
  public BottomDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
  }
  
  public BottomDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<BottomDialog> paramOnBindView) {
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.onBindView = paramOnBindView;
  }
  
  public static BottomDialog build() {
    return new BottomDialog();
  }
  
  public static BottomDialog build(DialogXStyle paramDialogXStyle) {
    return (new BottomDialog()).setStyle(paramDialogXStyle);
  }
  
  public static BottomDialog build(OnBindView<BottomDialog> paramOnBindView) {
    return (new BottomDialog()).setCustomView(paramOnBindView);
  }
  
  public static BottomDialog show(int paramInt1, int paramInt2) {
    BottomDialog bottomDialog = new BottomDialog(paramInt1, paramInt2);
    bottomDialog.show();
    return bottomDialog;
  }
  
  public static BottomDialog show(int paramInt1, int paramInt2, OnBindView<BottomDialog> paramOnBindView) {
    BottomDialog bottomDialog = new BottomDialog(paramInt1, paramInt2, paramOnBindView);
    bottomDialog.show();
    return bottomDialog;
  }
  
  public static BottomDialog show(int paramInt, OnBindView<BottomDialog> paramOnBindView) {
    BottomDialog bottomDialog = new BottomDialog(paramInt, paramOnBindView);
    bottomDialog.show();
    return bottomDialog;
  }
  
  public static BottomDialog show(OnBindView<BottomDialog> paramOnBindView) {
    BottomDialog bottomDialog = new BottomDialog(paramOnBindView);
    bottomDialog.show();
    return bottomDialog;
  }
  
  public static BottomDialog show(CharSequence paramCharSequence, OnBindView<BottomDialog> paramOnBindView) {
    BottomDialog bottomDialog = new BottomDialog(paramCharSequence, paramOnBindView);
    bottomDialog.show();
    return bottomDialog;
  }
  
  public static BottomDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    BottomDialog bottomDialog = new BottomDialog(paramCharSequence1, paramCharSequence2);
    bottomDialog.show();
    return bottomDialog;
  }
  
  public static BottomDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, OnBindView<BottomDialog> paramOnBindView) {
    BottomDialog bottomDialog = new BottomDialog(paramCharSequence1, paramCharSequence2, paramOnBindView);
    bottomDialog.show();
    return bottomDialog;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void dismiss() {
    runOnMain(new Runnable() {
          final BottomDialog this$0;
          
          public void run() {
            if (BottomDialog.this.dialogImpl == null)
              return; 
            BottomDialog.this.dialogImpl.doDismiss(null);
          }
        });
  }
  
  public int getBackgroundColor() {
    return this.backgroundColor;
  }
  
  public float getBottomDialogMaxHeight() {
    return this.bottomDialogMaxHeight;
  }
  
  public CharSequence getCancelButton() {
    return this.cancelText;
  }
  
  public OnDialogButtonClickListener<BottomDialog> getCancelButtonClickListener() {
    return this.cancelButtonClickListener;
  }
  
  public TextInfo getCancelTextInfo() {
    return this.cancelTextInfo;
  }
  
  public View getCustomView() {
    OnBindView<BottomDialog> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogLifecycleCallback<BottomDialog> getDialogLifecycleCallback() {
    DialogLifecycleCallback<BottomDialog> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<BottomDialog> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<BottomDialog>() {
          final BottomDialog this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public DialogXAnimInterface<BottomDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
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
  
  public OnBackPressedListener<BottomDialog> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<BottomDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public CharSequence getOtherButton() {
    return this.otherText;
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
            final BottomDialog this$0;
            
            public void run(Float param1Float) {
              if ((BottomDialog.this.getDialogImpl()).boxRoot != null)
                (BottomDialog.this.getDialogImpl()).boxRoot.setBkgAlpha(param1Float.floatValue()); 
              if (param1Float.floatValue() == 0.0F && BottomDialog.this.getDialogView() != null)
                BottomDialog.this.getDialogView().setVisibility(8); 
            }
          }); 
  }
  
  public boolean isAllowInterceptTouch() {
    DialogXStyle.BottomDialogRes bottomDialogRes = this.style.overrideBottomDialogRes();
    boolean bool2 = false;
    if (bottomDialogRes == null)
      return false; 
    boolean bool1 = bool2;
    if (this.allowInterceptTouch) {
      bool1 = bool2;
      if (this.style.overrideBottomDialogRes().touchSlide())
        bool1 = true; 
    } 
    return bool1;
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
          final BottomDialog this$0;
          
          public void run() {
            if (BottomDialog.this.dialogImpl != null)
              BottomDialog.this.dialogImpl.refreshView(); 
          }
        });
  }
  
  public BottomDialog removeCustomView() {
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
    if ((getDialogImpl()).boxList != null)
      (getDialogImpl()).boxList.removeAllViews(); 
    if (isLightTheme()) {
      i = R.layout.layout_dialogx_bottom_material;
    } else {
      i = R.layout.layout_dialogx_bottom_material_dark;
    } 
    if (this.style.overrideBottomDialogRes() != null)
      i = this.style.overrideBottomDialogRes().overrideDialogLayout(isLightTheme()); 
    this.enterAnimDuration = 0L;
    this.dialogView = createView(i);
    this.dialogImpl = new DialogImpl(this.dialogView);
    view = this.dialogView;
    if (view != null)
      view.setTag(this.me); 
    show(this.dialogView);
  }
  
  public BottomDialog setAllowInterceptTouch(boolean paramBoolean) {
    this.allowInterceptTouch = paramBoolean;
    refreshUI();
    return this;
  }
  
  public BottomDialog setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    refreshUI();
    return this;
  }
  
  public BottomDialog setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomDialog setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public BottomDialog setBottomDialogMaxHeight(float paramFloat) {
    this.bottomDialogMaxHeight = paramFloat;
    return this;
  }
  
  public BottomDialog setCancelButton(int paramInt) {
    this.cancelText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomDialog setCancelButton(int paramInt, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelText = getString(paramInt);
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public BottomDialog setCancelButton(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomDialog setCancelButton(CharSequence paramCharSequence) {
    this.cancelText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public BottomDialog setCancelButton(CharSequence paramCharSequence, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelText = paramCharSequence;
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public BottomDialog setCancelButtonClickListener(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.cancelButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomDialog setCancelTextInfo(TextInfo paramTextInfo) {
    this.cancelTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public BottomDialog setCancelable(boolean paramBoolean) {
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
  
  public BottomDialog setCustomView(OnBindView<BottomDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public BottomDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public BottomDialog setDialogLifecycleCallback(DialogLifecycleCallback<BottomDialog> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public BottomDialog setDialogXAnimImpl(DialogXAnimInterface<BottomDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public BottomDialog setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public BottomDialog setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public BottomDialog setMaskColor(int paramInt) {
    this.maskColor = paramInt;
    refreshUI();
    return this;
  }
  
  public BottomDialog setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    refreshUI();
    return this;
  }
  
  public BottomDialog setMessage(int paramInt) {
    this.message = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomDialog setMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public BottomDialog setMessageTextInfo(TextInfo paramTextInfo) {
    this.messageTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public BottomDialog setOkButton(int paramInt) {
    this.okText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomDialog setOkButton(int paramInt, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.okText = getString(paramInt);
    this.okButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public BottomDialog setOkButton(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.okButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomDialog setOkButton(CharSequence paramCharSequence) {
    this.okText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public BottomDialog setOkButton(CharSequence paramCharSequence, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.okText = paramCharSequence;
    this.okButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public BottomDialog setOnBackPressedListener(OnBackPressedListener<BottomDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    refreshUI();
    return this;
  }
  
  public BottomDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<BottomDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public BottomDialog setOtherButton(int paramInt) {
    this.otherText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomDialog setOtherButton(int paramInt, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.otherText = getString(paramInt);
    this.otherButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public BottomDialog setOtherButton(OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.otherButtonClickListener = paramOnDialogButtonClickListener;
    return this;
  }
  
  public BottomDialog setOtherButton(CharSequence paramCharSequence) {
    this.otherText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public BottomDialog setOtherButton(CharSequence paramCharSequence, OnDialogButtonClickListener<BottomDialog> paramOnDialogButtonClickListener) {
    this.otherText = paramCharSequence;
    this.otherButtonClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public BottomDialog setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public BottomDialog setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public BottomDialog setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public BottomDialog setTitle(int paramInt) {
    this.title = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomDialog setTitle(CharSequence paramCharSequence) {
    this.title = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public BottomDialog setTitleIcon(int paramInt) {
    this.titleIcon = getResources().getDrawable(paramInt);
    refreshUI();
    return this;
  }
  
  public BottomDialog setTitleIcon(Bitmap paramBitmap) {
    this.titleIcon = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
    refreshUI();
    return this;
  }
  
  public BottomDialog setTitleIcon(Drawable paramDrawable) {
    this.titleIcon = paramDrawable;
    refreshUI();
    return this;
  }
  
  public BottomDialog setTitleTextInfo(TextInfo paramTextInfo) {
    this.titleTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public BottomDialog show() {
    if (this.isHide && getDialogView() != null && this.isShow) {
      if (this.hideWithExitAnim && getDialogImpl() != null) {
        getDialogView().setVisibility(0);
        getDialogImpl().getDialogXAnimImpl().doShowAnim(this.me, new ObjectRunnable<Float>() {
              final BottomDialog this$0;
              
              public void run(Float param1Float) {
                (BottomDialog.this.getDialogImpl()).boxRoot.setBkgAlpha(param1Float.floatValue());
              }
            });
      } else {
        getDialogView().setVisibility(0);
      } 
      return this;
    } 
    beforeShow();
    if (getDialogView() == null) {
      int i;
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_bottom_material;
      } else {
        i = R.layout.layout_dialogx_bottom_material_dark;
      } 
      if (this.style.overrideBottomDialogRes() != null)
        i = this.style.overrideBottomDialogRes().overrideDialogLayout(isLightTheme()); 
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
        i = R.layout.layout_dialogx_bottom_material;
      } else {
        i = R.layout.layout_dialogx_bottom_material_dark;
      } 
      if (this.style.overrideBottomDialogRes() != null)
        i = this.style.overrideBottomDialogRes().overrideDialogLayout(isLightTheme()); 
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
    
    public BlurView blurView;
    
    private BottomDialogTouchEventInterceptor bottomDialogTouchEventInterceptor;
    
    public RelativeLayout boxBkg;
    
    public ViewGroup boxBody;
    
    public ViewGroup boxCancel;
    
    public LinearLayout boxContent;
    
    public RelativeLayout boxCustom;
    
    public RelativeLayout boxList;
    
    public DialogXBaseRelativeLayout boxRoot;
    
    public TextView btnCancel;
    
    public TextView btnSelectOther;
    
    public TextView btnSelectPositive;
    
    public BlurView cancelBlurView;
    
    long exitAnimDurationTemp = 300L;
    
    public View imgSplit;
    
    public ImageView imgTab;
    
    public ScrollController scrollView;
    
    final BottomDialog this$0;
    
    public TextView txtDialogTip;
    
    public TextView txtDialogTitle;
    
    public DialogImpl(View param1View) {
      if (param1View == null)
        return; 
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.boxBkg = (RelativeLayout)param1View.findViewById(R.id.box_bkg);
      this.bkg = (MaxRelativeLayout)param1View.findViewById(R.id.bkg);
      this.boxBody = (ViewGroup)param1View.findViewWithTag("blurBody");
      this.imgTab = (ImageView)param1View.findViewById(R.id.img_tab);
      this.txtDialogTitle = (TextView)param1View.findViewById(R.id.txt_dialog_title);
      this.scrollView = (ScrollController)param1View.findViewById(R.id.scrollView);
      this.boxContent = (LinearLayout)param1View.findViewById(R.id.box_content);
      this.txtDialogTip = (TextView)param1View.findViewById(R.id.txt_dialog_tip);
      this.imgSplit = param1View.findViewWithTag("split");
      this.boxList = (RelativeLayout)param1View.findViewById(R.id.box_list);
      this.boxCustom = (RelativeLayout)param1View.findViewById(R.id.box_custom);
      this.blurView = (BlurView)param1View.findViewById(R.id.blurView);
      this.boxCancel = (ViewGroup)param1View.findViewWithTag("cancelBox");
      this.btnCancel = (TextView)param1View.findViewWithTag("cancel");
      this.btnSelectOther = (TextView)param1View.findViewById(R.id.btn_selectOther);
      this.btnSelectPositive = (TextView)param1View.findViewById(R.id.btn_selectPositive);
      init();
      BottomDialog.this.dialogImpl = this;
      refreshView();
    }
    
    public void doDismiss(View param1View) {
      if (param1View != null)
        param1View.setEnabled(false); 
      if (BaseDialog.getTopActivity() == null)
        return; 
      if (!BottomDialog.this.dismissAnimFlag) {
        BottomDialog.access$3602(BottomDialog.this, true);
        getDialogXAnimImpl().doExitAnim(BottomDialog.this, new ObjectRunnable<Float>() {
              final BottomDialog.DialogImpl this$1;
              
              public void run(Float param2Float) {
                if (BottomDialog.DialogImpl.this.boxRoot != null)
                  BottomDialog.DialogImpl.this.boxRoot.setBkgAlpha(param2Float.floatValue()); 
                if (param2Float.floatValue() == 0.0F) {
                  if (BottomDialog.DialogImpl.this.boxRoot != null)
                    BottomDialog.DialogImpl.this.boxRoot.setVisibility(8); 
                  BottomDialog.dismiss(BottomDialog.this.dialogView);
                } 
              }
            });
        BottomDialog.runOnMainDelay(new Runnable() {
              final BottomDialog.DialogImpl this$1;
              
              public void run() {}
            },  this.exitAnimDurationTemp);
      } 
    }
    
    protected DialogXAnimInterface<BottomDialog> getDialogXAnimImpl() {
      if (BottomDialog.this.dialogXAnimImpl == null)
        BottomDialog.this.dialogXAnimImpl = new DialogXAnimInterface<BottomDialog>() {
            final BottomDialog.DialogImpl this$1;
            
            public void doExitAnim(BottomDialog param2BottomDialog, final ObjectRunnable<Float> animProgress) {
              if (BottomDialog.overrideExitDuration >= 0)
                BottomDialog.DialogImpl.this.exitAnimDurationTemp = BottomDialog.overrideExitDuration; 
              if (BottomDialog.this.exitAnimDuration >= 0L) {
                BottomDialog.DialogImpl dialogImpl = BottomDialog.DialogImpl.this;
                dialogImpl.exitAnimDurationTemp = BottomDialog.this.exitAnimDuration;
              } 
              ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(BottomDialog.DialogImpl.this.boxBkg, "y", new float[] { this.this$1.boxBkg.getY(), this.this$1.boxBkg.getHeight() });
              objectAnimator.setDuration(BottomDialog.DialogImpl.this.exitAnimDurationTemp);
              objectAnimator.start();
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
              valueAnimator.setDuration(BottomDialog.DialogImpl.this.exitAnimDurationTemp);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final BottomDialog.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
            
            public void doShowAnim(BottomDialog param2BottomDialog, ObjectRunnable<Float> param2ObjectRunnable) {
              // Byte code:
              //   0: aload_1
              //   1: invokevirtual isAllowInterceptTouch : ()Z
              //   4: istore #7
              //   6: fconst_0
              //   7: fstore #4
              //   9: fconst_0
              //   10: fstore_3
              //   11: iload #7
              //   13: ifeq -> 135
              //   16: aload_0
              //   17: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   20: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   23: getfield bottomDialogMaxHeight : F
              //   26: fconst_0
              //   27: fcmpl
              //   28: ifle -> 85
              //   31: aload_0
              //   32: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   35: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   38: getfield bottomDialogMaxHeight : F
              //   41: fconst_1
              //   42: fcmpg
              //   43: ifgt -> 85
              //   46: aload_0
              //   47: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   50: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   53: invokevirtual getHeight : ()I
              //   56: i2f
              //   57: fstore #4
              //   59: aload_0
              //   60: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   63: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   66: getfield bottomDialogMaxHeight : F
              //   69: aload_0
              //   70: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   73: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   76: invokevirtual getHeight : ()I
              //   79: i2f
              //   80: fmul
              //   81: fstore_3
              //   82: goto -> 127
              //   85: fload #4
              //   87: fstore_3
              //   88: aload_0
              //   89: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   92: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   95: getfield bottomDialogMaxHeight : F
              //   98: fconst_1
              //   99: fcmpl
              //   100: ifle -> 263
              //   103: aload_0
              //   104: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   107: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   110: invokevirtual getHeight : ()I
              //   113: i2f
              //   114: fstore #4
              //   116: aload_0
              //   117: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   120: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   123: getfield bottomDialogMaxHeight : F
              //   126: fstore_3
              //   127: fload #4
              //   129: fload_3
              //   130: fsub
              //   131: fstore_3
              //   132: goto -> 263
              //   135: aload_0
              //   136: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   139: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   142: getfield bottomDialogMaxHeight : F
              //   145: fconst_0
              //   146: fcmpl
              //   147: ifle -> 204
              //   150: aload_0
              //   151: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   154: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   157: getfield bottomDialogMaxHeight : F
              //   160: fconst_1
              //   161: fcmpg
              //   162: ifgt -> 204
              //   165: aload_0
              //   166: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   169: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   172: invokevirtual getHeight : ()I
              //   175: i2f
              //   176: fstore #4
              //   178: aload_0
              //   179: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   182: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   185: getfield bottomDialogMaxHeight : F
              //   188: aload_0
              //   189: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   192: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   195: invokevirtual getHeight : ()I
              //   198: i2f
              //   199: fmul
              //   200: fstore_3
              //   201: goto -> 243
              //   204: aload_0
              //   205: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   208: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   211: getfield bottomDialogMaxHeight : F
              //   214: fconst_1
              //   215: fcmpl
              //   216: ifle -> 248
              //   219: aload_0
              //   220: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   223: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   226: invokevirtual getHeight : ()I
              //   229: i2f
              //   230: fstore #4
              //   232: aload_0
              //   233: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   236: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   239: getfield bottomDialogMaxHeight : F
              //   242: fstore_3
              //   243: fload #4
              //   245: fload_3
              //   246: fsub
              //   247: fstore_3
              //   248: aload_0
              //   249: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   252: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   255: iconst_0
              //   256: iconst_0
              //   257: iconst_0
              //   258: fload_3
              //   259: f2i
              //   260: invokevirtual setPadding : (IIII)V
              //   263: aload_0
              //   264: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   267: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   270: astore #8
              //   272: aload_0
              //   273: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   276: getfield boxBkg : Landroid/widget/RelativeLayout;
              //   279: invokevirtual getY : ()F
              //   282: fstore #4
              //   284: aload_0
              //   285: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   288: astore_1
              //   289: aload_1
              //   290: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
              //   293: invokevirtual getUnsafePlace : ()Landroid/graphics/Rect;
              //   296: getfield top : I
              //   299: i2f
              //   300: fload_3
              //   301: fadd
              //   302: fstore_3
              //   303: aload_1
              //   304: fload_3
              //   305: putfield bkgEnterAimY : F
              //   308: aload #8
              //   310: ldc 'y'
              //   312: iconst_2
              //   313: newarray float
              //   315: dup
              //   316: iconst_0
              //   317: fload #4
              //   319: fastore
              //   320: dup
              //   321: iconst_1
              //   322: fload_3
              //   323: fastore
              //   324: invokestatic ofFloat : (Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
              //   327: astore_1
              //   328: getstatic com/kongzue/dialogx/dialogs/BottomDialog.overrideEnterDuration : I
              //   331: iflt -> 343
              //   334: getstatic com/kongzue/dialogx/dialogs/BottomDialog.overrideEnterDuration : I
              //   337: i2l
              //   338: lstore #5
              //   340: goto -> 348
              //   343: ldc2_w 300
              //   346: lstore #5
              //   348: aload_0
              //   349: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   352: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   355: invokestatic access$4200 : (Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
              //   358: lconst_0
              //   359: lcmp
              //   360: iflt -> 375
              //   363: aload_0
              //   364: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
              //   367: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
              //   370: invokestatic access$4300 : (Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
              //   373: lstore #5
              //   375: aload_1
              //   376: lload #5
              //   378: invokevirtual setDuration : (J)Landroid/animation/ObjectAnimator;
              //   381: pop
              //   382: aload_1
              //   383: iconst_1
              //   384: invokevirtual setAutoCancel : (Z)V
              //   387: aload_1
              //   388: new android/view/animation/DecelerateInterpolator
              //   391: dup
              //   392: fconst_2
              //   393: invokespecial <init> : (F)V
              //   396: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)V
              //   399: aload_1
              //   400: invokevirtual start : ()V
              //   403: iconst_2
              //   404: newarray float
              //   406: dup
              //   407: iconst_0
              //   408: fconst_0
              //   409: fastore
              //   410: dup
              //   411: iconst_1
              //   412: fconst_1
              //   413: fastore
              //   414: invokestatic ofFloat : ([F)Landroid/animation/ValueAnimator;
              //   417: astore_1
              //   418: aload_1
              //   419: lload #5
              //   421: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
              //   424: pop
              //   425: aload_1
              //   426: new com/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12$1
              //   429: dup
              //   430: aload_0
              //   431: aload_2
              //   432: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
              //   435: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
              //   438: aload_1
              //   439: invokevirtual start : ()V
              //   442: return
            }
          }; 
      return BottomDialog.this.dialogXAnimImpl;
    }
    
    public void init() {
      if (BottomDialog.this.titleTextInfo == null)
        BottomDialog.this.titleTextInfo = DialogX.titleTextInfo; 
      if (BottomDialog.this.messageTextInfo == null)
        BottomDialog.this.messageTextInfo = DialogX.messageTextInfo; 
      if (BottomDialog.this.okTextInfo == null)
        BottomDialog.this.okTextInfo = DialogX.okButtonTextInfo; 
      if (BottomDialog.this.okTextInfo == null)
        BottomDialog.this.okTextInfo = DialogX.buttonTextInfo; 
      if (BottomDialog.this.cancelTextInfo == null)
        BottomDialog.this.cancelTextInfo = DialogX.buttonTextInfo; 
      if (BottomDialog.this.otherTextInfo == null)
        BottomDialog.this.otherTextInfo = DialogX.buttonTextInfo; 
      if (BottomDialog.this.backgroundColor == -1)
        BottomDialog.access$102(BottomDialog.this, DialogX.backgroundColor); 
      if (BottomDialog.this.cancelText == null)
        BottomDialog.this.cancelText = DialogX.cancelButtonText; 
      this.txtDialogTitle.getPaint().setFakeBoldText(true);
      TextView textView = this.btnCancel;
      if (textView != null)
        textView.getPaint().setFakeBoldText(true); 
      textView = this.btnSelectPositive;
      if (textView != null)
        textView.getPaint().setFakeBoldText(true); 
      textView = this.btnSelectOther;
      if (textView != null)
        textView.getPaint().setFakeBoldText(true); 
      this.boxBkg.setY(BaseDialog.getRootFrameLayout().getMeasuredHeight());
      this.bkg.setMaxWidth(BottomDialog.this.getMaxWidth());
      this.boxRoot.setParentDialog(BottomDialog.this.me);
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final BottomDialog.DialogImpl this$1;
            
            public void onDismiss() {
              BottomDialog.access$1602(BottomDialog.this, false);
              BottomDialog.this.getDialogLifecycleCallback().onDismiss(BottomDialog.this.me);
              BottomDialog.this.dialogImpl = null;
              BottomDialog.DialogImpl.access$1702(BottomDialog.DialogImpl.this, null);
              BottomDialog.this.dialogLifecycleCallback = null;
              BottomDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              BottomDialog.access$202(BottomDialog.this, true);
              BottomDialog.access$302(BottomDialog.this, false);
              BottomDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              BottomDialog.this.getDialogLifecycleCallback().onShow(BottomDialog.this.me);
              BottomDialog.this.onDialogShow();
              BottomDialog.DialogImpl.this.boxRoot.post(new Runnable() {
                    final BottomDialog.DialogImpl.null this$2;
                    
                    public void run() {
                      if (BottomDialog.this.style.messageDialogBlurSettings() != null && BottomDialog.this.style.messageDialogBlurSettings().blurBackground() && BottomDialog.DialogImpl.this.boxBody != null && BottomDialog.DialogImpl.this.boxCancel != null) {
                        int j;
                        int i = BottomDialog.this.getResources().getColor(BottomDialog.this.style.messageDialogBlurSettings().blurForwardColorRes(BottomDialog.this.isLightTheme()));
                        BottomDialog.DialogImpl.this.blurView = new BlurView(BottomDialog.DialogImpl.this.bkg.getContext(), null);
                        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(BottomDialog.DialogImpl.this.bkg.getWidth(), BottomDialog.DialogImpl.this.bkg.getHeight());
                        BlurView blurView = BottomDialog.DialogImpl.this.blurView;
                        if (BottomDialog.this.backgroundColor == -1) {
                          j = i;
                        } else {
                          j = BottomDialog.this.backgroundColor;
                        } 
                        blurView.setOverlayColor(j);
                        BottomDialog.DialogImpl.this.blurView.setTag("blurView");
                        BottomDialog.DialogImpl.this.blurView.setRadiusPx(BottomDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
                        BottomDialog.DialogImpl.this.boxBody.addView((View)BottomDialog.DialogImpl.this.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
                        BottomDialog.DialogImpl.this.cancelBlurView = new BlurView(BottomDialog.DialogImpl.this.boxCancel.getContext(), null);
                        layoutParams = new RelativeLayout.LayoutParams(BottomDialog.DialogImpl.this.boxCancel.getWidth(), BottomDialog.DialogImpl.this.boxCancel.getHeight());
                        blurView = BottomDialog.DialogImpl.this.cancelBlurView;
                        if (BottomDialog.this.backgroundColor != -1)
                          i = BottomDialog.this.backgroundColor; 
                        blurView.setOverlayColor(i);
                        BottomDialog.DialogImpl.this.cancelBlurView.setTag("blurView");
                        BottomDialog.DialogImpl.this.cancelBlurView.setRadiusPx(BottomDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
                        BottomDialog.DialogImpl.this.boxCancel.addView((View)BottomDialog.DialogImpl.this.cancelBlurView, 0, (ViewGroup.LayoutParams)layoutParams);
                      } 
                      BottomDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
                    }
                  });
              BottomDialog.this.refreshUI();
            }
          });
      textView = this.btnCancel;
      if (textView != null)
        textView.setOnClickListener(new View.OnClickListener() {
              final BottomDialog.DialogImpl this$1;
              
              public void onClick(View param2View) {
                if (BottomDialog.this.cancelButtonClickListener != null) {
                  if (!BottomDialog.this.cancelButtonClickListener.onClick(BottomDialog.this.me, param2View))
                    BottomDialog.this.dismiss(); 
                } else {
                  BottomDialog.this.dismiss();
                } 
              }
            }); 
      textView = this.btnSelectOther;
      if (textView != null)
        textView.setOnClickListener(new View.OnClickListener() {
              final BottomDialog.DialogImpl this$1;
              
              public void onClick(View param2View) {
                if (BottomDialog.this.otherButtonClickListener != null) {
                  if (!BottomDialog.this.otherButtonClickListener.onClick(BottomDialog.this.me, param2View))
                    BottomDialog.this.dismiss(); 
                } else {
                  BottomDialog.this.dismiss();
                } 
              }
            }); 
      textView = this.btnSelectPositive;
      if (textView != null)
        textView.setOnClickListener(new View.OnClickListener() {
              final BottomDialog.DialogImpl this$1;
              
              public void onClick(View param2View) {
                if (BottomDialog.this.okButtonClickListener != null) {
                  if (!BottomDialog.this.okButtonClickListener.onClick(BottomDialog.this.me, param2View))
                    BottomDialog.this.dismiss(); 
                } else {
                  BottomDialog.this.dismiss();
                } 
              }
            }); 
      if (this.imgSplit != null) {
        int i = BottomDialog.this.style.overrideBottomDialogRes().overrideMenuDividerDrawableRes(BottomDialog.this.isLightTheme());
        int j = BottomDialog.this.style.overrideBottomDialogRes().overrideMenuDividerHeight(BottomDialog.this.isLightTheme());
        if (i != 0)
          this.imgSplit.setBackgroundResource(i); 
        if (j != 0) {
          ViewGroup.LayoutParams layoutParams = this.imgSplit.getLayoutParams();
          layoutParams.height = j;
          this.imgSplit.setLayoutParams(layoutParams);
        } 
      } 
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final BottomDialog.DialogImpl this$1;
            
            public boolean onBackPressed() {
              if (BottomDialog.this.onBackPressedListener != null) {
                if (BottomDialog.this.onBackPressedListener.onBackPressed(BottomDialog.this.me))
                  BottomDialog.this.dismiss(); 
              } else if (BottomDialog.this.isCancelable()) {
                BottomDialog.this.dismiss();
              } 
              return true;
            }
          });
      this.boxBkg.post(new Runnable() {
            final BottomDialog.DialogImpl this$1;
            
            public void run() {
              BottomDialog.DialogImpl.this.getDialogXAnimImpl().doShowAnim(BottomDialog.this, new ObjectRunnable<Float>() {
                    final BottomDialog.DialogImpl.null this$2;
                    
                    public void run(Float param3Float) {
                      BottomDialog.DialogImpl.this.boxRoot.setBkgAlpha(param3Float.floatValue());
                      if (param3Float.floatValue() == 1.0F)
                        BottomDialog.DialogImpl.access$1702(BottomDialog.DialogImpl.this, new BottomDialogTouchEventInterceptor(BottomDialog.this.me, BottomDialog.this.dialogImpl)); 
                    }
                  });
            }
          });
      BottomDialog.this.onDialogInit();
    }
    
    public void preDismiss() {
      if (BottomDialog.this.isCancelable()) {
        doDismiss((View)this.boxRoot);
      } else {
        long l;
        if (BottomDialog.overrideExitDuration >= 0) {
          l = BottomDialog.overrideExitDuration;
        } else {
          l = 300L;
        } 
        if (BottomDialog.this.exitAnimDuration >= 0L)
          l = BottomDialog.this.exitAnimDuration; 
        RelativeLayout relativeLayout = this.boxBkg;
        ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(relativeLayout, "y", new float[] { relativeLayout.getY(), (this.boxRoot.getUnsafePlace()).top });
        objectAnimator.setDuration(l);
        objectAnimator.start();
      } 
    }
    
    public void reBuild() {
      init();
      BottomDialog.this.dialogImpl = this;
      refreshView();
    }
    
    public void refreshView() {
      if (this.boxRoot != null && BaseDialog.getTopActivity() != null) {
        if (BottomDialog.this.backgroundColor != -1) {
          BottomDialog bottomDialog4 = BottomDialog.this;
          bottomDialog4.tintColor((View)this.bkg, bottomDialog4.backgroundColor);
          BlurView blurView = this.blurView;
          if (blurView != null && this.cancelBlurView != null) {
            blurView.setOverlayColor(BottomDialog.this.backgroundColor);
            this.cancelBlurView.setOverlayColor(BottomDialog.this.backgroundColor);
          } 
          BottomDialog bottomDialog3 = BottomDialog.this;
          bottomDialog3.tintColor((View)this.btnSelectOther, bottomDialog3.backgroundColor);
          bottomDialog3 = BottomDialog.this;
          bottomDialog3.tintColor((View)this.btnCancel, bottomDialog3.backgroundColor);
          bottomDialog3 = BottomDialog.this;
          bottomDialog3.tintColor((View)this.btnSelectPositive, bottomDialog3.backgroundColor);
        } 
        BottomDialog bottomDialog2 = BottomDialog.this;
        bottomDialog2.showText(this.txtDialogTitle, bottomDialog2.title);
        bottomDialog2 = BottomDialog.this;
        bottomDialog2.showText(this.txtDialogTip, bottomDialog2.message);
        BaseDialog.useTextInfo(this.txtDialogTitle, BottomDialog.this.titleTextInfo);
        BaseDialog.useTextInfo(this.txtDialogTip, BottomDialog.this.messageTextInfo);
        BaseDialog.useTextInfo(this.btnCancel, BottomDialog.this.cancelTextInfo);
        BaseDialog.useTextInfo(this.btnSelectOther, BottomDialog.this.otherTextInfo);
        BaseDialog.useTextInfo(this.btnSelectPositive, BottomDialog.this.okTextInfo);
        if (BottomDialog.this.titleIcon != null) {
          int i = (int)this.txtDialogTitle.getTextSize();
          BottomDialog.this.titleIcon.setBounds(0, 0, i, i);
          this.txtDialogTitle.setCompoundDrawablePadding(BottomDialog.this.dip2px(10.0F));
          this.txtDialogTitle.setCompoundDrawables(BottomDialog.this.titleIcon, null, null, null);
        } 
        if (BottomDialog.this.bkgInterceptTouch) {
          if (BottomDialog.this.isCancelable()) {
            this.boxRoot.setOnClickListener(new View.OnClickListener() {
                  final BottomDialog.DialogImpl this$1;
                  
                  public void onClick(View param2View) {
                    if (BottomDialog.this.onBackgroundMaskClickListener == null || !BottomDialog.this.onBackgroundMaskClickListener.onClick(BottomDialog.this.me, param2View))
                      BottomDialog.DialogImpl.this.doDismiss(param2View); 
                  }
                });
          } else {
            this.boxRoot.setOnClickListener(null);
          } 
        } else {
          this.boxRoot.setClickable(false);
        } 
        this.boxBkg.setOnClickListener(new View.OnClickListener() {
              final BottomDialog.DialogImpl this$1;
              
              public void onClick(View param2View) {
                BottomDialog.DialogImpl.this.boxRoot.callOnClick();
              }
            });
        if (BottomDialog.this.backgroundRadius > -1.0F) {
          GradientDrawable gradientDrawable = (GradientDrawable)this.bkg.getBackground();
          if (gradientDrawable != null)
            gradientDrawable.setCornerRadii(new float[] { this.this$0.backgroundRadius, this.this$0.backgroundRadius, this.this$0.backgroundRadius, this.this$0.backgroundRadius, 0.0F, 0.0F, 0.0F, 0.0F }); 
          this.bkg.setOutlineProvider(new ViewOutlineProvider() {
                final BottomDialog.DialogImpl this$1;
                
                public void getOutline(View param2View, Outline param2Outline) {
                  param2Outline.setRoundRect(0, 0, param2View.getWidth(), (int)(param2View.getHeight() + BottomDialog.this.backgroundRadius), BottomDialog.this.backgroundRadius);
                }
              });
          this.bkg.setClipToOutline(true);
        } 
        if (BottomDialog.this.maskColor != -1)
          this.boxRoot.setBackground((Drawable)new ColorDrawable(BottomDialog.this.maskColor)); 
        if (BottomDialog.this.onBindView != null && BottomDialog.this.onBindView.getCustomView() != null) {
          BottomDialog.this.onBindView.bindParent((ViewGroup)this.boxCustom, BottomDialog.this.me);
          if (BottomDialog.this.onBindView.getCustomView() instanceof ScrollController) {
            ScrollController scrollController = this.scrollView;
            if (scrollController instanceof BottomDialogScrollView)
              ((BottomDialogScrollView)scrollController).setVerticalScrollBarEnabled(false); 
            this.scrollView = (ScrollController)BottomDialog.this.onBindView.getCustomView();
          } else {
            View view = BottomDialog.this.onBindView.getCustomView().findViewWithTag("ScrollController");
            if (view instanceof ScrollController) {
              ScrollController scrollController = this.scrollView;
              if (scrollController instanceof BottomDialogScrollView)
                ((BottomDialogScrollView)scrollController).setVerticalScrollBarEnabled(false); 
              this.scrollView = (ScrollController)view;
            } 
          } 
        } 
        if (BottomDialog.this.isAllowInterceptTouch() && BottomDialog.this.isCancelable()) {
          ImageView imageView = this.imgTab;
          if (imageView != null)
            imageView.setVisibility(0); 
        } else {
          ImageView imageView = this.imgTab;
          if (imageView != null)
            imageView.setVisibility(8); 
        } 
        BottomDialogTouchEventInterceptor bottomDialogTouchEventInterceptor = this.bottomDialogTouchEventInterceptor;
        if (bottomDialogTouchEventInterceptor != null)
          bottomDialogTouchEventInterceptor.refresh(BottomDialog.this.me, this); 
        if (this.imgSplit != null)
          if (this.txtDialogTitle.getVisibility() == 0 || this.txtDialogTip.getVisibility() == 0) {
            this.imgSplit.setVisibility(0);
          } else {
            this.imgSplit.setVisibility(8);
          }  
        if (this.boxCancel != null)
          if (BaseDialog.isNull(BottomDialog.this.cancelText)) {
            this.boxCancel.setVisibility(8);
          } else {
            this.boxCancel.setVisibility(0);
          }  
        BottomDialog bottomDialog1 = BottomDialog.this;
        bottomDialog1.showText(this.btnSelectPositive, bottomDialog1.okText);
        bottomDialog1 = BottomDialog.this;
        bottomDialog1.showText(this.btnCancel, bottomDialog1.cancelText);
        bottomDialog1 = BottomDialog.this;
        bottomDialog1.showText(this.btnSelectOther, bottomDialog1.otherText);
        BottomDialog.this.onDialogRefreshUI();
      } 
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final BottomDialog.DialogImpl this$1;
    
    public void onDismiss() {
      BottomDialog.access$1602(BottomDialog.this, false);
      BottomDialog.this.getDialogLifecycleCallback().onDismiss(BottomDialog.this.me);
      BottomDialog.this.dialogImpl = null;
      BottomDialog.DialogImpl.access$1702(this.this$1, null);
      BottomDialog.this.dialogLifecycleCallback = null;
      BottomDialog.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      BottomDialog.access$202(BottomDialog.this, true);
      BottomDialog.access$302(BottomDialog.this, false);
      BottomDialog.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      BottomDialog.this.getDialogLifecycleCallback().onShow(BottomDialog.this.me);
      BottomDialog.this.onDialogShow();
      this.this$1.boxRoot.post(new Runnable() {
            final BottomDialog.DialogImpl.null this$2;
            
            public void run() {
              if (BottomDialog.this.style.messageDialogBlurSettings() != null && BottomDialog.this.style.messageDialogBlurSettings().blurBackground() && this.this$2.this$1.boxBody != null && this.this$2.this$1.boxCancel != null) {
                int j;
                int i = BottomDialog.this.getResources().getColor(BottomDialog.this.style.messageDialogBlurSettings().blurForwardColorRes(BottomDialog.this.isLightTheme()));
                this.this$2.this$1.blurView = new BlurView(this.this$2.this$1.bkg.getContext(), null);
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.this$2.this$1.bkg.getWidth(), this.this$2.this$1.bkg.getHeight());
                BlurView blurView = this.this$2.this$1.blurView;
                if (BottomDialog.this.backgroundColor == -1) {
                  j = i;
                } else {
                  j = BottomDialog.this.backgroundColor;
                } 
                blurView.setOverlayColor(j);
                this.this$2.this$1.blurView.setTag("blurView");
                this.this$2.this$1.blurView.setRadiusPx(BottomDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
                this.this$2.this$1.boxBody.addView((View)this.this$2.this$1.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
                this.this$2.this$1.cancelBlurView = new BlurView(this.this$2.this$1.boxCancel.getContext(), null);
                layoutParams = new RelativeLayout.LayoutParams(this.this$2.this$1.boxCancel.getWidth(), this.this$2.this$1.boxCancel.getHeight());
                blurView = this.this$2.this$1.cancelBlurView;
                if (BottomDialog.this.backgroundColor != -1)
                  i = BottomDialog.this.backgroundColor; 
                blurView.setOverlayColor(i);
                this.this$2.this$1.cancelBlurView.setTag("blurView");
                this.this$2.this$1.cancelBlurView.setRadiusPx(BottomDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
                this.this$2.this$1.boxCancel.addView((View)this.this$2.this$1.cancelBlurView, 0, (ViewGroup.LayoutParams)layoutParams);
              } 
              BottomDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
            }
          });
      BottomDialog.this.refreshUI();
    }
  }
  
  class null implements Runnable {
    final BottomDialog.DialogImpl.null this$2;
    
    public void run() {
      if (BottomDialog.this.style.messageDialogBlurSettings() != null && BottomDialog.this.style.messageDialogBlurSettings().blurBackground() && this.this$2.this$1.boxBody != null && this.this$2.this$1.boxCancel != null) {
        int j;
        int i = BottomDialog.this.getResources().getColor(BottomDialog.this.style.messageDialogBlurSettings().blurForwardColorRes(BottomDialog.this.isLightTheme()));
        this.this$2.this$1.blurView = new BlurView(this.this$2.this$1.bkg.getContext(), null);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.this$2.this$1.bkg.getWidth(), this.this$2.this$1.bkg.getHeight());
        BlurView blurView = this.this$2.this$1.blurView;
        if (BottomDialog.this.backgroundColor == -1) {
          j = i;
        } else {
          j = BottomDialog.this.backgroundColor;
        } 
        blurView.setOverlayColor(j);
        this.this$2.this$1.blurView.setTag("blurView");
        this.this$2.this$1.blurView.setRadiusPx(BottomDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
        this.this$2.this$1.boxBody.addView((View)this.this$2.this$1.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
        this.this$2.this$1.cancelBlurView = new BlurView(this.this$2.this$1.boxCancel.getContext(), null);
        layoutParams = new RelativeLayout.LayoutParams(this.this$2.this$1.boxCancel.getWidth(), this.this$2.this$1.boxCancel.getHeight());
        blurView = this.this$2.this$1.cancelBlurView;
        if (BottomDialog.this.backgroundColor != -1)
          i = BottomDialog.this.backgroundColor; 
        blurView.setOverlayColor(i);
        this.this$2.this$1.cancelBlurView.setTag("blurView");
        this.this$2.this$1.cancelBlurView.setRadiusPx(BottomDialog.this.style.messageDialogBlurSettings().blurBackgroundRoundRadiusPx());
        this.this$2.this$1.boxCancel.addView((View)this.this$2.this$1.cancelBlurView, 0, (ViewGroup.LayoutParams)layoutParams);
      } 
      BottomDialog.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final BottomDialog.DialogImpl this$1;
    
    public void run(Float param1Float) {
      if (this.this$1.boxRoot != null)
        this.this$1.boxRoot.setBkgAlpha(param1Float.floatValue()); 
      if (param1Float.floatValue() == 0.0F) {
        if (this.this$1.boxRoot != null)
          this.this$1.boxRoot.setVisibility(8); 
        BottomDialog.dismiss(BottomDialog.this.dialogView);
      } 
    }
  }
  
  class null implements Runnable {
    final BottomDialog.DialogImpl this$1;
    
    public void run() {}
  }
  
  class null extends DialogXAnimInterface<BottomDialog> {
    final BottomDialog.DialogImpl this$1;
    
    public void doExitAnim(BottomDialog param1BottomDialog, final ObjectRunnable<Float> animProgress) {
      if (BottomDialog.overrideExitDuration >= 0)
        this.this$1.exitAnimDurationTemp = BottomDialog.overrideExitDuration; 
      if (BottomDialog.this.exitAnimDuration >= 0L) {
        BottomDialog.DialogImpl dialogImpl = this.this$1;
        dialogImpl.exitAnimDurationTemp = BottomDialog.this.exitAnimDuration;
      } 
      ObjectAnimator objectAnimator = ObjectAnimator.ofFloat(this.this$1.boxBkg, "y", new float[] { this.this$1.boxBkg.getY(), this.this$1.boxBkg.getHeight() });
      objectAnimator.setDuration(this.this$1.exitAnimDurationTemp);
      objectAnimator.start();
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
      valueAnimator.setDuration(this.this$1.exitAnimDurationTemp);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final BottomDialog.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
    
    public void doShowAnim(BottomDialog param1BottomDialog, ObjectRunnable<Float> param1ObjectRunnable) {
      // Byte code:
      //   0: aload_1
      //   1: invokevirtual isAllowInterceptTouch : ()Z
      //   4: istore #7
      //   6: fconst_0
      //   7: fstore #4
      //   9: fconst_0
      //   10: fstore_3
      //   11: iload #7
      //   13: ifeq -> 135
      //   16: aload_0
      //   17: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   20: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   23: getfield bottomDialogMaxHeight : F
      //   26: fconst_0
      //   27: fcmpl
      //   28: ifle -> 85
      //   31: aload_0
      //   32: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   35: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   38: getfield bottomDialogMaxHeight : F
      //   41: fconst_1
      //   42: fcmpg
      //   43: ifgt -> 85
      //   46: aload_0
      //   47: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   50: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   53: invokevirtual getHeight : ()I
      //   56: i2f
      //   57: fstore #4
      //   59: aload_0
      //   60: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   63: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   66: getfield bottomDialogMaxHeight : F
      //   69: aload_0
      //   70: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   73: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   76: invokevirtual getHeight : ()I
      //   79: i2f
      //   80: fmul
      //   81: fstore_3
      //   82: goto -> 127
      //   85: fload #4
      //   87: fstore_3
      //   88: aload_0
      //   89: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   92: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   95: getfield bottomDialogMaxHeight : F
      //   98: fconst_1
      //   99: fcmpl
      //   100: ifle -> 263
      //   103: aload_0
      //   104: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   107: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   110: invokevirtual getHeight : ()I
      //   113: i2f
      //   114: fstore #4
      //   116: aload_0
      //   117: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   120: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   123: getfield bottomDialogMaxHeight : F
      //   126: fstore_3
      //   127: fload #4
      //   129: fload_3
      //   130: fsub
      //   131: fstore_3
      //   132: goto -> 263
      //   135: aload_0
      //   136: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   139: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   142: getfield bottomDialogMaxHeight : F
      //   145: fconst_0
      //   146: fcmpl
      //   147: ifle -> 204
      //   150: aload_0
      //   151: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   154: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   157: getfield bottomDialogMaxHeight : F
      //   160: fconst_1
      //   161: fcmpg
      //   162: ifgt -> 204
      //   165: aload_0
      //   166: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   169: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   172: invokevirtual getHeight : ()I
      //   175: i2f
      //   176: fstore #4
      //   178: aload_0
      //   179: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   182: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   185: getfield bottomDialogMaxHeight : F
      //   188: aload_0
      //   189: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   192: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   195: invokevirtual getHeight : ()I
      //   198: i2f
      //   199: fmul
      //   200: fstore_3
      //   201: goto -> 243
      //   204: aload_0
      //   205: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   208: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   211: getfield bottomDialogMaxHeight : F
      //   214: fconst_1
      //   215: fcmpl
      //   216: ifle -> 248
      //   219: aload_0
      //   220: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   223: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   226: invokevirtual getHeight : ()I
      //   229: i2f
      //   230: fstore #4
      //   232: aload_0
      //   233: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   236: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   239: getfield bottomDialogMaxHeight : F
      //   242: fstore_3
      //   243: fload #4
      //   245: fload_3
      //   246: fsub
      //   247: fstore_3
      //   248: aload_0
      //   249: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   252: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   255: iconst_0
      //   256: iconst_0
      //   257: iconst_0
      //   258: fload_3
      //   259: f2i
      //   260: invokevirtual setPadding : (IIII)V
      //   263: aload_0
      //   264: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   267: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   270: astore #8
      //   272: aload_0
      //   273: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   276: getfield boxBkg : Landroid/widget/RelativeLayout;
      //   279: invokevirtual getY : ()F
      //   282: fstore #4
      //   284: aload_0
      //   285: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   288: astore_1
      //   289: aload_1
      //   290: getfield boxRoot : Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   293: invokevirtual getUnsafePlace : ()Landroid/graphics/Rect;
      //   296: getfield top : I
      //   299: i2f
      //   300: fload_3
      //   301: fadd
      //   302: fstore_3
      //   303: aload_1
      //   304: fload_3
      //   305: putfield bkgEnterAimY : F
      //   308: aload #8
      //   310: ldc 'y'
      //   312: iconst_2
      //   313: newarray float
      //   315: dup
      //   316: iconst_0
      //   317: fload #4
      //   319: fastore
      //   320: dup
      //   321: iconst_1
      //   322: fload_3
      //   323: fastore
      //   324: invokestatic ofFloat : (Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
      //   327: astore_1
      //   328: getstatic com/kongzue/dialogx/dialogs/BottomDialog.overrideEnterDuration : I
      //   331: iflt -> 343
      //   334: getstatic com/kongzue/dialogx/dialogs/BottomDialog.overrideEnterDuration : I
      //   337: i2l
      //   338: lstore #5
      //   340: goto -> 348
      //   343: ldc2_w 300
      //   346: lstore #5
      //   348: aload_0
      //   349: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   352: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   355: invokestatic access$4200 : (Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
      //   358: lconst_0
      //   359: lcmp
      //   360: iflt -> 375
      //   363: aload_0
      //   364: getfield this$1 : Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
      //   367: getfield this$0 : Lcom/kongzue/dialogx/dialogs/BottomDialog;
      //   370: invokestatic access$4300 : (Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
      //   373: lstore #5
      //   375: aload_1
      //   376: lload #5
      //   378: invokevirtual setDuration : (J)Landroid/animation/ObjectAnimator;
      //   381: pop
      //   382: aload_1
      //   383: iconst_1
      //   384: invokevirtual setAutoCancel : (Z)V
      //   387: aload_1
      //   388: new android/view/animation/DecelerateInterpolator
      //   391: dup
      //   392: fconst_2
      //   393: invokespecial <init> : (F)V
      //   396: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)V
      //   399: aload_1
      //   400: invokevirtual start : ()V
      //   403: iconst_2
      //   404: newarray float
      //   406: dup
      //   407: iconst_0
      //   408: fconst_0
      //   409: fastore
      //   410: dup
      //   411: iconst_1
      //   412: fconst_1
      //   413: fastore
      //   414: invokestatic ofFloat : ([F)Landroid/animation/ValueAnimator;
      //   417: astore_1
      //   418: aload_1
      //   419: lload #5
      //   421: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
      //   424: pop
      //   425: aload_1
      //   426: new com/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12$1
      //   429: dup
      //   430: aload_0
      //   431: aload_2
      //   432: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
      //   435: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
      //   438: aload_1
      //   439: invokevirtual start : ()V
      //   442: return
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final BottomDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final BottomDialog.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements View.OnClickListener {
    final BottomDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (BottomDialog.this.cancelButtonClickListener != null) {
        if (!BottomDialog.this.cancelButtonClickListener.onClick(BottomDialog.this.me, param1View))
          BottomDialog.this.dismiss(); 
      } else {
        BottomDialog.this.dismiss();
      } 
    }
  }
  
  class null implements View.OnClickListener {
    final BottomDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (BottomDialog.this.otherButtonClickListener != null) {
        if (!BottomDialog.this.otherButtonClickListener.onClick(BottomDialog.this.me, param1View))
          BottomDialog.this.dismiss(); 
      } else {
        BottomDialog.this.dismiss();
      } 
    }
  }
  
  class null implements View.OnClickListener {
    final BottomDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (BottomDialog.this.okButtonClickListener != null) {
        if (!BottomDialog.this.okButtonClickListener.onClick(BottomDialog.this.me, param1View))
          BottomDialog.this.dismiss(); 
      } else {
        BottomDialog.this.dismiss();
      } 
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final BottomDialog.DialogImpl this$1;
    
    public boolean onBackPressed() {
      if (BottomDialog.this.onBackPressedListener != null) {
        if (BottomDialog.this.onBackPressedListener.onBackPressed(BottomDialog.this.me))
          BottomDialog.this.dismiss(); 
      } else if (BottomDialog.this.isCancelable()) {
        BottomDialog.this.dismiss();
      } 
      return true;
    }
  }
  
  class null implements Runnable {
    final BottomDialog.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doShowAnim(BottomDialog.this, new ObjectRunnable<Float>() {
            final BottomDialog.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              this.this$2.this$1.boxRoot.setBkgAlpha(param3Float.floatValue());
              if (param3Float.floatValue() == 1.0F)
                BottomDialog.DialogImpl.access$1702(this.this$2.this$1, new BottomDialogTouchEventInterceptor(BottomDialog.this.me, BottomDialog.this.dialogImpl)); 
            }
          });
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final BottomDialog.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      this.this$2.this$1.boxRoot.setBkgAlpha(param1Float.floatValue());
      if (param1Float.floatValue() == 1.0F)
        BottomDialog.DialogImpl.access$1702(this.this$2.this$1, new BottomDialogTouchEventInterceptor(BottomDialog.this.me, BottomDialog.this.dialogImpl)); 
    }
  }
  
  class null implements View.OnClickListener {
    final BottomDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (BottomDialog.this.onBackgroundMaskClickListener == null || !BottomDialog.this.onBackgroundMaskClickListener.onClick(BottomDialog.this.me, param1View))
        this.this$1.doDismiss(param1View); 
    }
  }
  
  class null implements View.OnClickListener {
    final BottomDialog.DialogImpl this$1;
    
    public void onClick(View param1View) {
      this.this$1.boxRoot.callOnClick();
    }
  }
  
  class null extends ViewOutlineProvider {
    final BottomDialog.DialogImpl this$1;
    
    public void getOutline(View param1View, Outline param1Outline) {
      param1Outline.setRoundRect(0, 0, param1View.getWidth(), (int)(param1View.getHeight() + BottomDialog.this.backgroundRadius), BottomDialog.this.backgroundRadius);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\BottomDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */