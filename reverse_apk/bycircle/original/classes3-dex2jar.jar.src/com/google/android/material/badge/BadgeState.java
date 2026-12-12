package com.google.android.material.badge;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import com.google.android.material.R;
import com.google.android.material.drawable.DrawableUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.resources.TextAppearance;
import java.util.Locale;

public final class BadgeState {
  private static final String BADGE_RESOURCE_TAG = "badge";
  
  int badgeFixedEdge;
  
  final float badgeHeight;
  
  final float badgeRadius;
  
  final float badgeWidth;
  
  final float badgeWithTextHeight;
  
  final float badgeWithTextRadius;
  
  final float badgeWithTextWidth;
  
  private final State currentState;
  
  final int horizontalInset;
  
  final int horizontalInsetWithText;
  
  int offsetAlignmentMode;
  
  private final State overridingState;
  
  BadgeState(Context paramContext, int paramInt1, int paramInt2, int paramInt3, State paramState) {
    CharSequence charSequence;
    State state2 = new State();
    this.currentState = state2;
    State state1 = paramState;
    if (paramState == null)
      state1 = new State(); 
    if (paramInt1 != 0)
      State.access$002(state1, paramInt1); 
    TypedArray typedArray = generateTypedArray(paramContext, state1.badgeResId, paramInt2, paramInt3);
    Resources resources = paramContext.getResources();
    this.badgeRadius = typedArray.getDimensionPixelSize(R.styleable.Badge_badgeRadius, -1);
    this.horizontalInset = paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_badge_horizontal_edge_offset);
    this.horizontalInsetWithText = paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_badge_text_horizontal_edge_offset);
    this.badgeWithTextRadius = typedArray.getDimensionPixelSize(R.styleable.Badge_badgeWithTextRadius, -1);
    this.badgeWidth = typedArray.getDimension(R.styleable.Badge_badgeWidth, resources.getDimension(R.dimen.m3_badge_size));
    this.badgeWithTextWidth = typedArray.getDimension(R.styleable.Badge_badgeWithTextWidth, resources.getDimension(R.dimen.m3_badge_with_text_size));
    this.badgeHeight = typedArray.getDimension(R.styleable.Badge_badgeHeight, resources.getDimension(R.dimen.m3_badge_size));
    this.badgeWithTextHeight = typedArray.getDimension(R.styleable.Badge_badgeWithTextHeight, resources.getDimension(R.dimen.m3_badge_with_text_size));
    paramInt1 = R.styleable.Badge_offsetAlignmentMode;
    boolean bool2 = true;
    this.offsetAlignmentMode = typedArray.getInt(paramInt1, 1);
    this.badgeFixedEdge = typedArray.getInt(R.styleable.Badge_badgeFixedEdge, 0);
    if (state1.alpha == -2) {
      paramInt1 = 255;
    } else {
      paramInt1 = state1.alpha;
    } 
    State.access$102(state2, paramInt1);
    if (state1.number != -2) {
      State.access$202(state2, state1.number);
    } else if (typedArray.hasValue(R.styleable.Badge_number)) {
      State.access$202(state2, typedArray.getInt(R.styleable.Badge_number, 0));
    } else {
      State.access$202(state2, -1);
    } 
    if (state1.text != null) {
      State.access$302(state2, state1.text);
    } else if (typedArray.hasValue(R.styleable.Badge_badgeText)) {
      State.access$302(state2, typedArray.getString(R.styleable.Badge_badgeText));
    } 
    State.access$402(state2, state1.contentDescriptionForText);
    if (state1.contentDescriptionNumberless == null) {
      charSequence = paramContext.getString(R.string.mtrl_badge_numberless_content_description);
    } else {
      charSequence = state1.contentDescriptionNumberless;
    } 
    State.access$502(state2, charSequence);
    if (state1.contentDescriptionQuantityStrings == 0) {
      paramInt1 = R.plurals.mtrl_badge_content_description;
    } else {
      paramInt1 = state1.contentDescriptionQuantityStrings;
    } 
    State.access$602(state2, paramInt1);
    if (state1.contentDescriptionExceedsMaxBadgeNumberRes == 0) {
      paramInt1 = R.string.mtrl_exceed_max_badge_number_content_description;
    } else {
      paramInt1 = state1.contentDescriptionExceedsMaxBadgeNumberRes;
    } 
    State.access$702(state2, paramInt1);
    boolean bool1 = bool2;
    if (state1.isVisible != null)
      if (state1.isVisible.booleanValue()) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    State.access$802(state2, Boolean.valueOf(bool1));
    if (state1.maxCharacterCount == -2) {
      paramInt1 = typedArray.getInt(R.styleable.Badge_maxCharacterCount, -2);
    } else {
      paramInt1 = state1.maxCharacterCount;
    } 
    State.access$902(state2, paramInt1);
    if (state1.maxNumber == -2) {
      paramInt1 = typedArray.getInt(R.styleable.Badge_maxNumber, -2);
    } else {
      paramInt1 = state1.maxNumber;
    } 
    State.access$1002(state2, paramInt1);
    if (state1.badgeShapeAppearanceResId == null) {
      paramInt1 = typedArray.getResourceId(R.styleable.Badge_badgeShapeAppearance, R.style.ShapeAppearance_M3_Sys_Shape_Corner_Full);
    } else {
      paramInt1 = state1.badgeShapeAppearanceResId.intValue();
    } 
    State.access$1102(state2, Integer.valueOf(paramInt1));
    if (state1.badgeShapeAppearanceOverlayResId == null) {
      paramInt1 = typedArray.getResourceId(R.styleable.Badge_badgeShapeAppearanceOverlay, 0);
    } else {
      paramInt1 = state1.badgeShapeAppearanceOverlayResId.intValue();
    } 
    State.access$1202(state2, Integer.valueOf(paramInt1));
    if (state1.badgeWithTextShapeAppearanceResId == null) {
      paramInt1 = typedArray.getResourceId(R.styleable.Badge_badgeWithTextShapeAppearance, R.style.ShapeAppearance_M3_Sys_Shape_Corner_Full);
    } else {
      paramInt1 = state1.badgeWithTextShapeAppearanceResId.intValue();
    } 
    State.access$1302(state2, Integer.valueOf(paramInt1));
    if (state1.badgeWithTextShapeAppearanceOverlayResId == null) {
      paramInt1 = typedArray.getResourceId(R.styleable.Badge_badgeWithTextShapeAppearanceOverlay, 0);
    } else {
      paramInt1 = state1.badgeWithTextShapeAppearanceOverlayResId.intValue();
    } 
    State.access$1402(state2, Integer.valueOf(paramInt1));
    if (state1.backgroundColor == null) {
      paramInt1 = readColorFromAttributes(paramContext, typedArray, R.styleable.Badge_backgroundColor);
    } else {
      paramInt1 = state1.backgroundColor.intValue();
    } 
    State.access$1502(state2, Integer.valueOf(paramInt1));
    if (state1.badgeTextAppearanceResId == null) {
      paramInt1 = typedArray.getResourceId(R.styleable.Badge_badgeTextAppearance, R.style.TextAppearance_MaterialComponents_Badge);
    } else {
      paramInt1 = state1.badgeTextAppearanceResId.intValue();
    } 
    State.access$1602(state2, Integer.valueOf(paramInt1));
    if (state1.badgeTextColor != null) {
      State.access$1702(state2, state1.badgeTextColor);
    } else if (typedArray.hasValue(R.styleable.Badge_badgeTextColor)) {
      State.access$1702(state2, Integer.valueOf(readColorFromAttributes(paramContext, typedArray, R.styleable.Badge_badgeTextColor)));
    } else {
      State.access$1702(state2, Integer.valueOf((new TextAppearance(paramContext, state2.badgeTextAppearanceResId.intValue())).getTextColor().getDefaultColor()));
    } 
    if (state1.badgeGravity == null) {
      paramInt1 = typedArray.getInt(R.styleable.Badge_badgeGravity, 8388661);
    } else {
      paramInt1 = state1.badgeGravity.intValue();
    } 
    State.access$1802(state2, Integer.valueOf(paramInt1));
    if (state1.badgeHorizontalPadding == null) {
      paramInt1 = typedArray.getDimensionPixelSize(R.styleable.Badge_badgeWidePadding, resources.getDimensionPixelSize(R.dimen.mtrl_badge_long_text_horizontal_padding));
    } else {
      paramInt1 = state1.badgeHorizontalPadding.intValue();
    } 
    State.access$1902(state2, Integer.valueOf(paramInt1));
    if (state1.badgeVerticalPadding == null) {
      paramInt1 = typedArray.getDimensionPixelSize(R.styleable.Badge_badgeVerticalPadding, resources.getDimensionPixelSize(R.dimen.m3_badge_with_text_vertical_padding));
    } else {
      paramInt1 = state1.badgeVerticalPadding.intValue();
    } 
    State.access$2002(state2, Integer.valueOf(paramInt1));
    if (state1.horizontalOffsetWithoutText == null) {
      paramInt1 = typedArray.getDimensionPixelOffset(R.styleable.Badge_horizontalOffset, 0);
    } else {
      paramInt1 = state1.horizontalOffsetWithoutText.intValue();
    } 
    State.access$2102(state2, Integer.valueOf(paramInt1));
    if (state1.verticalOffsetWithoutText == null) {
      paramInt1 = typedArray.getDimensionPixelOffset(R.styleable.Badge_verticalOffset, 0);
    } else {
      paramInt1 = state1.verticalOffsetWithoutText.intValue();
    } 
    State.access$2202(state2, Integer.valueOf(paramInt1));
    if (state1.horizontalOffsetWithText == null) {
      paramInt1 = typedArray.getDimensionPixelOffset(R.styleable.Badge_horizontalOffsetWithText, state2.horizontalOffsetWithoutText.intValue());
    } else {
      paramInt1 = state1.horizontalOffsetWithText.intValue();
    } 
    State.access$2302(state2, Integer.valueOf(paramInt1));
    if (state1.verticalOffsetWithText == null) {
      paramInt1 = typedArray.getDimensionPixelOffset(R.styleable.Badge_verticalOffsetWithText, state2.verticalOffsetWithoutText.intValue());
    } else {
      paramInt1 = state1.verticalOffsetWithText.intValue();
    } 
    State.access$2402(state2, Integer.valueOf(paramInt1));
    if (state1.largeFontVerticalOffsetAdjustment == null) {
      paramInt1 = typedArray.getDimensionPixelOffset(R.styleable.Badge_largeFontVerticalOffsetAdjustment, 0);
    } else {
      paramInt1 = state1.largeFontVerticalOffsetAdjustment.intValue();
    } 
    State.access$2502(state2, Integer.valueOf(paramInt1));
    if (state1.additionalHorizontalOffset == null) {
      paramInt1 = 0;
    } else {
      paramInt1 = state1.additionalHorizontalOffset.intValue();
    } 
    State.access$2602(state2, Integer.valueOf(paramInt1));
    if (state1.additionalVerticalOffset == null) {
      paramInt1 = 0;
    } else {
      paramInt1 = state1.additionalVerticalOffset.intValue();
    } 
    State.access$2702(state2, Integer.valueOf(paramInt1));
    if (state1.autoAdjustToWithinGrandparentBounds == null) {
      bool1 = typedArray.getBoolean(R.styleable.Badge_autoAdjustToWithinGrandparentBounds, false);
    } else {
      bool1 = state1.autoAdjustToWithinGrandparentBounds.booleanValue();
    } 
    State.access$2802(state2, Boolean.valueOf(bool1));
    typedArray.recycle();
    if (state1.numberLocale == null) {
      State.access$2902(state2, Locale.getDefault(Locale.Category.FORMAT));
    } else {
      State.access$2902(state2, state1.numberLocale);
    } 
    this.overridingState = state1;
  }
  
  private TypedArray generateTypedArray(Context paramContext, int paramInt1, int paramInt2, int paramInt3) {
    AttributeSet attributeSet;
    if (paramInt1 != 0) {
      attributeSet = DrawableUtils.parseDrawableXml(paramContext, paramInt1, "badge");
      paramInt1 = attributeSet.getStyleAttribute();
    } else {
      attributeSet = null;
      paramInt1 = 0;
    } 
    if (paramInt1 == 0)
      paramInt1 = paramInt3; 
    return ThemeEnforcement.obtainStyledAttributes(paramContext, attributeSet, R.styleable.Badge, paramInt2, paramInt1, new int[0]);
  }
  
  private static int readColorFromAttributes(Context paramContext, TypedArray paramTypedArray, int paramInt) {
    return MaterialResources.getColorStateList(paramContext, paramTypedArray, paramInt).getDefaultColor();
  }
  
  void clearNumber() {
    setNumber(-1);
  }
  
  void clearText() {
    setText(null);
  }
  
  int getAdditionalHorizontalOffset() {
    return this.currentState.additionalHorizontalOffset.intValue();
  }
  
  int getAdditionalVerticalOffset() {
    return this.currentState.additionalVerticalOffset.intValue();
  }
  
  int getAlpha() {
    return this.currentState.alpha;
  }
  
  int getBackgroundColor() {
    return this.currentState.backgroundColor.intValue();
  }
  
  int getBadgeGravity() {
    return this.currentState.badgeGravity.intValue();
  }
  
  int getBadgeHorizontalPadding() {
    return this.currentState.badgeHorizontalPadding.intValue();
  }
  
  int getBadgeShapeAppearanceOverlayResId() {
    return this.currentState.badgeShapeAppearanceOverlayResId.intValue();
  }
  
  int getBadgeShapeAppearanceResId() {
    return this.currentState.badgeShapeAppearanceResId.intValue();
  }
  
  int getBadgeTextColor() {
    return this.currentState.badgeTextColor.intValue();
  }
  
  int getBadgeVerticalPadding() {
    return this.currentState.badgeVerticalPadding.intValue();
  }
  
  int getBadgeWithTextShapeAppearanceOverlayResId() {
    return this.currentState.badgeWithTextShapeAppearanceOverlayResId.intValue();
  }
  
  int getBadgeWithTextShapeAppearanceResId() {
    return this.currentState.badgeWithTextShapeAppearanceResId.intValue();
  }
  
  int getContentDescriptionExceedsMaxBadgeNumberStringResource() {
    return this.currentState.contentDescriptionExceedsMaxBadgeNumberRes;
  }
  
  CharSequence getContentDescriptionForText() {
    return this.currentState.contentDescriptionForText;
  }
  
  CharSequence getContentDescriptionNumberless() {
    return this.currentState.contentDescriptionNumberless;
  }
  
  int getContentDescriptionQuantityStrings() {
    return this.currentState.contentDescriptionQuantityStrings;
  }
  
  int getHorizontalOffsetWithText() {
    return this.currentState.horizontalOffsetWithText.intValue();
  }
  
  int getHorizontalOffsetWithoutText() {
    return this.currentState.horizontalOffsetWithoutText.intValue();
  }
  
  int getLargeFontVerticalOffsetAdjustment() {
    return this.currentState.largeFontVerticalOffsetAdjustment.intValue();
  }
  
  int getMaxCharacterCount() {
    return this.currentState.maxCharacterCount;
  }
  
  int getMaxNumber() {
    return this.currentState.maxNumber;
  }
  
  int getNumber() {
    return this.currentState.number;
  }
  
  Locale getNumberLocale() {
    return this.currentState.numberLocale;
  }
  
  State getOverridingState() {
    return this.overridingState;
  }
  
  String getText() {
    return this.currentState.text;
  }
  
  int getTextAppearanceResId() {
    return this.currentState.badgeTextAppearanceResId.intValue();
  }
  
  int getVerticalOffsetWithText() {
    return this.currentState.verticalOffsetWithText.intValue();
  }
  
  int getVerticalOffsetWithoutText() {
    return this.currentState.verticalOffsetWithoutText.intValue();
  }
  
  boolean hasNumber() {
    boolean bool;
    if (this.currentState.number != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean hasText() {
    boolean bool;
    if (this.currentState.text != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  @Deprecated
  boolean isAutoAdjustedToGrandparentBounds() {
    return this.currentState.autoAdjustToWithinGrandparentBounds.booleanValue();
  }
  
  boolean isVisible() {
    return this.currentState.isVisible.booleanValue();
  }
  
  void setAdditionalHorizontalOffset(int paramInt) {
    State.access$2602(this.overridingState, Integer.valueOf(paramInt));
    State.access$2602(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setAdditionalVerticalOffset(int paramInt) {
    State.access$2702(this.overridingState, Integer.valueOf(paramInt));
    State.access$2702(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setAlpha(int paramInt) {
    State.access$102(this.overridingState, paramInt);
    State.access$102(this.currentState, paramInt);
  }
  
  @Deprecated
  void setAutoAdjustToGrandparentBounds(boolean paramBoolean) {
    State.access$2802(this.overridingState, Boolean.valueOf(paramBoolean));
    State.access$2802(this.currentState, Boolean.valueOf(paramBoolean));
  }
  
  void setBackgroundColor(int paramInt) {
    State.access$1502(this.overridingState, Integer.valueOf(paramInt));
    State.access$1502(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeGravity(int paramInt) {
    State.access$1802(this.overridingState, Integer.valueOf(paramInt));
    State.access$1802(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeHorizontalPadding(int paramInt) {
    State.access$1902(this.overridingState, Integer.valueOf(paramInt));
    State.access$1902(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeShapeAppearanceOverlayResId(int paramInt) {
    State.access$1202(this.overridingState, Integer.valueOf(paramInt));
    State.access$1202(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeShapeAppearanceResId(int paramInt) {
    State.access$1102(this.overridingState, Integer.valueOf(paramInt));
    State.access$1102(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeTextColor(int paramInt) {
    State.access$1702(this.overridingState, Integer.valueOf(paramInt));
    State.access$1702(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeVerticalPadding(int paramInt) {
    State.access$2002(this.overridingState, Integer.valueOf(paramInt));
    State.access$2002(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeWithTextShapeAppearanceOverlayResId(int paramInt) {
    State.access$1402(this.overridingState, Integer.valueOf(paramInt));
    State.access$1402(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setBadgeWithTextShapeAppearanceResId(int paramInt) {
    State.access$1302(this.overridingState, Integer.valueOf(paramInt));
    State.access$1302(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setContentDescriptionExceedsMaxBadgeNumberStringResource(int paramInt) {
    State.access$702(this.overridingState, paramInt);
    State.access$702(this.currentState, paramInt);
  }
  
  void setContentDescriptionForText(CharSequence paramCharSequence) {
    State.access$402(this.overridingState, paramCharSequence);
    State.access$402(this.currentState, paramCharSequence);
  }
  
  void setContentDescriptionNumberless(CharSequence paramCharSequence) {
    State.access$502(this.overridingState, paramCharSequence);
    State.access$502(this.currentState, paramCharSequence);
  }
  
  void setContentDescriptionQuantityStringsResource(int paramInt) {
    State.access$602(this.overridingState, paramInt);
    State.access$602(this.currentState, paramInt);
  }
  
  void setHorizontalOffsetWithText(int paramInt) {
    State.access$2302(this.overridingState, Integer.valueOf(paramInt));
    State.access$2302(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setHorizontalOffsetWithoutText(int paramInt) {
    State.access$2102(this.overridingState, Integer.valueOf(paramInt));
    State.access$2102(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setLargeFontVerticalOffsetAdjustment(int paramInt) {
    State.access$2502(this.overridingState, Integer.valueOf(paramInt));
    State.access$2502(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setMaxCharacterCount(int paramInt) {
    State.access$902(this.overridingState, paramInt);
    State.access$902(this.currentState, paramInt);
  }
  
  void setMaxNumber(int paramInt) {
    State.access$1002(this.overridingState, paramInt);
    State.access$1002(this.currentState, paramInt);
  }
  
  void setNumber(int paramInt) {
    State.access$202(this.overridingState, paramInt);
    State.access$202(this.currentState, paramInt);
  }
  
  void setNumberLocale(Locale paramLocale) {
    State.access$2902(this.overridingState, paramLocale);
    State.access$2902(this.currentState, paramLocale);
  }
  
  void setText(String paramString) {
    State.access$302(this.overridingState, paramString);
    State.access$302(this.currentState, paramString);
  }
  
  void setTextAppearanceResId(int paramInt) {
    State.access$1602(this.overridingState, Integer.valueOf(paramInt));
    State.access$1602(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setVerticalOffsetWithText(int paramInt) {
    State.access$2402(this.overridingState, Integer.valueOf(paramInt));
    State.access$2402(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setVerticalOffsetWithoutText(int paramInt) {
    State.access$2202(this.overridingState, Integer.valueOf(paramInt));
    State.access$2202(this.currentState, Integer.valueOf(paramInt));
  }
  
  void setVisible(boolean paramBoolean) {
    State.access$802(this.overridingState, Boolean.valueOf(paramBoolean));
    State.access$802(this.currentState, Boolean.valueOf(paramBoolean));
  }
  
  public static final class State implements Parcelable {
    private static final int BADGE_NUMBER_NONE = -1;
    
    public static final Parcelable.Creator<State> CREATOR = new Parcelable.Creator<State>() {
        public BadgeState.State createFromParcel(Parcel param2Parcel) {
          return new BadgeState.State(param2Parcel);
        }
        
        public BadgeState.State[] newArray(int param2Int) {
          return new BadgeState.State[param2Int];
        }
      };
    
    private static final int NOT_SET = -2;
    
    private Integer additionalHorizontalOffset;
    
    private Integer additionalVerticalOffset;
    
    private int alpha = 255;
    
    private Boolean autoAdjustToWithinGrandparentBounds;
    
    private Integer backgroundColor;
    
    private Integer badgeFixedEdge;
    
    private Integer badgeGravity;
    
    private Integer badgeHorizontalPadding;
    
    private int badgeResId;
    
    private Integer badgeShapeAppearanceOverlayResId;
    
    private Integer badgeShapeAppearanceResId;
    
    private Integer badgeTextAppearanceResId;
    
    private Integer badgeTextColor;
    
    private Integer badgeVerticalPadding;
    
    private Integer badgeWithTextShapeAppearanceOverlayResId;
    
    private Integer badgeWithTextShapeAppearanceResId;
    
    private int contentDescriptionExceedsMaxBadgeNumberRes;
    
    private CharSequence contentDescriptionForText;
    
    private CharSequence contentDescriptionNumberless;
    
    private int contentDescriptionQuantityStrings;
    
    private Integer horizontalOffsetWithText;
    
    private Integer horizontalOffsetWithoutText;
    
    private Boolean isVisible = Boolean.valueOf(true);
    
    private Integer largeFontVerticalOffsetAdjustment;
    
    private int maxCharacterCount = -2;
    
    private int maxNumber = -2;
    
    private int number = -2;
    
    private Locale numberLocale;
    
    private String text;
    
    private Integer verticalOffsetWithText;
    
    private Integer verticalOffsetWithoutText;
    
    public State() {}
    
    State(Parcel param1Parcel) {
      this.badgeResId = param1Parcel.readInt();
      this.backgroundColor = (Integer)param1Parcel.readSerializable();
      this.badgeTextColor = (Integer)param1Parcel.readSerializable();
      this.badgeTextAppearanceResId = (Integer)param1Parcel.readSerializable();
      this.badgeShapeAppearanceResId = (Integer)param1Parcel.readSerializable();
      this.badgeShapeAppearanceOverlayResId = (Integer)param1Parcel.readSerializable();
      this.badgeWithTextShapeAppearanceResId = (Integer)param1Parcel.readSerializable();
      this.badgeWithTextShapeAppearanceOverlayResId = (Integer)param1Parcel.readSerializable();
      this.alpha = param1Parcel.readInt();
      this.text = param1Parcel.readString();
      this.number = param1Parcel.readInt();
      this.maxCharacterCount = param1Parcel.readInt();
      this.maxNumber = param1Parcel.readInt();
      this.contentDescriptionForText = param1Parcel.readString();
      this.contentDescriptionNumberless = param1Parcel.readString();
      this.contentDescriptionQuantityStrings = param1Parcel.readInt();
      this.badgeGravity = (Integer)param1Parcel.readSerializable();
      this.badgeHorizontalPadding = (Integer)param1Parcel.readSerializable();
      this.badgeVerticalPadding = (Integer)param1Parcel.readSerializable();
      this.horizontalOffsetWithoutText = (Integer)param1Parcel.readSerializable();
      this.verticalOffsetWithoutText = (Integer)param1Parcel.readSerializable();
      this.horizontalOffsetWithText = (Integer)param1Parcel.readSerializable();
      this.verticalOffsetWithText = (Integer)param1Parcel.readSerializable();
      this.largeFontVerticalOffsetAdjustment = (Integer)param1Parcel.readSerializable();
      this.additionalHorizontalOffset = (Integer)param1Parcel.readSerializable();
      this.additionalVerticalOffset = (Integer)param1Parcel.readSerializable();
      this.isVisible = (Boolean)param1Parcel.readSerializable();
      this.numberLocale = (Locale)param1Parcel.readSerializable();
      this.autoAdjustToWithinGrandparentBounds = (Boolean)param1Parcel.readSerializable();
      this.badgeFixedEdge = (Integer)param1Parcel.readSerializable();
    }
    
    public int describeContents() {
      return 0;
    }
    
    public void writeToParcel(Parcel param1Parcel, int param1Int) {
      param1Parcel.writeInt(this.badgeResId);
      param1Parcel.writeSerializable(this.backgroundColor);
      param1Parcel.writeSerializable(this.badgeTextColor);
      param1Parcel.writeSerializable(this.badgeTextAppearanceResId);
      param1Parcel.writeSerializable(this.badgeShapeAppearanceResId);
      param1Parcel.writeSerializable(this.badgeShapeAppearanceOverlayResId);
      param1Parcel.writeSerializable(this.badgeWithTextShapeAppearanceResId);
      param1Parcel.writeSerializable(this.badgeWithTextShapeAppearanceOverlayResId);
      param1Parcel.writeInt(this.alpha);
      param1Parcel.writeString(this.text);
      param1Parcel.writeInt(this.number);
      param1Parcel.writeInt(this.maxCharacterCount);
      param1Parcel.writeInt(this.maxNumber);
      CharSequence charSequence1 = this.contentDescriptionForText;
      CharSequence charSequence2 = null;
      if (charSequence1 != null) {
        charSequence1 = charSequence1.toString();
      } else {
        charSequence1 = null;
      } 
      param1Parcel.writeString((String)charSequence1);
      CharSequence charSequence3 = this.contentDescriptionNumberless;
      charSequence1 = charSequence2;
      if (charSequence3 != null)
        charSequence1 = charSequence3.toString(); 
      param1Parcel.writeString((String)charSequence1);
      param1Parcel.writeInt(this.contentDescriptionQuantityStrings);
      param1Parcel.writeSerializable(this.badgeGravity);
      param1Parcel.writeSerializable(this.badgeHorizontalPadding);
      param1Parcel.writeSerializable(this.badgeVerticalPadding);
      param1Parcel.writeSerializable(this.horizontalOffsetWithoutText);
      param1Parcel.writeSerializable(this.verticalOffsetWithoutText);
      param1Parcel.writeSerializable(this.horizontalOffsetWithText);
      param1Parcel.writeSerializable(this.verticalOffsetWithText);
      param1Parcel.writeSerializable(this.largeFontVerticalOffsetAdjustment);
      param1Parcel.writeSerializable(this.additionalHorizontalOffset);
      param1Parcel.writeSerializable(this.additionalVerticalOffset);
      param1Parcel.writeSerializable(this.isVisible);
      param1Parcel.writeSerializable(this.numberLocale);
      param1Parcel.writeSerializable(this.autoAdjustToWithinGrandparentBounds);
      param1Parcel.writeSerializable(this.badgeFixedEdge);
    }
  }
  
  class null implements Parcelable.Creator<State> {
    public BadgeState.State createFromParcel(Parcel param1Parcel) {
      return new BadgeState.State(param1Parcel);
    }
    
    public BadgeState.State[] newArray(int param1Int) {
      return new BadgeState.State[param1Int];
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\badge\BadgeState.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */