package com.kongzue.dialogx.dialogs;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.graphics.Outline;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewPropertyAnimator;
import android.view.ViewTreeObserver;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.Transformation;
import android.widget.AdapterView;
import android.widget.ListAdapter;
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
import com.kongzue.dialogx.interfaces.OnIconChangeCallBack;
import com.kongzue.dialogx.interfaces.OnMenuItemClickListener;
import com.kongzue.dialogx.util.ObjectRunnable;
import com.kongzue.dialogx.util.PopMenuArrayAdapter;
import com.kongzue.dialogx.util.TextInfo;
import com.kongzue.dialogx.util.views.BlurView;
import com.kongzue.dialogx.util.views.DialogXBaseRelativeLayout;
import com.kongzue.dialogx.util.views.MaxRelativeLayout;
import com.kongzue.dialogx.util.views.PopMenuListView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class PopMenu extends BaseDialog {
  public static long overrideEnterDuration = -1L;
  
  public static long overrideExitDuration = -1L;
  
  protected int alignGravity = -1;
  
  protected float backgroundRadius = -1.0F;
  
  protected View baseView;
  
  protected int[] baseViewLoc = new int[2];
  
  protected boolean bkgInterceptTouch = true;
  
  private boolean closing;
  
  protected DialogImpl dialogImpl;
  
  protected DialogLifecycleCallback<PopMenu> dialogLifecycleCallback;
  
  protected View dialogView;
  
  protected DialogXAnimInterface<PopMenu> dialogXAnimImpl;
  
  protected int height = -1;
  
  protected boolean hideWithExitAnim;
  
  private boolean isHide;
  
  protected PopMenu me = this;
  
  protected List<CharSequence> menuList;
  
  protected PopMenuArrayAdapter menuListAdapter;
  
  protected TextInfo menuTextInfo;
  
  protected boolean offScreen = false;
  
  protected OnBackPressedListener<PopMenu> onBackPressedListener;
  
  protected OnBackgroundMaskClickListener<PopMenu> onBackgroundMaskClickListener;
  
  protected OnBindView<PopMenu> onBindView;
  
  protected OnIconChangeCallBack<PopMenu> onIconChangeCallBack;
  
  protected OnMenuItemClickListener<PopMenu> onMenuItemClickListener;
  
  protected boolean overlayBaseView = true;
  
  protected int width = -1;
  
  public PopMenu() {}
  
  public PopMenu(View paramView, OnBindView<PopMenu> paramOnBindView) {
    this.baseView = paramView;
    this.onBindView = paramOnBindView;
  }
  
  public PopMenu(View paramView, List<CharSequence> paramList) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(paramList);
    this.baseView = paramView;
  }
  
  public PopMenu(View paramView, List<CharSequence> paramList, OnBindView<PopMenu> paramOnBindView) {
    this.baseView = paramView;
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(paramList);
    this.onBindView = paramOnBindView;
  }
  
  public PopMenu(View paramView, CharSequence[] paramArrayOfCharSequence) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(Arrays.asList(paramArrayOfCharSequence));
    this.baseView = paramView;
  }
  
  public PopMenu(View paramView, CharSequence[] paramArrayOfCharSequence, OnBindView<PopMenu> paramOnBindView) {
    this.baseView = paramView;
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(Arrays.asList(paramArrayOfCharSequence));
    this.onBindView = paramOnBindView;
  }
  
  public PopMenu(OnBindView<PopMenu> paramOnBindView) {
    this.onBindView = paramOnBindView;
  }
  
  public PopMenu(List<CharSequence> paramList) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(paramList);
  }
  
  public PopMenu(List<CharSequence> paramList, OnBindView<PopMenu> paramOnBindView) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(paramList);
    this.onBindView = paramOnBindView;
  }
  
  public PopMenu(CharSequence[] paramArrayOfCharSequence) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(Arrays.asList(paramArrayOfCharSequence));
  }
  
  public PopMenu(CharSequence[] paramArrayOfCharSequence, OnBindView<PopMenu> paramOnBindView) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(Arrays.asList(paramArrayOfCharSequence));
    this.onBindView = paramOnBindView;
  }
  
  public static PopMenu build() {
    return new PopMenu();
  }
  
  public static PopMenu build(DialogXStyle paramDialogXStyle) {
    return (new PopMenu()).setStyle(paramDialogXStyle);
  }
  
  private int getBodyRealHeight() {
    if (getDialogImpl() == null)
      return 0; 
    int i = View.MeasureSpec.makeMeasureSpec(((View)(getDialogImpl()).boxBody.getParent()).getWidth(), 1073741824);
    int j = View.MeasureSpec.makeMeasureSpec(((View)(getDialogImpl()).boxBody.getParent()).getHeight(), -2147483648);
    (getDialogImpl()).boxBody.measure(i, j);
    return (getDialogImpl()).boxBody.getMeasuredHeight();
  }
  
  public static PopMenu show(View paramView, List<CharSequence> paramList) {
    PopMenu popMenu = new PopMenu(paramView, paramList);
    popMenu.show();
    return popMenu;
  }
  
  public static PopMenu show(View paramView, List<CharSequence> paramList, OnBindView<PopMenu> paramOnBindView) {
    PopMenu popMenu = new PopMenu(paramView, paramList, paramOnBindView);
    popMenu.show();
    return popMenu;
  }
  
  public static PopMenu show(View paramView, CharSequence[] paramArrayOfCharSequence) {
    PopMenu popMenu = new PopMenu(paramView, paramArrayOfCharSequence);
    popMenu.show();
    return popMenu;
  }
  
  public static PopMenu show(View paramView, CharSequence[] paramArrayOfCharSequence, OnBindView<PopMenu> paramOnBindView) {
    PopMenu popMenu = new PopMenu(paramView, paramArrayOfCharSequence, paramOnBindView);
    popMenu.show();
    return popMenu;
  }
  
  public static PopMenu show(List<CharSequence> paramList) {
    PopMenu popMenu = new PopMenu(paramList);
    popMenu.show();
    return popMenu;
  }
  
  public static PopMenu show(List<CharSequence> paramList, OnBindView<PopMenu> paramOnBindView) {
    PopMenu popMenu = new PopMenu(paramList, paramOnBindView);
    popMenu.show();
    return popMenu;
  }
  
  public static PopMenu show(CharSequence[] paramArrayOfCharSequence) {
    PopMenu popMenu = new PopMenu(paramArrayOfCharSequence);
    popMenu.show();
    return popMenu;
  }
  
  public static PopMenu show(CharSequence[] paramArrayOfCharSequence, OnBindView<PopMenu> paramOnBindView) {
    PopMenu popMenu = new PopMenu(paramArrayOfCharSequence, paramOnBindView);
    popMenu.show();
    return popMenu;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public void dismiss() {
    this.closing = true;
    runOnMain(new Runnable() {
          final PopMenu this$0;
          
          public void run() {
            if (PopMenu.this.dialogImpl == null)
              return; 
            PopMenu.this.dialogImpl.doDismiss(null);
          }
        });
  }
  
  public int getAlignGravity() {
    return this.alignGravity;
  }
  
  public View getBaseView() {
    return this.baseView;
  }
  
  public View getCustomView() {
    OnBindView<PopMenu> onBindView = this.onBindView;
    return (onBindView == null) ? null : onBindView.getCustomView();
  }
  
  public DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogLifecycleCallback<PopMenu> getDialogLifecycleCallback() {
    DialogLifecycleCallback<PopMenu> dialogLifecycleCallback2 = this.dialogLifecycleCallback;
    DialogLifecycleCallback<PopMenu> dialogLifecycleCallback1 = dialogLifecycleCallback2;
    if (dialogLifecycleCallback2 == null)
      dialogLifecycleCallback1 = new DialogLifecycleCallback<PopMenu>() {
          final PopMenu this$0;
        }; 
    return dialogLifecycleCallback1;
  }
  
  public View getDialogView() {
    View view2 = this.dialogView;
    View view1 = view2;
    if (view2 == null)
      view1 = null; 
    return view1;
  }
  
  public DialogXAnimInterface<PopMenu> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public List<CharSequence> getMenuList() {
    return this.menuList;
  }
  
  public TextInfo getMenuTextInfo() {
    TextInfo textInfo2 = this.menuTextInfo;
    TextInfo textInfo1 = textInfo2;
    if (textInfo2 == null)
      textInfo1 = DialogX.menuTextInfo; 
    return textInfo1;
  }
  
  public OnBackPressedListener<PopMenu> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<PopMenu> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public OnIconChangeCallBack<PopMenu> getOnIconChangeCallBack() {
    return this.onIconChangeCallBack;
  }
  
  public OnMenuItemClickListener<PopMenu> getOnMenuItemClickListener() {
    OnMenuItemClickListener<PopMenu> onMenuItemClickListener2 = this.onMenuItemClickListener;
    OnMenuItemClickListener<PopMenu> onMenuItemClickListener1 = onMenuItemClickListener2;
    if (onMenuItemClickListener2 == null)
      onMenuItemClickListener1 = new OnMenuItemClickListener<PopMenu>() {
          final PopMenu this$0;
          
          public boolean onClick(PopMenu param1PopMenu, CharSequence param1CharSequence, int param1Int) {
            return false;
          }
        }; 
    return onMenuItemClickListener1;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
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
      getDialogImpl().getDialogXAnimImpl().doExitAnim(this.me, new ObjectRunnable<Float>() {
            final PopMenu this$0;
            
            public void run(Float param1Float) {
              (PopMenu.this.getDialogImpl()).boxRoot.setBkgAlpha(param1Float.floatValue());
              if (param1Float.floatValue() == 0.0F && PopMenu.this.getDialogView() != null)
                PopMenu.this.getDialogView().setVisibility(8); 
            }
          }); 
  }
  
  public boolean isAlignGravity(int paramInt) {
    boolean bool;
    if ((this.alignGravity & paramInt) == paramInt) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isBkgInterceptTouch() {
    return this.bkgInterceptTouch;
  }
  
  public boolean isCancelable() {
    return true;
  }
  
  public boolean isOffScreen() {
    return this.offScreen;
  }
  
  public boolean isOverlayBaseView() {
    return this.overlayBaseView;
  }
  
  public void refreshUI() {
    if (getDialogImpl() == null)
      return; 
    runOnMain(new Runnable() {
          final PopMenu this$0;
          
          public void run() {
            if (PopMenu.this.dialogImpl != null)
              PopMenu.this.dialogImpl.refreshView(); 
          }
        });
  }
  
  public PopMenu removeCustomView() {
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
    show();
  }
  
  public PopMenu setAlignGravity(int paramInt) {
    this.alignGravity = paramInt;
    return this;
  }
  
  public PopMenu setBaseView(View paramView) {
    this.baseView = paramView;
    refreshUI();
    return this;
  }
  
  public PopMenu setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public PopMenu setCustomView(OnBindView<PopMenu> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public PopMenu setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public PopMenu setDialogLifecycleCallback(DialogLifecycleCallback<PopMenu> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public PopMenu setDialogXAnimImpl(DialogXAnimInterface<PopMenu> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public PopMenu setHeight(int paramInt) {
    this.height = paramInt;
    refreshUI();
    return this;
  }
  
  public PopMenu setMenuList(List<CharSequence> paramList) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(paramList);
    refreshUI();
    return this;
  }
  
  public PopMenu setMenuList(CharSequence[] paramArrayOfCharSequence) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(Arrays.asList(paramArrayOfCharSequence));
    refreshUI();
    return this;
  }
  
  public PopMenu setMenuList(String[] paramArrayOfString) {
    ArrayList<CharSequence> arrayList = new ArrayList();
    this.menuList = arrayList;
    arrayList.addAll(Arrays.asList((CharSequence[])paramArrayOfString));
    refreshUI();
    return this;
  }
  
  public PopMenu setMenuTextInfo(TextInfo paramTextInfo) {
    this.menuTextInfo = paramTextInfo;
    return this;
  }
  
  public PopMenu setOffScreen(boolean paramBoolean) {
    this.offScreen = paramBoolean;
    return this;
  }
  
  public PopMenu setOnBackPressedListener(OnBackPressedListener<PopMenu> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    return this;
  }
  
  public PopMenu setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<PopMenu> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public PopMenu setOnIconChangeCallBack(OnIconChangeCallBack<PopMenu> paramOnIconChangeCallBack) {
    this.onIconChangeCallBack = paramOnIconChangeCallBack;
    return this;
  }
  
  public PopMenu setOnMenuItemClickListener(OnMenuItemClickListener<PopMenu> paramOnMenuItemClickListener) {
    this.onMenuItemClickListener = paramOnMenuItemClickListener;
    return this;
  }
  
  public PopMenu setOverlayBaseView(boolean paramBoolean) {
    this.overlayBaseView = paramBoolean;
    refreshUI();
    return this;
  }
  
  public PopMenu setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public PopMenu setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public PopMenu setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public PopMenu setWidth(int paramInt) {
    this.width = paramInt;
    refreshUI();
    return this;
  }
  
  public PopMenu show() {
    if (this.isHide && getDialogView() != null && this.isShow) {
      if (this.hideWithExitAnim && getDialogImpl() != null) {
        getDialogView().setVisibility(0);
        getDialogImpl().getDialogXAnimImpl().doShowAnim(this.me, new ObjectRunnable<Float>() {
              final PopMenu this$0;
              
              public void run(Float param1Float) {
                (PopMenu.this.getDialogImpl()).boxRoot.setBkgAlpha(param1Float.floatValue());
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
        i = R.layout.layout_dialogx_popmenu_material;
      } else {
        i = R.layout.layout_dialogx_popmenu_material_dark;
      } 
      int j = i;
      if (getStyle().popMenuSettings() != null) {
        j = i;
        if (getStyle().popMenuSettings().layout(isLightTheme()) != 0)
          j = getStyle().popMenuSettings().layout(isLightTheme()); 
      } 
      this.dialogView = createView(j);
      this.dialogImpl = new DialogImpl(this.dialogView);
      View view1 = this.dialogView;
      if (view1 != null)
        view1.setTag(this.me); 
    } 
    show(this.dialogView);
    View view = this.baseView;
    if (view != null)
      view.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
            final PopMenu this$0;
            
            public boolean onPreDraw() {
              if (PopMenu.this.getDialogImpl() != null) {
                PopMenu.this.baseViewLoc = new int[2];
                PopMenu.this.baseView.getLocationOnScreen(PopMenu.this.baseViewLoc);
                int j = PopMenu.this.baseView.getWidth();
                int i = PopMenu.this.baseView.getHeight();
                int k = PopMenu.this.baseViewLoc[0];
                int m = PopMenu.this.baseViewLoc[1];
                if (PopMenu.this.overlayBaseView)
                  i = 0; 
                (PopMenu.this.getDialogImpl()).boxBody.setX(k);
                (PopMenu.this.getDialogImpl()).boxBody.setY((m + i));
                if (j != 0 && (PopMenu.this.getDialogImpl()).boxBody.getWidth() != j) {
                  RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(j, -2);
                  (PopMenu.this.getDialogImpl()).boxBody.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
                } 
                PopMenu.this.baseView.getViewTreeObserver().removeOnPreDrawListener(this);
              } 
              return true;
            }
          }); 
    return this;
  }
  
  protected void shutdown() {}
  
  public class DialogImpl implements DialogConvertViewInterface {
    private BlurView blurView;
    
    private MaxRelativeLayout boxBody;
    
    private RelativeLayout boxCustom;
    
    private DialogXBaseRelativeLayout boxRoot;
    
    private PopMenuListView listMenu;
    
    final PopMenu this$0;
    
    public DialogImpl(View param1View) {
      this.boxRoot = (DialogXBaseRelativeLayout)param1View.findViewById(R.id.box_root);
      this.boxBody = (MaxRelativeLayout)param1View.findViewById(R.id.box_body);
      this.boxCustom = (RelativeLayout)param1View.findViewById(R.id.box_custom);
      this.listMenu = (PopMenuListView)param1View.findViewById(R.id.listMenu);
      init();
    }
    
    public void doDismiss(View param1View) {
      if (param1View != null)
        param1View.setEnabled(false); 
      if (!PopMenu.this.dismissAnimFlag) {
        PopMenu.access$1602(PopMenu.this, true);
        this.boxRoot.post(new Runnable() {
              final PopMenu.DialogImpl this$1;
              
              public void run() {
                PopMenu.DialogImpl.this.getDialogXAnimImpl().doExitAnim(PopMenu.this.me, new ObjectRunnable<Float>() {
                      final PopMenu.DialogImpl.null this$2;
                      
                      public void run(Float param3Float) {
                        if (PopMenu.DialogImpl.this.boxRoot != null && PopMenu.this.baseView == null)
                          PopMenu.DialogImpl.this.boxRoot.setBkgAlpha(param3Float.floatValue()); 
                        if (param3Float.floatValue() == 0.0F)
                          PopMenu.dismiss(PopMenu.this.dialogView); 
                      }
                    });
              }
            });
      } 
    }
    
    protected DialogXAnimInterface<PopMenu> getDialogXAnimImpl() {
      if (PopMenu.this.dialogXAnimImpl == null)
        PopMenu.this.dialogXAnimImpl = new DialogXAnimInterface<PopMenu>() {
            int selectMenuIndex = -1;
            
            final PopMenu.DialogImpl this$1;
            
            public void doExitAnim(PopMenu param2PopMenu, final ObjectRunnable<Float> animProgress) {
              Activity activity;
              long l;
              if (PopMenu.overrideExitDuration != -1L)
                PopMenu.access$2702(PopMenu.this, PopMenu.overrideExitDuration); 
              if (BaseDialog.getTopActivity() == null) {
                Context context = PopMenu.DialogImpl.this.boxRoot.getContext();
              } else {
                activity = BaseDialog.getTopActivity();
              } 
              Animation animation = AnimationUtils.loadAnimation((Context)activity, R.anim.anim_dialogx_default_exit);
              if (PopMenu.this.exitAnimDuration != -1L)
                animation.setDuration(PopMenu.this.exitAnimDuration); 
              PopMenu.DialogImpl.this.boxBody.startAnimation(animation);
              ViewPropertyAnimator viewPropertyAnimator = PopMenu.DialogImpl.this.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
              if (PopMenu.this.exitAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopMenu.this.exitAnimDuration;
              } 
              viewPropertyAnimator.setDuration(l);
              ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
              if (PopMenu.this.exitAnimDuration == -1L) {
                l = animation.getDuration();
              } else {
                l = PopMenu.this.exitAnimDuration;
              } 
              valueAnimator.setDuration(l);
              valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    final PopMenu.DialogImpl.null this$2;
                    
                    final ObjectRunnable val$animProgress;
                    
                    public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
                      animProgress.run(param3ValueAnimator.getAnimatedValue());
                    }
                  });
              valueAnimator.start();
            }
            
            public void doShowAnim(PopMenu param2PopMenu, ObjectRunnable<Float> param2ObjectRunnable) {
              // Byte code:
              //   0: aload_0
              //   1: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   4: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   7: invokestatic access$1800 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)J
              //   10: ldc2_w -1
              //   13: lcmp
              //   14: ifeq -> 32
              //   17: aload_0
              //   18: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   21: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   24: invokestatic access$1900 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)J
              //   27: lstore #9
              //   29: goto -> 55
              //   32: getstatic com/kongzue/dialogx/dialogs/PopMenu.overrideEnterDuration : J
              //   35: ldc2_w -1
              //   38: lcmp
              //   39: ifne -> 50
              //   42: ldc2_w 150
              //   45: lstore #9
              //   47: goto -> 55
              //   50: getstatic com/kongzue/dialogx/dialogs/PopMenu.overrideEnterDuration : J
              //   53: lstore #9
              //   55: aload_0
              //   56: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   59: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   62: getfield baseView : Landroid/view/View;
              //   65: astore_1
              //   66: iconst_m1
              //   67: istore_3
              //   68: aload_1
              //   69: ifnull -> 1465
              //   72: aload_0
              //   73: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   76: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   79: invokestatic access$2000 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)I
              //   82: istore #8
              //   84: aload_0
              //   85: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   88: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   91: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
              //   94: iconst_1
              //   95: putfield height : I
              //   98: aload_0
              //   99: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   102: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   105: getfield overlayBaseView : Z
              //   108: ifeq -> 355
              //   111: aload_0
              //   112: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   115: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
              //   118: invokevirtual isCanScroll : ()Z
              //   121: ifne -> 355
              //   124: aload_0
              //   125: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   128: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   131: getfield baseView : Landroid/view/View;
              //   134: instanceof android/widget/TextView
              //   137: ifeq -> 229
              //   140: aload_0
              //   141: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   144: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   147: getfield baseView : Landroid/view/View;
              //   150: checkcast android/widget/TextView
              //   153: invokevirtual getText : ()Ljava/lang/CharSequence;
              //   156: invokevirtual toString : ()Ljava/lang/String;
              //   159: astore_2
              //   160: aload_0
              //   161: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   164: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   167: getfield menuList : Ljava/util/List;
              //   170: invokeinterface iterator : ()Ljava/util/Iterator;
              //   175: astore_1
              //   176: aload_1
              //   177: invokeinterface hasNext : ()Z
              //   182: ifeq -> 229
              //   185: aload_1
              //   186: invokeinterface next : ()Ljava/lang/Object;
              //   191: checkcast java/lang/CharSequence
              //   194: astore #11
              //   196: aload #11
              //   198: invokevirtual toString : ()Ljava/lang/String;
              //   201: aload_2
              //   202: invokestatic equals : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
              //   205: ifeq -> 176
              //   208: aload_0
              //   209: aload_0
              //   210: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   213: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   216: getfield menuList : Ljava/util/List;
              //   219: aload #11
              //   221: invokeinterface indexOf : (Ljava/lang/Object;)I
              //   226: putfield selectMenuIndex : I
              //   229: aload_0
              //   230: getfield selectMenuIndex : I
              //   233: iconst_m1
              //   234: if_icmpeq -> 355
              //   237: iconst_2
              //   238: newarray int
              //   240: astore_1
              //   241: aload_0
              //   242: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   245: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
              //   248: aload_0
              //   249: getfield selectMenuIndex : I
              //   252: invokevirtual getChildAt : (I)Landroid/view/View;
              //   255: ifnull -> 355
              //   258: aload_0
              //   259: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   262: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
              //   265: aload_0
              //   266: getfield selectMenuIndex : I
              //   269: invokevirtual getChildAt : (I)Landroid/view/View;
              //   272: invokevirtual getMeasuredHeight : ()I
              //   275: istore_3
              //   276: aload_0
              //   277: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   280: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
              //   283: aload_0
              //   284: getfield selectMenuIndex : I
              //   287: invokevirtual getChildAt : (I)Landroid/view/View;
              //   290: aload_1
              //   291: invokevirtual getLocationOnScreen : ([I)V
              //   294: aload_0
              //   295: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   298: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   301: aload_0
              //   302: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   305: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   308: getfield baseViewLoc : [I
              //   311: iconst_1
              //   312: iaload
              //   313: i2f
              //   314: aload_0
              //   315: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   318: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   321: getfield baseView : Landroid/view/View;
              //   324: invokevirtual getMeasuredHeight : ()I
              //   327: i2f
              //   328: fconst_2
              //   329: fdiv
              //   330: fadd
              //   331: aload_1
              //   332: iconst_1
              //   333: iaload
              //   334: i2f
              //   335: aload_0
              //   336: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   339: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   342: invokevirtual getY : ()F
              //   345: fsub
              //   346: fsub
              //   347: iload_3
              //   348: i2f
              //   349: fconst_2
              //   350: fdiv
              //   351: fsub
              //   352: invokevirtual setY : (F)V
              //   355: aload_0
              //   356: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   359: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   362: getfield baseViewLoc : [I
              //   365: iconst_0
              //   366: iaload
              //   367: istore #6
              //   369: aload_0
              //   370: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   373: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   376: getfield baseViewLoc : [I
              //   379: iconst_1
              //   380: iaload
              //   381: istore #7
              //   383: aload_0
              //   384: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   387: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   390: getfield alignGravity : I
              //   393: iconst_m1
              //   394: if_icmpeq -> 1162
              //   397: aload_0
              //   398: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   401: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   404: bipush #16
              //   406: invokevirtual isAlignGravity : (I)Z
              //   409: ifeq -> 452
              //   412: iconst_0
              //   413: aload_0
              //   414: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   417: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   420: getfield baseView : Landroid/view/View;
              //   423: invokevirtual getMeasuredHeight : ()I
              //   426: iconst_2
              //   427: idiv
              //   428: iload #7
              //   430: iadd
              //   431: aload_0
              //   432: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   435: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   438: invokevirtual getHeight : ()I
              //   441: iconst_2
              //   442: idiv
              //   443: isub
              //   444: invokestatic max : (II)I
              //   447: istore #4
              //   449: goto -> 455
              //   452: iconst_0
              //   453: istore #4
              //   455: aload_0
              //   456: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   459: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   462: iconst_1
              //   463: invokevirtual isAlignGravity : (I)Z
              //   466: ifeq -> 528
              //   469: aload_0
              //   470: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   473: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   476: invokevirtual getWidth : ()I
              //   479: ifle -> 514
              //   482: aload_0
              //   483: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   486: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   489: getfield baseView : Landroid/view/View;
              //   492: invokevirtual getMeasuredWidth : ()I
              //   495: iconst_2
              //   496: idiv
              //   497: aload_0
              //   498: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   501: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   504: invokevirtual getWidth : ()I
              //   507: iconst_2
              //   508: idiv
              //   509: isub
              //   510: istore_3
              //   511: goto -> 516
              //   514: iconst_0
              //   515: istore_3
              //   516: iconst_0
              //   517: iload_3
              //   518: iload #6
              //   520: iadd
              //   521: invokestatic max : (II)I
              //   524: istore_3
              //   525: goto -> 530
              //   528: iconst_0
              //   529: istore_3
              //   530: aload_0
              //   531: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   534: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   537: bipush #17
              //   539: invokevirtual isAlignGravity : (I)Z
              //   542: ifeq -> 638
              //   545: aload_0
              //   546: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   549: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   552: invokevirtual getWidth : ()I
              //   555: ifle -> 590
              //   558: aload_0
              //   559: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   562: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   565: getfield baseView : Landroid/view/View;
              //   568: invokevirtual getMeasuredWidth : ()I
              //   571: iconst_2
              //   572: idiv
              //   573: aload_0
              //   574: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   577: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   580: invokevirtual getWidth : ()I
              //   583: iconst_2
              //   584: idiv
              //   585: isub
              //   586: istore_3
              //   587: goto -> 592
              //   590: iconst_0
              //   591: istore_3
              //   592: iconst_0
              //   593: iload_3
              //   594: iload #6
              //   596: iadd
              //   597: invokestatic max : (II)I
              //   600: istore_3
              //   601: iconst_0
              //   602: aload_0
              //   603: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   606: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   609: getfield baseView : Landroid/view/View;
              //   612: invokevirtual getMeasuredHeight : ()I
              //   615: iconst_2
              //   616: idiv
              //   617: iload #7
              //   619: iadd
              //   620: aload_0
              //   621: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   624: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   627: invokevirtual getHeight : ()I
              //   630: iconst_2
              //   631: idiv
              //   632: isub
              //   633: invokestatic max : (II)I
              //   636: istore #4
              //   638: aload_0
              //   639: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   642: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   645: getfield overlayBaseView : Z
              //   648: ifeq -> 811
              //   651: iload #4
              //   653: istore #5
              //   655: aload_0
              //   656: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   659: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   662: bipush #48
              //   664: invokevirtual isAlignGravity : (I)Z
              //   667: ifeq -> 703
              //   670: aload_0
              //   671: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   674: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   677: invokevirtual getHeight : ()I
              //   680: istore #4
              //   682: aload_0
              //   683: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   686: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   689: getfield baseView : Landroid/view/View;
              //   692: invokevirtual getHeight : ()I
              //   695: iload #7
              //   697: iload #4
              //   699: isub
              //   700: iadd
              //   701: istore #5
              //   703: aload_0
              //   704: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   707: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   710: iconst_3
              //   711: invokevirtual isAlignGravity : (I)Z
              //   714: ifeq -> 720
              //   717: iload #6
              //   719: istore_3
              //   720: iload_3
              //   721: istore #4
              //   723: aload_0
              //   724: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   727: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   730: iconst_5
              //   731: invokevirtual isAlignGravity : (I)Z
              //   734: ifeq -> 786
              //   737: aload_0
              //   738: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   741: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   744: invokevirtual getWidth : ()I
              //   747: ifle -> 778
              //   750: aload_0
              //   751: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   754: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   757: getfield baseView : Landroid/view/View;
              //   760: invokevirtual getMeasuredWidth : ()I
              //   763: aload_0
              //   764: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   767: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   770: getfield width : I
              //   773: isub
              //   774: istore_3
              //   775: goto -> 780
              //   778: iconst_0
              //   779: istore_3
              //   780: iload #6
              //   782: iload_3
              //   783: iadd
              //   784: istore #4
              //   786: iload #4
              //   788: istore #6
              //   790: aload_0
              //   791: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   794: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   797: bipush #80
              //   799: invokevirtual isAlignGravity : (I)Z
              //   802: ifeq -> 963
              //   805: iload #7
              //   807: istore_3
              //   808: goto -> 970
              //   811: iload #4
              //   813: istore #5
              //   815: aload_0
              //   816: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   819: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   822: bipush #48
              //   824: invokevirtual isAlignGravity : (I)Z
              //   827: ifeq -> 849
              //   830: iconst_0
              //   831: iload #7
              //   833: aload_0
              //   834: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   837: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   840: invokevirtual getHeight : ()I
              //   843: isub
              //   844: invokestatic max : (II)I
              //   847: istore #5
              //   849: aload_0
              //   850: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   853: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   856: iconst_3
              //   857: invokevirtual isAlignGravity : (I)Z
              //   860: ifeq -> 881
              //   863: iconst_0
              //   864: iload #6
              //   866: aload_0
              //   867: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   870: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   873: invokevirtual getWidth : ()I
              //   876: isub
              //   877: invokestatic max : (II)I
              //   880: istore_3
              //   881: iload_3
              //   882: istore #4
              //   884: aload_0
              //   885: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   888: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   891: iconst_5
              //   892: invokevirtual isAlignGravity : (I)Z
              //   895: ifeq -> 920
              //   898: iconst_0
              //   899: iload #6
              //   901: aload_0
              //   902: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   905: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   908: getfield baseView : Landroid/view/View;
              //   911: invokevirtual getWidth : ()I
              //   914: iadd
              //   915: invokestatic max : (II)I
              //   918: istore #4
              //   920: iload #4
              //   922: istore #6
              //   924: aload_0
              //   925: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   928: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   931: bipush #80
              //   933: invokevirtual isAlignGravity : (I)Z
              //   936: ifeq -> 963
              //   939: iconst_0
              //   940: iload #7
              //   942: aload_0
              //   943: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   946: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   949: getfield baseView : Landroid/view/View;
              //   952: invokevirtual getHeight : ()I
              //   955: iadd
              //   956: invokestatic max : (II)I
              //   959: istore_3
              //   960: goto -> 970
              //   963: iload #5
              //   965: istore_3
              //   966: iload #6
              //   968: istore #4
              //   970: iload #4
              //   972: istore #7
              //   974: iload_3
              //   975: istore #5
              //   977: aload_0
              //   978: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   981: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   984: getfield offScreen : Z
              //   987: ifne -> 1126
              //   990: iload #4
              //   992: istore #5
              //   994: iload #4
              //   996: ifge -> 1002
              //   999: iconst_0
              //   1000: istore #5
              //   1002: iload #5
              //   1004: istore #4
              //   1006: aload_0
              //   1007: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1010: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1013: invokevirtual getWidth : ()I
              //   1016: iload #5
              //   1018: iadd
              //   1019: aload_0
              //   1020: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1023: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
              //   1026: invokevirtual getWidth : ()I
              //   1029: if_icmple -> 1055
              //   1032: aload_0
              //   1033: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1036: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
              //   1039: invokevirtual getWidth : ()I
              //   1042: aload_0
              //   1043: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1046: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1049: invokevirtual getWidth : ()I
              //   1052: isub
              //   1053: istore #4
              //   1055: iload_3
              //   1056: istore #6
              //   1058: iload_3
              //   1059: ifge -> 1065
              //   1062: iconst_0
              //   1063: istore #6
              //   1065: iload #4
              //   1067: istore #7
              //   1069: iload #6
              //   1071: istore #5
              //   1073: aload_0
              //   1074: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1077: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1080: invokevirtual getHeight : ()I
              //   1083: iload #6
              //   1085: iadd
              //   1086: aload_0
              //   1087: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1090: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
              //   1093: invokevirtual getHeight : ()I
              //   1096: if_icmple -> 1126
              //   1099: aload_0
              //   1100: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1103: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
              //   1106: invokevirtual getHeight : ()I
              //   1109: aload_0
              //   1110: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1113: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1116: invokevirtual getHeight : ()I
              //   1119: isub
              //   1120: istore #5
              //   1122: iload #4
              //   1124: istore #7
              //   1126: iload #7
              //   1128: ifeq -> 1144
              //   1131: aload_0
              //   1132: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1135: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1138: iload #7
              //   1140: i2f
              //   1141: invokevirtual setX : (F)V
              //   1144: iload #5
              //   1146: ifeq -> 1162
              //   1149: aload_0
              //   1150: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1153: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1156: iload #5
              //   1158: i2f
              //   1159: invokevirtual setY : (F)V
              //   1162: new com/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1
              //   1165: dup
              //   1166: aload_0
              //   1167: iload #8
              //   1169: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;I)V
              //   1172: astore_1
              //   1173: aload_1
              //   1174: new android/view/animation/DecelerateInterpolator
              //   1177: dup
              //   1178: fconst_2
              //   1179: invokespecial <init> : (F)V
              //   1182: invokevirtual setInterpolator : (Landroid/view/animation/Interpolator;)V
              //   1185: aload_1
              //   1186: lload #9
              //   1188: invokevirtual setDuration : (J)V
              //   1191: aload_0
              //   1192: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1195: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1198: aload_1
              //   1199: invokevirtual startAnimation : (Landroid/view/animation/Animation;)V
              //   1202: aload_0
              //   1203: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1206: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1209: iconst_0
              //   1210: invokevirtual setVisibility : (I)V
              //   1213: aload_0
              //   1214: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1217: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1220: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
              //   1223: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
              //   1226: ifnull -> 1687
              //   1229: aload_0
              //   1230: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1233: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1236: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
              //   1239: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
              //   1242: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
              //   1245: ifnull -> 1687
              //   1248: aload_0
              //   1249: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1252: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1255: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
              //   1258: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
              //   1261: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
              //   1264: invokevirtual blurBackground : ()Z
              //   1267: ifeq -> 1687
              //   1270: aload_0
              //   1271: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1274: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1277: invokevirtual getResources : ()Landroid/content/res/Resources;
              //   1280: aload_0
              //   1281: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1284: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1287: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
              //   1290: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
              //   1293: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
              //   1296: aload_0
              //   1297: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1300: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1303: invokevirtual isLightTheme : ()Z
              //   1306: invokevirtual blurForwardColorRes : (Z)I
              //   1309: invokevirtual getColor : (I)I
              //   1312: istore_3
              //   1313: aload_0
              //   1314: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1317: new com/kongzue/dialogx/util/views/BlurView
              //   1320: dup
              //   1321: aload_0
              //   1322: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1325: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1328: invokevirtual getContext : ()Landroid/content/Context;
              //   1331: aconst_null
              //   1332: invokespecial <init> : (Landroid/content/Context;Landroid/util/AttributeSet;)V
              //   1335: invokestatic access$2202 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;Lcom/kongzue/dialogx/util/views/BlurView;)Lcom/kongzue/dialogx/util/views/BlurView;
              //   1338: pop
              //   1339: new android/widget/RelativeLayout$LayoutParams
              //   1342: dup
              //   1343: aload_0
              //   1344: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1347: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1350: invokevirtual getWidth : ()I
              //   1353: iload #8
              //   1355: invokespecial <init> : (II)V
              //   1358: astore_1
              //   1359: aload_0
              //   1360: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1363: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
              //   1366: astore_2
              //   1367: aload_0
              //   1368: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1371: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1374: invokestatic access$2300 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)I
              //   1377: iconst_m1
              //   1378: if_icmpne -> 1384
              //   1381: goto -> 1395
              //   1384: aload_0
              //   1385: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1388: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1391: invokestatic access$2400 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)I
              //   1394: istore_3
              //   1395: aload_2
              //   1396: iload_3
              //   1397: invokevirtual setOverlayColor : (I)V
              //   1400: aload_0
              //   1401: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1404: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
              //   1407: ldc_w 'blurView'
              //   1410: invokevirtual setTag : (Ljava/lang/Object;)V
              //   1413: aload_0
              //   1414: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1417: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
              //   1420: aload_0
              //   1421: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1424: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1427: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
              //   1430: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
              //   1433: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
              //   1436: invokevirtual blurBackgroundRoundRadiusPx : ()I
              //   1439: i2f
              //   1440: invokevirtual setRadiusPx : (F)V
              //   1443: aload_0
              //   1444: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1447: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1450: aload_0
              //   1451: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1454: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
              //   1457: iconst_0
              //   1458: aload_1
              //   1459: invokevirtual addView : (Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
              //   1462: goto -> 1687
              //   1465: aload_0
              //   1466: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1469: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1472: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
              //   1475: checkcast android/widget/RelativeLayout$LayoutParams
              //   1478: astore_1
              //   1479: aload_1
              //   1480: bipush #13
              //   1482: invokevirtual addRule : (I)V
              //   1485: aload_0
              //   1486: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1489: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1492: invokevirtual getWidth : ()I
              //   1495: iconst_m1
              //   1496: if_icmpne -> 1502
              //   1499: goto -> 1513
              //   1502: aload_0
              //   1503: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1506: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1509: invokevirtual getWidth : ()I
              //   1512: istore_3
              //   1513: aload_1
              //   1514: iload_3
              //   1515: putfield width : I
              //   1518: aload_1
              //   1519: aload_0
              //   1520: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1523: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1526: ldc_w 50.0
              //   1529: invokevirtual dip2px : (F)I
              //   1532: putfield leftMargin : I
              //   1535: aload_1
              //   1536: aload_0
              //   1537: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1540: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1543: ldc_w 50.0
              //   1546: invokevirtual dip2px : (F)I
              //   1549: putfield rightMargin : I
              //   1552: aload_0
              //   1553: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1556: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1559: aload_1
              //   1560: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
              //   1563: aload_0
              //   1564: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1567: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1570: fconst_0
              //   1571: invokevirtual setAlpha : (F)V
              //   1574: aload_0
              //   1575: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1578: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1581: aload_0
              //   1582: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1585: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
              //   1588: ldc_w 20.0
              //   1591: invokevirtual dip2px : (F)I
              //   1594: i2f
              //   1595: invokevirtual setElevation : (F)V
              //   1598: aload_0
              //   1599: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1602: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1605: iconst_0
              //   1606: invokevirtual setVisibility : (I)V
              //   1609: aload_0
              //   1610: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1613: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1616: invokevirtual animate : ()Landroid/view/ViewPropertyAnimator;
              //   1619: fconst_1
              //   1620: invokevirtual alpha : (F)Landroid/view/ViewPropertyAnimator;
              //   1623: lload #9
              //   1625: invokevirtual setDuration : (J)Landroid/view/ViewPropertyAnimator;
              //   1628: pop
              //   1629: aload_0
              //   1630: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
              //   1633: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
              //   1636: new com/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2
              //   1639: dup
              //   1640: aload_0
              //   1641: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;)V
              //   1644: invokevirtual post : (Ljava/lang/Runnable;)Z
              //   1647: pop
              //   1648: iconst_2
              //   1649: newarray float
              //   1651: dup
              //   1652: iconst_0
              //   1653: fconst_0
              //   1654: fastore
              //   1655: dup
              //   1656: iconst_1
              //   1657: fconst_1
              //   1658: fastore
              //   1659: invokestatic ofFloat : ([F)Landroid/animation/ValueAnimator;
              //   1662: astore_1
              //   1663: aload_1
              //   1664: lload #9
              //   1666: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
              //   1669: pop
              //   1670: aload_1
              //   1671: new com/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$3
              //   1674: dup
              //   1675: aload_0
              //   1676: aload_2
              //   1677: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
              //   1680: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
              //   1683: aload_1
              //   1684: invokevirtual start : ()V
              //   1687: return
            }
          }; 
      return PopMenu.this.dialogXAnimImpl;
    }
    
    public void init() {
      int i;
      boolean bool;
      PopMenu.access$202(PopMenu.this, false);
      if (PopMenu.this.menuListAdapter == null)
        PopMenu.this.menuListAdapter = new PopMenuArrayAdapter(PopMenu.this.me, (Context)BaseDialog.getTopActivity(), PopMenu.this.menuList); 
      this.boxRoot.setParentDialog(PopMenu.this.me);
      this.boxRoot.setOnLifecycleCallBack(new DialogXBaseRelativeLayout.OnLifecycleCallBack() {
            final PopMenu.DialogImpl this$1;
            
            public void onDismiss() {
              PopMenu.access$702(PopMenu.this, false);
              PopMenu.this.getDialogLifecycleCallback().onDismiss(PopMenu.this.me);
              PopMenu.this.menuListAdapter = null;
              PopMenu.this.dialogImpl = null;
              PopMenu.this.baseView = null;
              PopMenu.this.dialogLifecycleCallback = null;
              PopMenu.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
              System.gc();
            }
            
            public void onShow() {
              PopMenu.access$302(PopMenu.this, true);
              PopMenu.access$402(PopMenu.this, false);
              PopMenu.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
              PopMenu.this.onDialogShow();
              PopMenu.this.getDialogLifecycleCallback().onShow(PopMenu.this.me);
              PopMenu.this.refreshUI();
            }
          });
      this.boxRoot.setOnBackPressedListener(new DialogXBaseRelativeLayout.PrivateBackPressedListener() {
            final PopMenu.DialogImpl this$1;
            
            public boolean onBackPressed() {
              if (PopMenu.this.onBackPressedListener != null) {
                if (PopMenu.this.onBackPressedListener.onBackPressed(PopMenu.this.me))
                  PopMenu.this.dismiss(); 
              } else if (PopMenu.this.isCancelable()) {
                PopMenu.this.dismiss();
              } 
              return true;
            }
          });
      PopMenuListView popMenuListView = this.listMenu;
      if (BaseDialog.getRootFrameLayout() == null) {
        i = PopMenu.this.dip2px(500.0F);
      } else {
        i = BaseDialog.getRootFrameLayout().getMeasuredHeight() - PopMenu.this.dip2px(150.0F);
      } 
      popMenuListView.setMaxHeight(i);
      this.boxBody.setVisibility(4);
      this.boxBody.post(new Runnable() {
            final PopMenu.DialogImpl this$1;
            
            public void run() {
              PopMenu.DialogImpl.this.getDialogXAnimImpl().doShowAnim(PopMenu.this.me, new ObjectRunnable<Float>() {
                    final PopMenu.DialogImpl.null this$2;
                    
                    public void run(Float param3Float) {
                      PopMenu.DialogImpl.this.boxRoot.setBkgAlpha(param3Float.floatValue());
                    }
                  });
              PopMenu.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
            }
          });
      if (PopMenu.this.style.popMenuSettings() != null) {
        i = PopMenu.this.style.popMenuSettings().overrideMenuDividerDrawableRes(PopMenu.this.isLightTheme());
        bool = PopMenu.this.style.popMenuSettings().overrideMenuDividerHeight(PopMenu.this.isLightTheme());
      } else {
        i = 0;
        bool = false;
      } 
      int j = i;
      if (i == 0)
        if (PopMenu.this.isLightTheme()) {
          j = R.drawable.rect_dialogx_material_menu_split_divider;
        } else {
          j = R.drawable.rect_dialogx_material_menu_split_divider_night;
        }  
      this.listMenu.setOverScrollMode(2);
      this.listMenu.setVerticalScrollBarEnabled(false);
      this.listMenu.setDivider(PopMenu.this.getResources().getDrawable(j));
      this.listMenu.setDividerHeight(bool);
      this.listMenu.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            final PopMenu.DialogImpl this$1;
            
            public void onItemClick(AdapterView<?> param2AdapterView, View param2View, int param2Int, long param2Long) {
              if (!PopMenu.this.closing && !PopMenu.this.getOnMenuItemClickListener().onClick(PopMenu.this.me, PopMenu.this.menuList.get(param2Int), param2Int))
                PopMenu.this.dismiss(); 
            }
          });
      PopMenu.this.onDialogInit();
    }
    
    public void refreshView() {
      if (this.boxRoot != null && BaseDialog.getTopActivity() != null) {
        if (this.listMenu.getAdapter() == null) {
          this.listMenu.setAdapter((ListAdapter)PopMenu.this.menuListAdapter);
        } else if (PopMenu.this.menuListAdapter.getMenuList() != PopMenu.this.menuList) {
          PopMenu.this.menuListAdapter = new PopMenuArrayAdapter(PopMenu.this.me, (Context)BaseDialog.getTopActivity(), PopMenu.this.menuList);
          this.listMenu.setAdapter((ListAdapter)PopMenu.this.menuListAdapter);
        } else {
          PopMenu.this.menuListAdapter.notifyDataSetChanged();
        } 
        if (PopMenu.this.bkgInterceptTouch) {
          if (PopMenu.this.isCancelable()) {
            this.boxRoot.setOnClickListener(new View.OnClickListener() {
                  final PopMenu.DialogImpl this$1;
                  
                  public void onClick(View param2View) {
                    if (PopMenu.this.onBackgroundMaskClickListener == null || !PopMenu.this.onBackgroundMaskClickListener.onClick(PopMenu.this.me, param2View))
                      PopMenu.DialogImpl.this.doDismiss(param2View); 
                  }
                });
          } else {
            this.boxRoot.setOnClickListener(null);
          } 
        } else {
          this.boxRoot.setClickable(false);
        } 
        if (PopMenu.this.backgroundRadius > -1.0F) {
          GradientDrawable gradientDrawable = (GradientDrawable)this.boxBody.getBackground();
          if (gradientDrawable != null)
            gradientDrawable.setCornerRadius(PopMenu.this.backgroundRadius); 
          this.boxBody.setOutlineProvider(new ViewOutlineProvider() {
                final PopMenu.DialogImpl this$1;
                
                public void getOutline(View param2View, Outline param2Outline) {
                  param2Outline.setRoundRect(0, 0, param2View.getWidth(), param2View.getHeight(), PopMenu.this.backgroundRadius);
                }
              });
          this.boxBody.setClipToOutline(true);
        } 
        if (PopMenu.this.onBindView != null && PopMenu.this.onBindView.getCustomView() != null) {
          PopMenu.this.onBindView.bindParent((ViewGroup)this.boxCustom, PopMenu.this.me);
          this.boxCustom.setVisibility(0);
        } else {
          this.boxCustom.setVisibility(8);
        } 
        if (PopMenu.this.width != -1) {
          this.boxBody.setMaxWidth(PopMenu.this.width);
          this.boxBody.setMinimumWidth(PopMenu.this.width);
        } 
        if (PopMenu.this.height != -1) {
          this.boxBody.setMaxHeight(PopMenu.this.height);
          this.boxBody.setMinimumHeight(PopMenu.this.height);
        } 
        PopMenu.this.onDialogRefreshUI();
      } 
    }
  }
  
  class null extends DialogXBaseRelativeLayout.OnLifecycleCallBack {
    final PopMenu.DialogImpl this$1;
    
    public void onDismiss() {
      PopMenu.access$702(PopMenu.this, false);
      PopMenu.this.getDialogLifecycleCallback().onDismiss(PopMenu.this.me);
      PopMenu.this.menuListAdapter = null;
      PopMenu.this.dialogImpl = null;
      PopMenu.this.baseView = null;
      PopMenu.this.dialogLifecycleCallback = null;
      PopMenu.this.lifecycle.setCurrentState(Lifecycle.State.DESTROYED);
      System.gc();
    }
    
    public void onShow() {
      PopMenu.access$302(PopMenu.this, true);
      PopMenu.access$402(PopMenu.this, false);
      PopMenu.this.lifecycle.setCurrentState(Lifecycle.State.CREATED);
      PopMenu.this.onDialogShow();
      PopMenu.this.getDialogLifecycleCallback().onShow(PopMenu.this.me);
      PopMenu.this.refreshUI();
    }
  }
  
  class null implements DialogXBaseRelativeLayout.PrivateBackPressedListener {
    final PopMenu.DialogImpl this$1;
    
    public boolean onBackPressed() {
      if (PopMenu.this.onBackPressedListener != null) {
        if (PopMenu.this.onBackPressedListener.onBackPressed(PopMenu.this.me))
          PopMenu.this.dismiss(); 
      } else if (PopMenu.this.isCancelable()) {
        PopMenu.this.dismiss();
      } 
      return true;
    }
  }
  
  class null implements Runnable {
    final PopMenu.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doShowAnim(PopMenu.this.me, new ObjectRunnable<Float>() {
            final PopMenu.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              this.this$2.this$1.boxRoot.setBkgAlpha(param3Float.floatValue());
            }
          });
      PopMenu.this.lifecycle.setCurrentState(Lifecycle.State.RESUMED);
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final PopMenu.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      this.this$2.this$1.boxRoot.setBkgAlpha(param1Float.floatValue());
    }
  }
  
  class null implements AdapterView.OnItemClickListener {
    final PopMenu.DialogImpl this$1;
    
    public void onItemClick(AdapterView<?> param1AdapterView, View param1View, int param1Int, long param1Long) {
      if (!PopMenu.this.closing && !PopMenu.this.getOnMenuItemClickListener().onClick(PopMenu.this.me, PopMenu.this.menuList.get(param1Int), param1Int))
        PopMenu.this.dismiss(); 
    }
  }
  
  class null implements View.OnClickListener {
    final PopMenu.DialogImpl this$1;
    
    public void onClick(View param1View) {
      if (PopMenu.this.onBackgroundMaskClickListener == null || !PopMenu.this.onBackgroundMaskClickListener.onClick(PopMenu.this.me, param1View))
        this.this$1.doDismiss(param1View); 
    }
  }
  
  class null extends ViewOutlineProvider {
    final PopMenu.DialogImpl this$1;
    
    public void getOutline(View param1View, Outline param1Outline) {
      param1Outline.setRoundRect(0, 0, param1View.getWidth(), param1View.getHeight(), PopMenu.this.backgroundRadius);
    }
  }
  
  class null implements Runnable {
    final PopMenu.DialogImpl this$1;
    
    public void run() {
      this.this$1.getDialogXAnimImpl().doExitAnim(PopMenu.this.me, new ObjectRunnable<Float>() {
            final PopMenu.DialogImpl.null this$2;
            
            public void run(Float param3Float) {
              if (this.this$2.this$1.boxRoot != null && PopMenu.this.baseView == null)
                this.this$2.this$1.boxRoot.setBkgAlpha(param3Float.floatValue()); 
              if (param3Float.floatValue() == 0.0F)
                PopMenu.dismiss(PopMenu.this.dialogView); 
            }
          });
    }
  }
  
  class null implements ObjectRunnable<Float> {
    final PopMenu.DialogImpl.null this$2;
    
    public void run(Float param1Float) {
      if (this.this$2.this$1.boxRoot != null && PopMenu.this.baseView == null)
        this.this$2.this$1.boxRoot.setBkgAlpha(param1Float.floatValue()); 
      if (param1Float.floatValue() == 0.0F)
        PopMenu.dismiss(PopMenu.this.dialogView); 
    }
  }
  
  class null extends DialogXAnimInterface<PopMenu> {
    int selectMenuIndex = -1;
    
    final PopMenu.DialogImpl this$1;
    
    public void doExitAnim(PopMenu param1PopMenu, final ObjectRunnable<Float> animProgress) {
      Activity activity;
      long l;
      if (PopMenu.overrideExitDuration != -1L)
        PopMenu.access$2702(PopMenu.this, PopMenu.overrideExitDuration); 
      if (BaseDialog.getTopActivity() == null) {
        Context context = this.this$1.boxRoot.getContext();
      } else {
        activity = BaseDialog.getTopActivity();
      } 
      Animation animation = AnimationUtils.loadAnimation((Context)activity, R.anim.anim_dialogx_default_exit);
      if (PopMenu.this.exitAnimDuration != -1L)
        animation.setDuration(PopMenu.this.exitAnimDuration); 
      this.this$1.boxBody.startAnimation(animation);
      ViewPropertyAnimator viewPropertyAnimator = this.this$1.boxRoot.animate().alpha(0.0F).setInterpolator((TimeInterpolator)new AccelerateInterpolator());
      if (PopMenu.this.exitAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopMenu.this.exitAnimDuration;
      } 
      viewPropertyAnimator.setDuration(l);
      ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 1.0F, 0.0F });
      if (PopMenu.this.exitAnimDuration == -1L) {
        l = animation.getDuration();
      } else {
        l = PopMenu.this.exitAnimDuration;
      } 
      valueAnimator.setDuration(l);
      valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final PopMenu.DialogImpl.null this$2;
            
            final ObjectRunnable val$animProgress;
            
            public void onAnimationUpdate(ValueAnimator param3ValueAnimator) {
              animProgress.run(param3ValueAnimator.getAnimatedValue());
            }
          });
      valueAnimator.start();
    }
    
    public void doShowAnim(PopMenu param1PopMenu, ObjectRunnable<Float> param1ObjectRunnable) {
      // Byte code:
      //   0: aload_0
      //   1: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   4: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   7: invokestatic access$1800 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)J
      //   10: ldc2_w -1
      //   13: lcmp
      //   14: ifeq -> 32
      //   17: aload_0
      //   18: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   21: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   24: invokestatic access$1900 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)J
      //   27: lstore #9
      //   29: goto -> 55
      //   32: getstatic com/kongzue/dialogx/dialogs/PopMenu.overrideEnterDuration : J
      //   35: ldc2_w -1
      //   38: lcmp
      //   39: ifne -> 50
      //   42: ldc2_w 150
      //   45: lstore #9
      //   47: goto -> 55
      //   50: getstatic com/kongzue/dialogx/dialogs/PopMenu.overrideEnterDuration : J
      //   53: lstore #9
      //   55: aload_0
      //   56: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   59: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   62: getfield baseView : Landroid/view/View;
      //   65: astore_1
      //   66: iconst_m1
      //   67: istore_3
      //   68: aload_1
      //   69: ifnull -> 1465
      //   72: aload_0
      //   73: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   76: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   79: invokestatic access$2000 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)I
      //   82: istore #8
      //   84: aload_0
      //   85: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   88: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   91: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   94: iconst_1
      //   95: putfield height : I
      //   98: aload_0
      //   99: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   102: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   105: getfield overlayBaseView : Z
      //   108: ifeq -> 355
      //   111: aload_0
      //   112: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   115: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
      //   118: invokevirtual isCanScroll : ()Z
      //   121: ifne -> 355
      //   124: aload_0
      //   125: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   128: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   131: getfield baseView : Landroid/view/View;
      //   134: instanceof android/widget/TextView
      //   137: ifeq -> 229
      //   140: aload_0
      //   141: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   144: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   147: getfield baseView : Landroid/view/View;
      //   150: checkcast android/widget/TextView
      //   153: invokevirtual getText : ()Ljava/lang/CharSequence;
      //   156: invokevirtual toString : ()Ljava/lang/String;
      //   159: astore_2
      //   160: aload_0
      //   161: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   164: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   167: getfield menuList : Ljava/util/List;
      //   170: invokeinterface iterator : ()Ljava/util/Iterator;
      //   175: astore_1
      //   176: aload_1
      //   177: invokeinterface hasNext : ()Z
      //   182: ifeq -> 229
      //   185: aload_1
      //   186: invokeinterface next : ()Ljava/lang/Object;
      //   191: checkcast java/lang/CharSequence
      //   194: astore #11
      //   196: aload #11
      //   198: invokevirtual toString : ()Ljava/lang/String;
      //   201: aload_2
      //   202: invokestatic equals : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
      //   205: ifeq -> 176
      //   208: aload_0
      //   209: aload_0
      //   210: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   213: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   216: getfield menuList : Ljava/util/List;
      //   219: aload #11
      //   221: invokeinterface indexOf : (Ljava/lang/Object;)I
      //   226: putfield selectMenuIndex : I
      //   229: aload_0
      //   230: getfield selectMenuIndex : I
      //   233: iconst_m1
      //   234: if_icmpeq -> 355
      //   237: iconst_2
      //   238: newarray int
      //   240: astore_1
      //   241: aload_0
      //   242: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   245: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
      //   248: aload_0
      //   249: getfield selectMenuIndex : I
      //   252: invokevirtual getChildAt : (I)Landroid/view/View;
      //   255: ifnull -> 355
      //   258: aload_0
      //   259: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   262: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
      //   265: aload_0
      //   266: getfield selectMenuIndex : I
      //   269: invokevirtual getChildAt : (I)Landroid/view/View;
      //   272: invokevirtual getMeasuredHeight : ()I
      //   275: istore_3
      //   276: aload_0
      //   277: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   280: invokestatic access$2100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
      //   283: aload_0
      //   284: getfield selectMenuIndex : I
      //   287: invokevirtual getChildAt : (I)Landroid/view/View;
      //   290: aload_1
      //   291: invokevirtual getLocationOnScreen : ([I)V
      //   294: aload_0
      //   295: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   298: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   301: aload_0
      //   302: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   305: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   308: getfield baseViewLoc : [I
      //   311: iconst_1
      //   312: iaload
      //   313: i2f
      //   314: aload_0
      //   315: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   318: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   321: getfield baseView : Landroid/view/View;
      //   324: invokevirtual getMeasuredHeight : ()I
      //   327: i2f
      //   328: fconst_2
      //   329: fdiv
      //   330: fadd
      //   331: aload_1
      //   332: iconst_1
      //   333: iaload
      //   334: i2f
      //   335: aload_0
      //   336: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   339: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   342: invokevirtual getY : ()F
      //   345: fsub
      //   346: fsub
      //   347: iload_3
      //   348: i2f
      //   349: fconst_2
      //   350: fdiv
      //   351: fsub
      //   352: invokevirtual setY : (F)V
      //   355: aload_0
      //   356: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   359: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   362: getfield baseViewLoc : [I
      //   365: iconst_0
      //   366: iaload
      //   367: istore #6
      //   369: aload_0
      //   370: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   373: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   376: getfield baseViewLoc : [I
      //   379: iconst_1
      //   380: iaload
      //   381: istore #7
      //   383: aload_0
      //   384: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   387: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   390: getfield alignGravity : I
      //   393: iconst_m1
      //   394: if_icmpeq -> 1162
      //   397: aload_0
      //   398: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   401: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   404: bipush #16
      //   406: invokevirtual isAlignGravity : (I)Z
      //   409: ifeq -> 452
      //   412: iconst_0
      //   413: aload_0
      //   414: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   417: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   420: getfield baseView : Landroid/view/View;
      //   423: invokevirtual getMeasuredHeight : ()I
      //   426: iconst_2
      //   427: idiv
      //   428: iload #7
      //   430: iadd
      //   431: aload_0
      //   432: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   435: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   438: invokevirtual getHeight : ()I
      //   441: iconst_2
      //   442: idiv
      //   443: isub
      //   444: invokestatic max : (II)I
      //   447: istore #4
      //   449: goto -> 455
      //   452: iconst_0
      //   453: istore #4
      //   455: aload_0
      //   456: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   459: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   462: iconst_1
      //   463: invokevirtual isAlignGravity : (I)Z
      //   466: ifeq -> 528
      //   469: aload_0
      //   470: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   473: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   476: invokevirtual getWidth : ()I
      //   479: ifle -> 514
      //   482: aload_0
      //   483: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   486: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   489: getfield baseView : Landroid/view/View;
      //   492: invokevirtual getMeasuredWidth : ()I
      //   495: iconst_2
      //   496: idiv
      //   497: aload_0
      //   498: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   501: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   504: invokevirtual getWidth : ()I
      //   507: iconst_2
      //   508: idiv
      //   509: isub
      //   510: istore_3
      //   511: goto -> 516
      //   514: iconst_0
      //   515: istore_3
      //   516: iconst_0
      //   517: iload_3
      //   518: iload #6
      //   520: iadd
      //   521: invokestatic max : (II)I
      //   524: istore_3
      //   525: goto -> 530
      //   528: iconst_0
      //   529: istore_3
      //   530: aload_0
      //   531: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   534: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   537: bipush #17
      //   539: invokevirtual isAlignGravity : (I)Z
      //   542: ifeq -> 638
      //   545: aload_0
      //   546: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   549: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   552: invokevirtual getWidth : ()I
      //   555: ifle -> 590
      //   558: aload_0
      //   559: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   562: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   565: getfield baseView : Landroid/view/View;
      //   568: invokevirtual getMeasuredWidth : ()I
      //   571: iconst_2
      //   572: idiv
      //   573: aload_0
      //   574: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   577: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   580: invokevirtual getWidth : ()I
      //   583: iconst_2
      //   584: idiv
      //   585: isub
      //   586: istore_3
      //   587: goto -> 592
      //   590: iconst_0
      //   591: istore_3
      //   592: iconst_0
      //   593: iload_3
      //   594: iload #6
      //   596: iadd
      //   597: invokestatic max : (II)I
      //   600: istore_3
      //   601: iconst_0
      //   602: aload_0
      //   603: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   606: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   609: getfield baseView : Landroid/view/View;
      //   612: invokevirtual getMeasuredHeight : ()I
      //   615: iconst_2
      //   616: idiv
      //   617: iload #7
      //   619: iadd
      //   620: aload_0
      //   621: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   624: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   627: invokevirtual getHeight : ()I
      //   630: iconst_2
      //   631: idiv
      //   632: isub
      //   633: invokestatic max : (II)I
      //   636: istore #4
      //   638: aload_0
      //   639: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   642: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   645: getfield overlayBaseView : Z
      //   648: ifeq -> 811
      //   651: iload #4
      //   653: istore #5
      //   655: aload_0
      //   656: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   659: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   662: bipush #48
      //   664: invokevirtual isAlignGravity : (I)Z
      //   667: ifeq -> 703
      //   670: aload_0
      //   671: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   674: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   677: invokevirtual getHeight : ()I
      //   680: istore #4
      //   682: aload_0
      //   683: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   686: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   689: getfield baseView : Landroid/view/View;
      //   692: invokevirtual getHeight : ()I
      //   695: iload #7
      //   697: iload #4
      //   699: isub
      //   700: iadd
      //   701: istore #5
      //   703: aload_0
      //   704: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   707: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   710: iconst_3
      //   711: invokevirtual isAlignGravity : (I)Z
      //   714: ifeq -> 720
      //   717: iload #6
      //   719: istore_3
      //   720: iload_3
      //   721: istore #4
      //   723: aload_0
      //   724: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   727: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   730: iconst_5
      //   731: invokevirtual isAlignGravity : (I)Z
      //   734: ifeq -> 786
      //   737: aload_0
      //   738: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   741: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   744: invokevirtual getWidth : ()I
      //   747: ifle -> 778
      //   750: aload_0
      //   751: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   754: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   757: getfield baseView : Landroid/view/View;
      //   760: invokevirtual getMeasuredWidth : ()I
      //   763: aload_0
      //   764: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   767: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   770: getfield width : I
      //   773: isub
      //   774: istore_3
      //   775: goto -> 780
      //   778: iconst_0
      //   779: istore_3
      //   780: iload #6
      //   782: iload_3
      //   783: iadd
      //   784: istore #4
      //   786: iload #4
      //   788: istore #6
      //   790: aload_0
      //   791: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   794: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   797: bipush #80
      //   799: invokevirtual isAlignGravity : (I)Z
      //   802: ifeq -> 963
      //   805: iload #7
      //   807: istore_3
      //   808: goto -> 970
      //   811: iload #4
      //   813: istore #5
      //   815: aload_0
      //   816: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   819: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   822: bipush #48
      //   824: invokevirtual isAlignGravity : (I)Z
      //   827: ifeq -> 849
      //   830: iconst_0
      //   831: iload #7
      //   833: aload_0
      //   834: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   837: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   840: invokevirtual getHeight : ()I
      //   843: isub
      //   844: invokestatic max : (II)I
      //   847: istore #5
      //   849: aload_0
      //   850: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   853: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   856: iconst_3
      //   857: invokevirtual isAlignGravity : (I)Z
      //   860: ifeq -> 881
      //   863: iconst_0
      //   864: iload #6
      //   866: aload_0
      //   867: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   870: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   873: invokevirtual getWidth : ()I
      //   876: isub
      //   877: invokestatic max : (II)I
      //   880: istore_3
      //   881: iload_3
      //   882: istore #4
      //   884: aload_0
      //   885: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   888: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   891: iconst_5
      //   892: invokevirtual isAlignGravity : (I)Z
      //   895: ifeq -> 920
      //   898: iconst_0
      //   899: iload #6
      //   901: aload_0
      //   902: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   905: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   908: getfield baseView : Landroid/view/View;
      //   911: invokevirtual getWidth : ()I
      //   914: iadd
      //   915: invokestatic max : (II)I
      //   918: istore #4
      //   920: iload #4
      //   922: istore #6
      //   924: aload_0
      //   925: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   928: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   931: bipush #80
      //   933: invokevirtual isAlignGravity : (I)Z
      //   936: ifeq -> 963
      //   939: iconst_0
      //   940: iload #7
      //   942: aload_0
      //   943: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   946: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   949: getfield baseView : Landroid/view/View;
      //   952: invokevirtual getHeight : ()I
      //   955: iadd
      //   956: invokestatic max : (II)I
      //   959: istore_3
      //   960: goto -> 970
      //   963: iload #5
      //   965: istore_3
      //   966: iload #6
      //   968: istore #4
      //   970: iload #4
      //   972: istore #7
      //   974: iload_3
      //   975: istore #5
      //   977: aload_0
      //   978: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   981: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   984: getfield offScreen : Z
      //   987: ifne -> 1126
      //   990: iload #4
      //   992: istore #5
      //   994: iload #4
      //   996: ifge -> 1002
      //   999: iconst_0
      //   1000: istore #5
      //   1002: iload #5
      //   1004: istore #4
      //   1006: aload_0
      //   1007: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1010: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1013: invokevirtual getWidth : ()I
      //   1016: iload #5
      //   1018: iadd
      //   1019: aload_0
      //   1020: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1023: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   1026: invokevirtual getWidth : ()I
      //   1029: if_icmple -> 1055
      //   1032: aload_0
      //   1033: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1036: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   1039: invokevirtual getWidth : ()I
      //   1042: aload_0
      //   1043: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1046: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1049: invokevirtual getWidth : ()I
      //   1052: isub
      //   1053: istore #4
      //   1055: iload_3
      //   1056: istore #6
      //   1058: iload_3
      //   1059: ifge -> 1065
      //   1062: iconst_0
      //   1063: istore #6
      //   1065: iload #4
      //   1067: istore #7
      //   1069: iload #6
      //   1071: istore #5
      //   1073: aload_0
      //   1074: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1077: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1080: invokevirtual getHeight : ()I
      //   1083: iload #6
      //   1085: iadd
      //   1086: aload_0
      //   1087: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1090: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   1093: invokevirtual getHeight : ()I
      //   1096: if_icmple -> 1126
      //   1099: aload_0
      //   1100: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1103: invokestatic access$000 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
      //   1106: invokevirtual getHeight : ()I
      //   1109: aload_0
      //   1110: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1113: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1116: invokevirtual getHeight : ()I
      //   1119: isub
      //   1120: istore #5
      //   1122: iload #4
      //   1124: istore #7
      //   1126: iload #7
      //   1128: ifeq -> 1144
      //   1131: aload_0
      //   1132: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1135: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1138: iload #7
      //   1140: i2f
      //   1141: invokevirtual setX : (F)V
      //   1144: iload #5
      //   1146: ifeq -> 1162
      //   1149: aload_0
      //   1150: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1153: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1156: iload #5
      //   1158: i2f
      //   1159: invokevirtual setY : (F)V
      //   1162: new com/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1
      //   1165: dup
      //   1166: aload_0
      //   1167: iload #8
      //   1169: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;I)V
      //   1172: astore_1
      //   1173: aload_1
      //   1174: new android/view/animation/DecelerateInterpolator
      //   1177: dup
      //   1178: fconst_2
      //   1179: invokespecial <init> : (F)V
      //   1182: invokevirtual setInterpolator : (Landroid/view/animation/Interpolator;)V
      //   1185: aload_1
      //   1186: lload #9
      //   1188: invokevirtual setDuration : (J)V
      //   1191: aload_0
      //   1192: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1195: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1198: aload_1
      //   1199: invokevirtual startAnimation : (Landroid/view/animation/Animation;)V
      //   1202: aload_0
      //   1203: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1206: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1209: iconst_0
      //   1210: invokevirtual setVisibility : (I)V
      //   1213: aload_0
      //   1214: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1217: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1220: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
      //   1223: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
      //   1226: ifnull -> 1687
      //   1229: aload_0
      //   1230: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1233: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1236: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
      //   1239: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
      //   1242: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
      //   1245: ifnull -> 1687
      //   1248: aload_0
      //   1249: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1252: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1255: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
      //   1258: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
      //   1261: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
      //   1264: invokevirtual blurBackground : ()Z
      //   1267: ifeq -> 1687
      //   1270: aload_0
      //   1271: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1274: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1277: invokevirtual getResources : ()Landroid/content/res/Resources;
      //   1280: aload_0
      //   1281: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1284: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1287: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
      //   1290: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
      //   1293: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
      //   1296: aload_0
      //   1297: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1300: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1303: invokevirtual isLightTheme : ()Z
      //   1306: invokevirtual blurForwardColorRes : (Z)I
      //   1309: invokevirtual getColor : (I)I
      //   1312: istore_3
      //   1313: aload_0
      //   1314: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1317: new com/kongzue/dialogx/util/views/BlurView
      //   1320: dup
      //   1321: aload_0
      //   1322: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1325: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1328: invokevirtual getContext : ()Landroid/content/Context;
      //   1331: aconst_null
      //   1332: invokespecial <init> : (Landroid/content/Context;Landroid/util/AttributeSet;)V
      //   1335: invokestatic access$2202 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;Lcom/kongzue/dialogx/util/views/BlurView;)Lcom/kongzue/dialogx/util/views/BlurView;
      //   1338: pop
      //   1339: new android/widget/RelativeLayout$LayoutParams
      //   1342: dup
      //   1343: aload_0
      //   1344: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1347: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1350: invokevirtual getWidth : ()I
      //   1353: iload #8
      //   1355: invokespecial <init> : (II)V
      //   1358: astore_1
      //   1359: aload_0
      //   1360: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1363: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
      //   1366: astore_2
      //   1367: aload_0
      //   1368: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1371: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1374: invokestatic access$2300 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)I
      //   1377: iconst_m1
      //   1378: if_icmpne -> 1384
      //   1381: goto -> 1395
      //   1384: aload_0
      //   1385: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1388: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1391: invokestatic access$2400 : (Lcom/kongzue/dialogx/dialogs/PopMenu;)I
      //   1394: istore_3
      //   1395: aload_2
      //   1396: iload_3
      //   1397: invokevirtual setOverlayColor : (I)V
      //   1400: aload_0
      //   1401: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1404: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
      //   1407: ldc_w 'blurView'
      //   1410: invokevirtual setTag : (Ljava/lang/Object;)V
      //   1413: aload_0
      //   1414: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1417: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
      //   1420: aload_0
      //   1421: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1424: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1427: invokevirtual getStyle : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
      //   1430: invokevirtual popMenuSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
      //   1433: invokevirtual blurBackgroundSettings : ()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
      //   1436: invokevirtual blurBackgroundRoundRadiusPx : ()I
      //   1439: i2f
      //   1440: invokevirtual setRadiusPx : (F)V
      //   1443: aload_0
      //   1444: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1447: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1450: aload_0
      //   1451: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1454: invokestatic access$2200 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
      //   1457: iconst_0
      //   1458: aload_1
      //   1459: invokevirtual addView : (Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
      //   1462: goto -> 1687
      //   1465: aload_0
      //   1466: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1469: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1472: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   1475: checkcast android/widget/RelativeLayout$LayoutParams
      //   1478: astore_1
      //   1479: aload_1
      //   1480: bipush #13
      //   1482: invokevirtual addRule : (I)V
      //   1485: aload_0
      //   1486: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1489: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1492: invokevirtual getWidth : ()I
      //   1495: iconst_m1
      //   1496: if_icmpne -> 1502
      //   1499: goto -> 1513
      //   1502: aload_0
      //   1503: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1506: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1509: invokevirtual getWidth : ()I
      //   1512: istore_3
      //   1513: aload_1
      //   1514: iload_3
      //   1515: putfield width : I
      //   1518: aload_1
      //   1519: aload_0
      //   1520: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1523: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1526: ldc_w 50.0
      //   1529: invokevirtual dip2px : (F)I
      //   1532: putfield leftMargin : I
      //   1535: aload_1
      //   1536: aload_0
      //   1537: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1540: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1543: ldc_w 50.0
      //   1546: invokevirtual dip2px : (F)I
      //   1549: putfield rightMargin : I
      //   1552: aload_0
      //   1553: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1556: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1559: aload_1
      //   1560: invokevirtual setLayoutParams : (Landroid/view/ViewGroup$LayoutParams;)V
      //   1563: aload_0
      //   1564: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1567: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1570: fconst_0
      //   1571: invokevirtual setAlpha : (F)V
      //   1574: aload_0
      //   1575: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1578: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1581: aload_0
      //   1582: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1585: getfield this$0 : Lcom/kongzue/dialogx/dialogs/PopMenu;
      //   1588: ldc_w 20.0
      //   1591: invokevirtual dip2px : (F)I
      //   1594: i2f
      //   1595: invokevirtual setElevation : (F)V
      //   1598: aload_0
      //   1599: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1602: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1605: iconst_0
      //   1606: invokevirtual setVisibility : (I)V
      //   1609: aload_0
      //   1610: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1613: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1616: invokevirtual animate : ()Landroid/view/ViewPropertyAnimator;
      //   1619: fconst_1
      //   1620: invokevirtual alpha : (F)Landroid/view/ViewPropertyAnimator;
      //   1623: lload #9
      //   1625: invokevirtual setDuration : (J)Landroid/view/ViewPropertyAnimator;
      //   1628: pop
      //   1629: aload_0
      //   1630: getfield this$1 : Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
      //   1633: invokestatic access$100 : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
      //   1636: new com/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2
      //   1639: dup
      //   1640: aload_0
      //   1641: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;)V
      //   1644: invokevirtual post : (Ljava/lang/Runnable;)Z
      //   1647: pop
      //   1648: iconst_2
      //   1649: newarray float
      //   1651: dup
      //   1652: iconst_0
      //   1653: fconst_0
      //   1654: fastore
      //   1655: dup
      //   1656: iconst_1
      //   1657: fconst_1
      //   1658: fastore
      //   1659: invokestatic ofFloat : ([F)Landroid/animation/ValueAnimator;
      //   1662: astore_1
      //   1663: aload_1
      //   1664: lload #9
      //   1666: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
      //   1669: pop
      //   1670: aload_1
      //   1671: new com/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$3
      //   1674: dup
      //   1675: aload_0
      //   1676: aload_2
      //   1677: invokespecial <init> : (Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
      //   1680: invokevirtual addUpdateListener : (Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
      //   1683: aload_1
      //   1684: invokevirtual start : ()V
      //   1687: return
    }
  }
  
  class null extends Animation {
    final PopMenu.DialogImpl.null this$2;
    
    final int val$targetHeight;
    
    protected void applyTransformation(float param1Float, Transformation param1Transformation) {
      int i;
      int j;
      if (param1Float == 1.0F) {
        i = -2;
      } else {
        i = (int)(targetHeight * param1Float);
      } 
      (this.this$2.this$1.boxBody.getLayoutParams()).height = i;
      ViewGroup.LayoutParams layoutParams = this.this$2.this$1.boxBody.getLayoutParams();
      if (PopMenu.this.getWidth() == -1) {
        j = PopMenu.this.baseView.getWidth();
      } else {
        j = PopMenu.this.getWidth();
      } 
      layoutParams.width = j;
      float f = this.this$2.this$1.boxBody.getY();
      param1Float = i;
      if (f + param1Float > this.this$2.this$1.boxRoot.getSafeHeight())
        this.this$2.this$1.boxBody.setY(this.this$2.this$1.boxRoot.getSafeHeight() - param1Float); 
      if (!PopMenu.this.offScreen) {
        f = this.this$2.this$1.boxBody.getX();
        float f1 = this.this$2.this$1.boxBody.getY();
        param1Float = f;
        if (f < 0.0F)
          param1Float = 0.0F; 
        f = param1Float;
        if (this.this$2.this$1.boxBody.getWidth() + param1Float > this.this$2.this$1.boxRoot.getWidth())
          f = (this.this$2.this$1.boxRoot.getWidth() - this.this$2.this$1.boxBody.getWidth()); 
        param1Float = f1;
        if (f1 < 0.0F)
          param1Float = 0.0F; 
        f1 = param1Float;
        if (this.this$2.this$1.boxBody.getHeight() + param1Float > this.this$2.this$1.boxRoot.getHeight())
          f1 = (this.this$2.this$1.boxRoot.getHeight() - this.this$2.this$1.boxBody.getHeight()); 
        this.this$2.this$1.boxBody.setX(f);
        this.this$2.this$1.boxBody.setY(f1);
      } 
      this.this$2.this$1.boxBody.requestLayout();
    }
    
    public boolean willChangeBounds() {
      return true;
    }
  }
  
  class null implements Runnable {
    final PopMenu.DialogImpl.null this$2;
    
    public void run() {
      if (PopMenu.this.getStyle().popMenuSettings() != null && PopMenu.this.getStyle().popMenuSettings().blurBackgroundSettings() != null && PopMenu.this.getStyle().popMenuSettings().blurBackgroundSettings().blurBackground()) {
        int i = PopMenu.this.getResources().getColor(PopMenu.this.getStyle().popMenuSettings().blurBackgroundSettings().blurForwardColorRes(PopMenu.this.isLightTheme()));
        PopMenu.DialogImpl.access$2202(this.this$2.this$1, new BlurView(this.this$2.this$1.boxBody.getContext(), null));
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.this$2.this$1.boxBody.getWidth(), this.this$2.this$1.boxBody.getHeight());
        BlurView blurView = this.this$2.this$1.blurView;
        if (PopMenu.this.backgroundColor != -1)
          i = PopMenu.this.backgroundColor; 
        blurView.setOverlayColor(i);
        this.this$2.this$1.blurView.setTag("blurView");
        this.this$2.this$1.blurView.setRadiusPx(PopMenu.this.getStyle().popMenuSettings().blurBackgroundSettings().blurBackgroundRoundRadiusPx());
        this.this$2.this$1.boxBody.addView((View)this.this$2.this$1.blurView, 0, (ViewGroup.LayoutParams)layoutParams);
      } 
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final PopMenu.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
  
  class null implements ValueAnimator.AnimatorUpdateListener {
    final PopMenu.DialogImpl.null this$2;
    
    final ObjectRunnable val$animProgress;
    
    public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
      animProgress.run(param1ValueAnimator.getAnimatedValue());
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\PopMenu.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */