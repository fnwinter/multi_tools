package com.google.android.material.navigation;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Pair;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import androidx.activity.BackEventCompat;
import androidx.appcompat.R;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.view.SupportMenuInflater;
import androidx.appcompat.view.menu.MenuBuilder;
import androidx.appcompat.view.menu.MenuItemImpl;
import androidx.appcompat.view.menu.MenuPresenter;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.view.WindowInsetsCompat;
import androidx.customview.view.AbsSavedState;
import androidx.drawerlayout.widget.DrawerLayout;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.NavigationMenu;
import com.google.android.material.internal.NavigationMenuPresenter;
import com.google.android.material.internal.ScrimInsetsFrameLayout;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.motion.MaterialBackHandler;
import com.google.android.material.motion.MaterialBackOrchestrator;
import com.google.android.material.motion.MaterialSideContainerBackHelper;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.ripple.RippleUtils;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.shape.ShapeableDelegate;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.util.Objects;

public class NavigationView extends ScrimInsetsFrameLayout implements MaterialBackHandler {
  private static final int[] CHECKED_STATE_SET = new int[] { 16842912 };
  
  private static final int DEF_STYLE_RES;
  
  private static final int[] DISABLED_STATE_SET = new int[] { -16842910 };
  
  private static final int PRESENTER_NAVIGATION_VIEW_ID = 1;
  
  private final DrawerLayout.DrawerListener backDrawerListener;
  
  private final MaterialBackOrchestrator backOrchestrator;
  
  private boolean bottomInsetScrimEnabled;
  
  private int drawerLayoutCornerSize;
  
  private final boolean drawerLayoutCornerSizeBackAnimationEnabled;
  
  private final int drawerLayoutCornerSizeBackAnimationMax;
  
  private boolean endInsetScrimEnabled;
  
  OnNavigationItemSelectedListener listener;
  
  private final int maxWidth;
  
  private final NavigationMenu menu;
  
  private MenuInflater menuInflater;
  
  private ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener;
  
  private final NavigationMenuPresenter presenter;
  
  private final ShapeableDelegate shapeableDelegate;
  
  private final MaterialSideContainerBackHelper sideContainerBackHelper;
  
  private boolean startInsetScrimEnabled;
  
  private final int[] tmpLocation;
  
  private boolean topInsetScrimEnabled;
  
  static {
    DEF_STYLE_RES = R.style.Widget_Design_NavigationView;
  }
  
  public NavigationView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public NavigationView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.navigationViewStyle);
  }
  
  public NavigationView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, j), paramAttributeSet, paramInt);
    ColorStateList colorStateList3;
    NavigationMenuPresenter navigationMenuPresenter = new NavigationMenuPresenter();
    this.presenter = navigationMenuPresenter;
    this.tmpLocation = new int[2];
    this.topInsetScrimEnabled = true;
    this.bottomInsetScrimEnabled = true;
    this.startInsetScrimEnabled = true;
    this.endInsetScrimEnabled = true;
    this.drawerLayoutCornerSize = 0;
    this.shapeableDelegate = ShapeableDelegate.create((View)this);
    this.sideContainerBackHelper = new MaterialSideContainerBackHelper((View)this);
    this.backOrchestrator = new MaterialBackOrchestrator((View)this);
    this.backDrawerListener = (DrawerLayout.DrawerListener)new DrawerLayout.SimpleDrawerListener() {
        final NavigationView this$0;
        
        public void onDrawerClosed(View param1View) {
          NavigationView navigationView = NavigationView.this;
          if (param1View == navigationView) {
            navigationView.backOrchestrator.stopListeningForBackCallbacks();
            NavigationView.this.maybeClearCornerSizeAnimationForDrawerLayout();
          } 
        }
        
        public void onDrawerOpened(View param1View) {
          NavigationView navigationView = NavigationView.this;
          if (param1View == navigationView) {
            MaterialBackOrchestrator materialBackOrchestrator = navigationView.backOrchestrator;
            Objects.requireNonNull(materialBackOrchestrator);
            param1View.post(new NavigationView$1$$ExternalSyntheticLambda0(materialBackOrchestrator));
          } 
        }
      };
    Context context = getContext();
    NavigationMenu navigationMenu = new NavigationMenu(context);
    this.menu = navigationMenu;
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(context, paramAttributeSet, R.styleable.NavigationView, paramInt, j, new int[0]);
    if (tintTypedArray.hasValue(R.styleable.NavigationView_android_background))
      setBackground(tintTypedArray.getDrawable(R.styleable.NavigationView_android_background)); 
    int i = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_drawerLayoutCornerSize, 0);
    this.drawerLayoutCornerSize = i;
    if (i == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    this.drawerLayoutCornerSizeBackAnimationEnabled = bool;
    this.drawerLayoutCornerSizeBackAnimationMax = getResources().getDimensionPixelSize(R.dimen.m3_navigation_drawer_layout_corner_size);
    Drawable drawable2 = getBackground();
    ColorStateList colorStateList1 = DrawableUtils.getColorStateListOrNull(drawable2);
    if (drawable2 == null || colorStateList1 != null) {
      MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(ShapeAppearanceModel.builder(context, paramAttributeSet, paramInt, j).build());
      if (colorStateList1 != null)
        materialShapeDrawable.setFillColor(colorStateList1); 
      materialShapeDrawable.initializeElevationOverlay(context);
      setBackground((Drawable)materialShapeDrawable);
    } 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_elevation))
      setElevation(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_elevation, 0)); 
    setFitsSystemWindows(tintTypedArray.getBoolean(R.styleable.NavigationView_android_fitsSystemWindows, false));
    this.maxWidth = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_android_maxWidth, 0);
    if (tintTypedArray.hasValue(R.styleable.NavigationView_subheaderColor)) {
      colorStateList1 = tintTypedArray.getColorStateList(R.styleable.NavigationView_subheaderColor);
    } else {
      colorStateList1 = null;
    } 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_subheaderTextAppearance)) {
      paramInt = tintTypedArray.getResourceId(R.styleable.NavigationView_subheaderTextAppearance, 0);
    } else {
      paramInt = 0;
    } 
    ColorStateList colorStateList2 = colorStateList1;
    if (paramInt == 0) {
      colorStateList2 = colorStateList1;
      if (colorStateList1 == null)
        colorStateList2 = createDefaultColorStateList(16842808); 
    } 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_itemIconTint)) {
      colorStateList3 = tintTypedArray.getColorStateList(R.styleable.NavigationView_itemIconTint);
    } else {
      colorStateList3 = createDefaultColorStateList(16842808);
    } 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_itemTextAppearance)) {
      i = tintTypedArray.getResourceId(R.styleable.NavigationView_itemTextAppearance, 0);
    } else {
      i = 0;
    } 
    boolean bool = tintTypedArray.getBoolean(R.styleable.NavigationView_itemTextAppearanceActiveBoldEnabled, true);
    if (tintTypedArray.hasValue(R.styleable.NavigationView_itemIconSize))
      setItemIconSize(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemIconSize, 0)); 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_itemTextColor)) {
      colorStateList1 = tintTypedArray.getColorStateList(R.styleable.NavigationView_itemTextColor);
    } else {
      colorStateList1 = null;
    } 
    ColorStateList colorStateList4 = colorStateList1;
    if (i == 0) {
      colorStateList4 = colorStateList1;
      if (colorStateList1 == null)
        colorStateList4 = createDefaultColorStateList(16842806); 
    } 
    Drawable drawable3 = tintTypedArray.getDrawable(R.styleable.NavigationView_itemBackground);
    Drawable drawable1 = drawable3;
    if (drawable3 == null) {
      drawable1 = drawable3;
      if (hasShapeAppearance(tintTypedArray)) {
        drawable3 = createDefaultItemBackground(tintTypedArray);
        ColorStateList colorStateList = MaterialResources.getColorStateList(context, tintTypedArray, R.styleable.NavigationView_itemRippleColor);
        drawable1 = drawable3;
        if (colorStateList != null) {
          drawable1 = createDefaultItemDrawable(tintTypedArray, (ColorStateList)null);
          navigationMenuPresenter.setItemForeground(new RippleDrawable(RippleUtils.sanitizeRippleDrawableColor(colorStateList), null, drawable1));
          drawable1 = drawable3;
        } 
      } 
    } 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_itemHorizontalPadding))
      setItemHorizontalPadding(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemHorizontalPadding, 0)); 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_itemVerticalPadding))
      setItemVerticalPadding(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemVerticalPadding, 0)); 
    setDividerInsetStart(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_dividerInsetStart, 0));
    setDividerInsetEnd(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_dividerInsetEnd, 0));
    setSubheaderInsetStart(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_subheaderInsetStart, 0));
    setSubheaderInsetEnd(tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_subheaderInsetEnd, 0));
    setTopInsetScrimEnabled(tintTypedArray.getBoolean(R.styleable.NavigationView_topInsetScrimEnabled, this.topInsetScrimEnabled));
    setBottomInsetScrimEnabled(tintTypedArray.getBoolean(R.styleable.NavigationView_bottomInsetScrimEnabled, this.bottomInsetScrimEnabled));
    setStartInsetScrimEnabled(tintTypedArray.getBoolean(R.styleable.NavigationView_startInsetScrimEnabled, this.startInsetScrimEnabled));
    setEndInsetScrimEnabled(tintTypedArray.getBoolean(R.styleable.NavigationView_endInsetScrimEnabled, this.endInsetScrimEnabled));
    j = tintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemIconPadding, 0);
    setItemMaxLines(tintTypedArray.getInt(R.styleable.NavigationView_itemMaxLines, 1));
    navigationMenu.setCallback(new MenuBuilder.Callback() {
          final NavigationView this$0;
          
          public boolean onMenuItemSelected(MenuBuilder param1MenuBuilder, MenuItem param1MenuItem) {
            boolean bool;
            if (NavigationView.this.listener != null && NavigationView.this.listener.onNavigationItemSelected(param1MenuItem)) {
              bool = true;
            } else {
              bool = false;
            } 
            return bool;
          }
          
          public void onMenuModeChange(MenuBuilder param1MenuBuilder) {}
        });
    navigationMenuPresenter.setId(1);
    navigationMenuPresenter.initForMenu(context, (MenuBuilder)navigationMenu);
    if (paramInt != 0)
      navigationMenuPresenter.setSubheaderTextAppearance(paramInt); 
    navigationMenuPresenter.setSubheaderColor(colorStateList2);
    navigationMenuPresenter.setItemIconTintList(colorStateList3);
    navigationMenuPresenter.setOverScrollMode(getOverScrollMode());
    if (i != 0)
      navigationMenuPresenter.setItemTextAppearance(i); 
    navigationMenuPresenter.setItemTextAppearanceActiveBoldEnabled(bool);
    navigationMenuPresenter.setItemTextColor(colorStateList4);
    navigationMenuPresenter.setItemBackground(drawable1);
    navigationMenuPresenter.setItemIconPadding(j);
    navigationMenu.addMenuPresenter((MenuPresenter)navigationMenuPresenter);
    addView((View)navigationMenuPresenter.getMenuView((ViewGroup)this));
    if (tintTypedArray.hasValue(R.styleable.NavigationView_menu))
      inflateMenu(tintTypedArray.getResourceId(R.styleable.NavigationView_menu, 0)); 
    if (tintTypedArray.hasValue(R.styleable.NavigationView_headerLayout))
      inflateHeaderView(tintTypedArray.getResourceId(R.styleable.NavigationView_headerLayout, 0)); 
    tintTypedArray.recycle();
    setupInsetScrimsListener();
  }
  
  private ColorStateList createDefaultColorStateList(int paramInt) {
    TypedValue typedValue = new TypedValue();
    if (!getContext().getTheme().resolveAttribute(paramInt, typedValue, true))
      return null; 
    ColorStateList colorStateList = AppCompatResources.getColorStateList(getContext(), typedValue.resourceId);
    if (!getContext().getTheme().resolveAttribute(R.attr.colorPrimary, typedValue, true))
      return null; 
    int j = typedValue.data;
    int i = colorStateList.getDefaultColor();
    int[] arrayOfInt1 = DISABLED_STATE_SET;
    int[] arrayOfInt2 = CHECKED_STATE_SET;
    int[] arrayOfInt3 = EMPTY_STATE_SET;
    paramInt = colorStateList.getColorForState(arrayOfInt1, i);
    return new ColorStateList(new int[][] { arrayOfInt1, arrayOfInt2, arrayOfInt3 }, new int[] { paramInt, j, i });
  }
  
  private Drawable createDefaultItemBackground(TintTypedArray paramTintTypedArray) {
    return createDefaultItemDrawable(paramTintTypedArray, MaterialResources.getColorStateList(getContext(), paramTintTypedArray, R.styleable.NavigationView_itemShapeFillColor));
  }
  
  private Drawable createDefaultItemDrawable(TintTypedArray paramTintTypedArray, ColorStateList paramColorStateList) {
    int i = paramTintTypedArray.getResourceId(R.styleable.NavigationView_itemShapeAppearance, 0);
    int j = paramTintTypedArray.getResourceId(R.styleable.NavigationView_itemShapeAppearanceOverlay, 0);
    MaterialShapeDrawable materialShapeDrawable = new MaterialShapeDrawable(ShapeAppearanceModel.builder(getContext(), i, j).build());
    materialShapeDrawable.setFillColor(paramColorStateList);
    return (Drawable)new InsetDrawable((Drawable)materialShapeDrawable, paramTintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemShapeInsetStart, 0), paramTintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemShapeInsetTop, 0), paramTintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemShapeInsetEnd, 0), paramTintTypedArray.getDimensionPixelSize(R.styleable.NavigationView_itemShapeInsetBottom, 0));
  }
  
  private MenuInflater getMenuInflater() {
    if (this.menuInflater == null)
      this.menuInflater = (MenuInflater)new SupportMenuInflater(getContext()); 
    return this.menuInflater;
  }
  
  private boolean hasShapeAppearance(TintTypedArray paramTintTypedArray) {
    return (paramTintTypedArray.hasValue(R.styleable.NavigationView_itemShapeAppearance) || paramTintTypedArray.hasValue(R.styleable.NavigationView_itemShapeAppearanceOverlay));
  }
  
  private void maybeClearCornerSizeAnimationForDrawerLayout() {
    if (this.drawerLayoutCornerSizeBackAnimationEnabled && this.drawerLayoutCornerSize != 0) {
      this.drawerLayoutCornerSize = 0;
      maybeUpdateCornerSizeForDrawerLayout(getWidth(), getHeight());
    } 
  }
  
  private void maybeUpdateCornerSizeForDrawerLayout(int paramInt1, int paramInt2) {
    if (getParent() instanceof DrawerLayout && getLayoutParams() instanceof DrawerLayout.LayoutParams && (this.drawerLayoutCornerSize > 0 || this.drawerLayoutCornerSizeBackAnimationEnabled) && getBackground() instanceof MaterialShapeDrawable) {
      boolean bool;
      if (Gravity.getAbsoluteGravity(((DrawerLayout.LayoutParams)getLayoutParams()).gravity, getLayoutDirection()) == 3) {
        bool = true;
      } else {
        bool = false;
      } 
      MaterialShapeDrawable materialShapeDrawable = (MaterialShapeDrawable)getBackground();
      ShapeAppearanceModel.Builder builder = materialShapeDrawable.getShapeAppearanceModel().toBuilder().setAllCornerSizes(this.drawerLayoutCornerSize);
      if (bool) {
        builder.setTopLeftCornerSize(0.0F);
        builder.setBottomLeftCornerSize(0.0F);
      } else {
        builder.setTopRightCornerSize(0.0F);
        builder.setBottomRightCornerSize(0.0F);
      } 
      ShapeAppearanceModel shapeAppearanceModel = builder.build();
      materialShapeDrawable.setShapeAppearanceModel(shapeAppearanceModel);
      this.shapeableDelegate.onShapeAppearanceChanged((View)this, shapeAppearanceModel);
      this.shapeableDelegate.onMaskChanged((View)this, new RectF(0.0F, 0.0F, paramInt1, paramInt2));
      this.shapeableDelegate.setOffsetZeroCornerEdgeBoundsEnabled((View)this, true);
    } 
  }
  
  private Pair<DrawerLayout, DrawerLayout.LayoutParams> requireDrawerLayoutParent() {
    ViewParent viewParent = getParent();
    ViewGroup.LayoutParams layoutParams = getLayoutParams();
    if (viewParent instanceof DrawerLayout && layoutParams instanceof DrawerLayout.LayoutParams)
      return new Pair(viewParent, layoutParams); 
    throw new IllegalStateException("NavigationView back progress requires the direct parent view to be a DrawerLayout.");
  }
  
  private void setupInsetScrimsListener() {
    this.onGlobalLayoutListener = new ViewTreeObserver.OnGlobalLayoutListener() {
        final NavigationView this$0;
        
        public void onGlobalLayout() {
          // Byte code:
          //   0: aload_0
          //   1: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   4: astore #6
          //   6: aload #6
          //   8: aload #6
          //   10: invokestatic access$200 : (Lcom/google/android/material/navigation/NavigationView;)[I
          //   13: invokevirtual getLocationOnScreen : ([I)V
          //   16: aload_0
          //   17: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   20: invokestatic access$200 : (Lcom/google/android/material/navigation/NavigationView;)[I
          //   23: astore #6
          //   25: iconst_1
          //   26: istore #5
          //   28: aload #6
          //   30: iconst_1
          //   31: iaload
          //   32: ifne -> 41
          //   35: iconst_1
          //   36: istore #4
          //   38: goto -> 44
          //   41: iconst_0
          //   42: istore #4
          //   44: aload_0
          //   45: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   48: invokestatic access$300 : (Lcom/google/android/material/navigation/NavigationView;)Lcom/google/android/material/internal/NavigationMenuPresenter;
          //   51: iload #4
          //   53: invokevirtual setBehindStatusBar : (Z)V
          //   56: aload_0
          //   57: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   60: astore #6
          //   62: iload #4
          //   64: ifeq -> 81
          //   67: aload #6
          //   69: invokevirtual isTopInsetScrimEnabled : ()Z
          //   72: ifeq -> 81
          //   75: iconst_1
          //   76: istore #4
          //   78: goto -> 84
          //   81: iconst_0
          //   82: istore #4
          //   84: aload #6
          //   86: iload #4
          //   88: invokevirtual setDrawTopInsetForeground : (Z)V
          //   91: aload_0
          //   92: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   95: invokevirtual getLayoutDirection : ()I
          //   98: iconst_1
          //   99: if_icmpne -> 107
          //   102: iconst_1
          //   103: istore_1
          //   104: goto -> 109
          //   107: iconst_0
          //   108: istore_1
          //   109: aload_0
          //   110: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   113: invokestatic access$200 : (Lcom/google/android/material/navigation/NavigationView;)[I
          //   116: iconst_0
          //   117: iaload
          //   118: ifeq -> 149
          //   121: aload_0
          //   122: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   125: invokestatic access$200 : (Lcom/google/android/material/navigation/NavigationView;)[I
          //   128: iconst_0
          //   129: iaload
          //   130: aload_0
          //   131: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   134: invokevirtual getWidth : ()I
          //   137: iadd
          //   138: ifne -> 144
          //   141: goto -> 149
          //   144: iconst_0
          //   145: istore_2
          //   146: goto -> 151
          //   149: iconst_1
          //   150: istore_2
          //   151: aload_0
          //   152: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   155: astore #6
          //   157: iload_2
          //   158: ifeq -> 190
          //   161: iload_1
          //   162: ifeq -> 176
          //   165: aload #6
          //   167: invokevirtual isEndInsetScrimEnabled : ()Z
          //   170: ifeq -> 190
          //   173: goto -> 184
          //   176: aload #6
          //   178: invokevirtual isStartInsetScrimEnabled : ()Z
          //   181: ifeq -> 190
          //   184: iconst_1
          //   185: istore #4
          //   187: goto -> 193
          //   190: iconst_0
          //   191: istore #4
          //   193: aload #6
          //   195: iload #4
          //   197: invokevirtual setDrawLeftInsetForeground : (Z)V
          //   200: aload_0
          //   201: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   204: invokevirtual getContext : ()Landroid/content/Context;
          //   207: invokestatic getActivity : (Landroid/content/Context;)Landroid/app/Activity;
          //   210: astore #7
          //   212: aload #7
          //   214: ifnull -> 421
          //   217: aload #7
          //   219: invokestatic getCurrentWindowBounds : (Landroid/content/Context;)Landroid/graphics/Rect;
          //   222: astore #6
          //   224: aload #6
          //   226: invokevirtual height : ()I
          //   229: aload_0
          //   230: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   233: invokevirtual getHeight : ()I
          //   236: isub
          //   237: aload_0
          //   238: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   241: invokestatic access$200 : (Lcom/google/android/material/navigation/NavigationView;)[I
          //   244: iconst_1
          //   245: iaload
          //   246: if_icmpne -> 254
          //   249: iconst_1
          //   250: istore_2
          //   251: goto -> 256
          //   254: iconst_0
          //   255: istore_2
          //   256: aload #7
          //   258: invokevirtual getWindow : ()Landroid/view/Window;
          //   261: invokevirtual getNavigationBarColor : ()I
          //   264: invokestatic alpha : (I)I
          //   267: ifeq -> 275
          //   270: iconst_1
          //   271: istore_3
          //   272: goto -> 277
          //   275: iconst_0
          //   276: istore_3
          //   277: aload_0
          //   278: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   281: astore #7
          //   283: iload_2
          //   284: ifeq -> 305
          //   287: iload_3
          //   288: ifeq -> 305
          //   291: aload #7
          //   293: invokevirtual isBottomInsetScrimEnabled : ()Z
          //   296: ifeq -> 305
          //   299: iconst_1
          //   300: istore #4
          //   302: goto -> 308
          //   305: iconst_0
          //   306: istore #4
          //   308: aload #7
          //   310: iload #4
          //   312: invokevirtual setDrawBottomInsetForeground : (Z)V
          //   315: aload #6
          //   317: invokevirtual width : ()I
          //   320: aload_0
          //   321: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   324: invokestatic access$200 : (Lcom/google/android/material/navigation/NavigationView;)[I
          //   327: iconst_0
          //   328: iaload
          //   329: if_icmpeq -> 365
          //   332: aload #6
          //   334: invokevirtual width : ()I
          //   337: aload_0
          //   338: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   341: invokevirtual getWidth : ()I
          //   344: isub
          //   345: aload_0
          //   346: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   349: invokestatic access$200 : (Lcom/google/android/material/navigation/NavigationView;)[I
          //   352: iconst_0
          //   353: iaload
          //   354: if_icmpne -> 360
          //   357: goto -> 365
          //   360: iconst_0
          //   361: istore_2
          //   362: goto -> 367
          //   365: iconst_1
          //   366: istore_2
          //   367: aload_0
          //   368: getfield this$0 : Lcom/google/android/material/navigation/NavigationView;
          //   371: astore #6
          //   373: iload_2
          //   374: ifeq -> 411
          //   377: iload_1
          //   378: ifeq -> 396
          //   381: aload #6
          //   383: invokevirtual isStartInsetScrimEnabled : ()Z
          //   386: ifeq -> 411
          //   389: iload #5
          //   391: istore #4
          //   393: goto -> 414
          //   396: aload #6
          //   398: invokevirtual isEndInsetScrimEnabled : ()Z
          //   401: ifeq -> 411
          //   404: iload #5
          //   406: istore #4
          //   408: goto -> 414
          //   411: iconst_0
          //   412: istore #4
          //   414: aload #6
          //   416: iload #4
          //   418: invokevirtual setDrawRightInsetForeground : (Z)V
          //   421: return
        }
      };
    getViewTreeObserver().addOnGlobalLayoutListener(this.onGlobalLayoutListener);
  }
  
  public void addHeaderView(View paramView) {
    this.presenter.addHeaderView(paramView);
  }
  
  public void cancelBackProgress() {
    requireDrawerLayoutParent();
    this.sideContainerBackHelper.cancelBackProgress();
    maybeClearCornerSizeAnimationForDrawerLayout();
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    this.shapeableDelegate.maybeClip(paramCanvas, new NavigationView$$ExternalSyntheticLambda0(this));
  }
  
  MaterialSideContainerBackHelper getBackHelper() {
    return this.sideContainerBackHelper;
  }
  
  public MenuItem getCheckedItem() {
    return (MenuItem)this.presenter.getCheckedItem();
  }
  
  public int getDividerInsetEnd() {
    return this.presenter.getDividerInsetEnd();
  }
  
  public int getDividerInsetStart() {
    return this.presenter.getDividerInsetStart();
  }
  
  public int getHeaderCount() {
    return this.presenter.getHeaderCount();
  }
  
  public View getHeaderView(int paramInt) {
    return this.presenter.getHeaderView(paramInt);
  }
  
  public Drawable getItemBackground() {
    return this.presenter.getItemBackground();
  }
  
  public int getItemHorizontalPadding() {
    return this.presenter.getItemHorizontalPadding();
  }
  
  public int getItemIconPadding() {
    return this.presenter.getItemIconPadding();
  }
  
  public ColorStateList getItemIconTintList() {
    return this.presenter.getItemTintList();
  }
  
  public int getItemMaxLines() {
    return this.presenter.getItemMaxLines();
  }
  
  public ColorStateList getItemTextColor() {
    return this.presenter.getItemTextColor();
  }
  
  public int getItemVerticalPadding() {
    return this.presenter.getItemVerticalPadding();
  }
  
  public Menu getMenu() {
    return (Menu)this.menu;
  }
  
  public int getSubheaderInsetEnd() {
    return this.presenter.getSubheaderInsetEnd();
  }
  
  public int getSubheaderInsetStart() {
    return this.presenter.getSubheaderInsetStart();
  }
  
  public void handleBackInvoked() {
    Pair<DrawerLayout, DrawerLayout.LayoutParams> pair = requireDrawerLayoutParent();
    DrawerLayout drawerLayout = (DrawerLayout)pair.first;
    BackEventCompat backEventCompat = this.sideContainerBackHelper.onHandleBackInvoked();
    if (backEventCompat == null || Build.VERSION.SDK_INT < 34) {
      drawerLayout.closeDrawer((View)this);
      return;
    } 
    int i = ((DrawerLayout.LayoutParams)pair.second).gravity;
    Animator.AnimatorListener animatorListener = DrawerLayoutUtils.getScrimCloseAnimatorListener(drawerLayout, (View)this);
    ValueAnimator.AnimatorUpdateListener animatorUpdateListener = DrawerLayoutUtils.getScrimCloseAnimatorUpdateListener(drawerLayout);
    this.sideContainerBackHelper.finishBackProgress(backEventCompat, i, animatorListener, animatorUpdateListener);
  }
  
  public View inflateHeaderView(int paramInt) {
    return this.presenter.inflateHeaderView(paramInt);
  }
  
  public void inflateMenu(int paramInt) {
    this.presenter.setUpdateSuspended(true);
    getMenuInflater().inflate(paramInt, (Menu)this.menu);
    this.presenter.setUpdateSuspended(false);
    this.presenter.updateMenuView(false);
  }
  
  public boolean isBottomInsetScrimEnabled() {
    return this.bottomInsetScrimEnabled;
  }
  
  public boolean isEndInsetScrimEnabled() {
    return this.endInsetScrimEnabled;
  }
  
  public boolean isStartInsetScrimEnabled() {
    return this.startInsetScrimEnabled;
  }
  
  public boolean isTopInsetScrimEnabled() {
    return this.topInsetScrimEnabled;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this);
    ViewParent viewParent = getParent();
    if (viewParent instanceof DrawerLayout && this.backOrchestrator.shouldListenForBackCallbacks()) {
      DrawerLayout drawerLayout = (DrawerLayout)viewParent;
      drawerLayout.removeDrawerListener(this.backDrawerListener);
      drawerLayout.addDrawerListener(this.backDrawerListener);
      if (drawerLayout.isDrawerOpen((View)this))
        this.backOrchestrator.startListeningForBackCallbacksWithPriorityOverlay(); 
    } 
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    getViewTreeObserver().removeOnGlobalLayoutListener(this.onGlobalLayoutListener);
    ViewParent viewParent = getParent();
    if (viewParent instanceof DrawerLayout)
      ((DrawerLayout)viewParent).removeDrawerListener(this.backDrawerListener); 
    this.backOrchestrator.stopListeningForBackCallbacks();
  }
  
  protected void onInsetsChanged(WindowInsetsCompat paramWindowInsetsCompat) {
    this.presenter.dispatchApplyWindowInsets(paramWindowInsetsCompat);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int i = View.MeasureSpec.getMode(paramInt1);
    if (i != Integer.MIN_VALUE) {
      if (i == 0)
        paramInt1 = View.MeasureSpec.makeMeasureSpec(this.maxWidth, 1073741824); 
    } else {
      paramInt1 = View.MeasureSpec.makeMeasureSpec(Math.min(View.MeasureSpec.getSize(paramInt1), this.maxWidth), 1073741824);
    } 
    super.onMeasure(paramInt1, paramInt2);
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    this.menu.restorePresenterStates(savedState.menuState);
  }
  
  protected Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.menuState = new Bundle();
    this.menu.savePresenterStates(savedState.menuState);
    return (Parcelable)savedState;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    maybeUpdateCornerSizeForDrawerLayout(paramInt1, paramInt2);
  }
  
  public void removeHeaderView(View paramView) {
    this.presenter.removeHeaderView(paramView);
  }
  
  public void setBottomInsetScrimEnabled(boolean paramBoolean) {
    this.bottomInsetScrimEnabled = paramBoolean;
  }
  
  public void setCheckedItem(int paramInt) {
    MenuItem menuItem = this.menu.findItem(paramInt);
    if (menuItem != null)
      this.presenter.setCheckedItem((MenuItemImpl)menuItem); 
  }
  
  public void setCheckedItem(MenuItem paramMenuItem) {
    paramMenuItem = this.menu.findItem(paramMenuItem.getItemId());
    if (paramMenuItem != null) {
      this.presenter.setCheckedItem((MenuItemImpl)paramMenuItem);
      return;
    } 
    throw new IllegalArgumentException("Called setCheckedItem(MenuItem) with an item that is not in the current menu.");
  }
  
  public void setDividerInsetEnd(int paramInt) {
    this.presenter.setDividerInsetEnd(paramInt);
  }
  
  public void setDividerInsetStart(int paramInt) {
    this.presenter.setDividerInsetStart(paramInt);
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    MaterialShapeUtils.setElevation((View)this, paramFloat);
  }
  
  public void setEndInsetScrimEnabled(boolean paramBoolean) {
    this.endInsetScrimEnabled = paramBoolean;
  }
  
  public void setForceCompatClippingEnabled(boolean paramBoolean) {
    this.shapeableDelegate.setForceCompatClippingEnabled((View)this, paramBoolean);
  }
  
  public void setItemBackground(Drawable paramDrawable) {
    this.presenter.setItemBackground(paramDrawable);
  }
  
  public void setItemBackgroundResource(int paramInt) {
    setItemBackground(getContext().getDrawable(paramInt));
  }
  
  public void setItemHorizontalPadding(int paramInt) {
    this.presenter.setItemHorizontalPadding(paramInt);
  }
  
  public void setItemHorizontalPaddingResource(int paramInt) {
    this.presenter.setItemHorizontalPadding(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setItemIconPadding(int paramInt) {
    this.presenter.setItemIconPadding(paramInt);
  }
  
  public void setItemIconPaddingResource(int paramInt) {
    this.presenter.setItemIconPadding(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setItemIconSize(int paramInt) {
    this.presenter.setItemIconSize(paramInt);
  }
  
  public void setItemIconTintList(ColorStateList paramColorStateList) {
    this.presenter.setItemIconTintList(paramColorStateList);
  }
  
  public void setItemMaxLines(int paramInt) {
    this.presenter.setItemMaxLines(paramInt);
  }
  
  public void setItemTextAppearance(int paramInt) {
    this.presenter.setItemTextAppearance(paramInt);
  }
  
  public void setItemTextAppearanceActiveBoldEnabled(boolean paramBoolean) {
    this.presenter.setItemTextAppearanceActiveBoldEnabled(paramBoolean);
  }
  
  public void setItemTextColor(ColorStateList paramColorStateList) {
    this.presenter.setItemTextColor(paramColorStateList);
  }
  
  public void setItemVerticalPadding(int paramInt) {
    this.presenter.setItemVerticalPadding(paramInt);
  }
  
  public void setItemVerticalPaddingResource(int paramInt) {
    this.presenter.setItemVerticalPadding(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setNavigationItemSelectedListener(OnNavigationItemSelectedListener paramOnNavigationItemSelectedListener) {
    this.listener = paramOnNavigationItemSelectedListener;
  }
  
  public void setOverScrollMode(int paramInt) {
    super.setOverScrollMode(paramInt);
    NavigationMenuPresenter navigationMenuPresenter = this.presenter;
    if (navigationMenuPresenter != null)
      navigationMenuPresenter.setOverScrollMode(paramInt); 
  }
  
  public void setStartInsetScrimEnabled(boolean paramBoolean) {
    this.startInsetScrimEnabled = paramBoolean;
  }
  
  public void setSubheaderInsetEnd(int paramInt) {
    this.presenter.setSubheaderInsetEnd(paramInt);
  }
  
  public void setSubheaderInsetStart(int paramInt) {
    this.presenter.setSubheaderInsetStart(paramInt);
  }
  
  public void setTopInsetScrimEnabled(boolean paramBoolean) {
    this.topInsetScrimEnabled = paramBoolean;
  }
  
  public void startBackProgress(BackEventCompat paramBackEventCompat) {
    requireDrawerLayoutParent();
    this.sideContainerBackHelper.startBackProgress(paramBackEventCompat);
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat) {
    Pair<DrawerLayout, DrawerLayout.LayoutParams> pair = requireDrawerLayoutParent();
    this.sideContainerBackHelper.updateBackProgress(paramBackEventCompat, ((DrawerLayout.LayoutParams)pair.second).gravity);
    if (this.drawerLayoutCornerSizeBackAnimationEnabled) {
      float f = this.sideContainerBackHelper.interpolateProgress(paramBackEventCompat.getProgress());
      this.drawerLayoutCornerSize = AnimationUtils.lerp(0, this.drawerLayoutCornerSizeBackAnimationMax, f);
      maybeUpdateCornerSizeForDrawerLayout(getWidth(), getHeight());
    } 
  }
  
  public static interface OnNavigationItemSelectedListener {
    boolean onNavigationItemSelected(MenuItem param1MenuItem);
  }
  
  public static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public NavigationView.SavedState createFromParcel(Parcel param2Parcel) {
          return new NavigationView.SavedState(param2Parcel, null);
        }
        
        public NavigationView.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new NavigationView.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public NavigationView.SavedState[] newArray(int param2Int) {
          return new NavigationView.SavedState[param2Int];
        }
      };
    
    public Bundle menuState;
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      this.menuState = param1Parcel.readBundle(param1ClassLoader);
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeBundle(this.menuState);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public NavigationView.SavedState createFromParcel(Parcel param1Parcel) {
      return new NavigationView.SavedState(param1Parcel, null);
    }
    
    public NavigationView.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new NavigationView.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public NavigationView.SavedState[] newArray(int param1Int) {
      return new NavigationView.SavedState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */