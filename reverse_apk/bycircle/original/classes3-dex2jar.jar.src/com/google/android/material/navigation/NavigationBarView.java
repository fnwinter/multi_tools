package com.google.android.material.navigation;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.view.SupportMenuInflater;
import androidx.appcompat.view.menu.MenuBuilder;
import androidx.appcompat.view.menu.MenuView;
import androidx.customview.view.AbsSavedState;
import com.google.android.material.badge.BadgeDrawable;
import com.google.android.material.shape.MaterialShapeUtils;
import com.google.android.material.shape.ShapeAppearanceModel;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public abstract class NavigationBarView extends FrameLayout {
  public static final int ACTIVE_INDICATOR_WIDTH_MATCH_PARENT = -1;
  
  public static final int ACTIVE_INDICATOR_WIDTH_WRAP_CONTENT = -2;
  
  public static final int ITEM_GRAVITY_CENTER = 17;
  
  public static final int ITEM_GRAVITY_START_CENTER = 8388627;
  
  public static final int ITEM_GRAVITY_TOP_CENTER = 49;
  
  public static final int ITEM_ICON_GRAVITY_START = 1;
  
  public static final int ITEM_ICON_GRAVITY_TOP = 0;
  
  public static final int LABEL_VISIBILITY_AUTO = -1;
  
  public static final int LABEL_VISIBILITY_LABELED = 1;
  
  public static final int LABEL_VISIBILITY_SELECTED = 0;
  
  public static final int LABEL_VISIBILITY_UNLABELED = 2;
  
  private static final int MENU_PRESENTER_ID = 1;
  
  private final NavigationBarMenu menu;
  
  private MenuInflater menuInflater;
  
  private final NavigationBarMenuView menuView;
  
  private final NavigationBarPresenter presenter;
  
  private OnItemReselectedListener reselectedListener;
  
  private OnItemSelectedListener selectedListener;
  
  public NavigationBarView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: aload_1
    //   2: aload_2
    //   3: iload_3
    //   4: iload #4
    //   6: invokestatic wrap : (Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    //   9: aload_2
    //   10: iload_3
    //   11: invokespecial <init> : (Landroid/content/Context;Landroid/util/AttributeSet;I)V
    //   14: new com/google/android/material/navigation/NavigationBarPresenter
    //   17: dup
    //   18: invokespecial <init> : ()V
    //   21: astore #10
    //   23: aload_0
    //   24: aload #10
    //   26: putfield presenter : Lcom/google/android/material/navigation/NavigationBarPresenter;
    //   29: aload_0
    //   30: invokevirtual getContext : ()Landroid/content/Context;
    //   33: astore_1
    //   34: aload_1
    //   35: aload_2
    //   36: getstatic com/google/android/material/R$styleable.NavigationBarView : [I
    //   39: iload_3
    //   40: iload #4
    //   42: iconst_2
    //   43: newarray int
    //   45: dup
    //   46: iconst_0
    //   47: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextAppearanceInactive : I
    //   50: iastore
    //   51: dup
    //   52: iconst_1
    //   53: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextAppearanceActive : I
    //   56: iastore
    //   57: invokestatic obtainTintedStyledAttributes : (Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroidx/appcompat/widget/TintTypedArray;
    //   60: astore #7
    //   62: new com/google/android/material/navigation/NavigationBarMenu
    //   65: dup
    //   66: aload_1
    //   67: aload_0
    //   68: invokevirtual getClass : ()Ljava/lang/Class;
    //   71: aload_0
    //   72: invokevirtual getMaxItemCount : ()I
    //   75: aload_0
    //   76: invokevirtual isSubMenuSupported : ()Z
    //   79: invokespecial <init> : (Landroid/content/Context;Ljava/lang/Class;IZ)V
    //   82: astore #9
    //   84: aload_0
    //   85: aload #9
    //   87: putfield menu : Lcom/google/android/material/navigation/NavigationBarMenu;
    //   90: aload_0
    //   91: aload_1
    //   92: invokevirtual createNavigationBarMenuView : (Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarMenuView;
    //   95: astore #8
    //   97: aload_0
    //   98: aload #8
    //   100: putfield menuView : Lcom/google/android/material/navigation/NavigationBarMenuView;
    //   103: aload #8
    //   105: aload_0
    //   106: invokevirtual getSuggestedMinimumHeight : ()I
    //   109: invokevirtual setMinimumHeight : (I)V
    //   112: aload #8
    //   114: aload_0
    //   115: invokevirtual getCollapsedMaxItemCount : ()I
    //   118: invokevirtual setCollapsedMaxItemCount : (I)V
    //   121: aload #10
    //   123: aload #8
    //   125: invokevirtual setMenuView : (Lcom/google/android/material/navigation/NavigationBarMenuView;)V
    //   128: aload #10
    //   130: iconst_1
    //   131: invokevirtual setId : (I)V
    //   134: aload #8
    //   136: aload #10
    //   138: invokevirtual setPresenter : (Lcom/google/android/material/navigation/NavigationBarPresenter;)V
    //   141: aload #9
    //   143: aload #10
    //   145: invokevirtual addMenuPresenter : (Landroidx/appcompat/view/menu/MenuPresenter;)V
    //   148: aload #10
    //   150: aload_0
    //   151: invokevirtual getContext : ()Landroid/content/Context;
    //   154: aload #9
    //   156: invokevirtual initForMenu : (Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;)V
    //   159: aload #7
    //   161: getstatic com/google/android/material/R$styleable.NavigationBarView_itemIconTint : I
    //   164: invokevirtual hasValue : (I)Z
    //   167: ifeq -> 186
    //   170: aload #8
    //   172: aload #7
    //   174: getstatic com/google/android/material/R$styleable.NavigationBarView_itemIconTint : I
    //   177: invokevirtual getColorStateList : (I)Landroid/content/res/ColorStateList;
    //   180: invokevirtual setIconTintList : (Landroid/content/res/ColorStateList;)V
    //   183: goto -> 198
    //   186: aload #8
    //   188: aload #8
    //   190: ldc 16842808
    //   192: invokevirtual createDefaultColorStateList : (I)Landroid/content/res/ColorStateList;
    //   195: invokevirtual setIconTintList : (Landroid/content/res/ColorStateList;)V
    //   198: aload_0
    //   199: aload #7
    //   201: getstatic com/google/android/material/R$styleable.NavigationBarView_itemIconSize : I
    //   204: aload_0
    //   205: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   208: getstatic com/google/android/material/R$dimen.mtrl_navigation_bar_item_default_icon_size : I
    //   211: invokevirtual getDimensionPixelSize : (I)I
    //   214: invokevirtual getDimensionPixelSize : (II)I
    //   217: invokevirtual setItemIconSize : (I)V
    //   220: aload #7
    //   222: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextAppearanceInactive : I
    //   225: invokevirtual hasValue : (I)Z
    //   228: ifeq -> 244
    //   231: aload_0
    //   232: aload #7
    //   234: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextAppearanceInactive : I
    //   237: iconst_0
    //   238: invokevirtual getResourceId : (II)I
    //   241: invokevirtual setItemTextAppearanceInactive : (I)V
    //   244: aload #7
    //   246: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextAppearanceActive : I
    //   249: invokevirtual hasValue : (I)Z
    //   252: ifeq -> 268
    //   255: aload_0
    //   256: aload #7
    //   258: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextAppearanceActive : I
    //   261: iconst_0
    //   262: invokevirtual getResourceId : (II)I
    //   265: invokevirtual setItemTextAppearanceActive : (I)V
    //   268: aload #7
    //   270: getstatic com/google/android/material/R$styleable.NavigationBarView_horizontalItemTextAppearanceInactive : I
    //   273: invokevirtual hasValue : (I)Z
    //   276: ifeq -> 292
    //   279: aload_0
    //   280: aload #7
    //   282: getstatic com/google/android/material/R$styleable.NavigationBarView_horizontalItemTextAppearanceInactive : I
    //   285: iconst_0
    //   286: invokevirtual getResourceId : (II)I
    //   289: invokevirtual setHorizontalItemTextAppearanceInactive : (I)V
    //   292: aload #7
    //   294: getstatic com/google/android/material/R$styleable.NavigationBarView_horizontalItemTextAppearanceActive : I
    //   297: invokevirtual hasValue : (I)Z
    //   300: ifeq -> 316
    //   303: aload_0
    //   304: aload #7
    //   306: getstatic com/google/android/material/R$styleable.NavigationBarView_horizontalItemTextAppearanceActive : I
    //   309: iconst_0
    //   310: invokevirtual getResourceId : (II)I
    //   313: invokevirtual setHorizontalItemTextAppearanceActive : (I)V
    //   316: aload_0
    //   317: aload #7
    //   319: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextAppearanceActiveBoldEnabled : I
    //   322: iconst_1
    //   323: invokevirtual getBoolean : (IZ)Z
    //   326: invokevirtual setItemTextAppearanceActiveBoldEnabled : (Z)V
    //   329: aload #7
    //   331: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextColor : I
    //   334: invokevirtual hasValue : (I)Z
    //   337: ifeq -> 352
    //   340: aload_0
    //   341: aload #7
    //   343: getstatic com/google/android/material/R$styleable.NavigationBarView_itemTextColor : I
    //   346: invokevirtual getColorStateList : (I)Landroid/content/res/ColorStateList;
    //   349: invokevirtual setItemTextColor : (Landroid/content/res/ColorStateList;)V
    //   352: aload_0
    //   353: invokevirtual getBackground : ()Landroid/graphics/drawable/Drawable;
    //   356: astore #11
    //   358: aload #11
    //   360: invokestatic getColorStateListOrNull : (Landroid/graphics/drawable/Drawable;)Landroid/content/res/ColorStateList;
    //   363: astore #10
    //   365: aload #11
    //   367: ifnull -> 375
    //   370: aload #10
    //   372: ifnull -> 415
    //   375: new com/google/android/material/shape/MaterialShapeDrawable
    //   378: dup
    //   379: aload_1
    //   380: aload_2
    //   381: iload_3
    //   382: iload #4
    //   384: invokestatic builder : (Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    //   387: invokevirtual build : ()Lcom/google/android/material/shape/ShapeAppearanceModel;
    //   390: invokespecial <init> : (Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    //   393: astore_2
    //   394: aload #10
    //   396: ifnull -> 405
    //   399: aload_2
    //   400: aload #10
    //   402: invokevirtual setFillColor : (Landroid/content/res/ColorStateList;)V
    //   405: aload_2
    //   406: aload_1
    //   407: invokevirtual initializeElevationOverlay : (Landroid/content/Context;)V
    //   410: aload_0
    //   411: aload_2
    //   412: invokevirtual setBackground : (Landroid/graphics/drawable/Drawable;)V
    //   415: aload #7
    //   417: getstatic com/google/android/material/R$styleable.NavigationBarView_itemPaddingTop : I
    //   420: invokevirtual hasValue : (I)Z
    //   423: ifeq -> 439
    //   426: aload_0
    //   427: aload #7
    //   429: getstatic com/google/android/material/R$styleable.NavigationBarView_itemPaddingTop : I
    //   432: iconst_0
    //   433: invokevirtual getDimensionPixelSize : (II)I
    //   436: invokevirtual setItemPaddingTop : (I)V
    //   439: aload #7
    //   441: getstatic com/google/android/material/R$styleable.NavigationBarView_itemPaddingBottom : I
    //   444: invokevirtual hasValue : (I)Z
    //   447: ifeq -> 463
    //   450: aload_0
    //   451: aload #7
    //   453: getstatic com/google/android/material/R$styleable.NavigationBarView_itemPaddingBottom : I
    //   456: iconst_0
    //   457: invokevirtual getDimensionPixelSize : (II)I
    //   460: invokevirtual setItemPaddingBottom : (I)V
    //   463: aload #7
    //   465: getstatic com/google/android/material/R$styleable.NavigationBarView_activeIndicatorLabelPadding : I
    //   468: invokevirtual hasValue : (I)Z
    //   471: ifeq -> 487
    //   474: aload_0
    //   475: aload #7
    //   477: getstatic com/google/android/material/R$styleable.NavigationBarView_activeIndicatorLabelPadding : I
    //   480: iconst_0
    //   481: invokevirtual getDimensionPixelSize : (II)I
    //   484: invokevirtual setActiveIndicatorLabelPadding : (I)V
    //   487: aload #7
    //   489: getstatic com/google/android/material/R$styleable.NavigationBarView_iconLabelHorizontalSpacing : I
    //   492: invokevirtual hasValue : (I)Z
    //   495: ifeq -> 511
    //   498: aload_0
    //   499: aload #7
    //   501: getstatic com/google/android/material/R$styleable.NavigationBarView_iconLabelHorizontalSpacing : I
    //   504: iconst_0
    //   505: invokevirtual getDimensionPixelSize : (II)I
    //   508: invokevirtual setIconLabelHorizontalSpacing : (I)V
    //   511: aload #7
    //   513: getstatic com/google/android/material/R$styleable.NavigationBarView_elevation : I
    //   516: invokevirtual hasValue : (I)Z
    //   519: ifeq -> 536
    //   522: aload_0
    //   523: aload #7
    //   525: getstatic com/google/android/material/R$styleable.NavigationBarView_elevation : I
    //   528: iconst_0
    //   529: invokevirtual getDimensionPixelSize : (II)I
    //   532: i2f
    //   533: invokevirtual setElevation : (F)V
    //   536: aload_1
    //   537: aload #7
    //   539: getstatic com/google/android/material/R$styleable.NavigationBarView_backgroundTint : I
    //   542: invokestatic getColorStateList : (Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    //   545: astore_2
    //   546: aload_0
    //   547: invokevirtual getBackground : ()Landroid/graphics/drawable/Drawable;
    //   550: invokevirtual mutate : ()Landroid/graphics/drawable/Drawable;
    //   553: aload_2
    //   554: invokevirtual setTintList : (Landroid/content/res/ColorStateList;)V
    //   557: getstatic com/google/android/material/R$styleable.NavigationBarView_labelVisibilityMode : I
    //   560: istore #4
    //   562: iconst_m1
    //   563: istore_3
    //   564: aload_0
    //   565: aload #7
    //   567: iload #4
    //   569: iconst_m1
    //   570: invokevirtual getInteger : (II)I
    //   573: invokevirtual setLabelVisibilityMode : (I)V
    //   576: aload_0
    //   577: aload #7
    //   579: getstatic com/google/android/material/R$styleable.NavigationBarView_itemIconGravity : I
    //   582: iconst_0
    //   583: invokevirtual getInteger : (II)I
    //   586: invokevirtual setItemIconGravity : (I)V
    //   589: aload_0
    //   590: aload #7
    //   592: getstatic com/google/android/material/R$styleable.NavigationBarView_itemGravity : I
    //   595: bipush #49
    //   597: invokevirtual getInteger : (II)I
    //   600: invokevirtual setItemGravity : (I)V
    //   603: aload #7
    //   605: getstatic com/google/android/material/R$styleable.NavigationBarView_itemBackground : I
    //   608: iconst_0
    //   609: invokevirtual getResourceId : (II)I
    //   612: istore #4
    //   614: iload #4
    //   616: ifeq -> 629
    //   619: aload #8
    //   621: iload #4
    //   623: invokevirtual setItemBackgroundRes : (I)V
    //   626: goto -> 642
    //   629: aload_0
    //   630: aload_1
    //   631: aload #7
    //   633: getstatic com/google/android/material/R$styleable.NavigationBarView_itemRippleColor : I
    //   636: invokestatic getColorStateList : (Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    //   639: invokevirtual setItemRippleColor : (Landroid/content/res/ColorStateList;)V
    //   642: aload_0
    //   643: aload #7
    //   645: getstatic com/google/android/material/R$styleable.NavigationBarView_measureBottomPaddingFromLabelBaseline : I
    //   648: iconst_1
    //   649: invokevirtual getBoolean : (IZ)Z
    //   652: invokespecial setMeasureBottomPaddingFromLabelBaseline : (Z)V
    //   655: aload_0
    //   656: aload #7
    //   658: getstatic com/google/android/material/R$styleable.NavigationBarView_labelFontScalingEnabled : I
    //   661: iconst_0
    //   662: invokevirtual getBoolean : (IZ)Z
    //   665: invokevirtual setLabelFontScalingEnabled : (Z)V
    //   668: aload_0
    //   669: aload #7
    //   671: getstatic com/google/android/material/R$styleable.NavigationBarView_labelMaxLines : I
    //   674: iconst_1
    //   675: invokevirtual getInteger : (II)I
    //   678: invokevirtual setLabelMaxLines : (I)V
    //   681: aload #7
    //   683: getstatic com/google/android/material/R$styleable.NavigationBarView_itemActiveIndicatorStyle : I
    //   686: iconst_0
    //   687: invokevirtual getResourceId : (II)I
    //   690: istore #4
    //   692: iload #4
    //   694: ifeq -> 987
    //   697: aload_0
    //   698: iconst_1
    //   699: invokevirtual setItemActiveIndicatorEnabled : (Z)V
    //   702: aload_1
    //   703: iload #4
    //   705: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator : [I
    //   708: invokevirtual obtainStyledAttributes : (I[I)Landroid/content/res/TypedArray;
    //   711: astore #10
    //   713: aload #10
    //   715: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_android_width : I
    //   718: iconst_0
    //   719: invokevirtual getDimensionPixelSize : (II)I
    //   722: istore #5
    //   724: aload_0
    //   725: iload #5
    //   727: invokevirtual setItemActiveIndicatorWidth : (I)V
    //   730: aload_0
    //   731: aload #10
    //   733: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_android_height : I
    //   736: iconst_0
    //   737: invokevirtual getDimensionPixelSize : (II)I
    //   740: invokevirtual setItemActiveIndicatorHeight : (I)V
    //   743: aload #10
    //   745: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_marginHorizontal : I
    //   748: iconst_0
    //   749: invokevirtual getDimensionPixelOffset : (II)I
    //   752: istore #4
    //   754: aload_0
    //   755: iload #4
    //   757: invokevirtual setItemActiveIndicatorMarginHorizontal : (I)V
    //   760: aload #10
    //   762: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedWidth : I
    //   765: invokevirtual getString : (I)Ljava/lang/String;
    //   768: astore_2
    //   769: aload_2
    //   770: ifnull -> 816
    //   773: iconst_m1
    //   774: invokestatic valueOf : (I)Ljava/lang/String;
    //   777: aload_2
    //   778: invokevirtual equals : (Ljava/lang/Object;)Z
    //   781: ifeq -> 787
    //   784: goto -> 819
    //   787: bipush #-2
    //   789: invokestatic valueOf : (I)Ljava/lang/String;
    //   792: aload_2
    //   793: invokevirtual equals : (Ljava/lang/Object;)Z
    //   796: ifeq -> 802
    //   799: goto -> 816
    //   802: aload #10
    //   804: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedWidth : I
    //   807: bipush #-2
    //   809: invokevirtual getDimensionPixelSize : (II)I
    //   812: istore_3
    //   813: goto -> 819
    //   816: bipush #-2
    //   818: istore_3
    //   819: aload_0
    //   820: iload_3
    //   821: invokevirtual setItemActiveIndicatorExpandedWidth : (I)V
    //   824: aload_0
    //   825: aload #10
    //   827: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedHeight : I
    //   830: iload #5
    //   832: invokevirtual getDimensionPixelSize : (II)I
    //   835: invokevirtual setItemActiveIndicatorExpandedHeight : (I)V
    //   838: aload_0
    //   839: aload #10
    //   841: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedMarginHorizontal : I
    //   844: iload #4
    //   846: invokevirtual getDimensionPixelOffset : (II)I
    //   849: invokevirtual setItemActiveIndicatorExpandedMarginHorizontal : (I)V
    //   852: aload_0
    //   853: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   856: getstatic com/google/android/material/R$dimen.m3_navigation_item_leading_trailing_space : I
    //   859: invokevirtual getDimensionPixelSize : (I)I
    //   862: istore #4
    //   864: aload #10
    //   866: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedActiveIndicatorPaddingStart : I
    //   869: iload #4
    //   871: invokevirtual getDimensionPixelOffset : (II)I
    //   874: istore_3
    //   875: aload #10
    //   877: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedActiveIndicatorPaddingEnd : I
    //   880: iload #4
    //   882: invokevirtual getDimensionPixelOffset : (II)I
    //   885: istore #5
    //   887: aload_0
    //   888: invokevirtual getLayoutDirection : ()I
    //   891: iconst_1
    //   892: if_icmpne -> 902
    //   895: iload #5
    //   897: istore #4
    //   899: goto -> 905
    //   902: iload_3
    //   903: istore #4
    //   905: aload #10
    //   907: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedActiveIndicatorPaddingTop : I
    //   910: iconst_0
    //   911: invokevirtual getDimensionPixelOffset : (II)I
    //   914: istore #6
    //   916: aload_0
    //   917: invokevirtual getLayoutDirection : ()I
    //   920: iconst_1
    //   921: if_icmpne -> 927
    //   924: goto -> 930
    //   927: iload #5
    //   929: istore_3
    //   930: aload_0
    //   931: iload #4
    //   933: iload #6
    //   935: iload_3
    //   936: aload #10
    //   938: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_expandedActiveIndicatorPaddingBottom : I
    //   941: iconst_0
    //   942: invokevirtual getDimensionPixelOffset : (II)I
    //   945: invokevirtual setItemActiveIndicatorExpandedPadding : (IIII)V
    //   948: aload_0
    //   949: aload_1
    //   950: aload #10
    //   952: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_android_color : I
    //   955: invokestatic getColorStateList : (Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    //   958: invokevirtual setItemActiveIndicatorColor : (Landroid/content/res/ColorStateList;)V
    //   961: aload_0
    //   962: aload_1
    //   963: aload #10
    //   965: getstatic com/google/android/material/R$styleable.NavigationBarActiveIndicator_shapeAppearance : I
    //   968: iconst_0
    //   969: invokevirtual getResourceId : (II)I
    //   972: iconst_0
    //   973: invokestatic builder : (Landroid/content/Context;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    //   976: invokevirtual build : ()Lcom/google/android/material/shape/ShapeAppearanceModel;
    //   979: invokevirtual setItemActiveIndicatorShapeAppearance : (Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    //   982: aload #10
    //   984: invokevirtual recycle : ()V
    //   987: aload #7
    //   989: getstatic com/google/android/material/R$styleable.NavigationBarView_menu : I
    //   992: invokevirtual hasValue : (I)Z
    //   995: ifeq -> 1011
    //   998: aload_0
    //   999: aload #7
    //   1001: getstatic com/google/android/material/R$styleable.NavigationBarView_menu : I
    //   1004: iconst_0
    //   1005: invokevirtual getResourceId : (II)I
    //   1008: invokevirtual inflateMenu : (I)V
    //   1011: aload #7
    //   1013: invokevirtual recycle : ()V
    //   1016: aload_0
    //   1017: invokevirtual shouldAddMenuView : ()Z
    //   1020: ifne -> 1029
    //   1023: aload_0
    //   1024: aload #8
    //   1026: invokevirtual addView : (Landroid/view/View;)V
    //   1029: aload #9
    //   1031: new com/google/android/material/navigation/NavigationBarView$1
    //   1034: dup
    //   1035: aload_0
    //   1036: invokespecial <init> : (Lcom/google/android/material/navigation/NavigationBarView;)V
    //   1039: invokevirtual setCallback : (Landroidx/appcompat/view/menu/MenuBuilder$Callback;)V
    //   1042: return
  }
  
  private MenuInflater getMenuInflater() {
    if (this.menuInflater == null)
      this.menuInflater = (MenuInflater)new SupportMenuInflater(getContext()); 
    return this.menuInflater;
  }
  
  private void setMeasureBottomPaddingFromLabelBaseline(boolean paramBoolean) {
    this.menuView.setMeasurePaddingFromLabelBaseline(paramBoolean);
  }
  
  protected abstract NavigationBarMenuView createNavigationBarMenuView(Context paramContext);
  
  public int getActiveIndicatorLabelPadding() {
    return this.menuView.getActiveIndicatorLabelPadding();
  }
  
  public BadgeDrawable getBadge(int paramInt) {
    return this.menuView.getBadge(paramInt);
  }
  
  public int getCollapsedMaxItemCount() {
    return getMaxItemCount();
  }
  
  public int getHorizontalItemTextAppearanceActive() {
    return this.menuView.getHorizontalItemTextAppearanceActive();
  }
  
  public int getHorizontalItemTextAppearanceInactive() {
    return this.menuView.getHorizontalItemTextAppearanceInactive();
  }
  
  public int getIconLabelHorizontalSpacing() {
    return this.menuView.getIconLabelHorizontalSpacing();
  }
  
  public ColorStateList getItemActiveIndicatorColor() {
    return this.menuView.getItemActiveIndicatorColor();
  }
  
  public int getItemActiveIndicatorExpandedHeight() {
    return this.menuView.getItemActiveIndicatorExpandedHeight();
  }
  
  public int getItemActiveIndicatorExpandedMarginHorizontal() {
    return this.menuView.getItemActiveIndicatorExpandedMarginHorizontal();
  }
  
  public int getItemActiveIndicatorExpandedWidth() {
    return this.menuView.getItemActiveIndicatorExpandedWidth();
  }
  
  public int getItemActiveIndicatorHeight() {
    return this.menuView.getItemActiveIndicatorHeight();
  }
  
  public int getItemActiveIndicatorMarginHorizontal() {
    return this.menuView.getItemActiveIndicatorMarginHorizontal();
  }
  
  public ShapeAppearanceModel getItemActiveIndicatorShapeAppearance() {
    return this.menuView.getItemActiveIndicatorShapeAppearance();
  }
  
  public int getItemActiveIndicatorWidth() {
    return this.menuView.getItemActiveIndicatorWidth();
  }
  
  public Drawable getItemBackground() {
    return this.menuView.getItemBackground();
  }
  
  @Deprecated
  public int getItemBackgroundResource() {
    return this.menuView.getItemBackgroundRes();
  }
  
  public int getItemGravity() {
    return this.menuView.getItemGravity();
  }
  
  public int getItemIconGravity() {
    return this.menuView.getItemIconGravity();
  }
  
  public int getItemIconSize() {
    return this.menuView.getItemIconSize();
  }
  
  public ColorStateList getItemIconTintList() {
    return this.menuView.getIconTintList();
  }
  
  public int getItemPaddingBottom() {
    return this.menuView.getItemPaddingBottom();
  }
  
  public int getItemPaddingTop() {
    return this.menuView.getItemPaddingTop();
  }
  
  public ColorStateList getItemRippleColor() {
    return this.menuView.getItemRippleColor();
  }
  
  public int getItemTextAppearanceActive() {
    return this.menuView.getItemTextAppearanceActive();
  }
  
  public int getItemTextAppearanceInactive() {
    return this.menuView.getItemTextAppearanceInactive();
  }
  
  public ColorStateList getItemTextColor() {
    return this.menuView.getItemTextColor();
  }
  
  public int getLabelMaxLines(int paramInt) {
    return this.menuView.getLabelMaxLines();
  }
  
  public int getLabelVisibilityMode() {
    return this.menuView.getLabelVisibilityMode();
  }
  
  public abstract int getMaxItemCount();
  
  public Menu getMenu() {
    return (Menu)this.menu;
  }
  
  public MenuView getMenuView() {
    return this.menuView;
  }
  
  public ViewGroup getMenuViewGroup() {
    return this.menuView;
  }
  
  public BadgeDrawable getOrCreateBadge(int paramInt) {
    return this.menuView.getOrCreateBadge(paramInt);
  }
  
  public NavigationBarPresenter getPresenter() {
    return this.presenter;
  }
  
  public boolean getScaleLabelTextWithFont() {
    return this.menuView.getScaleLabelTextWithFont();
  }
  
  public int getSelectedItemId() {
    return this.menuView.getSelectedItemId();
  }
  
  public void inflateMenu(int paramInt) {
    this.presenter.setUpdateSuspended(true);
    getMenuInflater().inflate(paramInt, (Menu)this.menu);
    this.presenter.setUpdateSuspended(false);
    this.presenter.updateMenuView(true);
  }
  
  public boolean isItemActiveIndicatorEnabled() {
    return this.menuView.getItemActiveIndicatorEnabled();
  }
  
  protected boolean isSubMenuSupported() {
    return false;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    MaterialShapeUtils.setParentAbsoluteElevation((View)this);
  }
  
  protected void onRestoreInstanceState(Parcelable paramParcelable) {
    if (!(paramParcelable instanceof SavedState)) {
      super.onRestoreInstanceState(paramParcelable);
      return;
    } 
    SavedState savedState = (SavedState)paramParcelable;
    super.onRestoreInstanceState(savedState.getSuperState());
    this.menu.restorePresenterStates(savedState.menuPresenterState);
  }
  
  protected Parcelable onSaveInstanceState() {
    SavedState savedState = new SavedState(super.onSaveInstanceState());
    savedState.menuPresenterState = new Bundle();
    this.menu.savePresenterStates(savedState.menuPresenterState);
    return (Parcelable)savedState;
  }
  
  public void removeBadge(int paramInt) {
    this.menuView.removeBadge(paramInt);
  }
  
  public void setActiveIndicatorLabelPadding(int paramInt) {
    this.menuView.setActiveIndicatorLabelPadding(paramInt);
  }
  
  public void setElevation(float paramFloat) {
    super.setElevation(paramFloat);
    MaterialShapeUtils.setElevation((View)this, paramFloat);
  }
  
  public void setHorizontalItemTextAppearanceActive(int paramInt) {
    this.menuView.setHorizontalItemTextAppearanceActive(paramInt);
  }
  
  public void setHorizontalItemTextAppearanceInactive(int paramInt) {
    this.menuView.setHorizontalItemTextAppearanceInactive(paramInt);
  }
  
  public void setIconLabelHorizontalSpacing(int paramInt) {
    this.menuView.setIconLabelHorizontalSpacing(paramInt);
  }
  
  public void setItemActiveIndicatorColor(ColorStateList paramColorStateList) {
    this.menuView.setItemActiveIndicatorColor(paramColorStateList);
  }
  
  public void setItemActiveIndicatorEnabled(boolean paramBoolean) {
    this.menuView.setItemActiveIndicatorEnabled(paramBoolean);
  }
  
  public void setItemActiveIndicatorExpandedHeight(int paramInt) {
    this.menuView.setItemActiveIndicatorExpandedHeight(paramInt);
  }
  
  public void setItemActiveIndicatorExpandedMarginHorizontal(int paramInt) {
    this.menuView.setItemActiveIndicatorExpandedMarginHorizontal(paramInt);
  }
  
  public void setItemActiveIndicatorExpandedPadding(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.menuView.setItemActiveIndicatorExpandedPadding(paramInt1, paramInt2, paramInt3, paramInt4);
  }
  
  public void setItemActiveIndicatorExpandedWidth(int paramInt) {
    this.menuView.setItemActiveIndicatorExpandedWidth(paramInt);
  }
  
  public void setItemActiveIndicatorHeight(int paramInt) {
    this.menuView.setItemActiveIndicatorHeight(paramInt);
  }
  
  public void setItemActiveIndicatorMarginHorizontal(int paramInt) {
    this.menuView.setItemActiveIndicatorMarginHorizontal(paramInt);
  }
  
  public void setItemActiveIndicatorShapeAppearance(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.menuView.setItemActiveIndicatorShapeAppearance(paramShapeAppearanceModel);
  }
  
  public void setItemActiveIndicatorWidth(int paramInt) {
    this.menuView.setItemActiveIndicatorWidth(paramInt);
  }
  
  public void setItemBackground(Drawable paramDrawable) {
    this.menuView.setItemBackground(paramDrawable);
  }
  
  public void setItemBackgroundResource(int paramInt) {
    this.menuView.setItemBackgroundRes(paramInt);
  }
  
  public void setItemGravity(int paramInt) {
    if (this.menuView.getItemGravity() != paramInt) {
      this.menuView.setItemGravity(paramInt);
      this.presenter.updateMenuView(false);
    } 
  }
  
  public void setItemIconGravity(int paramInt) {
    if (this.menuView.getItemIconGravity() != paramInt) {
      this.menuView.setItemIconGravity(paramInt);
      this.presenter.updateMenuView(false);
    } 
  }
  
  public void setItemIconSize(int paramInt) {
    this.menuView.setItemIconSize(paramInt);
  }
  
  public void setItemIconSizeRes(int paramInt) {
    setItemIconSize(getResources().getDimensionPixelSize(paramInt));
  }
  
  public void setItemIconTintList(ColorStateList paramColorStateList) {
    this.menuView.setIconTintList(paramColorStateList);
  }
  
  public void setItemOnTouchListener(int paramInt, View.OnTouchListener paramOnTouchListener) {
    this.menuView.setItemOnTouchListener(paramInt, paramOnTouchListener);
  }
  
  public void setItemPaddingBottom(int paramInt) {
    this.menuView.setItemPaddingBottom(paramInt);
  }
  
  public void setItemPaddingTop(int paramInt) {
    this.menuView.setItemPaddingTop(paramInt);
  }
  
  public void setItemRippleColor(ColorStateList paramColorStateList) {
    this.menuView.setItemRippleColor(paramColorStateList);
  }
  
  public void setItemTextAppearanceActive(int paramInt) {
    this.menuView.setItemTextAppearanceActive(paramInt);
  }
  
  public void setItemTextAppearanceActiveBoldEnabled(boolean paramBoolean) {
    this.menuView.setItemTextAppearanceActiveBoldEnabled(paramBoolean);
  }
  
  public void setItemTextAppearanceInactive(int paramInt) {
    this.menuView.setItemTextAppearanceInactive(paramInt);
  }
  
  public void setItemTextColor(ColorStateList paramColorStateList) {
    this.menuView.setItemTextColor(paramColorStateList);
  }
  
  public void setLabelFontScalingEnabled(boolean paramBoolean) {
    this.menuView.setLabelFontScalingEnabled(paramBoolean);
  }
  
  public void setLabelMaxLines(int paramInt) {
    this.menuView.setLabelMaxLines(paramInt);
  }
  
  public void setLabelVisibilityMode(int paramInt) {
    if (this.menuView.getLabelVisibilityMode() != paramInt) {
      this.menuView.setLabelVisibilityMode(paramInt);
      this.presenter.updateMenuView(false);
    } 
  }
  
  public void setOnItemReselectedListener(OnItemReselectedListener paramOnItemReselectedListener) {
    this.reselectedListener = paramOnItemReselectedListener;
  }
  
  public void setOnItemSelectedListener(OnItemSelectedListener paramOnItemSelectedListener) {
    this.selectedListener = paramOnItemSelectedListener;
  }
  
  public void setSelectedItemId(int paramInt) {
    MenuItem menuItem = this.menu.findItem(paramInt);
    if (menuItem != null) {
      boolean bool = this.menu.performItemAction(menuItem, this.presenter, 0);
      if (menuItem.isCheckable() && (!bool || menuItem.isChecked()))
        this.menuView.setCheckedItem(menuItem); 
    } 
  }
  
  public boolean shouldAddMenuView() {
    return false;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ItemGravity {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ItemIconGravity {}
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface LabelVisibility {}
  
  public static interface OnItemReselectedListener {
    void onNavigationItemReselected(MenuItem param1MenuItem);
  }
  
  public static interface OnItemSelectedListener {
    boolean onNavigationItemSelected(MenuItem param1MenuItem);
  }
  
  static class SavedState extends AbsSavedState {
    public static final Parcelable.Creator<SavedState> CREATOR = (Parcelable.Creator<SavedState>)new Parcelable.ClassLoaderCreator<SavedState>() {
        public NavigationBarView.SavedState createFromParcel(Parcel param2Parcel) {
          return new NavigationBarView.SavedState(param2Parcel, null);
        }
        
        public NavigationBarView.SavedState createFromParcel(Parcel param2Parcel, ClassLoader param2ClassLoader) {
          return new NavigationBarView.SavedState(param2Parcel, param2ClassLoader);
        }
        
        public NavigationBarView.SavedState[] newArray(int param2Int) {
          return new NavigationBarView.SavedState[param2Int];
        }
      };
    
    Bundle menuPresenterState;
    
    public SavedState(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      super(param1Parcel, param1ClassLoader);
      ClassLoader classLoader = param1ClassLoader;
      if (param1ClassLoader == null)
        classLoader = getClass().getClassLoader(); 
      readFromParcel(param1Parcel, classLoader);
    }
    
    public SavedState(Parcelable param1Parcelable) {
      super(param1Parcelable);
    }
    
    private void readFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      this.menuPresenterState = param1Parcel.readBundle(param1ClassLoader);
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      super.writeToParcel(param1Parcel, param1Int);
      param1Parcel.writeBundle(this.menuPresenterState);
    }
  }
  
  class null implements Parcelable.ClassLoaderCreator<SavedState> {
    public NavigationBarView.SavedState createFromParcel(Parcel param1Parcel) {
      return new NavigationBarView.SavedState(param1Parcel, null);
    }
    
    public NavigationBarView.SavedState createFromParcel(Parcel param1Parcel, ClassLoader param1ClassLoader) {
      return new NavigationBarView.SavedState(param1Parcel, param1ClassLoader);
    }
    
    public NavigationBarView.SavedState[] newArray(int param1Int) {
      return new NavigationBarView.SavedState[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigation\NavigationBarView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */