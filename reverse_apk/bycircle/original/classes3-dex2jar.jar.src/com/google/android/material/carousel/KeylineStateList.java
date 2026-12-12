package com.google.android.material.carousel;

import com.google.android.material.animation.AnimationUtils;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

public class KeylineStateList {
  private static final int NO_INDEX = -1;
  
  private final KeylineState defaultState;
  
  private final float endShiftRange;
  
  private final List<KeylineState> endStateSteps;
  
  private final float[] endStateStepsInterpolationPoints;
  
  private final float startShiftRange;
  
  private final List<KeylineState> startStateSteps;
  
  private final float[] startStateStepsInterpolationPoints;
  
  private KeylineStateList(KeylineState paramKeylineState, List<KeylineState> paramList1, List<KeylineState> paramList2) {
    this.defaultState = paramKeylineState;
    this.startStateSteps = Collections.unmodifiableList(paramList1);
    this.endStateSteps = Collections.unmodifiableList(paramList2);
    float f2 = (((KeylineState)paramList1.get(paramList1.size() - 1)).getFirstKeyline()).loc - (paramKeylineState.getFirstKeyline()).loc;
    this.startShiftRange = f2;
    float f1 = (paramKeylineState.getLastKeyline()).loc - (((KeylineState)paramList2.get(paramList2.size() - 1)).getLastKeyline()).loc;
    this.endShiftRange = f1;
    this.startStateStepsInterpolationPoints = getStateStepInterpolationPoints(f2, paramList1, true);
    this.endStateStepsInterpolationPoints = getStateStepInterpolationPoints(f1, paramList2, false);
  }
  
  private KeylineState closestStateStepFromInterpolation(List<KeylineState> paramList, float paramFloat, float[] paramArrayOffloat) {
    paramArrayOffloat = getStateStepsRange(paramList, paramFloat, paramArrayOffloat);
    return (paramArrayOffloat[0] >= 0.5F) ? paramList.get((int)paramArrayOffloat[2]) : paramList.get((int)paramArrayOffloat[1]);
  }
  
  private static int findFirstIndexAfterLastFocalKeylineWithMask(KeylineState paramKeylineState, float paramFloat) {
    for (int i = paramKeylineState.getLastFocalKeylineIndex(); i < paramKeylineState.getKeylines().size(); i++) {
      if (paramFloat == ((KeylineState.Keyline)paramKeylineState.getKeylines().get(i)).mask)
        return i; 
    } 
    return paramKeylineState.getKeylines().size() - 1;
  }
  
  private static int findFirstNonAnchorKeylineIndex(KeylineState paramKeylineState) {
    for (byte b = 0; b < paramKeylineState.getKeylines().size(); b++) {
      if (!((KeylineState.Keyline)paramKeylineState.getKeylines().get(b)).isAnchor)
        return b; 
    } 
    return -1;
  }
  
  private static int findLastIndexBeforeFirstFocalKeylineWithMask(KeylineState paramKeylineState, float paramFloat) {
    for (int i = paramKeylineState.getFirstFocalKeylineIndex() - 1; i >= 0; i--) {
      if (paramFloat == ((KeylineState.Keyline)paramKeylineState.getKeylines().get(i)).mask)
        return i; 
    } 
    return 0;
  }
  
  private static int findLastNonAnchorKeylineIndex(KeylineState paramKeylineState) {
    for (int i = paramKeylineState.getKeylines().size() - 1; i >= 0; i--) {
      if (!((KeylineState.Keyline)paramKeylineState.getKeylines().get(i)).isAnchor)
        return i; 
    } 
    return -1;
  }
  
  static KeylineStateList from(Carousel paramCarousel, KeylineState paramKeylineState, float paramFloat1, float paramFloat2, float paramFloat3, CarouselStrategy.StrategyType paramStrategyType) {
    return new KeylineStateList(paramKeylineState, getStateStepsStart(paramCarousel, paramKeylineState, paramFloat1, paramFloat2, paramStrategyType), getStateStepsEnd(paramCarousel, paramKeylineState, paramFloat1, paramFloat3, paramStrategyType));
  }
  
  private static float[] getStateStepInterpolationPoints(float paramFloat, List<KeylineState> paramList, boolean paramBoolean) {
    int i = paramList.size();
    float[] arrayOfFloat = new float[i];
    for (byte b = 1; b < i; b++) {
      float f;
      int j = b - 1;
      KeylineState keylineState2 = paramList.get(j);
      KeylineState keylineState1 = paramList.get(b);
      if (paramBoolean) {
        f = (keylineState1.getFirstKeyline()).loc - (keylineState2.getFirstKeyline()).loc;
      } else {
        f = (keylineState2.getLastKeyline()).loc - (keylineState1.getLastKeyline()).loc;
      } 
      f /= paramFloat;
      if (b == i - 1) {
        f = 1.0F;
      } else {
        f = arrayOfFloat[j] + f;
      } 
      arrayOfFloat[b] = f;
    } 
    return arrayOfFloat;
  }
  
  private static List<KeylineState> getStateStepsEnd(Carousel paramCarousel, KeylineState paramKeylineState, float paramFloat1, float paramFloat2, CarouselStrategy.StrategyType paramStrategyType) {
    int i;
    ArrayList<KeylineState> arrayList = new ArrayList();
    arrayList.add(paramKeylineState);
    int k = findLastNonAnchorKeylineIndex(paramKeylineState);
    if (paramCarousel.isHorizontal()) {
      i = paramCarousel.getContainerWidth();
    } else {
      i = paramCarousel.getContainerHeight();
    } 
    if (isLastFocalItemVisibleAtRightOfContainer(paramCarousel, paramKeylineState) || k == -1) {
      if (paramFloat2 > 0.0F)
        arrayList.add(shiftKeylineStateForPadding(paramKeylineState, paramFloat2, i, false, paramFloat1, paramStrategyType)); 
      return arrayList;
    } 
    int j = k - paramKeylineState.getLastFocalKeylineIndex();
    float f2 = (paramKeylineState.getFirstKeyline()).locOffset - (paramKeylineState.getFirstKeyline()).maskedItemSize / 2.0F;
    if (j <= 0 && (paramKeylineState.getLastFocalKeyline()).cutoff > 0.0F) {
      arrayList.add(shiftKeylinesAndCreateKeylineState(paramKeylineState, f2 - (paramKeylineState.getLastFocalKeyline()).cutoff - paramFloat2, i));
      return arrayList;
    } 
    float f1 = 0.0F;
    for (byte b = 0; b < j; b++) {
      KeylineState keylineState = arrayList.get(arrayList.size() - 1);
      int m = k - b;
      f1 += ((KeylineState.Keyline)paramKeylineState.getKeylines().get(m)).cutoff;
      if (++m < paramKeylineState.getKeylines().size()) {
        m = findLastIndexBeforeFirstFocalKeylineWithMask(keylineState, ((KeylineState.Keyline)paramKeylineState.getKeylines().get(m)).mask) + 1;
      } else {
        m = 0;
      } 
      keylineState = moveKeylineAndCreateKeylineState(keylineState, k, m, f2 - f1, paramKeylineState.getFirstFocalKeylineIndex() + b + 1, paramKeylineState.getLastFocalKeylineIndex() + b + 1, i);
      if (b == j - 1 && paramFloat2 > 0.0F)
        keylineState = shiftKeylineStateForPadding(keylineState, paramFloat2, i, false, paramFloat1, paramStrategyType); 
      arrayList.add(keylineState);
    } 
    return arrayList;
  }
  
  private static float[] getStateStepsRange(List<KeylineState> paramList, float paramFloat, float[] paramArrayOffloat) {
    int i = paramList.size();
    float f = paramArrayOffloat[0];
    byte b = 1;
    while (b < i) {
      float f1 = paramArrayOffloat[b];
      if (paramFloat <= f1)
        return new float[] { AnimationUtils.lerp(0.0F, 1.0F, f, f1, paramFloat), (b - 1), b }; 
      b++;
      f = f1;
    } 
    return new float[] { 0.0F, 0.0F, 0.0F };
  }
  
  private static List<KeylineState> getStateStepsStart(Carousel paramCarousel, KeylineState paramKeylineState, float paramFloat1, float paramFloat2, CarouselStrategy.StrategyType paramStrategyType) {
    int i;
    ArrayList<KeylineState> arrayList = new ArrayList();
    arrayList.add(paramKeylineState);
    int k = findFirstNonAnchorKeylineIndex(paramKeylineState);
    if (paramCarousel.isHorizontal()) {
      i = paramCarousel.getContainerWidth();
    } else {
      i = paramCarousel.getContainerHeight();
    } 
    if (isFirstFocalItemAtLeftOfContainer(paramKeylineState) || k == -1) {
      if (paramFloat2 > 0.0F)
        arrayList.add(shiftKeylineStateForPadding(paramKeylineState, paramFloat2, i, true, paramFloat1, paramStrategyType)); 
      return arrayList;
    } 
    int j = paramKeylineState.getFirstFocalKeylineIndex() - k;
    float f2 = (paramKeylineState.getFirstKeyline()).locOffset - (paramKeylineState.getFirstKeyline()).maskedItemSize / 2.0F;
    if (j <= 0 && (paramKeylineState.getFirstFocalKeyline()).cutoff > 0.0F) {
      arrayList.add(shiftKeylinesAndCreateKeylineState(paramKeylineState, f2 + (paramKeylineState.getFirstFocalKeyline()).cutoff + paramFloat2, i));
      return arrayList;
    } 
    byte b = 0;
    float f1 = 0.0F;
    while (b < j) {
      KeylineState keylineState = arrayList.get(arrayList.size() - 1);
      int n = k + b;
      int m = paramKeylineState.getKeylines().size();
      f1 += ((KeylineState.Keyline)paramKeylineState.getKeylines().get(n)).cutoff;
      if (--n >= 0) {
        m = findFirstIndexAfterLastFocalKeylineWithMask(keylineState, ((KeylineState.Keyline)paramKeylineState.getKeylines().get(n)).mask) - 1;
      } else {
        m--;
      } 
      keylineState = moveKeylineAndCreateKeylineState(keylineState, k, m, f2 + f1, paramKeylineState.getFirstFocalKeylineIndex() - b - 1, paramKeylineState.getLastFocalKeylineIndex() - b - 1, i);
      if (b == j - 1 && paramFloat2 > 0.0F)
        keylineState = shiftKeylineStateForPadding(keylineState, paramFloat2, i, true, paramFloat1, paramStrategyType); 
      arrayList.add(keylineState);
      b++;
    } 
    return arrayList;
  }
  
  private static boolean isFirstFocalItemAtLeftOfContainer(KeylineState paramKeylineState) {
    boolean bool;
    if ((paramKeylineState.getFirstFocalKeyline()).locOffset - (paramKeylineState.getFirstFocalKeyline()).maskedItemSize / 2.0F >= 0.0F && paramKeylineState.getFirstFocalKeyline() == paramKeylineState.getFirstNonAnchorKeyline()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isLastFocalItemVisibleAtRightOfContainer(Carousel paramCarousel, KeylineState paramKeylineState) {
    boolean bool;
    int i = paramCarousel.getContainerHeight();
    if (paramCarousel.isHorizontal())
      i = paramCarousel.getContainerWidth(); 
    if ((paramKeylineState.getLastFocalKeyline()).locOffset + (paramKeylineState.getLastFocalKeyline()).maskedItemSize / 2.0F <= i && paramKeylineState.getLastFocalKeyline() == paramKeylineState.getLastNonAnchorKeyline()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static KeylineState lerp(List<KeylineState> paramList, float paramFloat, float[] paramArrayOffloat) {
    paramArrayOffloat = getStateStepsRange(paramList, paramFloat, paramArrayOffloat);
    return KeylineState.lerp(paramList.get((int)paramArrayOffloat[1]), paramList.get((int)paramArrayOffloat[2]), paramArrayOffloat[0]);
  }
  
  private static KeylineState moveKeylineAndCreateKeylineState(KeylineState paramKeylineState, int paramInt1, int paramInt2, float paramFloat, int paramInt3, int paramInt4, int paramInt5) {
    ArrayList<KeylineState.Keyline> arrayList = new ArrayList<>(paramKeylineState.getKeylines());
    arrayList.add(paramInt2, arrayList.remove(paramInt1));
    KeylineState.Builder builder = new KeylineState.Builder(paramKeylineState.getItemSize(), paramInt5);
    for (paramInt1 = 0; paramInt1 < arrayList.size(); paramInt1++) {
      boolean bool;
      KeylineState.Keyline keyline = arrayList.get(paramInt1);
      float f = keyline.maskedItemSize / 2.0F;
      if (paramInt1 >= paramInt3 && paramInt1 <= paramInt4) {
        bool = true;
      } else {
        bool = false;
      } 
      builder.addKeyline(paramFloat + f, keyline.mask, keyline.maskedItemSize, bool, keyline.isAnchor, keyline.cutoff);
      paramFloat += keyline.maskedItemSize;
    } 
    return builder.build();
  }
  
  private static KeylineState shiftKeylineStateForPadding(KeylineState paramKeylineState, float paramFloat1, int paramInt, boolean paramBoolean, float paramFloat2, CarouselStrategy.StrategyType paramStrategyType) {
    return (null.$SwitchMap$com$google$android$material$carousel$CarouselStrategy$StrategyType[paramStrategyType.ordinal()] != 1) ? shiftKeylineStateForPaddingUncontained(paramKeylineState, paramFloat1, paramInt, paramBoolean) : shiftKeylineStateForPaddingContained(paramKeylineState, paramFloat1, paramInt, paramBoolean, paramFloat2);
  }
  
  private static KeylineState shiftKeylineStateForPaddingContained(KeylineState paramKeylineState, float paramFloat1, int paramInt, boolean paramBoolean, float paramFloat2) {
    ArrayList<KeylineState.Keyline> arrayList = new ArrayList<>(paramKeylineState.getKeylines());
    KeylineState.Builder builder = new KeylineState.Builder(paramKeylineState.getItemSize(), paramInt);
    float f = paramFloat1 / paramKeylineState.getNumberOfNonAnchorKeylines();
    if (!paramBoolean)
      paramFloat1 = 0.0F; 
    for (paramInt = 0; paramInt < arrayList.size(); paramInt++) {
      KeylineState.Keyline keyline = arrayList.get(paramInt);
      if (keyline.isAnchor) {
        builder.addKeyline(keyline.locOffset, keyline.mask, keyline.maskedItemSize, false, true, keyline.cutoff);
      } else {
        float f1;
        boolean bool;
        if (paramInt >= paramKeylineState.getFirstFocalKeylineIndex() && paramInt <= paramKeylineState.getLastFocalKeylineIndex()) {
          bool = true;
        } else {
          bool = false;
        } 
        float f3 = keyline.maskedItemSize - f;
        float f4 = CarouselStrategy.getChildMaskPercentage(f3, paramKeylineState.getItemSize(), paramFloat2);
        float f6 = f3 / 2.0F + paramFloat1;
        float f2 = Math.abs(f6 - keyline.locOffset);
        float f5 = keyline.cutoff;
        if (paramBoolean) {
          f1 = f2;
        } else {
          f1 = 0.0F;
        } 
        if (paramBoolean)
          f2 = 0.0F; 
        builder.addKeyline(f6, f4, f3, bool, false, f5, f1, f2);
        paramFloat1 += f3;
      } 
    } 
    return builder.build();
  }
  
  private static KeylineState shiftKeylineStateForPaddingUncontained(KeylineState paramKeylineState, float paramFloat, int paramInt, boolean paramBoolean) {
    int i;
    ArrayList<KeylineState.Keyline> arrayList = new ArrayList<>(paramKeylineState.getKeylines());
    KeylineState.Builder builder = new KeylineState.Builder(paramKeylineState.getItemSize(), paramInt);
    if (paramBoolean) {
      i = 0;
    } else {
      i = arrayList.size() - 1;
    } 
    for (byte b = 0; b < arrayList.size(); b++) {
      KeylineState.Keyline keyline = arrayList.get(b);
      if (keyline.isAnchor && b == i) {
        builder.addKeyline(keyline.locOffset, keyline.mask, keyline.maskedItemSize, false, true, keyline.cutoff);
      } else {
        float f2;
        float f3;
        float f4;
        boolean bool;
        float f1 = keyline.locOffset;
        if (paramBoolean) {
          f1 += paramFloat;
        } else {
          f1 -= paramFloat;
        } 
        if (paramBoolean) {
          f2 = paramFloat;
        } else {
          f2 = 0.0F;
        } 
        if (paramBoolean) {
          f3 = 0.0F;
        } else {
          f3 = paramFloat;
        } 
        if (b >= paramKeylineState.getFirstFocalKeylineIndex() && b <= paramKeylineState.getLastFocalKeylineIndex()) {
          bool = true;
        } else {
          bool = false;
        } 
        float f6 = keyline.mask;
        float f5 = keyline.maskedItemSize;
        boolean bool1 = keyline.isAnchor;
        if (paramBoolean) {
          f4 = Math.max(0.0F, keyline.maskedItemSize / 2.0F + f1 - paramInt);
        } else {
          f4 = Math.min(0.0F, f1 - keyline.maskedItemSize / 2.0F);
        } 
        builder.addKeyline(f1, f6, f5, bool, bool1, Math.abs(f4), f2, f3);
      } 
    } 
    return builder.build();
  }
  
  private static KeylineState shiftKeylinesAndCreateKeylineState(KeylineState paramKeylineState, float paramFloat, int paramInt) {
    return moveKeylineAndCreateKeylineState(paramKeylineState, 0, 0, paramFloat, paramKeylineState.getFirstFocalKeylineIndex(), paramKeylineState.getLastFocalKeylineIndex(), paramInt);
  }
  
  KeylineState getDefaultState() {
    return this.defaultState;
  }
  
  KeylineState getEndState() {
    List<KeylineState> list = this.endStateSteps;
    return list.get(list.size() - 1);
  }
  
  Map<Integer, KeylineState> getKeylineStateForPositionMap(int paramInt1, int paramInt2, int paramInt3, boolean paramBoolean) {
    // Byte code:
    //   0: aload_0
    //   1: getfield defaultState : Lcom/google/android/material/carousel/KeylineState;
    //   4: invokevirtual getItemSize : ()F
    //   7: fstore #5
    //   9: new java/util/HashMap
    //   12: dup
    //   13: invokespecial <init> : ()V
    //   16: astore #11
    //   18: iconst_0
    //   19: istore #7
    //   21: iconst_0
    //   22: istore #8
    //   24: iconst_m1
    //   25: istore #10
    //   27: iload #7
    //   29: iload_1
    //   30: if_icmpge -> 169
    //   33: iload #4
    //   35: ifeq -> 49
    //   38: iload_1
    //   39: iload #7
    //   41: isub
    //   42: iconst_1
    //   43: isub
    //   44: istore #9
    //   46: goto -> 53
    //   49: iload #7
    //   51: istore #9
    //   53: iload #9
    //   55: i2f
    //   56: fstore #6
    //   58: iload #4
    //   60: ifeq -> 66
    //   63: goto -> 69
    //   66: iconst_1
    //   67: istore #10
    //   69: fload #6
    //   71: fload #5
    //   73: fmul
    //   74: iload #10
    //   76: i2f
    //   77: fmul
    //   78: iload_3
    //   79: i2f
    //   80: aload_0
    //   81: getfield endShiftRange : F
    //   84: fsub
    //   85: fcmpl
    //   86: ifgt -> 109
    //   89: iload #8
    //   91: istore #10
    //   93: iload #7
    //   95: iload_1
    //   96: aload_0
    //   97: getfield endStateSteps : Ljava/util/List;
    //   100: invokeinterface size : ()I
    //   105: isub
    //   106: if_icmplt -> 159
    //   109: aload_0
    //   110: getfield endStateSteps : Ljava/util/List;
    //   113: astore #12
    //   115: aload #11
    //   117: iload #9
    //   119: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   122: aload #12
    //   124: iload #8
    //   126: iconst_0
    //   127: aload #12
    //   129: invokeinterface size : ()I
    //   134: iconst_1
    //   135: isub
    //   136: invokestatic clamp : (III)I
    //   139: invokeinterface get : (I)Ljava/lang/Object;
    //   144: checkcast com/google/android/material/carousel/KeylineState
    //   147: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   152: pop
    //   153: iload #8
    //   155: iconst_1
    //   156: iadd
    //   157: istore #10
    //   159: iinc #7, 1
    //   162: iload #10
    //   164: istore #8
    //   166: goto -> 24
    //   169: iload_1
    //   170: iconst_1
    //   171: isub
    //   172: istore_3
    //   173: iconst_0
    //   174: istore #7
    //   176: iload_3
    //   177: iflt -> 314
    //   180: iload #4
    //   182: ifeq -> 195
    //   185: iload_1
    //   186: iload_3
    //   187: isub
    //   188: iconst_1
    //   189: isub
    //   190: istore #8
    //   192: goto -> 198
    //   195: iload_3
    //   196: istore #8
    //   198: iload #8
    //   200: i2f
    //   201: fstore #6
    //   203: iload #4
    //   205: ifeq -> 214
    //   208: iconst_m1
    //   209: istore #9
    //   211: goto -> 217
    //   214: iconst_1
    //   215: istore #9
    //   217: fload #6
    //   219: fload #5
    //   221: fmul
    //   222: iload #9
    //   224: i2f
    //   225: fmul
    //   226: iload_2
    //   227: i2f
    //   228: aload_0
    //   229: getfield startShiftRange : F
    //   232: fadd
    //   233: fcmpg
    //   234: iflt -> 254
    //   237: iload #7
    //   239: istore #9
    //   241: iload_3
    //   242: aload_0
    //   243: getfield startStateSteps : Ljava/util/List;
    //   246: invokeinterface size : ()I
    //   251: if_icmpge -> 304
    //   254: aload_0
    //   255: getfield startStateSteps : Ljava/util/List;
    //   258: astore #12
    //   260: aload #11
    //   262: iload #8
    //   264: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   267: aload #12
    //   269: iload #7
    //   271: iconst_0
    //   272: aload #12
    //   274: invokeinterface size : ()I
    //   279: iconst_1
    //   280: isub
    //   281: invokestatic clamp : (III)I
    //   284: invokeinterface get : (I)Ljava/lang/Object;
    //   289: checkcast com/google/android/material/carousel/KeylineState
    //   292: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   297: pop
    //   298: iload #7
    //   300: iconst_1
    //   301: iadd
    //   302: istore #9
    //   304: iinc #3, -1
    //   307: iload #9
    //   309: istore #7
    //   311: goto -> 176
    //   314: aload #11
    //   316: areturn
  }
  
  public KeylineState getShiftedState(float paramFloat1, float paramFloat2, float paramFloat3) {
    return getShiftedState(paramFloat1, paramFloat2, paramFloat3, false);
  }
  
  KeylineState getShiftedState(float paramFloat1, float paramFloat2, float paramFloat3, boolean paramBoolean) {
    List<KeylineState> list;
    float[] arrayOfFloat;
    float f2 = this.startShiftRange + paramFloat2;
    float f3 = paramFloat3 - this.endShiftRange;
    float f5 = (getStartState().getFirstFocalKeyline()).leftOrTopPaddingShift;
    float f4 = (getEndState().getFirstFocalKeyline()).rightOrBottomPaddingShift;
    float f1 = f2;
    if (this.startShiftRange == f5)
      f1 = f2 + f5; 
    f2 = f3;
    if (this.endShiftRange == f4)
      f2 = f3 - f4; 
    if (paramFloat1 < f1) {
      paramFloat1 = AnimationUtils.lerp(1.0F, 0.0F, paramFloat2, f1, paramFloat1);
      list = this.startStateSteps;
      arrayOfFloat = this.startStateStepsInterpolationPoints;
    } else if (paramFloat1 > f2) {
      paramFloat1 = AnimationUtils.lerp(0.0F, 1.0F, f2, paramFloat3, paramFloat1);
      list = this.endStateSteps;
      arrayOfFloat = this.endStateStepsInterpolationPoints;
    } else {
      return this.defaultState;
    } 
    return paramBoolean ? closestStateStepFromInterpolation(list, paramFloat1, arrayOfFloat) : lerp(list, paramFloat1, arrayOfFloat);
  }
  
  KeylineState getStartState() {
    List<KeylineState> list = this.startStateSteps;
    return list.get(list.size() - 1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\KeylineStateList.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */