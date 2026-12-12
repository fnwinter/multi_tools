package com.kongzue.dialogx.dialogs;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.DialogLifecycleCallback;
import com.kongzue.dialogx.interfaces.DialogXAnimInterface;
import com.kongzue.dialogx.interfaces.DialogXStyle;
import com.kongzue.dialogx.interfaces.OnBackPressedListener;
import com.kongzue.dialogx.interfaces.OnBackgroundMaskClickListener;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.kongzue.dialogx.interfaces.OnDialogButtonClickListener;

public class GuideDialog extends CustomDialog {
  protected int maskColor = -1;
  
  protected OnDialogButtonClickListener<GuideDialog> onStageLightPathClickListener;
  
  protected float stageLightFilletRadius;
  
  Paint stageLightPaint;
  
  View stageLightPathStub;
  
  protected STAGE_LIGHT_TYPE stageLightType = STAGE_LIGHT_TYPE.CIRCLE_OUTSIDE;
  
  protected Drawable tipImage;
  
  protected GuideDialog() {}
  
  public GuideDialog(int paramInt) {
    this();
    this.tipImage = getResources().getDrawable(paramInt);
  }
  
  public GuideDialog(int paramInt, CustomDialog.ALIGN paramALIGN) {
    this();
    this.tipImage = getResources().getDrawable(paramInt);
    this.align = paramALIGN;
  }
  
  public GuideDialog(Bitmap paramBitmap) {
    this();
    this.tipImage = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
  }
  
  public GuideDialog(Bitmap paramBitmap, CustomDialog.ALIGN paramALIGN) {
    this();
    this.tipImage = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
    this.align = paramALIGN;
  }
  
  public GuideDialog(Drawable paramDrawable) {
    this();
    this.tipImage = paramDrawable;
  }
  
  public GuideDialog(Drawable paramDrawable, CustomDialog.ALIGN paramALIGN) {
    this();
    this.tipImage = paramDrawable;
    this.align = paramALIGN;
  }
  
  public GuideDialog(View paramView, int paramInt) {
    this();
    this.baseView = paramView;
    this.tipImage = getResources().getDrawable(paramInt);
  }
  
  public GuideDialog(View paramView, int paramInt1, int paramInt2) {
    this();
    this.baseView = paramView;
    this.alignViewGravity = paramInt2;
    this.tipImage = getResources().getDrawable(paramInt1);
  }
  
  public GuideDialog(View paramView, Bitmap paramBitmap) {
    this();
    this.baseView = paramView;
    this.tipImage = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
  }
  
  public GuideDialog(View paramView, Bitmap paramBitmap, int paramInt) {
    this();
    this.baseView = paramView;
    this.alignViewGravity = paramInt;
    this.tipImage = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
  }
  
  public GuideDialog(View paramView, Drawable paramDrawable) {
    this();
    this.baseView = paramView;
    this.tipImage = paramDrawable;
  }
  
  public GuideDialog(View paramView, Drawable paramDrawable, int paramInt) {
    this();
    this.baseView = paramView;
    this.alignViewGravity = paramInt;
    this.tipImage = paramDrawable;
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE) {
    this();
    this.baseView = paramView;
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, int paramInt) {
    this();
    this.baseView = paramView;
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    this.tipImage = getResources().getDrawable(paramInt);
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, int paramInt1, int paramInt2) {
    this();
    this.baseView = paramView;
    this.tipImage = getResources().getDrawable(paramInt1);
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    this.alignViewGravity = paramInt2;
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Bitmap paramBitmap) {
    this();
    this.baseView = paramView;
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    this.tipImage = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Bitmap paramBitmap, int paramInt) {
    this();
    this.baseView = paramView;
    this.tipImage = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    this.alignViewGravity = paramInt;
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Drawable paramDrawable) {
    this();
    this.baseView = paramView;
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    this.tipImage = paramDrawable;
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Drawable paramDrawable, int paramInt) {
    this();
    this.baseView = paramView;
    this.tipImage = paramDrawable;
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    this.alignViewGravity = paramInt;
  }
  
  public GuideDialog(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, OnBindView<CustomDialog> paramOnBindView, int paramInt) {
    this();
    this.baseView = paramView;
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    this.onBindView = paramOnBindView;
    this.alignViewGravity = paramInt;
  }
  
  public GuideDialog(OnBindView<CustomDialog> paramOnBindView) {
    this();
    this.onBindView = paramOnBindView;
  }
  
  public GuideDialog(OnBindView<CustomDialog> paramOnBindView, CustomDialog.ALIGN paramALIGN) {
    this();
    this.onBindView = paramOnBindView;
    this.align = paramALIGN;
  }
  
  public static GuideDialog build() {
    return new GuideDialog();
  }
  
  private Paint getStageLightPaint() {
    if (this.stageLightPaint == null) {
      Paint paint = new Paint();
      this.stageLightPaint = paint;
      paint.setColor(-65536);
      this.stageLightPaint.setStyle(Paint.Style.FILL);
      this.stageLightPaint.setAntiAlias(true);
    } 
    return this.stageLightPaint;
  }
  
  public static GuideDialog show(int paramInt) {
    return (new GuideDialog(paramInt)).show();
  }
  
  public static GuideDialog show(int paramInt, CustomDialog.ALIGN paramALIGN) {
    GuideDialog guideDialog = new GuideDialog(paramInt, paramALIGN);
    guideDialog.align = paramALIGN;
    return guideDialog.show();
  }
  
  public static GuideDialog show(Bitmap paramBitmap) {
    return (new GuideDialog(paramBitmap)).show();
  }
  
  public static GuideDialog show(Bitmap paramBitmap, CustomDialog.ALIGN paramALIGN) {
    GuideDialog guideDialog = new GuideDialog(paramBitmap, paramALIGN);
    guideDialog.align = paramALIGN;
    return guideDialog.show();
  }
  
  public static GuideDialog show(Drawable paramDrawable) {
    return (new GuideDialog(paramDrawable)).show();
  }
  
  public static GuideDialog show(Drawable paramDrawable, CustomDialog.ALIGN paramALIGN) {
    return (new GuideDialog(paramDrawable, paramALIGN)).show();
  }
  
  public static GuideDialog show(View paramView, int paramInt) {
    return (new GuideDialog(paramView, paramInt)).show();
  }
  
  public static GuideDialog show(View paramView, int paramInt1, int paramInt2) {
    return (new GuideDialog(paramView, paramInt1, paramInt2)).show();
  }
  
  public static GuideDialog show(View paramView, Bitmap paramBitmap) {
    return (new GuideDialog(paramView, paramBitmap)).show();
  }
  
  public static GuideDialog show(View paramView, Bitmap paramBitmap, int paramInt) {
    return (new GuideDialog(paramView, paramBitmap, paramInt)).show();
  }
  
  public static GuideDialog show(View paramView, Drawable paramDrawable) {
    return (new GuideDialog(paramView, paramDrawable)).show();
  }
  
  public static GuideDialog show(View paramView, Drawable paramDrawable, int paramInt) {
    return (new GuideDialog(paramView, paramDrawable, paramInt)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, int paramInt) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE, paramInt)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, int paramInt1, int paramInt2) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE, paramInt1, paramInt2)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Bitmap paramBitmap) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE, paramBitmap)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Bitmap paramBitmap, int paramInt) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE, paramBitmap, paramInt)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Drawable paramDrawable) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE, paramDrawable)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, Drawable paramDrawable, int paramInt) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE, paramDrawable, paramInt)).show();
  }
  
  public static GuideDialog show(View paramView, STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE, OnBindView<CustomDialog> paramOnBindView, int paramInt) {
    return (new GuideDialog(paramView, paramSTAGE_LIGHT_TYPE, paramOnBindView, paramInt)).show();
  }
  
  public static GuideDialog show(OnBindView<CustomDialog> paramOnBindView) {
    GuideDialog guideDialog = new GuideDialog(paramOnBindView);
    guideDialog.show();
    return guideDialog;
  }
  
  public static GuideDialog show(OnBindView<CustomDialog> paramOnBindView, CustomDialog.ALIGN paramALIGN) {
    GuideDialog guideDialog = new GuideDialog(paramOnBindView);
    guideDialog.align = paramALIGN;
    guideDialog.show();
    return guideDialog;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public CustomDialog.DialogImpl getDialogImpl() {
    return this.dialogImpl;
  }
  
  public DialogXAnimInterface<CustomDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public OnDialogButtonClickListener<GuideDialog> getOnStageLightPathClickListener() {
    return this.onStageLightPathClickListener;
  }
  
  public float getStageLightFilletRadius() {
    return this.stageLightFilletRadius;
  }
  
  public STAGE_LIGHT_TYPE getStageLightType() {
    return this.stageLightType;
  }
  
  public Drawable getTipImage() {
    return this.tipImage;
  }
  
  protected void onDialogRefreshUI() {
    super.onDialogRefreshUI();
    if (this.onBindView == null && this.tipImage != null) {
      (getDialogImpl()).boxCustom.setFocusable(false);
      (getDialogImpl()).boxCustom.setFocusableInTouchMode(false);
      (getDialogImpl()).boxCustom.setOnClickListener(null);
      (getDialogImpl()).boxCustom.setClickable(false);
      ImageView imageView = new ImageView(getContext());
      imageView.setImageDrawable(this.tipImage);
      imageView.setAdjustViewBounds(true);
      imageView.setLayoutParams((ViewGroup.LayoutParams)new RelativeLayout.LayoutParams(-2, -2));
      this.onBindView = new OnBindView<CustomDialog>((View)imageView) {
          final GuideDialog this$0;
          
          public void onBind(CustomDialog param1CustomDialog, View param1View) {}
        };
      this.onBindView.bindParent((ViewGroup)(getDialogImpl()).boxCustom, this.me);
    } 
    if (getOnStageLightPathClickListener() != null && this.baseView != null) {
      View view = new View(getContext());
      this.stageLightPathStub = view;
      view.setOnClickListener(new View.OnClickListener() {
            final GuideDialog this$0;
            
            public void onClick(View param1View) {
              if (!GuideDialog.this.getOnStageLightPathClickListener().onClick(GuideDialog.this, param1View))
                GuideDialog.this.dismiss(); 
            }
          });
      (getDialogImpl()).boxRoot.addView(this.stageLightPathStub);
    } else {
      View view = this.stageLightPathStub;
      if (view != null && view.getParent() instanceof ViewGroup)
        ((ViewGroup)this.stageLightPathStub.getParent()).removeView(this.stageLightPathStub); 
    } 
  }
  
  protected void onDialogShow() {
    super.onDialogShow();
    if (this.baseView == null) {
      int j = this.maskColor;
      int i = j;
      if (j == -1)
        i = getColor(R.color.black50); 
      super.setMaskColor(i);
    } 
  }
  
  protected void onGetBaseViewLoc(int[] paramArrayOfint) {
    super.onGetBaseViewLoc(paramArrayOfint);
    if (getDialogImpl() == null)
      return; 
    Bitmap bitmap = Bitmap.createBitmap((getDialogImpl()).boxRoot.getWidth(), (getDialogImpl()).boxRoot.getHeight(), Bitmap.Config.ARGB_8888);
    Canvas canvas = new Canvas(bitmap);
    int k = paramArrayOfint[0];
    int i = paramArrayOfint[1];
    int n = paramArrayOfint[2];
    int i1 = paramArrayOfint[3];
    int m = n / 2;
    int j = i1 / 2;
    View view = this.stageLightPathStub;
    if (view != null) {
      float f2 = view.getX();
      float f1 = k;
      if (f2 != f1 || this.stageLightPathStub.getY() != i) {
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)this.stageLightPathStub.getLayoutParams();
        if (layoutParams == null) {
          layoutParams = new RelativeLayout.LayoutParams(n, i1);
        } else {
          layoutParams.width = n;
          layoutParams.height = i1;
        } 
        this.stageLightPathStub.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
        this.stageLightPathStub.setX(f1);
        this.stageLightPathStub.setY(i);
      } 
    } 
    int i2 = null.$SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE[this.stageLightType.ordinal()];
    if (i2 != 1) {
      if (i2 != 2) {
        if (i2 != 3) {
          if (i2 != 4) {
            if (i2 == 5) {
              n = Math.max(n, i1);
              i1 = n / 2;
              k = k + m - i1;
              float f = k;
              i = i + j - i1;
              RectF rectF = new RectF(f, i, (k + n), (i + n));
              f = this.stageLightFilletRadius;
              canvas.drawRoundRect(rectF, f, f, getStageLightPaint());
            } 
          } else {
            n = Math.min(n, i1);
            i1 = n / 2;
            k = k + m - i1;
            float f = k;
            i = i + j - i1;
            RectF rectF = new RectF(f, i, (k + n), (i + n));
            f = this.stageLightFilletRadius;
            canvas.drawRoundRect(rectF, f, f, getStageLightPaint());
          } 
        } else {
          RectF rectF = new RectF(k, i, (k + n), (i + i1));
          float f = this.stageLightFilletRadius;
          canvas.drawRoundRect(rectF, f, f, getStageLightPaint());
        } 
      } else {
        n = Math.min(n, i1) / 2;
        canvas.drawCircle((k + m), (i + j), n, getStageLightPaint());
      } 
    } else {
      n = (int)Math.sqrt((m * m + j * j));
      canvas.drawCircle((k + m), (i + j), n, getStageLightPaint());
    } 
    this.stageLightPaint.setXfermode(null);
    j = this.maskColor;
    i = j;
    if (j == -1)
      i = getColor(R.color.black50); 
    canvas.drawColor(i, PorterDuff.Mode.SRC_OUT);
    BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), bitmap);
    (getDialogImpl()).boxRoot.setBackground((Drawable)bitmapDrawable);
  }
  
  public GuideDialog removeCustomView() {
    this.onBindView.clean();
    refreshUI();
    return this;
  }
  
  public GuideDialog setAlign(CustomDialog.ALIGN paramALIGN) {
    this.align = paramALIGN;
    return this;
  }
  
  public GuideDialog setAlignBaseViewGravity(int paramInt) {
    this.alignViewGravity = paramInt;
    if (this.baseView != null) {
      this.baseViewLoc = new int[4];
      this.baseView.getLocationOnScreen(this.baseViewLoc);
    } 
    setFullScreen(true);
    return this;
  }
  
  public GuideDialog setAlignBaseViewGravity(View paramView) {
    this.baseView = paramView;
    this.baseViewLoc = new int[4];
    paramView.getLocationOnScreen(this.baseViewLoc);
    setFullScreen(true);
    return this;
  }
  
  public GuideDialog setAlignBaseViewGravity(View paramView, int paramInt) {
    this.baseView = paramView;
    this.alignViewGravity = paramInt;
    this.baseViewLoc = new int[4];
    paramView.getLocationOnScreen(this.baseViewLoc);
    setFullScreen(true);
    return this;
  }
  
  public GuideDialog setAlignBaseViewGravity(View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    this.marginRelativeBaseView = new int[] { paramInt2, paramInt3, paramInt4, paramInt5 };
    return setAlignBaseViewGravity(paramView, paramInt1);
  }
  
  public GuideDialog setAnimResId(int paramInt1, int paramInt2) {
    this.enterAnimResId = paramInt1;
    this.exitAnimResId = paramInt2;
    return this;
  }
  
  public GuideDialog setAutoUnsafePlacePadding(boolean paramBoolean) {
    this.autoUnsafePlacePadding = paramBoolean;
    refreshUI();
    return this;
  }
  
  public GuideDialog setBaseViewMargin(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.marginRelativeBaseView = new int[] { paramInt1, paramInt2, paramInt3, paramInt4 };
    return this;
  }
  
  public GuideDialog setBaseViewMargin(int[] paramArrayOfint) {
    this.marginRelativeBaseView = paramArrayOfint;
    return this;
  }
  
  public GuideDialog setBaseViewMarginBottom(int paramInt) {
    this.marginRelativeBaseView[3] = paramInt;
    return this;
  }
  
  public GuideDialog setBaseViewMarginLeft(int paramInt) {
    this.marginRelativeBaseView[0] = paramInt;
    return this;
  }
  
  public GuideDialog setBaseViewMarginRight(int paramInt) {
    this.marginRelativeBaseView[2] = paramInt;
    return this;
  }
  
  public GuideDialog setBaseViewMarginTop(int paramInt) {
    this.marginRelativeBaseView[1] = paramInt;
    return this;
  }
  
  public GuideDialog setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public GuideDialog setCancelable(boolean paramBoolean) {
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
  
  public GuideDialog setCustomView(OnBindView<CustomDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public GuideDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public GuideDialog setDialogLifecycleCallback(DialogLifecycleCallback<CustomDialog> paramDialogLifecycleCallback) {
    this.dialogLifecycleCallback = paramDialogLifecycleCallback;
    if (this.isShow)
      paramDialogLifecycleCallback.onShow(this.me); 
    return this;
  }
  
  public GuideDialog setDialogXAnimImpl(DialogXAnimInterface<CustomDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public GuideDialog setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public GuideDialog setEnterAnimResId(int paramInt) {
    this.enterAnimResId = paramInt;
    return this;
  }
  
  public GuideDialog setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public GuideDialog setExitAnimResId(int paramInt) {
    this.exitAnimResId = paramInt;
    return this;
  }
  
  public GuideDialog setFullScreen(boolean paramBoolean) {
    this.autoUnsafePlacePadding ^= 0x1;
    refreshUI();
    return this;
  }
  
  public GuideDialog setHeight(int paramInt) {
    this.height = paramInt;
    refreshUI();
    return this;
  }
  
  public GuideDialog setMaskColor(int paramInt) {
    this.maskColor = paramInt;
    refreshUI();
    return this;
  }
  
  public GuideDialog setOnBackPressedListener(OnBackPressedListener<CustomDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    refreshUI();
    return this;
  }
  
  public GuideDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<CustomDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public GuideDialog setOnStageLightPathClickListener(OnDialogButtonClickListener<GuideDialog> paramOnDialogButtonClickListener) {
    this.onStageLightPathClickListener = paramOnDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public GuideDialog setStageLightFilletRadius(float paramFloat) {
    this.stageLightFilletRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public GuideDialog setStageLightType(STAGE_LIGHT_TYPE paramSTAGE_LIGHT_TYPE) {
    this.stageLightType = paramSTAGE_LIGHT_TYPE;
    refreshUI();
    return this;
  }
  
  public GuideDialog setStyle(DialogXStyle paramDialogXStyle) {
    this.style = paramDialogXStyle;
    return this;
  }
  
  public GuideDialog setTheme(DialogX.THEME paramTHEME) {
    this.theme = paramTHEME;
    return this;
  }
  
  public GuideDialog setTipImage(int paramInt) {
    this.tipImage = getResources().getDrawable(paramInt);
    refreshUI();
    return this;
  }
  
  public GuideDialog setTipImage(Bitmap paramBitmap) {
    this.tipImage = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
    refreshUI();
    return this;
  }
  
  public GuideDialog setTipImage(Drawable paramDrawable) {
    this.tipImage = paramDrawable;
    refreshUI();
    return this;
  }
  
  public GuideDialog setWidth(int paramInt) {
    this.width = paramInt;
    refreshUI();
    return this;
  }
  
  public GuideDialog show() {
    super.show();
    return this;
  }
  
  public GuideDialog show(Activity paramActivity) {
    super.show(paramActivity);
    return this;
  }
  
  public enum STAGE_LIGHT_TYPE {
    CIRCLE_INSIDE, CIRCLE_OUTSIDE, RECTANGLE, SQUARE_INSIDE, SQUARE_OUTSIDE;
    
    private static final STAGE_LIGHT_TYPE[] $VALUES;
    
    static {
      STAGE_LIGHT_TYPE sTAGE_LIGHT_TYPE1 = new STAGE_LIGHT_TYPE("RECTANGLE", 0);
      RECTANGLE = sTAGE_LIGHT_TYPE1;
      STAGE_LIGHT_TYPE sTAGE_LIGHT_TYPE3 = new STAGE_LIGHT_TYPE("SQUARE_OUTSIDE", 1);
      SQUARE_OUTSIDE = sTAGE_LIGHT_TYPE3;
      STAGE_LIGHT_TYPE sTAGE_LIGHT_TYPE2 = new STAGE_LIGHT_TYPE("SQUARE_INSIDE", 2);
      SQUARE_INSIDE = sTAGE_LIGHT_TYPE2;
      STAGE_LIGHT_TYPE sTAGE_LIGHT_TYPE4 = new STAGE_LIGHT_TYPE("CIRCLE_OUTSIDE", 3);
      CIRCLE_OUTSIDE = sTAGE_LIGHT_TYPE4;
      STAGE_LIGHT_TYPE sTAGE_LIGHT_TYPE5 = new STAGE_LIGHT_TYPE("CIRCLE_INSIDE", 4);
      CIRCLE_INSIDE = sTAGE_LIGHT_TYPE5;
      $VALUES = new STAGE_LIGHT_TYPE[] { sTAGE_LIGHT_TYPE1, sTAGE_LIGHT_TYPE3, sTAGE_LIGHT_TYPE2, sTAGE_LIGHT_TYPE4, sTAGE_LIGHT_TYPE5 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\GuideDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */