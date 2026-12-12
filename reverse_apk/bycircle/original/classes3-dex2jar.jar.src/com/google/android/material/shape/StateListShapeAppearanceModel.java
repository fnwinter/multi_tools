package com.google.android.material.shape;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.AttributeSet;
import android.util.StateSet;
import android.util.Xml;
import com.google.android.material.R;
import java.io.IOException;
import java.util.Objects;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

public class StateListShapeAppearanceModel {
  public static final int CORNER_BOTTOM_LEFT = 4;
  
  public static final int CORNER_BOTTOM_RIGHT = 8;
  
  public static final int CORNER_TOP_LEFT = 1;
  
  public static final int CORNER_TOP_RIGHT = 2;
  
  private static final int INITIAL_CAPACITY = 10;
  
  final StateListCornerSize bottomLeftCornerSizeOverride;
  
  final StateListCornerSize bottomRightCornerSizeOverride;
  
  final ShapeAppearanceModel defaultShape;
  
  final ShapeAppearanceModel[] shapeAppearanceModels;
  
  final int stateCount;
  
  final int[][] stateSpecs;
  
  final StateListCornerSize topLeftCornerSizeOverride;
  
  final StateListCornerSize topRightCornerSizeOverride;
  
  private StateListShapeAppearanceModel(Builder paramBuilder) {
    this.stateCount = paramBuilder.stateCount;
    this.defaultShape = paramBuilder.defaultShape;
    this.stateSpecs = paramBuilder.stateSpecs;
    this.shapeAppearanceModels = paramBuilder.shapeAppearanceModels;
    this.topLeftCornerSizeOverride = paramBuilder.topLeftCornerSizeOverride;
    this.topRightCornerSizeOverride = paramBuilder.topRightCornerSizeOverride;
    this.bottomLeftCornerSizeOverride = paramBuilder.bottomLeftCornerSizeOverride;
    this.bottomRightCornerSizeOverride = paramBuilder.bottomRightCornerSizeOverride;
  }
  
  public static StateListShapeAppearanceModel create(Context paramContext, TypedArray paramTypedArray, int paramInt) {
    paramInt = paramTypedArray.getResourceId(paramInt, 0);
    return (paramInt == 0) ? null : (!Objects.equals(paramContext.getResources().getResourceTypeName(paramInt), "xml") ? null : (new Builder(paramContext, paramInt)).build());
  }
  
  private int indexOfStateSet(int[] paramArrayOfint) {
    int[][] arrayOfInt = this.stateSpecs;
    for (byte b = 0; b < this.stateCount; b++) {
      if (StateSet.stateSetMatches(arrayOfInt[b], paramArrayOfint))
        return b; 
    } 
    return -1;
  }
  
  private static void loadShapeAppearanceModelsFromItems(Builder paramBuilder, Context paramContext, XmlPullParser paramXmlPullParser, AttributeSet paramAttributeSet, Resources.Theme paramTheme) throws XmlPullParserException, IOException {
    int i = paramXmlPullParser.getDepth() + 1;
    while (true) {
      int j = paramXmlPullParser.next();
      if (j != 1) {
        int k = paramXmlPullParser.getDepth();
        if (k >= i || j != 3) {
          TypedArray typedArray;
          if (j != 2 || k > i || !paramXmlPullParser.getName().equals("item"))
            continue; 
          Resources resources = paramContext.getResources();
          if (paramTheme == null) {
            typedArray = resources.obtainAttributes(paramAttributeSet, R.styleable.MaterialShape);
          } else {
            typedArray = paramTheme.obtainStyledAttributes(paramAttributeSet, R.styleable.MaterialShape, 0, 0);
          } 
          ShapeAppearanceModel shapeAppearanceModel = ShapeAppearanceModel.builder(paramContext, typedArray.getResourceId(R.styleable.MaterialShape_shapeAppearance, 0), typedArray.getResourceId(R.styleable.MaterialShape_shapeAppearanceOverlay, 0)).build();
          typedArray.recycle();
          int m = paramAttributeSet.getAttributeCount();
          int[] arrayOfInt = new int[m];
          j = 0;
          for (k = 0; j < m; k = n) {
            int i1 = paramAttributeSet.getAttributeNameResource(j);
            int n = k;
            if (i1 != R.attr.shapeAppearance) {
              n = k;
              if (i1 != R.attr.shapeAppearanceOverlay) {
                if (paramAttributeSet.getAttributeBooleanValue(j, false)) {
                  n = i1;
                } else {
                  n = -i1;
                } 
                arrayOfInt[k] = n;
                n = k + 1;
              } 
            } 
            j++;
          } 
          paramBuilder.addStateShapeAppearanceModel(StateSet.trimStateSet(arrayOfInt, k), shapeAppearanceModel);
          continue;
        } 
      } 
      break;
    } 
  }
  
  public static int swapCornerPositionRtl(int paramInt) {
    return (paramInt & 0xA) >> 1 | (paramInt & 0x5) << 1;
  }
  
  public ShapeAppearanceModel getDefaultShape(boolean paramBoolean) {
    if (!paramBoolean || (this.topLeftCornerSizeOverride == null && this.topRightCornerSizeOverride == null && this.bottomLeftCornerSizeOverride == null && this.bottomRightCornerSizeOverride == null))
      return this.defaultShape; 
    ShapeAppearanceModel.Builder builder = this.defaultShape.toBuilder();
    StateListCornerSize stateListCornerSize = this.topLeftCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setTopLeftCornerSize(stateListCornerSize.getDefaultCornerSize()); 
    stateListCornerSize = this.topRightCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setTopRightCornerSize(stateListCornerSize.getDefaultCornerSize()); 
    stateListCornerSize = this.bottomLeftCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setBottomLeftCornerSize(stateListCornerSize.getDefaultCornerSize()); 
    stateListCornerSize = this.bottomRightCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setBottomRightCornerSize(stateListCornerSize.getDefaultCornerSize()); 
    return builder.build();
  }
  
  protected ShapeAppearanceModel getShapeForState(int[] paramArrayOfint) {
    int j = indexOfStateSet(paramArrayOfint);
    int i = j;
    if (j < 0)
      i = indexOfStateSet(StateSet.WILD_CARD); 
    if (this.topLeftCornerSizeOverride == null && this.topRightCornerSizeOverride == null && this.bottomLeftCornerSizeOverride == null && this.bottomRightCornerSizeOverride == null)
      return this.shapeAppearanceModels[i]; 
    ShapeAppearanceModel.Builder builder = this.shapeAppearanceModels[i].toBuilder();
    StateListCornerSize stateListCornerSize = this.topLeftCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setTopLeftCornerSize(stateListCornerSize.getCornerSizeForState(paramArrayOfint)); 
    stateListCornerSize = this.topRightCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setTopRightCornerSize(stateListCornerSize.getCornerSizeForState(paramArrayOfint)); 
    stateListCornerSize = this.bottomLeftCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setBottomLeftCornerSize(stateListCornerSize.getCornerSizeForState(paramArrayOfint)); 
    stateListCornerSize = this.bottomRightCornerSizeOverride;
    if (stateListCornerSize != null)
      builder.setBottomRightCornerSize(stateListCornerSize.getCornerSizeForState(paramArrayOfint)); 
    return builder.build();
  }
  
  public int getStateCount() {
    return this.stateCount;
  }
  
  public boolean isStateful() {
    // Byte code:
    //   0: aload_0
    //   1: getfield stateCount : I
    //   4: istore_1
    //   5: iconst_1
    //   6: istore_3
    //   7: iload_3
    //   8: istore_2
    //   9: iload_1
    //   10: iconst_1
    //   11: if_icmpgt -> 103
    //   14: aload_0
    //   15: getfield topLeftCornerSizeOverride : Lcom/google/android/material/shape/StateListCornerSize;
    //   18: astore #4
    //   20: aload #4
    //   22: ifnull -> 35
    //   25: iload_3
    //   26: istore_2
    //   27: aload #4
    //   29: invokevirtual isStateful : ()Z
    //   32: ifne -> 103
    //   35: aload_0
    //   36: getfield topRightCornerSizeOverride : Lcom/google/android/material/shape/StateListCornerSize;
    //   39: astore #4
    //   41: aload #4
    //   43: ifnull -> 56
    //   46: iload_3
    //   47: istore_2
    //   48: aload #4
    //   50: invokevirtual isStateful : ()Z
    //   53: ifne -> 103
    //   56: aload_0
    //   57: getfield bottomLeftCornerSizeOverride : Lcom/google/android/material/shape/StateListCornerSize;
    //   60: astore #4
    //   62: aload #4
    //   64: ifnull -> 77
    //   67: iload_3
    //   68: istore_2
    //   69: aload #4
    //   71: invokevirtual isStateful : ()Z
    //   74: ifne -> 103
    //   77: aload_0
    //   78: getfield bottomRightCornerSizeOverride : Lcom/google/android/material/shape/StateListCornerSize;
    //   81: astore #4
    //   83: aload #4
    //   85: ifnull -> 101
    //   88: aload #4
    //   90: invokevirtual isStateful : ()Z
    //   93: ifeq -> 101
    //   96: iload_3
    //   97: istore_2
    //   98: goto -> 103
    //   101: iconst_0
    //   102: istore_2
    //   103: iload_2
    //   104: ireturn
  }
  
  public Builder toBuilder() {
    return new Builder(this);
  }
  
  public StateListShapeAppearanceModel withTransformedCornerSizes(ShapeAppearanceModel.CornerSizeUnaryOperator paramCornerSizeUnaryOperator) {
    return toBuilder().withTransformedCornerSizes(paramCornerSizeUnaryOperator).build();
  }
  
  public static final class Builder {
    private StateListCornerSize bottomLeftCornerSizeOverride;
    
    private StateListCornerSize bottomRightCornerSizeOverride;
    
    private ShapeAppearanceModel defaultShape;
    
    private ShapeAppearanceModel[] shapeAppearanceModels;
    
    private int stateCount;
    
    private int[][] stateSpecs;
    
    private StateListCornerSize topLeftCornerSizeOverride;
    
    private StateListCornerSize topRightCornerSizeOverride;
    
    private Builder(Context param1Context, int param1Int) {
      initialize();
      try {
        XmlResourceParser xmlResourceParser = param1Context.getResources().getXml(param1Int);
        try {
          AttributeSet attributeSet = Xml.asAttributeSet((XmlPullParser)xmlResourceParser);
          while (true) {
            param1Int = xmlResourceParser.next();
            if (param1Int != 2 && param1Int != 1)
              continue; 
            break;
          } 
        } finally {
          if (xmlResourceParser != null)
            try {
              xmlResourceParser.close();
            } finally {
              xmlResourceParser = null;
            }  
        } 
      } catch (XmlPullParserException|IOException|android.content.res.Resources.NotFoundException xmlPullParserException) {
        initialize();
      } 
    }
    
    public Builder(ShapeAppearanceModel param1ShapeAppearanceModel) {
      initialize();
      addStateShapeAppearanceModel(StateSet.WILD_CARD, param1ShapeAppearanceModel);
    }
    
    public Builder(StateListShapeAppearanceModel param1StateListShapeAppearanceModel) {
      this.stateCount = param1StateListShapeAppearanceModel.stateCount;
      this.defaultShape = param1StateListShapeAppearanceModel.defaultShape;
      this.stateSpecs = new int[param1StateListShapeAppearanceModel.stateSpecs.length][];
      this.shapeAppearanceModels = new ShapeAppearanceModel[param1StateListShapeAppearanceModel.shapeAppearanceModels.length];
      System.arraycopy(param1StateListShapeAppearanceModel.stateSpecs, 0, this.stateSpecs, 0, this.stateCount);
      System.arraycopy(param1StateListShapeAppearanceModel.shapeAppearanceModels, 0, this.shapeAppearanceModels, 0, this.stateCount);
      this.topLeftCornerSizeOverride = param1StateListShapeAppearanceModel.topLeftCornerSizeOverride;
      this.topRightCornerSizeOverride = param1StateListShapeAppearanceModel.topRightCornerSizeOverride;
      this.bottomLeftCornerSizeOverride = param1StateListShapeAppearanceModel.bottomLeftCornerSizeOverride;
      this.bottomRightCornerSizeOverride = param1StateListShapeAppearanceModel.bottomRightCornerSizeOverride;
    }
    
    private boolean containsFlag(int param1Int1, int param1Int2) {
      boolean bool;
      if ((param1Int2 | param1Int1) == param1Int1) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private void growArray(int param1Int1, int param1Int2) {
      int[][] arrayOfInt = new int[param1Int2][];
      System.arraycopy(this.stateSpecs, 0, arrayOfInt, 0, param1Int1);
      this.stateSpecs = arrayOfInt;
      ShapeAppearanceModel[] arrayOfShapeAppearanceModel = new ShapeAppearanceModel[param1Int2];
      System.arraycopy(this.shapeAppearanceModels, 0, arrayOfShapeAppearanceModel, 0, param1Int1);
      this.shapeAppearanceModels = arrayOfShapeAppearanceModel;
    }
    
    private void initialize() {
      this.defaultShape = new ShapeAppearanceModel();
      this.stateSpecs = new int[10][];
      this.shapeAppearanceModels = new ShapeAppearanceModel[10];
    }
    
    public Builder addStateShapeAppearanceModel(int[] param1ArrayOfint, ShapeAppearanceModel param1ShapeAppearanceModel) {
      int i = this.stateCount;
      if (i == 0 || param1ArrayOfint.length == 0)
        this.defaultShape = param1ShapeAppearanceModel; 
      if (i >= this.stateSpecs.length)
        growArray(i, i + 10); 
      int[][] arrayOfInt = this.stateSpecs;
      i = this.stateCount;
      arrayOfInt[i] = param1ArrayOfint;
      this.shapeAppearanceModels[i] = param1ShapeAppearanceModel;
      this.stateCount = i + 1;
      return this;
    }
    
    public StateListShapeAppearanceModel build() {
      int i = this.stateCount;
      StateListShapeAppearanceModel stateListShapeAppearanceModel = null;
      if (i != 0)
        stateListShapeAppearanceModel = new StateListShapeAppearanceModel(this); 
      return stateListShapeAppearanceModel;
    }
    
    public Builder setCornerSizeOverride(StateListCornerSize param1StateListCornerSize, int param1Int) {
      if (containsFlag(param1Int, 1))
        this.topLeftCornerSizeOverride = param1StateListCornerSize; 
      if (containsFlag(param1Int, 2))
        this.topRightCornerSizeOverride = param1StateListCornerSize; 
      if (containsFlag(param1Int, 4))
        this.bottomLeftCornerSizeOverride = param1StateListCornerSize; 
      if (containsFlag(param1Int, 8))
        this.bottomRightCornerSizeOverride = param1StateListCornerSize; 
      return this;
    }
    
    public Builder withTransformedCornerSizes(ShapeAppearanceModel.CornerSizeUnaryOperator param1CornerSizeUnaryOperator) {
      ShapeAppearanceModel[] arrayOfShapeAppearanceModel = new ShapeAppearanceModel[this.shapeAppearanceModels.length];
      for (byte b = 0; b < this.stateCount; b++)
        arrayOfShapeAppearanceModel[b] = this.shapeAppearanceModels[b].withTransformedCornerSizes(param1CornerSizeUnaryOperator); 
      this.shapeAppearanceModels = arrayOfShapeAppearanceModel;
      StateListCornerSize stateListCornerSize = this.topLeftCornerSizeOverride;
      if (stateListCornerSize != null)
        this.topLeftCornerSizeOverride = stateListCornerSize.withTransformedCornerSizes(param1CornerSizeUnaryOperator); 
      stateListCornerSize = this.topRightCornerSizeOverride;
      if (stateListCornerSize != null)
        this.topRightCornerSizeOverride = stateListCornerSize.withTransformedCornerSizes(param1CornerSizeUnaryOperator); 
      stateListCornerSize = this.bottomLeftCornerSizeOverride;
      if (stateListCornerSize != null)
        this.bottomLeftCornerSizeOverride = stateListCornerSize.withTransformedCornerSizes(param1CornerSizeUnaryOperator); 
      stateListCornerSize = this.bottomRightCornerSizeOverride;
      if (stateListCornerSize != null)
        this.bottomRightCornerSizeOverride = stateListCornerSize.withTransformedCornerSizes(param1CornerSizeUnaryOperator); 
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\StateListShapeAppearanceModel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */