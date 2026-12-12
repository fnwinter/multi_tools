package com.google.android.material.search;

import android.app.Activity;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.activity.BackEventCompat;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.appcompat.graphics.drawable.DrawerArrowDrawable;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.graphics.Insets;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.widget.TextViewCompat;
import androidx.customview.view.AbsSavedState;
import com.google.android.material.R;
import com.google.android.material.appbar.MaterialToolbar;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.elevation.ElevationOverlayProvider;
import com.google.android.material.internal.ClippableRoundedCornerLayout;
import com.google.android.material.internal.ContextUtils;
import com.google.android.material.internal.FadeThroughDrawable;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ToolbarUtils;
import com.google.android.material.internal.TouchObserverFrameLayout;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MaterialBackHandler;
import com.google.android.material.motion.MaterialBackOrchestrator;
import com.google.android.material.motion.MaterialMainContainerBackHelper;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

public class SearchView extends FrameLayout implements CoordinatorLayout.AttachedBehavior, MaterialBackHandler {
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_SearchView;
  
  private static final long TALKBACK_FOCUS_CHANGE_DELAY_MS = 100L;
  
  private boolean animatedMenuItems;
  
  private boolean animatedNavigationIcon;
  
  private boolean autoShowKeyboard;
  
  private final boolean backHandlingEnabled;
  
  private final MaterialBackOrchestrator backOrchestrator = new MaterialBackOrchestrator((View)this);
  
  private final int backgroundColor;
  
  final View backgroundView;
  
  private Map<View, Integer> childImportantForAccessibilityMap;
  
  final ImageButton clearButton;
  
  final TouchObserverFrameLayout contentContainer;
  
  private TransitionState currentTransitionState = TransitionState.HIDDEN;
  
  final View divider;
  
  final Toolbar dummyToolbar;
  
  final EditText editText;
  
  private final ElevationOverlayProvider elevationOverlayProvider;
  
  final FrameLayout headerContainer;
  
  private final boolean layoutInflated;
  
  final ClippableRoundedCornerLayout rootView;
  
  final View scrim;
  
  private SearchBar searchBar;
  
  final TextView searchPrefix;
  
  private final SearchViewAnimationHelper searchViewAnimationHelper;
  
  private int softInputMode = 16;
  
  final View statusBarSpacer;
  
  private boolean statusBarSpacerEnabledOverride;
  
  final LinearLayout textContainer;
  
  final MaterialToolbar toolbar;
  
  final FrameLayout toolbarContainer;
  
  private final Set<TransitionListener> transitionListeners = new LinkedHashSet<>();
  
  private boolean useWindowInsetsController;
  
  public SearchView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public SearchView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialSearchViewStyle);
  }
  
  public SearchView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.SearchView, paramInt, i, new int[0]);
    this.backgroundColor = typedArray.getColor(R.styleable.SearchView_backgroundTint, 0);
    i = typedArray.getResourceId(R.styleable.SearchView_headerLayout, -1);
    paramInt = typedArray.getResourceId(R.styleable.SearchView_android_textAppearance, -1);
    String str3 = typedArray.getString(R.styleable.SearchView_android_text);
    String str1 = typedArray.getString(R.styleable.SearchView_android_hint);
    String str2 = typedArray.getString(R.styleable.SearchView_searchPrefixText);
    boolean bool1 = typedArray.getBoolean(R.styleable.SearchView_useDrawerArrowDrawable, false);
    this.animatedNavigationIcon = typedArray.getBoolean(R.styleable.SearchView_animateNavigationIcon, true);
    this.animatedMenuItems = typedArray.getBoolean(R.styleable.SearchView_animateMenuItems, true);
    boolean bool2 = typedArray.getBoolean(R.styleable.SearchView_hideNavigationIcon, false);
    this.autoShowKeyboard = typedArray.getBoolean(R.styleable.SearchView_autoShowKeyboard, true);
    this.backHandlingEnabled = typedArray.getBoolean(R.styleable.SearchView_backHandlingEnabled, true);
    typedArray.recycle();
    LayoutInflater.from(paramContext).inflate(R.layout.mtrl_search_view, (ViewGroup)this);
    this.layoutInflated = true;
    this.scrim = findViewById(R.id.open_search_view_scrim);
    this.rootView = (ClippableRoundedCornerLayout)findViewById(R.id.open_search_view_root);
    this.backgroundView = findViewById(R.id.open_search_view_background);
    this.statusBarSpacer = findViewById(R.id.open_search_view_status_bar_spacer);
    this.headerContainer = (FrameLayout)findViewById(R.id.open_search_view_header_container);
    this.toolbarContainer = (FrameLayout)findViewById(R.id.open_search_view_toolbar_container);
    this.toolbar = (MaterialToolbar)findViewById(R.id.open_search_view_toolbar);
    this.dummyToolbar = (Toolbar)findViewById(R.id.open_search_view_dummy_toolbar);
    this.searchPrefix = (TextView)findViewById(R.id.open_search_view_search_prefix);
    this.textContainer = (LinearLayout)findViewById(R.id.open_search_view_text_container);
    this.editText = (EditText)findViewById(R.id.open_search_view_edit_text);
    this.clearButton = (ImageButton)findViewById(R.id.open_search_view_clear_button);
    this.divider = findViewById(R.id.open_search_view_divider);
    this.contentContainer = (TouchObserverFrameLayout)findViewById(R.id.open_search_view_content_container);
    this.searchViewAnimationHelper = new SearchViewAnimationHelper(this);
    this.elevationOverlayProvider = new ElevationOverlayProvider(paramContext);
    setUpRootView();
    setUpBackgroundViewElevationOverlay();
    setUpHeaderLayout(i);
    setSearchPrefixText(str2);
    setUpEditText(paramInt, str3, str1);
    setUpBackButton(bool1, bool2);
    setUpClearButton();
    setUpContentOnTouchListener();
    setUpInsetListeners();
  }
  
  private Window getActivityWindow() {
    Window window;
    Activity activity = ContextUtils.getActivity(getContext());
    if (activity == null) {
      activity = null;
    } else {
      window = activity.getWindow();
    } 
    return window;
  }
  
  private float getOverlayElevation() {
    SearchBar searchBar = this.searchBar;
    return (searchBar != null) ? searchBar.getCompatElevation() : getResources().getDimension(R.dimen.m3_searchview_elevation);
  }
  
  private int getStatusBarHeight() {
    int i = getResources().getIdentifier("status_bar_height", "dimen", "android");
    return (i > 0) ? getResources().getDimensionPixelSize(i) : 0;
  }
  
  private boolean isHiddenOrHiding() {
    return (this.currentTransitionState.equals(TransitionState.HIDDEN) || this.currentTransitionState.equals(TransitionState.HIDING));
  }
  
  private boolean isNavigationIconDrawerArrowDrawable(Toolbar paramToolbar) {
    return DrawableCompat.unwrap(paramToolbar.getNavigationIcon()) instanceof DrawerArrowDrawable;
  }
  
  private void setStatusBarSpacerEnabledInternal(boolean paramBoolean) {
    byte b;
    View view = this.statusBarSpacer;
    if (paramBoolean) {
      b = 0;
    } else {
      b = 8;
    } 
    view.setVisibility(b);
  }
  
  private void setTransitionState(TransitionState paramTransitionState, boolean paramBoolean) {
    if (this.currentTransitionState.equals(paramTransitionState))
      return; 
    if (paramBoolean)
      updateModalForAccessibility(paramTransitionState); 
    TransitionState transitionState = this.currentTransitionState;
    this.currentTransitionState = paramTransitionState;
    Iterator<?> iterator = (new LinkedHashSet(this.transitionListeners)).iterator();
    while (iterator.hasNext())
      ((TransitionListener)iterator.next()).onStateChanged(this, transitionState, paramTransitionState); 
    updateListeningForBackCallbacks(paramTransitionState);
    if (this.searchBar != null && paramTransitionState == TransitionState.HIDDEN)
      this.searchBar.sendAccessibilityEvent(8); 
  }
  
  private void setUpBackButton(boolean paramBoolean1, boolean paramBoolean2) {
    if (paramBoolean2) {
      this.toolbar.setNavigationIcon(null);
      return;
    } 
    this.toolbar.setNavigationOnClickListener(new SearchView$$ExternalSyntheticLambda10(this));
    if (paramBoolean1) {
      DrawerArrowDrawable drawerArrowDrawable = new DrawerArrowDrawable(getContext());
      drawerArrowDrawable.setColor(MaterialColors.getColor((View)this, R.attr.colorOnSurface));
      this.toolbar.setNavigationIcon((Drawable)drawerArrowDrawable);
    } 
  }
  
  private void setUpBackgroundViewElevationOverlay() {
    setUpBackgroundViewElevationOverlay(getOverlayElevation());
  }
  
  private void setUpBackgroundViewElevationOverlay(float paramFloat) {
    ElevationOverlayProvider elevationOverlayProvider = this.elevationOverlayProvider;
    if (elevationOverlayProvider != null && this.backgroundView != null) {
      int i = elevationOverlayProvider.compositeOverlayIfNeeded(this.backgroundColor, paramFloat);
      this.backgroundView.setBackgroundColor(i);
    } 
  }
  
  private void setUpClearButton() {
    this.clearButton.setOnClickListener(new SearchView$$ExternalSyntheticLambda2(this));
    this.editText.addTextChangedListener(new TextWatcher() {
          final SearchView this$0;
          
          public void afterTextChanged(Editable param1Editable) {}
          
          public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
          
          public void onTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {
            ImageButton imageButton = SearchView.this.clearButton;
            if (param1CharSequence.length() > 0) {
              param1Int1 = 0;
            } else {
              param1Int1 = 8;
            } 
            imageButton.setVisibility(param1Int1);
          }
        });
  }
  
  private void setUpContentOnTouchListener() {
    this.contentContainer.setOnTouchListener(new SearchView$$ExternalSyntheticLambda9(this));
  }
  
  private void setUpDividerInsetListener() {
    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)this.divider.getLayoutParams();
    int j = marginLayoutParams.leftMargin;
    int i = marginLayoutParams.rightMargin;
    ViewCompat.setOnApplyWindowInsetsListener(this.divider, new SearchView$$ExternalSyntheticLambda0(marginLayoutParams, j, i));
  }
  
  private void setUpEditText(int paramInt, String paramString1, String paramString2) {
    if (paramInt != -1)
      TextViewCompat.setTextAppearance((TextView)this.editText, paramInt); 
    this.editText.setText(paramString1);
    this.editText.setHint(paramString2);
  }
  
  private void setUpHeaderLayout(int paramInt) {
    if (paramInt != -1)
      addHeaderView(LayoutInflater.from(getContext()).inflate(paramInt, (ViewGroup)this.headerContainer, false)); 
  }
  
  private void setUpInsetListeners() {
    setUpToolbarInsetListener();
    setUpDividerInsetListener();
    setUpStatusBarSpacerInsetListener();
  }
  
  private void setUpRootView() {
    this.rootView.setOnTouchListener(new SearchView$$ExternalSyntheticLambda8());
  }
  
  private void setUpStatusBarSpacer(int paramInt) {
    if ((this.statusBarSpacer.getLayoutParams()).height != paramInt) {
      (this.statusBarSpacer.getLayoutParams()).height = paramInt;
      this.statusBarSpacer.requestLayout();
    } 
  }
  
  private void setUpStatusBarSpacerInsetListener() {
    setUpStatusBarSpacer(getStatusBarHeight());
    ViewCompat.setOnApplyWindowInsetsListener(this.statusBarSpacer, new SearchView$$ExternalSyntheticLambda5(this));
  }
  
  private void setUpToolbarInsetListener() {
    ViewUtils.doOnApplyWindowInsets((View)this.toolbar, new SearchView$$ExternalSyntheticLambda4(this));
  }
  
  private void updateChildImportantForAccessibility(ViewGroup paramViewGroup, boolean paramBoolean) {
    for (byte b = 0; b < paramViewGroup.getChildCount(); b++) {
      View view = paramViewGroup.getChildAt(b);
      if (view != this)
        if (view.findViewById(this.rootView.getId()) != null) {
          updateChildImportantForAccessibility((ViewGroup)view, paramBoolean);
        } else if (!paramBoolean) {
          Map<View, Integer> map = this.childImportantForAccessibilityMap;
          if (map != null && map.containsKey(view))
            view.setImportantForAccessibility(((Integer)this.childImportantForAccessibilityMap.get(view)).intValue()); 
        } else {
          this.childImportantForAccessibilityMap.put(view, Integer.valueOf(view.getImportantForAccessibility()));
          view.setImportantForAccessibility(4);
        }  
    } 
  }
  
  private void updateListeningForBackCallbacks(TransitionState paramTransitionState) {
    if (this.searchBar != null && this.backHandlingEnabled)
      if (paramTransitionState.equals(TransitionState.SHOWN)) {
        this.backOrchestrator.startListeningForBackCallbacks();
      } else if (paramTransitionState.equals(TransitionState.HIDDEN)) {
        this.backOrchestrator.stopListeningForBackCallbacks();
      }  
  }
  
  private void updateModalForAccessibility(TransitionState paramTransitionState) {
    if (paramTransitionState == TransitionState.SHOWN) {
      setModalForAccessibility(true);
    } else if (paramTransitionState == TransitionState.HIDDEN) {
      setModalForAccessibility(false);
    } 
  }
  
  private void updateNavigationIconIfNeeded() {
    MaterialToolbar materialToolbar = this.toolbar;
    if (materialToolbar == null)
      return; 
    if (isNavigationIconDrawerArrowDrawable((Toolbar)materialToolbar))
      return; 
    int i = getDefaultNavigationIconResource();
    if (this.searchBar == null) {
      this.toolbar.setNavigationIcon(i);
    } else {
      Drawable drawable = DrawableCompat.wrap(AppCompatResources.getDrawable(getContext(), i).mutate());
      if (this.toolbar.getNavigationIconTint() != null)
        drawable.setTint(this.toolbar.getNavigationIconTint().intValue()); 
      DrawableCompat.setLayoutDirection(drawable, getLayoutDirection());
      this.toolbar.setNavigationIcon((Drawable)new FadeThroughDrawable(this.searchBar.getNavigationIcon(), drawable));
      updateNavigationIconProgressIfNeeded();
    } 
  }
  
  private void updateNavigationIconProgressIfNeeded() {
    boolean bool;
    ImageButton imageButton = ToolbarUtils.getNavigationIconButton((Toolbar)this.toolbar);
    if (imageButton == null)
      return; 
    if (this.rootView.getVisibility() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    Drawable drawable = DrawableCompat.unwrap(imageButton.getDrawable());
    if (drawable instanceof DrawerArrowDrawable)
      ((DrawerArrowDrawable)drawable).setProgress(bool); 
    if (drawable instanceof FadeThroughDrawable)
      ((FadeThroughDrawable)drawable).setProgress(bool); 
  }
  
  public void addHeaderView(View paramView) {
    this.headerContainer.addView(paramView);
    this.headerContainer.setVisibility(0);
  }
  
  public void addTransitionListener(TransitionListener paramTransitionListener) {
    this.transitionListeners.add(paramTransitionListener);
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    if (this.layoutInflated) {
      this.contentContainer.addView(paramView, paramInt, paramLayoutParams);
    } else {
      super.addView(paramView, paramInt, paramLayoutParams);
    } 
  }
  
  public void cancelBackProgress() {
    if (!isHiddenOrHiding() && this.searchBar != null && Build.VERSION.SDK_INT >= 34)
      this.searchViewAnimationHelper.cancelBackProgress(); 
  }
  
  public void clearFocusAndHideKeyboard() {
    this.editText.post(new SearchView$$ExternalSyntheticLambda11(this));
  }
  
  public void clearText() {
    this.editText.setText("");
  }
  
  MaterialMainContainerBackHelper getBackHelper() {
    return this.searchViewAnimationHelper.getBackHelper();
  }
  
  public CoordinatorLayout.Behavior<SearchView> getBehavior() {
    return new Behavior();
  }
  
  public TransitionState getCurrentTransitionState() {
    return this.currentTransitionState;
  }
  
  protected int getDefaultNavigationIconResource() {
    return R.drawable.ic_arrow_back_black_24;
  }
  
  public EditText getEditText() {
    return this.editText;
  }
  
  public CharSequence getHint() {
    return this.editText.getHint();
  }
  
  public TextView getSearchPrefix() {
    return this.searchPrefix;
  }
  
  public CharSequence getSearchPrefixText() {
    return this.searchPrefix.getText();
  }
  
  public int getSoftInputMode() {
    return this.softInputMode;
  }
  
  public Editable getText() {
    return this.editText.getText();
  }
  
  public Toolbar getToolbar() {
    return (Toolbar)this.toolbar;
  }
  
  public void handleBackInvoked() {
    if (isHiddenOrHiding())
      return; 
    BackEventCompat backEventCompat = this.searchViewAnimationHelper.onHandleBackInvoked();
    if (Build.VERSION.SDK_INT >= 34 && this.searchBar != null && backEventCompat != null) {
      this.searchViewAnimationHelper.finishBackProgress();
    } else {
      hide();
    } 
  }
  
  public void hide() {
    if (!this.currentTransitionState.equals(TransitionState.HIDDEN) && !this.currentTransitionState.equals(TransitionState.HIDING)) {
      SearchBar searchBar = this.searchBar;
      if (searchBar != null && searchBar.isAttachedToWindow()) {
        this.searchBar.setPlaceholderText(this.editText.getText().toString());
        searchBar = this.searchBar;
        SearchViewAnimationHelper searchViewAnimationHelper = this.searchViewAnimationHelper;
        Objects.requireNonNull(searchViewAnimationHelper);
        searchBar.post(new SearchView$$ExternalSyntheticLambda1(searchViewAnimationHelper));
      } else {
        this.searchViewAnimationHelper.hide();
      } 
    } 
  }
  
  public void inflateMenu(int paramInt) {
    this.toolbar.inflateMenu(paramInt);
  }
  
  boolean isAdjustNothingSoftInputMode() {
    boolean bool;
    if (this.softInputMode == 48) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isAnimatedNavigationIcon() {
    return this.animatedNavigationIcon;
  }
  
  public boolean isAutoShowKeyboard() {
    return this.autoShowKeyboard;
  }
  
  public boolean isMenuItemsAnimated() {
    return this.animatedMenuItems;
  }
  
  public boolean isSetupWithSearchBar() {
    boolean bool;
    if (this.searchBar != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isShowing() {
    return (this.currentTransitionState.equals(TransitionState.SHOWN) || this.currentTransitionState.equals(TransitionState.SHOWING));
  }
  
  public boolean isUseWindowInsetsController() {
    return this.useWindowInsetsController;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this);
    TransitionState transitionState = getCurrentTransitionState();
    updateModalForAccessibility(transitionState);
    updateListeningForBackCallbacks(transitionState);
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    setModalForAccessibility(false);
    this.backOrchestrator.stopListeningForBackCallbacks();
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    updateSoftInputMode();
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    boolean bool;
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    setText(savedState.text);
    if (savedState.visibility == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    setVisible(bool);
  }
  
  protected Parcelable onSaveInstanceState() {
    String str;
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    Editable editable = getText();
    if (editable == null) {
      editable = null;
    } else {
      str = editable.toString();
    } 
    savedState.text = str;
    savedState.visibility = this.rootView.getVisibility();
    return (Parcelable)savedState;
  }
  
  public void removeAllHeaderViews() {
    this.headerContainer.removeAllViews();
    this.headerContainer.setVisibility(8);
  }
  
  public void removeHeaderView(View paramView) {
    this.headerContainer.removeView(paramView);
    if (this.headerContainer.getChildCount() == 0)
      this.headerContainer.setVisibility(8); 
  }
  
  public void removeTransitionListener(TransitionListener paramTransitionListener) {
    this.transitionListeners.remove(paramTransitionListener);
  }
  
  public void requestFocusAndShowKeyboard() {
    this.editText.postDelayed(new SearchView$$ExternalSyntheticLambda3(this), 100L);
  }
  
  void requestFocusAndShowKeyboardIfNeeded() {
    if (this.autoShowKeyboard)
      requestFocusAndShowKeyboard(); 
  }
  
  public void setAnimatedNavigationIcon(boolean paramBoolean) {
    this.animatedNavigationIcon = paramBoolean;
  }
  
  public void setAutoShowKeyboard(boolean paramBoolean) {
    this.autoShowKeyboard = paramBoolean;
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    setUpBackgroundViewElevationOverlay(paramFloat);
  }
  
  public void setHint(int paramInt) {
    this.editText.setHint(paramInt);
  }
  
  public void setHint(CharSequence paramCharSequence) {
    this.editText.setHint(paramCharSequence);
  }
  
  public void setMenuItemsAnimated(boolean paramBoolean) {
    this.animatedMenuItems = paramBoolean;
  }
  
  public void setModalForAccessibility(boolean paramBoolean) {
    ViewGroup viewGroup = (ViewGroup)getRootView();
    if (paramBoolean)
      this.childImportantForAccessibilityMap = new HashMap<>(viewGroup.getChildCount()); 
    updateChildImportantForAccessibility(viewGroup, paramBoolean);
    if (!paramBoolean)
      this.childImportantForAccessibilityMap = null; 
  }
  
  public void setOnMenuItemClickListener(Toolbar.OnMenuItemClickListener paramOnMenuItemClickListener) {
    this.toolbar.setOnMenuItemClickListener(paramOnMenuItemClickListener);
  }
  
  public void setSearchPrefixText(CharSequence paramCharSequence) {
    boolean bool;
    this.searchPrefix.setText(paramCharSequence);
    TextView textView = this.searchPrefix;
    if (TextUtils.isEmpty(paramCharSequence)) {
      bool = true;
    } else {
      bool = false;
    } 
    textView.setVisibility(bool);
  }
  
  public void setStatusBarSpacerEnabled(boolean paramBoolean) {
    this.statusBarSpacerEnabledOverride = true;
    setStatusBarSpacerEnabledInternal(paramBoolean);
  }
  
  public void setText(int paramInt) {
    this.editText.setText(paramInt);
  }
  
  public void setText(CharSequence paramCharSequence) {
    this.editText.setText(paramCharSequence);
  }
  
  public void setToolbarTouchscreenBlocksFocus(boolean paramBoolean) {
    this.toolbar.setTouchscreenBlocksFocus(paramBoolean);
  }
  
  void setTransitionState(TransitionState paramTransitionState) {
    setTransitionState(paramTransitionState, true);
  }
  
  public void setUseWindowInsetsController(boolean paramBoolean) {
    this.useWindowInsetsController = paramBoolean;
  }
  
  public void setVisible(boolean paramBoolean) {
    boolean bool;
    TransitionState transitionState;
    int i = this.rootView.getVisibility();
    boolean bool1 = true;
    if (i == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    ClippableRoundedCornerLayout clippableRoundedCornerLayout = this.rootView;
    if (paramBoolean) {
      i = 0;
    } else {
      i = 8;
    } 
    clippableRoundedCornerLayout.setVisibility(i);
    updateNavigationIconProgressIfNeeded();
    if (paramBoolean) {
      transitionState = TransitionState.SHOWN;
    } else {
      transitionState = TransitionState.HIDDEN;
    } 
    if (bool != paramBoolean) {
      paramBoolean = bool1;
    } else {
      paramBoolean = false;
    } 
    setTransitionState(transitionState, paramBoolean);
  }
  
  public void setupWithSearchBar(SearchBar paramSearchBar) {
    this.searchBar = paramSearchBar;
    this.searchViewAnimationHelper.setSearchBar(paramSearchBar);
    if (paramSearchBar != null) {
      paramSearchBar.setOnClickListener(new SearchView$$ExternalSyntheticLambda6(this));
      if (Build.VERSION.SDK_INT >= 34)
        try {
          SearchView$$ExternalSyntheticLambda7 searchView$$ExternalSyntheticLambda7 = new SearchView$$ExternalSyntheticLambda7();
          this(this);
          paramSearchBar.setHandwritingDelegatorCallback(searchView$$ExternalSyntheticLambda7);
          this.editText.setIsHandwritingDelegate(true);
        } catch (LinkageError linkageError) {} 
    } 
    updateNavigationIconIfNeeded();
    setUpBackgroundViewElevationOverlay();
    updateListeningForBackCallbacks(getCurrentTransitionState());
  }
  
  public void show() {
    if (!this.currentTransitionState.equals(TransitionState.SHOWN) && !this.currentTransitionState.equals(TransitionState.SHOWING))
      this.searchViewAnimationHelper.show(); 
  }
  
  public void startBackProgress(BackEventCompat paramBackEventCompat) {
    if (!isHiddenOrHiding()) {
      SearchBar searchBar = this.searchBar;
      if (searchBar != null) {
        if (searchBar != null)
          searchBar.setPlaceholderText(this.editText.getText().toString()); 
        this.searchViewAnimationHelper.startBackProgress(paramBackEventCompat);
      } 
    } 
  }
  
  public void updateBackProgress(BackEventCompat paramBackEventCompat) {
    if (!isHiddenOrHiding() && this.searchBar != null && Build.VERSION.SDK_INT >= 34)
      this.searchViewAnimationHelper.updateBackProgress(paramBackEventCompat); 
  }
  
  public void updateSoftInputMode() {
    Window window = getActivityWindow();
    if (window != null)
      this.softInputMode = (window.getAttributes()).softInputMode; 
  }
  
  public static class Behavior extends CoordinatorLayout.Behavior<SearchView> {
    public Behavior() {}
    
    public Behavior(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
    }
    
    public boolean onDependentViewChanged(CoordinatorLayout param1CoordinatorLayout, SearchView param1SearchView, View param1View) {
      if (!param1SearchView.isSetupWithSearchBar() && param1View instanceof SearchBar)
        param1SearchView.setupWithSearchBar((SearchBar)param1View); 
      return false;
    }
  }
  
  static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public SearchView.SavedState createFromParcel(Parcel param2Parcel) {
          return new SearchView.SavedState(param2Parcel);
        }
        
        public SearchView.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new SearchView.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public SearchView.SavedState[] newArray(int param2Int) {
          return new SearchView.SavedState[param2Int];
        }
      };
    
    String text;
    
    int visibility;
    
    public SavedState(Parcel param1Parcel) {
      this(param1Parcel, null);
    }
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      this.text = param1Parcel.readString();
      this.visibility = param1Parcel.readInt();
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeString(this.text);
      param1Parcel.writeInt(this.visibility);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public SearchView.SavedState createFromParcel(Parcel param1Parcel) {
      return new SearchView.SavedState(param1Parcel);
    }
    
    public SearchView.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new SearchView.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public SearchView.SavedState[] newArray(int param1Int) {
      return new SearchView.SavedState[param1Int];
    }
  }
  
  public static interface TransitionListener {
    void onStateChanged(SearchView param1SearchView, SearchView.TransitionState param1TransitionState1, SearchView.TransitionState param1TransitionState2);
  }
  
  public enum TransitionState {
    HIDDEN, HIDING, SHOWING, SHOWN;
    
    private static final TransitionState[] $VALUES;
    
    static {
      $VALUES = $values();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\search\SearchView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */