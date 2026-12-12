package com.ashokvarma.bottomnavigation;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.coordinatorlayout.widget.CoordinatorLayout.DefaultBehavior;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.ViewPropertyAnimatorCompat;
import androidx.interpolator.view.animation.LinearOutSlowInInterpolator;
import com.ashokvarma.bottomnavigation.behaviour.BottomNavBarFabBehaviour;
import com.ashokvarma.bottomnavigation.behaviour.BottomVerticalScrollBehavior;
import com.ashokvarma.bottomnavigation.utils.Utils;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import java.util.ArrayList;

@DefaultBehavior(BottomVerticalScrollBehavior.class)
public class BottomNavigationBar extends FrameLayout {
  public static final int BACKGROUND_STYLE_DEFAULT = 0;
  
  public static final int BACKGROUND_STYLE_RIPPLE = 2;
  
  public static final int BACKGROUND_STYLE_STATIC = 1;
  
  private static final int DEFAULT_ANIMATION_DURATION = 200;
  
  private static final int DEFAULT_SELECTED_POSITION = -1;
  
  private static final int FAB_BEHAVIOUR_DISAPPEAR = 1;
  
  private static final int FAB_BEHAVIOUR_TRANSLATE_AND_STICK = 0;
  
  private static final int FAB_BEHAVIOUR_TRANSLATE_OUT = 2;
  
  private static final Interpolator INTERPOLATOR = (Interpolator)new LinearOutSlowInInterpolator();
  
  private static final int MAX_SIZE = 5;
  
  private static final int MIN_SIZE = 3;
  
  public static final int MODE_DEFAULT = 0;
  
  public static final int MODE_FIXED = 1;
  
  public static final int MODE_FIXED_NO_TITLE = 3;
  
  public static final int MODE_SHIFTING = 2;
  
  public static final int MODE_SHIFTING_NO_TITLE = 4;
  
  private int mActiveColor;
  
  private int mAnimationDuration = 200;
  
  private boolean mAutoHideEnabled;
  
  private int mBackgroundColor;
  
  private FrameLayout mBackgroundOverlay;
  
  private int mBackgroundStyle = 0;
  
  ArrayList<BottomNavigationItem> mBottomNavigationItems = new ArrayList<>();
  
  ArrayList<BottomNavigationTab> mBottomNavigationTabs = new ArrayList<>();
  
  private FrameLayout mContainer;
  
  private float mElevation;
  
  private int mFirstSelectedPosition = 0;
  
  private int mInActiveColor;
  
  private boolean mIsHidden = false;
  
  private int mMode = 0;
  
  private int mRippleAnimationDuration = 500;
  
  private boolean mScrollable = false;
  
  private int mSelectedPosition = -1;
  
  private LinearLayout mTabContainer;
  
  private OnTabSelectedListener mTabSelectedListener;
  
  private ViewPropertyAnimatorCompat mTranslationAnimator;
  
  public BottomNavigationBar(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BottomNavigationBar(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public BottomNavigationBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    parseAttrs(paramContext, paramAttributeSet);
    init();
  }
  
  public BottomNavigationBar(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    parseAttrs(paramContext, paramAttributeSet);
    init();
  }
  
  private void animateOffset(int paramInt) {
    ViewPropertyAnimatorCompat viewPropertyAnimatorCompat = this.mTranslationAnimator;
    if (viewPropertyAnimatorCompat == null) {
      viewPropertyAnimatorCompat = ViewCompat.animate((View)this);
      this.mTranslationAnimator = viewPropertyAnimatorCompat;
      viewPropertyAnimatorCompat.setDuration(this.mRippleAnimationDuration);
      this.mTranslationAnimator.setInterpolator(INTERPOLATOR);
    } else {
      viewPropertyAnimatorCompat.cancel();
    } 
    this.mTranslationAnimator.translationY(paramInt).start();
  }
  
  private void init() {
    setLayoutParams(new ViewGroup.LayoutParams(new ViewGroup.LayoutParams(-1, -2)));
    View view = LayoutInflater.from(getContext()).inflate(R.layout.bottom_navigation_bar_container, (ViewGroup)this, true);
    this.mBackgroundOverlay = (FrameLayout)view.findViewById(R.id.bottom_navigation_bar_overLay);
    this.mContainer = (FrameLayout)view.findViewById(R.id.bottom_navigation_bar_container);
    this.mTabContainer = (LinearLayout)view.findViewById(R.id.bottom_navigation_bar_item_container);
    setOutlineProvider(ViewOutlineProvider.BOUNDS);
    ViewCompat.setElevation((View)this, this.mElevation);
    setClipToPadding(false);
  }
  
  private void parseAttrs(Context paramContext, AttributeSet paramAttributeSet) {
    if (paramAttributeSet != null) {
      TypedArray typedArray = paramContext.getTheme().obtainStyledAttributes(paramAttributeSet, R.styleable.BottomNavigationBar, 0, 0);
      this.mActiveColor = typedArray.getColor(R.styleable.BottomNavigationBar_bnbActiveColor, Utils.fetchContextColor(paramContext, R.attr.colorAccent));
      this.mInActiveColor = typedArray.getColor(R.styleable.BottomNavigationBar_bnbInactiveColor, -3355444);
      this.mBackgroundColor = typedArray.getColor(R.styleable.BottomNavigationBar_bnbBackgroundColor, -1);
      this.mAutoHideEnabled = typedArray.getBoolean(R.styleable.BottomNavigationBar_bnbAutoHideEnabled, true);
      this.mElevation = typedArray.getDimension(R.styleable.BottomNavigationBar_bnbElevation, getResources().getDimension(R.dimen.bottom_navigation_elevation));
      setAnimationDuration(typedArray.getInt(R.styleable.BottomNavigationBar_bnbAnimationDuration, 200));
      int i = typedArray.getInt(R.styleable.BottomNavigationBar_bnbMode, 0);
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i != 4) {
              this.mMode = 0;
            } else {
              this.mMode = 4;
            } 
          } else {
            this.mMode = 3;
          } 
        } else {
          this.mMode = 2;
        } 
      } else {
        this.mMode = 1;
      } 
      i = typedArray.getInt(R.styleable.BottomNavigationBar_bnbBackgroundStyle, 0);
      if (i != 1) {
        if (i != 2) {
          this.mBackgroundStyle = 0;
        } else {
          this.mBackgroundStyle = 2;
        } 
      } else {
        this.mBackgroundStyle = 1;
      } 
      typedArray.recycle();
    } else {
      this.mActiveColor = Utils.fetchContextColor(paramContext, R.attr.colorAccent);
      this.mInActiveColor = -3355444;
      this.mBackgroundColor = -1;
      this.mElevation = getResources().getDimension(R.dimen.bottom_navigation_elevation);
    } 
  }
  
  private void selectTabInternal(int paramInt, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3) {
    int i = this.mSelectedPosition;
    if (i != paramInt) {
      int j = this.mBackgroundStyle;
      if (j == 1) {
        if (i != -1)
          ((BottomNavigationTab)this.mBottomNavigationTabs.get(i)).unSelect(true, this.mAnimationDuration); 
        ((BottomNavigationTab)this.mBottomNavigationTabs.get(paramInt)).select(true, this.mAnimationDuration);
      } else if (j == 2) {
        if (i != -1)
          ((BottomNavigationTab)this.mBottomNavigationTabs.get(i)).unSelect(false, this.mAnimationDuration); 
        ((BottomNavigationTab)this.mBottomNavigationTabs.get(paramInt)).select(false, this.mAnimationDuration);
        final BottomNavigationTab clickedView = this.mBottomNavigationTabs.get(paramInt);
        if (paramBoolean1) {
          this.mContainer.setBackgroundColor(bottomNavigationTab.getActiveColor());
          this.mBackgroundOverlay.setVisibility(8);
        } else {
          this.mBackgroundOverlay.post(new Runnable() {
                final BottomNavigationBar this$0;
                
                final BottomNavigationTab val$clickedView;
                
                public void run() {
                  BottomNavigationHelper.setBackgroundWithRipple((View)clickedView, (View)BottomNavigationBar.this.mContainer, (View)BottomNavigationBar.this.mBackgroundOverlay, clickedView.getActiveColor(), BottomNavigationBar.this.mRippleAnimationDuration);
                }
              });
        } 
      } 
      this.mSelectedPosition = paramInt;
    } 
    if (paramBoolean2)
      sendListenerCall(i, paramInt, paramBoolean3); 
  }
  
  private void sendListenerCall(int paramInt1, int paramInt2, boolean paramBoolean) {
    OnTabSelectedListener onTabSelectedListener = this.mTabSelectedListener;
    if (onTabSelectedListener != null)
      if (paramBoolean) {
        onTabSelectedListener.onTabSelected(paramInt2);
      } else if (paramInt1 == paramInt2) {
        onTabSelectedListener.onTabReselected(paramInt2);
      } else {
        onTabSelectedListener.onTabSelected(paramInt2);
        if (paramInt1 != -1)
          this.mTabSelectedListener.onTabUnselected(paramInt1); 
      }  
  }
  
  private void setFab(FloatingActionButton paramFloatingActionButton, int paramInt) {
    ViewGroup.LayoutParams layoutParams = paramFloatingActionButton.getLayoutParams();
    if (layoutParams != null && layoutParams instanceof CoordinatorLayout.LayoutParams)
      ((CoordinatorLayout.LayoutParams)layoutParams).setBehavior((CoordinatorLayout.Behavior)new BottomNavBarFabBehaviour()); 
  }
  
  private BottomNavigationBar setScrollable(boolean paramBoolean) {
    this.mScrollable = paramBoolean;
    return this;
  }
  
  private void setTranslationY(int paramInt, boolean paramBoolean) {
    if (paramBoolean) {
      animateOffset(paramInt);
    } else {
      ViewPropertyAnimatorCompat viewPropertyAnimatorCompat = this.mTranslationAnimator;
      if (viewPropertyAnimatorCompat != null)
        viewPropertyAnimatorCompat.cancel(); 
      setTranslationY(paramInt);
    } 
  }
  
  private void setUpTab(boolean paramBoolean, BottomNavigationTab paramBottomNavigationTab, BottomNavigationItem paramBottomNavigationItem, int paramInt1, int paramInt2) {
    paramBottomNavigationTab.setIsNoTitleMode(paramBoolean);
    paramBottomNavigationTab.setInactiveWidth(paramInt1);
    paramBottomNavigationTab.setActiveWidth(paramInt2);
    paramBottomNavigationTab.setPosition(this.mBottomNavigationItems.indexOf(paramBottomNavigationItem));
    paramBottomNavigationTab.setOnClickListener(new View.OnClickListener() {
          final BottomNavigationBar this$0;
          
          public void onClick(View param1View) {
            BottomNavigationTab bottomNavigationTab = (BottomNavigationTab)param1View;
            BottomNavigationBar.this.selectTabInternal(bottomNavigationTab.getPosition(), false, true, false);
          }
        });
    this.mBottomNavigationTabs.add(paramBottomNavigationTab);
    BottomNavigationHelper.bindTabWithData(paramBottomNavigationItem, paramBottomNavigationTab, this);
    paramInt1 = this.mBackgroundStyle;
    paramBoolean = true;
    if (paramInt1 != 1)
      paramBoolean = false; 
    paramBottomNavigationTab.initialise(paramBoolean);
    this.mTabContainer.addView((View)paramBottomNavigationTab);
  }
  
  public BottomNavigationBar addItem(BottomNavigationItem paramBottomNavigationItem) {
    this.mBottomNavigationItems.add(paramBottomNavigationItem);
    return this;
  }
  
  public void clearAll() {
    this.mTabContainer.removeAllViews();
    this.mBottomNavigationTabs.clear();
    this.mBottomNavigationItems.clear();
    this.mBackgroundOverlay.setVisibility(8);
    this.mContainer.setBackgroundColor(0);
    this.mSelectedPosition = -1;
  }
  
  public int getActiveColor() {
    return this.mActiveColor;
  }
  
  public int getAnimationDuration() {
    return this.mAnimationDuration;
  }
  
  public int getBackgroundColor() {
    return this.mBackgroundColor;
  }
  
  public int getCurrentSelectedPosition() {
    return this.mSelectedPosition;
  }
  
  public int getInActiveColor() {
    return this.mInActiveColor;
  }
  
  public void hide() {
    hide(true);
  }
  
  public void hide(boolean paramBoolean) {
    this.mIsHidden = true;
    setTranslationY(getHeight(), paramBoolean);
  }
  
  public void initialise() {
    this.mSelectedPosition = -1;
    this.mBottomNavigationTabs.clear();
    if (!this.mBottomNavigationItems.isEmpty()) {
      this.mTabContainer.removeAllViews();
      if (this.mMode == 0)
        if (this.mBottomNavigationItems.size() <= 3) {
          this.mMode = 1;
        } else {
          this.mMode = 2;
        }  
      if (this.mBackgroundStyle == 0)
        if (this.mMode == 1) {
          this.mBackgroundStyle = 1;
        } else {
          this.mBackgroundStyle = 2;
        }  
      if (this.mBackgroundStyle == 1) {
        this.mBackgroundOverlay.setVisibility(8);
        this.mContainer.setBackgroundColor(this.mBackgroundColor);
      } 
      int i = Utils.getScreenWidth(getContext());
      int j = this.mMode;
      if (j == 1 || j == 3) {
        i = BottomNavigationHelper.getMeasurementsForFixedMode(getContext(), i, this.mBottomNavigationItems.size(), this.mScrollable)[0];
        for (BottomNavigationItem bottomNavigationItem : this.mBottomNavigationItems) {
          boolean bool;
          FixedBottomNavigationTab fixedBottomNavigationTab = new FixedBottomNavigationTab(getContext());
          if (this.mMode == 3) {
            bool = true;
          } else {
            bool = false;
          } 
          setUpTab(bool, fixedBottomNavigationTab, bottomNavigationItem, i, i);
        } 
      } else if (j == 2 || j == 4) {
        int[] arrayOfInt = BottomNavigationHelper.getMeasurementsForShiftingMode(getContext(), i, this.mBottomNavigationItems.size(), this.mScrollable);
        i = arrayOfInt[0];
        j = arrayOfInt[1];
        for (BottomNavigationItem bottomNavigationItem : this.mBottomNavigationItems) {
          boolean bool;
          ShiftingBottomNavigationTab shiftingBottomNavigationTab = new ShiftingBottomNavigationTab(getContext());
          if (this.mMode == 4) {
            bool = true;
          } else {
            bool = false;
          } 
          setUpTab(bool, shiftingBottomNavigationTab, bottomNavigationItem, i, j);
        } 
      } 
      i = this.mBottomNavigationTabs.size();
      j = this.mFirstSelectedPosition;
      if (i > j) {
        selectTabInternal(j, true, false, false);
      } else if (!this.mBottomNavigationTabs.isEmpty()) {
        selectTabInternal(0, true, false, false);
      } 
    } 
  }
  
  public boolean isAutoHideEnabled() {
    return this.mAutoHideEnabled;
  }
  
  public boolean isHidden() {
    return this.mIsHidden;
  }
  
  public BottomNavigationBar removeItem(BottomNavigationItem paramBottomNavigationItem) {
    this.mBottomNavigationItems.remove(paramBottomNavigationItem);
    return this;
  }
  
  public void selectTab(int paramInt) {
    selectTab(paramInt, true);
  }
  
  public void selectTab(int paramInt, boolean paramBoolean) {
    selectTabInternal(paramInt, false, paramBoolean, paramBoolean);
  }
  
  public BottomNavigationBar setActiveColor(int paramInt) {
    this.mActiveColor = ContextCompat.getColor(getContext(), paramInt);
    return this;
  }
  
  public BottomNavigationBar setActiveColor(String paramString) {
    this.mActiveColor = Color.parseColor(paramString);
    return this;
  }
  
  public BottomNavigationBar setAnimationDuration(int paramInt) {
    this.mAnimationDuration = paramInt;
    this.mRippleAnimationDuration = (int)(paramInt * 2.5D);
    return this;
  }
  
  public void setAutoHideEnabled(boolean paramBoolean) {
    this.mAutoHideEnabled = paramBoolean;
  }
  
  public BottomNavigationBar setBackgroundStyle(int paramInt) {
    this.mBackgroundStyle = paramInt;
    return this;
  }
  
  public BottomNavigationBar setBarBackgroundColor(int paramInt) {
    this.mBackgroundColor = ContextCompat.getColor(getContext(), paramInt);
    return this;
  }
  
  public BottomNavigationBar setBarBackgroundColor(String paramString) {
    this.mBackgroundColor = Color.parseColor(paramString);
    return this;
  }
  
  public void setFab(FloatingActionButton paramFloatingActionButton) {
    ViewGroup.LayoutParams layoutParams = paramFloatingActionButton.getLayoutParams();
    if (layoutParams != null && layoutParams instanceof CoordinatorLayout.LayoutParams)
      ((CoordinatorLayout.LayoutParams)layoutParams).setBehavior((CoordinatorLayout.Behavior)new BottomNavBarFabBehaviour()); 
  }
  
  public BottomNavigationBar setFirstSelectedPosition(int paramInt) {
    this.mFirstSelectedPosition = paramInt;
    return this;
  }
  
  public BottomNavigationBar setInActiveColor(int paramInt) {
    this.mInActiveColor = ContextCompat.getColor(getContext(), paramInt);
    return this;
  }
  
  public BottomNavigationBar setInActiveColor(String paramString) {
    this.mInActiveColor = Color.parseColor(paramString);
    return this;
  }
  
  public BottomNavigationBar setMode(int paramInt) {
    this.mMode = paramInt;
    return this;
  }
  
  public BottomNavigationBar setTabSelectedListener(OnTabSelectedListener paramOnTabSelectedListener) {
    this.mTabSelectedListener = paramOnTabSelectedListener;
    return this;
  }
  
  public void show() {
    show(true);
  }
  
  public void show(boolean paramBoolean) {
    this.mIsHidden = false;
    setTranslationY(0, paramBoolean);
  }
  
  public void toggle() {
    toggle(true);
  }
  
  public void toggle(boolean paramBoolean) {
    if (this.mIsHidden) {
      show(paramBoolean);
    } else {
      hide(paramBoolean);
    } 
  }
  
  public static interface OnTabSelectedListener {
    void onTabReselected(int param1Int);
    
    void onTabSelected(int param1Int);
    
    void onTabUnselected(int param1Int);
  }
  
  public static class SimpleOnTabSelectedListener implements OnTabSelectedListener {
    public void onTabReselected(int param1Int) {}
    
    public void onTabSelected(int param1Int) {}
    
    public void onTabUnselected(int param1Int) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\BottomNavigationBar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */