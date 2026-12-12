package com.bumptech.glide.gifdecoder;

import android.graphics.Bitmap;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.Arrays;

public class StandardGifDecoder implements GifDecoder {
  private static final int BYTES_PER_INTEGER = 4;
  
  private static final int COLOR_TRANSPARENT_BLACK = 0;
  
  private static final int INITIAL_FRAME_POINTER = -1;
  
  private static final int MASK_INT_LOWEST_BYTE = 255;
  
  private static final int MAX_STACK_SIZE = 4096;
  
  private static final int NULL_CODE = -1;
  
  private static final String TAG = "StandardGifDecoder";
  
  private int[] act;
  
  private Bitmap.Config bitmapConfig = Bitmap.Config.ARGB_8888;
  
  private final GifDecoder.BitmapProvider bitmapProvider;
  
  private byte[] block;
  
  private int downsampledHeight;
  
  private int downsampledWidth;
  
  private int framePointer;
  
  private GifHeader header;
  
  private Boolean isFirstFrameTransparent;
  
  private byte[] mainPixels;
  
  private int[] mainScratch;
  
  private GifHeaderParser parser;
  
  private final int[] pct = new int[256];
  
  private byte[] pixelStack;
  
  private short[] prefix;
  
  private Bitmap previousImage;
  
  private ByteBuffer rawData;
  
  private int sampleSize;
  
  private boolean savePrevious;
  
  private int status;
  
  private byte[] suffix;
  
  public StandardGifDecoder(GifDecoder.BitmapProvider paramBitmapProvider) {
    this.bitmapProvider = paramBitmapProvider;
    this.header = new GifHeader();
  }
  
  public StandardGifDecoder(GifDecoder.BitmapProvider paramBitmapProvider, GifHeader paramGifHeader, ByteBuffer paramByteBuffer) {
    this(paramBitmapProvider, paramGifHeader, paramByteBuffer, 1);
  }
  
  public StandardGifDecoder(GifDecoder.BitmapProvider paramBitmapProvider, GifHeader paramGifHeader, ByteBuffer paramByteBuffer, int paramInt) {
    this(paramBitmapProvider);
    setData(paramGifHeader, paramByteBuffer, paramInt);
  }
  
  private int averageColorsNear(int paramInt1, int paramInt2, int paramInt3) {
    int i;
    int m;
    int k;
    int i2;
    int i1;
    int i4;
    int i7 = paramInt1;
    int i6 = 0;
    int i5 = 0;
    int i3 = i5;
    int n = i3;
    int j = n;
    while (i7 < this.sampleSize + paramInt1) {
      byte[] arrayOfByte = this.mainPixels;
      if (i7 < arrayOfByte.length && i7 < paramInt2) {
        int i10;
        int i11 = arrayOfByte[i7];
        int i16 = this.act[i11 & 0xFF];
        int i15 = i6;
        int i14 = i5;
        int i13 = i3;
        int i12 = n;
        i11 = j;
        if (i16 != 0) {
          i15 = i6 + (i16 >> 24 & 0xFF);
          i14 = i5 + (i16 >> 16 & 0xFF);
          i13 = i3 + (i16 >> 8 & 0xFF);
          i12 = n + (i16 & 0xFF);
          i10 = j + 1;
        } 
        i7++;
        i6 = i15;
        i5 = i14;
        i2 = i13;
        m = i12;
        i = i10;
      } 
    } 
    int i9 = paramInt1 + paramInt3;
    paramInt1 = i9;
    int i8 = i6;
    while (paramInt1 < this.sampleSize + i9) {
      byte[] arrayOfByte = this.mainPixels;
      if (paramInt1 < arrayOfByte.length && paramInt1 < paramInt2) {
        int i10;
        int i12;
        int i14;
        paramInt3 = arrayOfByte[paramInt1];
        int i17 = this.act[paramInt3 & 0xFF];
        int i16 = i8;
        int i15 = i5;
        int i13 = i2;
        int i11 = m;
        paramInt3 = i;
        if (i17 != 0) {
          i16 = i8 + (i17 >> 24 & 0xFF);
          i14 = i5 + (i17 >> 16 & 0xFF);
          i12 = i2 + (i17 >> 8 & 0xFF);
          i10 = m + (i17 & 0xFF);
          paramInt3 = i + 1;
        } 
        paramInt1++;
        i8 = i16;
        i4 = i14;
        i1 = i12;
        k = i10;
        i = paramInt3;
      } 
    } 
    return (i == 0) ? 0 : (i8 / i << 24 | i4 / i << 16 | i1 / i << 8 | k / i);
  }
  
  private void copyCopyIntoScratchRobust(GifFrame paramGifFrame) {
    boolean bool;
    int[] arrayOfInt2 = this.mainScratch;
    int n = paramGifFrame.ih / this.sampleSize;
    int i = paramGifFrame.iy / this.sampleSize;
    int m = paramGifFrame.iw / this.sampleSize;
    int j = paramGifFrame.ix;
    int i1 = this.sampleSize;
    int i2 = j / i1;
    j = this.framePointer;
    Boolean bool2 = Boolean.valueOf(true);
    if (j == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    int i3 = this.downsampledWidth;
    int i4 = this.downsampledHeight;
    byte[] arrayOfByte = this.mainPixels;
    int[] arrayOfInt1 = this.act;
    Boolean bool1 = this.isFirstFrameTransparent;
    byte b1 = 8;
    int k = 1;
    byte b2 = 0;
    j = 0;
    while (true) {
      int i5;
      int i6;
      Boolean bool3;
      if (b2 < n) {
        int i7;
        if (paramGifFrame.interlace) {
          if (j >= n)
            if (++k != 2) {
              if (k != 3) {
                if (k == 4) {
                  j = 1;
                  b1 = 2;
                } 
              } else {
                b1 = 4;
                j = 2;
              } 
            } else {
              j = 4;
            }  
          i5 = j + b1;
          i7 = j;
          i6 = k;
        } else {
          i7 = b2;
          i6 = k;
          i5 = j;
        } 
        k = i7 + i;
        if (i1 == 1) {
          j = 1;
        } else {
          j = 0;
        } 
        if (k < i4) {
          i7 = k * i3;
          int i8 = i7 + i2;
          k = i8 + m;
          int i9 = i7 + i3;
          i7 = k;
          if (i9 < k)
            i7 = i9; 
          i9 = b2 * i1 * paramGifFrame.iw;
          if (j != 0) {
            k = i8;
            while (true) {
              j = i;
              bool3 = bool1;
              if (k < i7) {
                j = arrayOfInt1[arrayOfByte[i9] & 0xFF];
                if (j != 0) {
                  arrayOfInt2[k] = j;
                  bool3 = bool1;
                } else {
                  bool3 = bool1;
                  if (bool) {
                    bool3 = bool1;
                    if (bool1 == null)
                      bool3 = bool2; 
                  } 
                } 
                i9 += i1;
                k++;
                bool1 = bool3;
                continue;
              } 
              break;
            } 
          } else {
            int i10 = i;
            k = i8;
            i = i9;
            j = m;
            m = k;
            while (true) {
              int i11 = i;
              k = i10;
              bool3 = bool1;
              i = j;
              if (m < i7) {
                i = averageColorsNear(i11, (i7 - i8) * i1 + i9, paramGifFrame.iw);
                if (i != 0) {
                  arrayOfInt2[m] = i;
                  bool3 = bool1;
                } else {
                  bool3 = bool1;
                  if (bool) {
                    bool3 = bool1;
                    if (bool1 == null)
                      bool3 = bool2; 
                  } 
                } 
                i = i11 + i1;
                m++;
                bool1 = bool3;
                continue;
              } 
              break;
            } 
            bool1 = bool3;
            b2++;
            m = i;
            j = i5;
            i = k;
            k = i6;
          } 
        } else {
          bool3 = bool1;
          j = i;
        } 
        i = m;
        k = j;
      } else {
        break;
      } 
      bool1 = bool3;
      b2++;
      m = i;
      j = i5;
      i = k;
      k = i6;
    } 
    if (this.isFirstFrameTransparent == null) {
      boolean bool3;
      if (bool1 == null) {
        bool3 = false;
      } else {
        bool3 = bool1.booleanValue();
      } 
      this.isFirstFrameTransparent = Boolean.valueOf(bool3);
    } 
  }
  
  private void copyIntoScratchFast(GifFrame paramGifFrame) {
    boolean bool1;
    boolean bool2;
    int[] arrayOfInt1 = this.mainScratch;
    int i = paramGifFrame.ih;
    int n = paramGifFrame.iy;
    int m = paramGifFrame.iw;
    int k = paramGifFrame.ix;
    if (this.framePointer == 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    int i1 = this.downsampledWidth;
    byte[] arrayOfByte = this.mainPixels;
    int[] arrayOfInt2 = this.act;
    byte b = 0;
    int j = -1;
    while (b < i) {
      int i2 = (b + n) * i1;
      int i3 = i2 + k;
      int i4 = i3 + m;
      int i5 = i2 + i1;
      i2 = i4;
      if (i5 < i4)
        i2 = i5; 
      i4 = paramGifFrame.iw * b;
      while (i3 < i2) {
        byte b1 = arrayOfByte[i4];
        int i6 = b1 & 0xFF;
        i5 = j;
        if (i6 != j) {
          i5 = arrayOfInt2[i6];
          if (i5 != 0) {
            arrayOfInt1[i3] = i5;
            i5 = j;
          } else {
            i5 = b1;
          } 
        } 
        i4++;
        i3++;
        j = i5;
      } 
      b++;
    } 
    Boolean bool = this.isFirstFrameTransparent;
    if ((bool != null && bool.booleanValue()) || (this.isFirstFrameTransparent == null && bool1 && j != -1)) {
      bool2 = true;
    } else {
      bool2 = false;
    } 
    this.isFirstFrameTransparent = Boolean.valueOf(bool2);
  }
  
  private void decodeBitmapData(GifFrame paramGifFrame) {
    int i9;
    if (paramGifFrame != null)
      this.rawData.position(paramGifFrame.bufferFrameStart); 
    if (paramGifFrame == null) {
      i9 = this.header.width * this.header.height;
    } else {
      int i14 = paramGifFrame.iw;
      i9 = paramGifFrame.ih * i14;
    } 
    byte[] arrayOfByte1 = this.mainPixels;
    if (arrayOfByte1 == null || arrayOfByte1.length < i9)
      this.mainPixels = this.bitmapProvider.obtainByteArray(i9); 
    byte[] arrayOfByte2 = this.mainPixels;
    if (this.prefix == null)
      this.prefix = new short[4096]; 
    short[] arrayOfShort = this.prefix;
    if (this.suffix == null)
      this.suffix = new byte[4096]; 
    byte[] arrayOfByte3 = this.suffix;
    if (this.pixelStack == null)
      this.pixelStack = new byte[4097]; 
    arrayOfByte1 = this.pixelStack;
    int i = readByte();
    int i13 = 1 << i;
    int i12 = i13 + 2;
    int i2 = i + 1;
    int i10 = (1 << i2) - 1;
    int i11 = 0;
    for (i = 0; i < i13; i++) {
      arrayOfShort[i] = 0;
      arrayOfByte3[i] = (byte)i;
    } 
    byte[] arrayOfByte4 = this.block;
    int k = i2;
    int j = i12;
    int i5 = i10;
    int i4 = 0;
    int i7 = 0;
    int i1 = i7;
    int i8 = i1;
    int n = i8;
    i = n;
    int i6 = i;
    int m = -1;
    int i3 = n;
    n = i12;
    label75: while (i11 < i9) {
      i12 = i4;
      if (!i4) {
        i12 = readBlock();
        if (i12 <= 0) {
          this.status = 3;
          break;
        } 
        i7 = 0;
      } 
      i8 += (arrayOfByte4[i7] & 0xFF) << i1;
      int i14 = i7 + 1;
      int i15 = i12 - 1;
      i12 = i1 + 8;
      i1 = j;
      i7 = m;
      i4 = i11;
      j = n;
      m = i1;
      n = i;
      i1 = i12;
      i = i7;
      while (i1 >= k) {
        int i16;
        i7 = i8 & i5;
        i8 >>= k;
        i1 -= k;
        if (i7 == i13) {
          i5 = i10;
          k = i2;
          i7 = j;
          i = -1;
          m = j;
          j = i7;
          continue;
        } 
        if (i7 == i13 + 1) {
          i12 = n;
          n = j;
          i11 = i4;
          i4 = i15;
          i7 = i14;
          j = m;
          m = i;
          i = i12;
          continue label75;
        } 
        if (i == -1) {
          arrayOfByte2[i3] = arrayOfByte3[i7];
          i3++;
          i4++;
          i = i7;
          n = i;
          continue;
        } 
        if (i7 >= m) {
          arrayOfByte1[i6] = (byte)n;
          n = i6 + 1;
          i6 = i;
        } else {
          i11 = i7;
          n = i6;
          i6 = i11;
        } 
        while (i6 >= i13) {
          arrayOfByte1[n] = arrayOfByte3[i6];
          n++;
          i6 = arrayOfShort[i6];
        } 
        int i17 = arrayOfByte3[i6] & 0xFF;
        byte b = (byte)i17;
        arrayOfByte2[i3] = b;
        i6 = n;
        while (true) {
          i3++;
          i4++;
          if (i6 > 0) {
            arrayOfByte2[i3] = arrayOfByte1[--i6];
            continue;
          } 
          i16 = m;
          i12 = k;
          i11 = i5;
          if (m < 4096) {
            arrayOfShort[m] = (short)i;
            arrayOfByte3[m] = b;
            i = m + 1;
            i16 = i;
            i12 = k;
            i11 = i5;
            if ((i & i5) == 0) {
              i16 = i;
              i12 = k;
              i11 = i5;
              if (i < 4096) {
                i12 = k + 1;
                i11 = i5 + i;
                i16 = i;
              } 
            } 
          } 
          break;
        } 
        i = i7;
        n = i17;
        m = i16;
        k = i12;
        i5 = i11;
      } 
      i12 = n;
      n = j;
      i11 = i4;
      i4 = i15;
      i7 = i14;
      j = m;
      m = i;
      i = i12;
    } 
    Arrays.fill(arrayOfByte2, i3, i9, (byte)0);
  }
  
  private GifHeaderParser getHeaderParser() {
    if (this.parser == null)
      this.parser = new GifHeaderParser(); 
    return this.parser;
  }
  
  private Bitmap getNextBitmap() {
    Boolean bool = this.isFirstFrameTransparent;
    if (bool == null || bool.booleanValue()) {
      Bitmap.Config config1 = Bitmap.Config.ARGB_8888;
      Bitmap bitmap1 = this.bitmapProvider.obtain(this.downsampledWidth, this.downsampledHeight, config1);
      bitmap1.setHasAlpha(true);
      return bitmap1;
    } 
    Bitmap.Config config = this.bitmapConfig;
    Bitmap bitmap = this.bitmapProvider.obtain(this.downsampledWidth, this.downsampledHeight, config);
    bitmap.setHasAlpha(true);
    return bitmap;
  }
  
  private int readBlock() {
    int i = readByte();
    if (i <= 0)
      return i; 
    ByteBuffer byteBuffer = this.rawData;
    byteBuffer.get(this.block, 0, Math.min(i, byteBuffer.remaining()));
    return i;
  }
  
  private int readByte() {
    return this.rawData.get() & 0xFF;
  }
  
  private Bitmap setPixels(GifFrame paramGifFrame1, GifFrame paramGifFrame2) {
    int[] arrayOfInt = this.mainScratch;
    int i = 0;
    if (paramGifFrame2 == null) {
      Bitmap bitmap1 = this.previousImage;
      if (bitmap1 != null)
        this.bitmapProvider.release(bitmap1); 
      this.previousImage = null;
      Arrays.fill(arrayOfInt, 0);
    } 
    if (paramGifFrame2 != null && paramGifFrame2.dispose == 3 && this.previousImage == null)
      Arrays.fill(arrayOfInt, 0); 
    if (paramGifFrame2 != null && paramGifFrame2.dispose > 0)
      if (paramGifFrame2.dispose == 2) {
        int j = i;
        if (!paramGifFrame1.transparency) {
          j = this.header.bgColor;
          if (paramGifFrame1.lct != null && this.header.bgIndex == paramGifFrame1.transIndex)
            j = i; 
        } 
        int i1 = paramGifFrame2.ih / this.sampleSize;
        int k = paramGifFrame2.iy / this.sampleSize;
        int i2 = paramGifFrame2.iw / this.sampleSize;
        i = paramGifFrame2.ix / this.sampleSize;
        int n = this.downsampledWidth;
        int m = k * n + i;
        for (i = m; i < i1 * n + m; i += this.downsampledWidth) {
          for (k = i; k < i + i2; k++)
            arrayOfInt[k] = j; 
        } 
      } else if (paramGifFrame2.dispose == 3) {
        Bitmap bitmap1 = this.previousImage;
        if (bitmap1 != null) {
          i = this.downsampledWidth;
          bitmap1.getPixels(arrayOfInt, 0, i, 0, 0, i, this.downsampledHeight);
        } 
      }  
    decodeBitmapData(paramGifFrame1);
    if (paramGifFrame1.interlace || this.sampleSize != 1) {
      copyCopyIntoScratchRobust(paramGifFrame1);
    } else {
      copyIntoScratchFast(paramGifFrame1);
    } 
    if (this.savePrevious && (paramGifFrame1.dispose == 0 || paramGifFrame1.dispose == 1)) {
      if (this.previousImage == null)
        this.previousImage = getNextBitmap(); 
      Bitmap bitmap1 = this.previousImage;
      i = this.downsampledWidth;
      bitmap1.setPixels(arrayOfInt, 0, i, 0, 0, i, this.downsampledHeight);
    } 
    Bitmap bitmap = getNextBitmap();
    i = this.downsampledWidth;
    bitmap.setPixels(arrayOfInt, 0, i, 0, 0, i, this.downsampledHeight);
    return bitmap;
  }
  
  public void advance() {
    this.framePointer = (this.framePointer + 1) % this.header.frameCount;
  }
  
  public void clear() {
    this.header = null;
    byte[] arrayOfByte2 = this.mainPixels;
    if (arrayOfByte2 != null)
      this.bitmapProvider.release(arrayOfByte2); 
    int[] arrayOfInt = this.mainScratch;
    if (arrayOfInt != null)
      this.bitmapProvider.release(arrayOfInt); 
    Bitmap bitmap = this.previousImage;
    if (bitmap != null)
      this.bitmapProvider.release(bitmap); 
    this.previousImage = null;
    this.rawData = null;
    this.isFirstFrameTransparent = null;
    byte[] arrayOfByte1 = this.block;
    if (arrayOfByte1 != null)
      this.bitmapProvider.release(arrayOfByte1); 
  }
  
  public int getByteSize() {
    return this.rawData.limit() + this.mainPixels.length + this.mainScratch.length * 4;
  }
  
  public int getCurrentFrameIndex() {
    return this.framePointer;
  }
  
  public ByteBuffer getData() {
    return this.rawData;
  }
  
  public int getDelay(int paramInt) {
    if (paramInt >= 0 && paramInt < this.header.frameCount) {
      paramInt = ((GifFrame)this.header.frames.get(paramInt)).delay;
    } else {
      paramInt = -1;
    } 
    return paramInt;
  }
  
  public int getFrameCount() {
    return this.header.frameCount;
  }
  
  public int getHeight() {
    return this.header.height;
  }
  
  @Deprecated
  public int getLoopCount() {
    return (this.header.loopCount == -1) ? 1 : this.header.loopCount;
  }
  
  public int getNetscapeLoopCount() {
    return this.header.loopCount;
  }
  
  public int getNextDelay() {
    if (this.header.frameCount > 0) {
      int i = this.framePointer;
      if (i >= 0)
        return getDelay(i); 
    } 
    return 0;
  }
  
  public Bitmap getNextFrame() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield header : Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   6: getfield frameCount : I
    //   9: ifle -> 19
    //   12: aload_0
    //   13: getfield framePointer : I
    //   16: ifge -> 79
    //   19: getstatic com/bumptech/glide/gifdecoder/StandardGifDecoder.TAG : Ljava/lang/String;
    //   22: astore_3
    //   23: aload_3
    //   24: iconst_3
    //   25: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   28: ifeq -> 74
    //   31: new java/lang/StringBuilder
    //   34: astore_2
    //   35: aload_2
    //   36: ldc_w 'Unable to decode frame, frameCount='
    //   39: invokespecial <init> : (Ljava/lang/String;)V
    //   42: aload_3
    //   43: aload_2
    //   44: aload_0
    //   45: getfield header : Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   48: getfield frameCount : I
    //   51: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   54: ldc_w ', framePointer='
    //   57: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   60: aload_0
    //   61: getfield framePointer : I
    //   64: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   67: invokevirtual toString : ()Ljava/lang/String;
    //   70: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   73: pop
    //   74: aload_0
    //   75: iconst_1
    //   76: putfield status : I
    //   79: aload_0
    //   80: getfield status : I
    //   83: istore_1
    //   84: iload_1
    //   85: iconst_1
    //   86: if_icmpeq -> 340
    //   89: iload_1
    //   90: iconst_2
    //   91: if_icmpne -> 97
    //   94: goto -> 340
    //   97: aload_0
    //   98: iconst_0
    //   99: putfield status : I
    //   102: aload_0
    //   103: getfield block : [B
    //   106: ifnonnull -> 125
    //   109: aload_0
    //   110: aload_0
    //   111: getfield bitmapProvider : Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    //   114: sipush #255
    //   117: invokeinterface obtainByteArray : (I)[B
    //   122: putfield block : [B
    //   125: aload_0
    //   126: getfield header : Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   129: getfield frames : Ljava/util/List;
    //   132: aload_0
    //   133: getfield framePointer : I
    //   136: invokeinterface get : (I)Ljava/lang/Object;
    //   141: checkcast com/bumptech/glide/gifdecoder/GifFrame
    //   144: astore #4
    //   146: aload_0
    //   147: getfield framePointer : I
    //   150: iconst_1
    //   151: isub
    //   152: istore_1
    //   153: iload_1
    //   154: iflt -> 177
    //   157: aload_0
    //   158: getfield header : Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   161: getfield frames : Ljava/util/List;
    //   164: iload_1
    //   165: invokeinterface get : (I)Ljava/lang/Object;
    //   170: checkcast com/bumptech/glide/gifdecoder/GifFrame
    //   173: astore_2
    //   174: goto -> 179
    //   177: aconst_null
    //   178: astore_2
    //   179: aload #4
    //   181: getfield lct : [I
    //   184: ifnull -> 196
    //   187: aload #4
    //   189: getfield lct : [I
    //   192: astore_3
    //   193: goto -> 204
    //   196: aload_0
    //   197: getfield header : Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   200: getfield gct : [I
    //   203: astore_3
    //   204: aload_0
    //   205: aload_3
    //   206: putfield act : [I
    //   209: aload_3
    //   210: ifnonnull -> 261
    //   213: getstatic com/bumptech/glide/gifdecoder/StandardGifDecoder.TAG : Ljava/lang/String;
    //   216: astore_3
    //   217: aload_3
    //   218: iconst_3
    //   219: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   222: ifeq -> 252
    //   225: new java/lang/StringBuilder
    //   228: astore_2
    //   229: aload_2
    //   230: ldc_w 'No valid color table found for frame #'
    //   233: invokespecial <init> : (Ljava/lang/String;)V
    //   236: aload_3
    //   237: aload_2
    //   238: aload_0
    //   239: getfield framePointer : I
    //   242: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   245: invokevirtual toString : ()Ljava/lang/String;
    //   248: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   251: pop
    //   252: aload_0
    //   253: iconst_1
    //   254: putfield status : I
    //   257: aload_0
    //   258: monitorexit
    //   259: aconst_null
    //   260: areturn
    //   261: aload #4
    //   263: getfield transparency : Z
    //   266: ifeq -> 328
    //   269: aload_0
    //   270: getfield act : [I
    //   273: astore_3
    //   274: aload_3
    //   275: iconst_0
    //   276: aload_0
    //   277: getfield pct : [I
    //   280: iconst_0
    //   281: aload_3
    //   282: arraylength
    //   283: invokestatic arraycopy : (Ljava/lang/Object;ILjava/lang/Object;II)V
    //   286: aload_0
    //   287: getfield pct : [I
    //   290: astore_3
    //   291: aload_0
    //   292: aload_3
    //   293: putfield act : [I
    //   296: aload_3
    //   297: aload #4
    //   299: getfield transIndex : I
    //   302: iconst_0
    //   303: iastore
    //   304: aload #4
    //   306: getfield dispose : I
    //   309: iconst_2
    //   310: if_icmpne -> 328
    //   313: aload_0
    //   314: getfield framePointer : I
    //   317: ifne -> 328
    //   320: aload_0
    //   321: iconst_1
    //   322: invokestatic valueOf : (Z)Ljava/lang/Boolean;
    //   325: putfield isFirstFrameTransparent : Ljava/lang/Boolean;
    //   328: aload_0
    //   329: aload #4
    //   331: aload_2
    //   332: invokespecial setPixels : (Lcom/bumptech/glide/gifdecoder/GifFrame;Lcom/bumptech/glide/gifdecoder/GifFrame;)Landroid/graphics/Bitmap;
    //   335: astore_2
    //   336: aload_0
    //   337: monitorexit
    //   338: aload_2
    //   339: areturn
    //   340: getstatic com/bumptech/glide/gifdecoder/StandardGifDecoder.TAG : Ljava/lang/String;
    //   343: astore_2
    //   344: aload_2
    //   345: iconst_3
    //   346: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   349: ifeq -> 379
    //   352: new java/lang/StringBuilder
    //   355: astore_3
    //   356: aload_3
    //   357: ldc_w 'Unable to decode frame, status='
    //   360: invokespecial <init> : (Ljava/lang/String;)V
    //   363: aload_2
    //   364: aload_3
    //   365: aload_0
    //   366: getfield status : I
    //   369: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   372: invokevirtual toString : ()Ljava/lang/String;
    //   375: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   378: pop
    //   379: aload_0
    //   380: monitorexit
    //   381: aconst_null
    //   382: areturn
    //   383: astore_2
    //   384: aload_0
    //   385: monitorexit
    //   386: aload_2
    //   387: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	383	finally
    //   19	74	383	finally
    //   74	79	383	finally
    //   79	84	383	finally
    //   97	125	383	finally
    //   125	153	383	finally
    //   157	174	383	finally
    //   179	193	383	finally
    //   196	204	383	finally
    //   204	209	383	finally
    //   213	252	383	finally
    //   252	257	383	finally
    //   261	328	383	finally
    //   328	336	383	finally
    //   340	379	383	finally
    //   384	386	383	finally
  }
  
  public int getStatus() {
    return this.status;
  }
  
  public int getTotalIterationCount() {
    return (this.header.loopCount == -1) ? 1 : ((this.header.loopCount == 0) ? 0 : (this.header.loopCount + 1));
  }
  
  public int getWidth() {
    return this.header.width;
  }
  
  public int read(InputStream paramInputStream, int paramInt) {
    // Byte code:
    //   0: aload_1
    //   1: ifnull -> 97
    //   4: iload_2
    //   5: ifle -> 17
    //   8: wide iinc #2 4096
    //   14: goto -> 21
    //   17: sipush #16384
    //   20: istore_2
    //   21: new java/io/ByteArrayOutputStream
    //   24: astore #4
    //   26: aload #4
    //   28: iload_2
    //   29: invokespecial <init> : (I)V
    //   32: sipush #16384
    //   35: newarray byte
    //   37: astore_3
    //   38: aload_1
    //   39: aload_3
    //   40: iconst_0
    //   41: sipush #16384
    //   44: invokevirtual read : ([BII)I
    //   47: istore_2
    //   48: iload_2
    //   49: iconst_m1
    //   50: if_icmpeq -> 64
    //   53: aload #4
    //   55: aload_3
    //   56: iconst_0
    //   57: iload_2
    //   58: invokevirtual write : ([BII)V
    //   61: goto -> 38
    //   64: aload #4
    //   66: invokevirtual flush : ()V
    //   69: aload_0
    //   70: aload #4
    //   72: invokevirtual toByteArray : ()[B
    //   75: invokevirtual read : ([B)I
    //   78: pop
    //   79: goto -> 102
    //   82: astore_3
    //   83: getstatic com/bumptech/glide/gifdecoder/StandardGifDecoder.TAG : Ljava/lang/String;
    //   86: ldc_w 'Error reading data from stream'
    //   89: aload_3
    //   90: invokestatic w : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   93: pop
    //   94: goto -> 102
    //   97: aload_0
    //   98: iconst_2
    //   99: putfield status : I
    //   102: aload_1
    //   103: ifnull -> 125
    //   106: aload_1
    //   107: invokevirtual close : ()V
    //   110: goto -> 125
    //   113: astore_1
    //   114: getstatic com/bumptech/glide/gifdecoder/StandardGifDecoder.TAG : Ljava/lang/String;
    //   117: ldc_w 'Error closing stream'
    //   120: aload_1
    //   121: invokestatic w : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   124: pop
    //   125: aload_0
    //   126: getfield status : I
    //   129: ireturn
    // Exception table:
    //   from	to	target	type
    //   21	38	82	java/io/IOException
    //   38	48	82	java/io/IOException
    //   53	61	82	java/io/IOException
    //   64	79	82	java/io/IOException
    //   106	110	113	java/io/IOException
  }
  
  public int read(byte[] paramArrayOfbyte) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: invokespecial getHeaderParser : ()Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    //   6: aload_1
    //   7: invokevirtual setData : ([B)Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    //   10: invokevirtual parseHeader : ()Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   13: astore_3
    //   14: aload_0
    //   15: aload_3
    //   16: putfield header : Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   19: aload_1
    //   20: ifnull -> 29
    //   23: aload_0
    //   24: aload_3
    //   25: aload_1
    //   26: invokevirtual setData : (Lcom/bumptech/glide/gifdecoder/GifHeader;[B)V
    //   29: aload_0
    //   30: getfield status : I
    //   33: istore_2
    //   34: aload_0
    //   35: monitorexit
    //   36: iload_2
    //   37: ireturn
    //   38: astore_1
    //   39: aload_0
    //   40: monitorexit
    //   41: aload_1
    //   42: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	38	finally
    //   23	29	38	finally
    //   29	34	38	finally
    //   39	41	38	finally
  }
  
  public void resetFrameIndex() {
    this.framePointer = -1;
  }
  
  public void setData(GifHeader paramGifHeader, ByteBuffer paramByteBuffer) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: aload_2
    //   5: iconst_1
    //   6: invokevirtual setData : (Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;I)V
    //   9: aload_0
    //   10: monitorexit
    //   11: return
    //   12: astore_1
    //   13: aload_0
    //   14: monitorexit
    //   15: aload_1
    //   16: athrow
    // Exception table:
    //   from	to	target	type
    //   2	9	12	finally
    //   13	15	12	finally
  }
  
  public void setData(GifHeader paramGifHeader, ByteBuffer paramByteBuffer, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: iload_3
    //   3: ifle -> 174
    //   6: iload_3
    //   7: invokestatic highestOneBit : (I)I
    //   10: istore_3
    //   11: aload_0
    //   12: iconst_0
    //   13: putfield status : I
    //   16: aload_0
    //   17: aload_1
    //   18: putfield header : Lcom/bumptech/glide/gifdecoder/GifHeader;
    //   21: aload_0
    //   22: iconst_m1
    //   23: putfield framePointer : I
    //   26: aload_2
    //   27: invokevirtual asReadOnlyBuffer : ()Ljava/nio/ByteBuffer;
    //   30: astore_2
    //   31: aload_0
    //   32: aload_2
    //   33: putfield rawData : Ljava/nio/ByteBuffer;
    //   36: aload_2
    //   37: iconst_0
    //   38: invokevirtual position : (I)Ljava/nio/Buffer;
    //   41: pop
    //   42: aload_0
    //   43: getfield rawData : Ljava/nio/ByteBuffer;
    //   46: getstatic java/nio/ByteOrder.LITTLE_ENDIAN : Ljava/nio/ByteOrder;
    //   49: invokevirtual order : (Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    //   52: pop
    //   53: aload_0
    //   54: iconst_0
    //   55: putfield savePrevious : Z
    //   58: aload_1
    //   59: getfield frames : Ljava/util/List;
    //   62: invokeinterface iterator : ()Ljava/util/Iterator;
    //   67: astore_2
    //   68: aload_2
    //   69: invokeinterface hasNext : ()Z
    //   74: ifeq -> 98
    //   77: aload_2
    //   78: invokeinterface next : ()Ljava/lang/Object;
    //   83: checkcast com/bumptech/glide/gifdecoder/GifFrame
    //   86: getfield dispose : I
    //   89: iconst_3
    //   90: if_icmpne -> 68
    //   93: aload_0
    //   94: iconst_1
    //   95: putfield savePrevious : Z
    //   98: aload_0
    //   99: iload_3
    //   100: putfield sampleSize : I
    //   103: aload_0
    //   104: aload_1
    //   105: getfield width : I
    //   108: iload_3
    //   109: idiv
    //   110: putfield downsampledWidth : I
    //   113: aload_0
    //   114: aload_1
    //   115: getfield height : I
    //   118: iload_3
    //   119: idiv
    //   120: putfield downsampledHeight : I
    //   123: aload_0
    //   124: aload_0
    //   125: getfield bitmapProvider : Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    //   128: aload_1
    //   129: getfield width : I
    //   132: aload_1
    //   133: getfield height : I
    //   136: imul
    //   137: invokeinterface obtainByteArray : (I)[B
    //   142: putfield mainPixels : [B
    //   145: aload_0
    //   146: aload_0
    //   147: getfield bitmapProvider : Lcom/bumptech/glide/gifdecoder/GifDecoder$BitmapProvider;
    //   150: aload_0
    //   151: getfield downsampledWidth : I
    //   154: aload_0
    //   155: getfield downsampledHeight : I
    //   158: imul
    //   159: invokeinterface obtainIntArray : (I)[I
    //   164: putfield mainScratch : [I
    //   167: aload_0
    //   168: monitorexit
    //   169: return
    //   170: astore_1
    //   171: goto -> 203
    //   174: new java/lang/IllegalArgumentException
    //   177: astore_1
    //   178: new java/lang/StringBuilder
    //   181: astore_2
    //   182: aload_2
    //   183: ldc_w 'Sample size must be >=0, not: '
    //   186: invokespecial <init> : (Ljava/lang/String;)V
    //   189: aload_1
    //   190: aload_2
    //   191: iload_3
    //   192: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   195: invokevirtual toString : ()Ljava/lang/String;
    //   198: invokespecial <init> : (Ljava/lang/String;)V
    //   201: aload_1
    //   202: athrow
    //   203: aload_0
    //   204: monitorexit
    //   205: aload_1
    //   206: athrow
    // Exception table:
    //   from	to	target	type
    //   6	68	170	finally
    //   68	98	170	finally
    //   98	167	170	finally
    //   174	203	170	finally
    //   203	205	170	finally
  }
  
  public void setData(GifHeader paramGifHeader, byte[] paramArrayOfbyte) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_1
    //   4: aload_2
    //   5: invokestatic wrap : ([B)Ljava/nio/ByteBuffer;
    //   8: invokevirtual setData : (Lcom/bumptech/glide/gifdecoder/GifHeader;Ljava/nio/ByteBuffer;)V
    //   11: aload_0
    //   12: monitorexit
    //   13: return
    //   14: astore_1
    //   15: aload_0
    //   16: monitorexit
    //   17: aload_1
    //   18: athrow
    // Exception table:
    //   from	to	target	type
    //   2	11	14	finally
    //   15	17	14	finally
  }
  
  public void setDefaultBitmapConfig(Bitmap.Config paramConfig) {
    if (paramConfig == Bitmap.Config.ARGB_8888 || paramConfig == Bitmap.Config.RGB_565) {
      this.bitmapConfig = paramConfig;
      return;
    } 
    throw new IllegalArgumentException("Unsupported format: " + paramConfig + ", must be one of " + Bitmap.Config.ARGB_8888 + " or " + Bitmap.Config.RGB_565);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\gifdecoder\StandardGifDecoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */