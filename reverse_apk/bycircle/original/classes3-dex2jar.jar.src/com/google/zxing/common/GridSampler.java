package com.google.zxing.common;

import com.google.zxing.NotFoundException;

public abstract class GridSampler {
  private static GridSampler gridSampler = new DefaultGridSampler();
  
  protected static void checkAndNudgePoints(BitMatrix paramBitMatrix, float[] paramArrayOffloat) throws NotFoundException {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getWidth : ()I
    //   4: istore #4
    //   6: aload_0
    //   7: invokevirtual getHeight : ()I
    //   10: istore #5
    //   12: aload_1
    //   13: arraylength
    //   14: istore #6
    //   16: iconst_1
    //   17: istore_2
    //   18: iconst_0
    //   19: istore_3
    //   20: iload_3
    //   21: iload #6
    //   23: iconst_1
    //   24: isub
    //   25: if_icmpge -> 151
    //   28: iload_2
    //   29: ifeq -> 151
    //   32: aload_1
    //   33: iload_3
    //   34: faload
    //   35: f2i
    //   36: istore_2
    //   37: iload_3
    //   38: iconst_1
    //   39: iadd
    //   40: istore #8
    //   42: aload_1
    //   43: iload #8
    //   45: faload
    //   46: f2i
    //   47: istore #7
    //   49: iload_2
    //   50: iconst_m1
    //   51: if_icmplt -> 147
    //   54: iload_2
    //   55: iload #4
    //   57: if_icmpgt -> 147
    //   60: iload #7
    //   62: iconst_m1
    //   63: if_icmplt -> 147
    //   66: iload #7
    //   68: iload #5
    //   70: if_icmpgt -> 147
    //   73: iload_2
    //   74: iconst_m1
    //   75: if_icmpne -> 87
    //   78: aload_1
    //   79: iload_3
    //   80: fconst_0
    //   81: fastore
    //   82: iconst_1
    //   83: istore_2
    //   84: goto -> 106
    //   87: iload_2
    //   88: iload #4
    //   90: if_icmpne -> 104
    //   93: aload_1
    //   94: iload_3
    //   95: iload #4
    //   97: iconst_1
    //   98: isub
    //   99: i2f
    //   100: fastore
    //   101: goto -> 82
    //   104: iconst_0
    //   105: istore_2
    //   106: iload #7
    //   108: iconst_m1
    //   109: if_icmpne -> 122
    //   112: aload_1
    //   113: iload #8
    //   115: fconst_0
    //   116: fastore
    //   117: iconst_1
    //   118: istore_2
    //   119: goto -> 141
    //   122: iload #7
    //   124: iload #5
    //   126: if_icmpne -> 141
    //   129: aload_1
    //   130: iload #8
    //   132: iload #5
    //   134: iconst_1
    //   135: isub
    //   136: i2f
    //   137: fastore
    //   138: goto -> 117
    //   141: iinc #3, 2
    //   144: goto -> 20
    //   147: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   150: athrow
    //   151: aload_1
    //   152: arraylength
    //   153: iconst_2
    //   154: isub
    //   155: istore_3
    //   156: iconst_1
    //   157: istore_2
    //   158: iload_3
    //   159: iflt -> 285
    //   162: iload_2
    //   163: ifeq -> 285
    //   166: aload_1
    //   167: iload_3
    //   168: faload
    //   169: f2i
    //   170: istore_2
    //   171: iload_3
    //   172: iconst_1
    //   173: iadd
    //   174: istore #7
    //   176: aload_1
    //   177: iload #7
    //   179: faload
    //   180: f2i
    //   181: istore #6
    //   183: iload_2
    //   184: iconst_m1
    //   185: if_icmplt -> 281
    //   188: iload_2
    //   189: iload #4
    //   191: if_icmpgt -> 281
    //   194: iload #6
    //   196: iconst_m1
    //   197: if_icmplt -> 281
    //   200: iload #6
    //   202: iload #5
    //   204: if_icmpgt -> 281
    //   207: iload_2
    //   208: iconst_m1
    //   209: if_icmpne -> 221
    //   212: aload_1
    //   213: iload_3
    //   214: fconst_0
    //   215: fastore
    //   216: iconst_1
    //   217: istore_2
    //   218: goto -> 240
    //   221: iload_2
    //   222: iload #4
    //   224: if_icmpne -> 238
    //   227: aload_1
    //   228: iload_3
    //   229: iload #4
    //   231: iconst_1
    //   232: isub
    //   233: i2f
    //   234: fastore
    //   235: goto -> 216
    //   238: iconst_0
    //   239: istore_2
    //   240: iload #6
    //   242: iconst_m1
    //   243: if_icmpne -> 256
    //   246: aload_1
    //   247: iload #7
    //   249: fconst_0
    //   250: fastore
    //   251: iconst_1
    //   252: istore_2
    //   253: goto -> 275
    //   256: iload #6
    //   258: iload #5
    //   260: if_icmpne -> 275
    //   263: aload_1
    //   264: iload #7
    //   266: iload #5
    //   268: iconst_1
    //   269: isub
    //   270: i2f
    //   271: fastore
    //   272: goto -> 251
    //   275: iinc #3, -2
    //   278: goto -> 158
    //   281: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   284: athrow
    //   285: return
  }
  
  public static GridSampler getInstance() {
    return gridSampler;
  }
  
  public static void setGridSampler(GridSampler paramGridSampler) {
    gridSampler = paramGridSampler;
  }
  
  public abstract BitMatrix sampleGrid(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8, float paramFloat9, float paramFloat10, float paramFloat11, float paramFloat12, float paramFloat13, float paramFloat14, float paramFloat15, float paramFloat16) throws NotFoundException;
  
  public abstract BitMatrix sampleGrid(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, PerspectiveTransform paramPerspectiveTransform) throws NotFoundException;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\GridSampler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */