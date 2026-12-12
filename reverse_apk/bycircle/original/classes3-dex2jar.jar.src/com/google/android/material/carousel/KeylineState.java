package com.google.android.material.carousel;

import com.google.android.material.animation.AnimationUtils;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

public final class KeylineState {
  private final int carouselSize;
  
  private final int firstFocalKeylineIndex;
  
  private final float itemSize;
  
  private final List<Keyline> keylines;
  
  private final int lastFocalKeylineIndex;
  
  private int totalVisibleFocalItems;
  
  private KeylineState(float paramFloat, List<Keyline> paramList, int paramInt1, int paramInt2, int paramInt3) {
    this.itemSize = paramFloat;
    this.keylines = Collections.unmodifiableList(paramList);
    this.firstFocalKeylineIndex = paramInt1;
    this.lastFocalKeylineIndex = paramInt2;
    while (paramInt1 <= paramInt2) {
      if (((Keyline)paramList.get(paramInt1)).cutoff == 0.0F)
        this.totalVisibleFocalItems++; 
      paramInt1++;
    } 
    this.carouselSize = paramInt3;
  }
  
  static KeylineState lerp(KeylineState paramKeylineState1, KeylineState paramKeylineState2, float paramFloat) {
    if (paramKeylineState1.getItemSize() == paramKeylineState2.getItemSize()) {
      List<Keyline> list1 = paramKeylineState1.getKeylines();
      List<Keyline> list2 = paramKeylineState2.getKeylines();
      if (list1.size() == list2.size()) {
        ArrayList<Keyline> arrayList = new ArrayList();
        int i;
        for (i = 0; i < paramKeylineState1.getKeylines().size(); i++)
          arrayList.add(Keyline.lerp(list1.get(i), list2.get(i), paramFloat)); 
        i = AnimationUtils.lerp(paramKeylineState1.getFirstFocalKeylineIndex(), paramKeylineState2.getFirstFocalKeylineIndex(), paramFloat);
        int j = AnimationUtils.lerp(paramKeylineState1.getLastFocalKeylineIndex(), paramKeylineState2.getLastFocalKeylineIndex(), paramFloat);
        return new KeylineState(paramKeylineState1.getItemSize(), arrayList, i, j, paramKeylineState1.carouselSize);
      } 
      throw new IllegalArgumentException("Keylines being linearly interpolated must have the same number of keylines.");
    } 
    throw new IllegalArgumentException("Keylines being linearly interpolated must have the same item size.");
  }
  
  static KeylineState reverse(KeylineState paramKeylineState, int paramInt) {
    Builder builder = new Builder(paramKeylineState.getItemSize(), paramInt);
    float f = paramInt - (paramKeylineState.getLastKeyline()).locOffset - (paramKeylineState.getLastKeyline()).maskedItemSize / 2.0F;
    for (paramInt = paramKeylineState.getKeylines().size() - 1; paramInt >= 0; paramInt--) {
      boolean bool;
      Keyline keyline = paramKeylineState.getKeylines().get(paramInt);
      float f1 = keyline.maskedItemSize / 2.0F;
      if (paramInt >= paramKeylineState.getFirstFocalKeylineIndex() && paramInt <= paramKeylineState.getLastFocalKeylineIndex()) {
        bool = true;
      } else {
        bool = false;
      } 
      builder.addKeyline(f + f1, keyline.mask, keyline.maskedItemSize, bool, keyline.isAnchor);
      f += keyline.maskedItemSize;
    } 
    return builder.build();
  }
  
  int getCarouselSize() {
    return this.carouselSize;
  }
  
  Keyline getFirstFocalKeyline() {
    return this.keylines.get(this.firstFocalKeylineIndex);
  }
  
  int getFirstFocalKeylineIndex() {
    return this.firstFocalKeylineIndex;
  }
  
  Keyline getFirstKeyline() {
    return this.keylines.get(0);
  }
  
  Keyline getFirstNonAnchorKeyline() {
    for (byte b = 0; b < this.keylines.size(); b++) {
      Keyline keyline = this.keylines.get(b);
      if (!keyline.isAnchor)
        return keyline; 
    } 
    return null;
  }
  
  List<Keyline> getFocalKeylines() {
    return this.keylines.subList(this.firstFocalKeylineIndex, this.lastFocalKeylineIndex + 1);
  }
  
  float getItemSize() {
    return this.itemSize;
  }
  
  List<Keyline> getKeylines() {
    return this.keylines;
  }
  
  Keyline getLastFocalKeyline() {
    return this.keylines.get(this.lastFocalKeylineIndex);
  }
  
  int getLastFocalKeylineIndex() {
    return this.lastFocalKeylineIndex;
  }
  
  Keyline getLastKeyline() {
    List<Keyline> list = this.keylines;
    return list.get(list.size() - 1);
  }
  
  Keyline getLastNonAnchorKeyline() {
    for (int i = this.keylines.size() - 1; i >= 0; i--) {
      Keyline keyline = this.keylines.get(i);
      if (!keyline.isAnchor)
        return keyline; 
    } 
    return null;
  }
  
  int getNumberOfNonAnchorKeylines() {
    Iterator<Keyline> iterator = this.keylines.iterator();
    byte b = 0;
    while (iterator.hasNext()) {
      if (((Keyline)iterator.next()).isAnchor)
        b++; 
    } 
    return this.keylines.size() - b;
  }
  
  int getTotalVisibleFocalItems() {
    return this.totalVisibleFocalItems;
  }
  
  public static final class Builder {
    private static final int NO_INDEX = -1;
    
    private static final float UNKNOWN_LOC = 1.4E-45F;
    
    private final int carouselSize;
    
    private int firstFocalKeylineIndex = -1;
    
    private final float itemSize;
    
    private int lastFocalKeylineIndex = -1;
    
    private float lastKeylineMaskedSize = 0.0F;
    
    private int latestAnchorKeylineIndex = -1;
    
    private KeylineState.Keyline tmpFirstFocalKeyline;
    
    private final List<KeylineState.Keyline> tmpKeylines = new ArrayList<>();
    
    private KeylineState.Keyline tmpLastFocalKeyline;
    
    public Builder(float param1Float, int param1Int) {
      this.itemSize = param1Float;
      this.carouselSize = param1Int;
    }
    
    private static float calculateKeylineLocationForItemPosition(float param1Float1, float param1Float2, int param1Int1, int param1Int2) {
      return param1Float1 - param1Int1 * param1Float2 + param1Int2 * param1Float2;
    }
    
    public Builder addAnchorKeyline(float param1Float1, float param1Float2, float param1Float3) {
      return addKeyline(param1Float1, param1Float2, param1Float3, false, true);
    }
    
    public Builder addKeyline(float param1Float1, float param1Float2, float param1Float3) {
      return addKeyline(param1Float1, param1Float2, param1Float3, false);
    }
    
    public Builder addKeyline(float param1Float1, float param1Float2, float param1Float3, boolean param1Boolean) {
      return addKeyline(param1Float1, param1Float2, param1Float3, param1Boolean, false);
    }
    
    public Builder addKeyline(float param1Float1, float param1Float2, float param1Float3, boolean param1Boolean1, boolean param1Boolean2) {
      float f1 = param1Float3 / 2.0F;
      float f2 = param1Float1 - f1;
      f1 += param1Float1;
      int i = this.carouselSize;
      if (f1 > i) {
        f1 = Math.abs(f1 - Math.max(f1 - param1Float3, i));
      } else {
        f1 = 0.0F;
        if (f2 < 0.0F)
          f1 = Math.abs(f2 - Math.min(f2 + param1Float3, 0.0F)); 
      } 
      return addKeyline(param1Float1, param1Float2, param1Float3, param1Boolean1, param1Boolean2, f1);
    }
    
    public Builder addKeyline(float param1Float1, float param1Float2, float param1Float3, boolean param1Boolean1, boolean param1Boolean2, float param1Float4) {
      return addKeyline(param1Float1, param1Float2, param1Float3, param1Boolean1, param1Boolean2, param1Float4, 0.0F, 0.0F);
    }
    
    public Builder addKeyline(float param1Float1, float param1Float2, float param1Float3, boolean param1Boolean1, boolean param1Boolean2, float param1Float4, float param1Float5, float param1Float6) {
      if (param1Float3 <= 0.0F)
        return this; 
      if (param1Boolean2)
        if (!param1Boolean1) {
          int i = this.latestAnchorKeylineIndex;
          if (i == -1 || i == 0) {
            this.latestAnchorKeylineIndex = this.tmpKeylines.size();
          } else {
            throw new IllegalArgumentException("Anchor keylines must be either the first or last keyline.");
          } 
        } else {
          throw new IllegalArgumentException("Anchor keylines cannot be focal.");
        }  
      KeylineState.Keyline keyline = new KeylineState.Keyline(Float.MIN_VALUE, param1Float1, param1Float2, param1Float3, param1Boolean2, param1Float4, param1Float5, param1Float6);
      if (param1Boolean1) {
        if (this.tmpFirstFocalKeyline == null) {
          this.tmpFirstFocalKeyline = keyline;
          this.firstFocalKeylineIndex = this.tmpKeylines.size();
        } 
        if (this.lastFocalKeylineIndex == -1 || this.tmpKeylines.size() - this.lastFocalKeylineIndex <= 1) {
          if (param1Float3 == this.tmpFirstFocalKeyline.maskedItemSize) {
            this.tmpLastFocalKeyline = keyline;
            this.lastFocalKeylineIndex = this.tmpKeylines.size();
          } else {
            throw new IllegalArgumentException("Keylines that are marked as focal must all have the same masked item size.");
          } 
          this.lastKeylineMaskedSize = keyline.maskedItemSize;
          this.tmpKeylines.add(keyline);
          return this;
        } 
        throw new IllegalArgumentException("Keylines marked as focal must be placed next to each other. There cannot be non-focal keylines between focal keylines.");
      } 
      if (this.tmpFirstFocalKeyline != null || keyline.maskedItemSize >= this.lastKeylineMaskedSize) {
        if (this.tmpLastFocalKeyline != null && keyline.maskedItemSize > this.lastKeylineMaskedSize)
          throw new IllegalArgumentException("Keylines after the last focal keyline must be ordered by decreasing masked item size."); 
        this.lastKeylineMaskedSize = keyline.maskedItemSize;
        this.tmpKeylines.add(keyline);
        return this;
      } 
      throw new IllegalArgumentException("Keylines before the first focal keyline must be ordered by incrementing masked item size.");
    }
    
    public Builder addKeylineRange(float param1Float1, float param1Float2, float param1Float3, int param1Int) {
      return addKeylineRange(param1Float1, param1Float2, param1Float3, param1Int, false);
    }
    
    public Builder addKeylineRange(float param1Float1, float param1Float2, float param1Float3, int param1Int, boolean param1Boolean) {
      if (param1Int > 0 && param1Float3 > 0.0F)
        for (byte b = 0; b < param1Int; b++)
          addKeyline(b * param1Float3 + param1Float1, param1Float2, param1Float3, param1Boolean);  
      return this;
    }
    
    public KeylineState build() {
      if (this.tmpFirstFocalKeyline != null) {
        ArrayList<KeylineState.Keyline> arrayList = new ArrayList();
        for (byte b = 0; b < this.tmpKeylines.size(); b++) {
          KeylineState.Keyline keyline = this.tmpKeylines.get(b);
          arrayList.add(new KeylineState.Keyline(calculateKeylineLocationForItemPosition(this.tmpFirstFocalKeyline.locOffset, this.itemSize, this.firstFocalKeylineIndex, b), keyline.locOffset, keyline.mask, keyline.maskedItemSize, keyline.isAnchor, keyline.cutoff, keyline.leftOrTopPaddingShift, keyline.rightOrBottomPaddingShift));
        } 
        return new KeylineState(this.itemSize, arrayList, this.firstFocalKeylineIndex, this.lastFocalKeylineIndex, this.carouselSize);
      } 
      throw new IllegalStateException("There must be a keyline marked as focal.");
    }
  }
  
  static final class Keyline {
    final float cutoff;
    
    final boolean isAnchor;
    
    final float leftOrTopPaddingShift;
    
    final float loc;
    
    final float locOffset;
    
    final float mask;
    
    final float maskedItemSize;
    
    final float rightOrBottomPaddingShift;
    
    Keyline(float param1Float1, float param1Float2, float param1Float3, float param1Float4) {
      this(param1Float1, param1Float2, param1Float3, param1Float4, false, 0.0F, 0.0F, 0.0F);
    }
    
    Keyline(float param1Float1, float param1Float2, float param1Float3, float param1Float4, boolean param1Boolean, float param1Float5, float param1Float6, float param1Float7) {
      this.loc = param1Float1;
      this.locOffset = param1Float2;
      this.mask = param1Float3;
      this.maskedItemSize = param1Float4;
      this.isAnchor = param1Boolean;
      this.cutoff = param1Float5;
      this.leftOrTopPaddingShift = param1Float6;
      this.rightOrBottomPaddingShift = param1Float7;
    }
    
    static Keyline lerp(Keyline param1Keyline1, Keyline param1Keyline2, float param1Float) {
      return new Keyline(AnimationUtils.lerp(param1Keyline1.loc, param1Keyline2.loc, param1Float), AnimationUtils.lerp(param1Keyline1.locOffset, param1Keyline2.locOffset, param1Float), AnimationUtils.lerp(param1Keyline1.mask, param1Keyline2.mask, param1Float), AnimationUtils.lerp(param1Keyline1.maskedItemSize, param1Keyline2.maskedItemSize, param1Float));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\KeylineState.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */