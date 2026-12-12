package com.bumptech.glide.load.resource.bitmap;

import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;

public class RecyclableBufferedInputStream extends FilterInputStream {
  private volatile byte[] buf;
  
  private final ArrayPool byteArrayPool;
  
  private int count;
  
  private int marklimit;
  
  private int markpos = -1;
  
  private int pos;
  
  public RecyclableBufferedInputStream(InputStream paramInputStream, ArrayPool paramArrayPool) {
    this(paramInputStream, paramArrayPool, 65536);
  }
  
  RecyclableBufferedInputStream(InputStream paramInputStream, ArrayPool paramArrayPool, int paramInt) {
    super(paramInputStream);
    this.byteArrayPool = paramArrayPool;
    this.buf = (byte[])paramArrayPool.get(paramInt, byte[].class);
  }
  
  private int fillbuf(InputStream paramInputStream, byte[] paramArrayOfbyte) throws IOException {
    int j = this.markpos;
    if (j != -1) {
      int m = this.pos;
      int k = this.marklimit;
      if (m - j < k) {
        byte[] arrayOfByte;
        if (j == 0 && k > paramArrayOfbyte.length && this.count == paramArrayOfbyte.length) {
          j = paramArrayOfbyte.length * 2;
          if (j <= k)
            k = j; 
          arrayOfByte = (byte[])this.byteArrayPool.get(k, byte[].class);
          System.arraycopy(paramArrayOfbyte, 0, arrayOfByte, 0, paramArrayOfbyte.length);
          this.buf = arrayOfByte;
          this.byteArrayPool.put(paramArrayOfbyte);
        } else {
          arrayOfByte = paramArrayOfbyte;
          if (j > 0) {
            System.arraycopy(paramArrayOfbyte, j, paramArrayOfbyte, 0, paramArrayOfbyte.length - j);
            arrayOfByte = paramArrayOfbyte;
          } 
        } 
        k = this.pos - this.markpos;
        this.pos = k;
        this.markpos = 0;
        this.count = 0;
        j = paramInputStream.read(arrayOfByte, k, arrayOfByte.length - k);
        k = this.pos;
        if (j > 0)
          k += j; 
        this.count = k;
        return j;
      } 
    } 
    int i = paramInputStream.read(paramArrayOfbyte);
    if (i > 0) {
      this.markpos = -1;
      this.pos = 0;
      this.count = i;
    } 
    return i;
  }
  
  private static IOException streamClosed() throws IOException {
    throw new IOException("BufferedInputStream is closed");
  }
  
  public int available() throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield in : Ljava/io/InputStream;
    //   6: astore #4
    //   8: aload_0
    //   9: getfield buf : [B
    //   12: ifnull -> 44
    //   15: aload #4
    //   17: ifnull -> 44
    //   20: aload_0
    //   21: getfield count : I
    //   24: istore_2
    //   25: aload_0
    //   26: getfield pos : I
    //   29: istore_3
    //   30: aload #4
    //   32: invokevirtual available : ()I
    //   35: istore_1
    //   36: aload_0
    //   37: monitorexit
    //   38: iload_2
    //   39: iload_3
    //   40: isub
    //   41: iload_1
    //   42: iadd
    //   43: ireturn
    //   44: invokestatic streamClosed : ()Ljava/io/IOException;
    //   47: athrow
    //   48: astore #4
    //   50: aload_0
    //   51: monitorexit
    //   52: aload #4
    //   54: athrow
    // Exception table:
    //   from	to	target	type
    //   2	15	48	finally
    //   20	36	48	finally
    //   44	48	48	finally
    //   50	52	48	finally
  }
  
  public void close() throws IOException {
    if (this.buf != null) {
      this.byteArrayPool.put(this.buf);
      this.buf = null;
    } 
    InputStream inputStream = this.in;
    this.in = null;
    if (inputStream != null)
      inputStream.close(); 
  }
  
  public void fixMarkLimit() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_0
    //   4: getfield buf : [B
    //   7: arraylength
    //   8: putfield marklimit : I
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
  
  public void mark(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: aload_0
    //   4: getfield marklimit : I
    //   7: iload_1
    //   8: invokestatic max : (II)I
    //   11: putfield marklimit : I
    //   14: aload_0
    //   15: aload_0
    //   16: getfield pos : I
    //   19: putfield markpos : I
    //   22: aload_0
    //   23: monitorexit
    //   24: return
    //   25: astore_2
    //   26: aload_0
    //   27: monitorexit
    //   28: aload_2
    //   29: athrow
    // Exception table:
    //   from	to	target	type
    //   2	22	25	finally
    //   26	28	25	finally
  }
  
  public boolean markSupported() {
    return true;
  }
  
  public int read() throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield buf : [B
    //   6: astore #4
    //   8: aload_0
    //   9: getfield in : Ljava/io/InputStream;
    //   12: astore_3
    //   13: aload #4
    //   15: ifnull -> 117
    //   18: aload_3
    //   19: ifnull -> 117
    //   22: aload_0
    //   23: getfield pos : I
    //   26: aload_0
    //   27: getfield count : I
    //   30: if_icmplt -> 50
    //   33: aload_0
    //   34: aload_3
    //   35: aload #4
    //   37: invokespecial fillbuf : (Ljava/io/InputStream;[B)I
    //   40: istore_1
    //   41: iload_1
    //   42: iconst_m1
    //   43: if_icmpne -> 50
    //   46: aload_0
    //   47: monitorexit
    //   48: iconst_m1
    //   49: ireturn
    //   50: aload #4
    //   52: astore_3
    //   53: aload #4
    //   55: aload_0
    //   56: getfield buf : [B
    //   59: if_acmpeq -> 78
    //   62: aload_0
    //   63: getfield buf : [B
    //   66: astore_3
    //   67: aload_3
    //   68: ifnull -> 74
    //   71: goto -> 78
    //   74: invokestatic streamClosed : ()Ljava/io/IOException;
    //   77: athrow
    //   78: aload_0
    //   79: getfield count : I
    //   82: istore_2
    //   83: aload_0
    //   84: getfield pos : I
    //   87: istore_1
    //   88: iload_2
    //   89: iload_1
    //   90: isub
    //   91: ifle -> 113
    //   94: aload_0
    //   95: iload_1
    //   96: iconst_1
    //   97: iadd
    //   98: putfield pos : I
    //   101: aload_3
    //   102: iload_1
    //   103: baload
    //   104: istore_1
    //   105: aload_0
    //   106: monitorexit
    //   107: iload_1
    //   108: sipush #255
    //   111: iand
    //   112: ireturn
    //   113: aload_0
    //   114: monitorexit
    //   115: iconst_m1
    //   116: ireturn
    //   117: invokestatic streamClosed : ()Ljava/io/IOException;
    //   120: athrow
    //   121: astore_3
    //   122: aload_0
    //   123: monitorexit
    //   124: aload_3
    //   125: athrow
    // Exception table:
    //   from	to	target	type
    //   2	13	121	finally
    //   22	41	121	finally
    //   53	67	121	finally
    //   74	78	121	finally
    //   78	88	121	finally
    //   94	101	121	finally
    //   117	121	121	finally
    //   122	124	121	finally
  }
  
  public int read(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield buf : [B
    //   6: astore #9
    //   8: aload #9
    //   10: ifnull -> 388
    //   13: iload_3
    //   14: ifne -> 21
    //   17: aload_0
    //   18: monitorexit
    //   19: iconst_0
    //   20: ireturn
    //   21: aload_0
    //   22: getfield in : Ljava/io/InputStream;
    //   25: astore #10
    //   27: aload #10
    //   29: ifnull -> 384
    //   32: aload_0
    //   33: getfield pos : I
    //   36: istore #5
    //   38: aload_0
    //   39: getfield count : I
    //   42: istore #4
    //   44: iload #5
    //   46: iload #4
    //   48: if_icmpge -> 139
    //   51: iload #4
    //   53: iload #5
    //   55: isub
    //   56: iload_3
    //   57: if_icmplt -> 66
    //   60: iload_3
    //   61: istore #4
    //   63: goto -> 73
    //   66: iload #4
    //   68: iload #5
    //   70: isub
    //   71: istore #4
    //   73: aload #9
    //   75: iload #5
    //   77: aload_1
    //   78: iload_2
    //   79: iload #4
    //   81: invokestatic arraycopy : (Ljava/lang/Object;ILjava/lang/Object;II)V
    //   84: aload_0
    //   85: aload_0
    //   86: getfield pos : I
    //   89: iload #4
    //   91: iadd
    //   92: putfield pos : I
    //   95: iload #4
    //   97: iload_3
    //   98: if_icmpeq -> 134
    //   101: aload #10
    //   103: invokevirtual available : ()I
    //   106: istore #5
    //   108: iload #5
    //   110: ifne -> 116
    //   113: goto -> 134
    //   116: iload_2
    //   117: iload #4
    //   119: iadd
    //   120: istore #5
    //   122: iload_3
    //   123: iload #4
    //   125: isub
    //   126: istore_2
    //   127: iload #5
    //   129: istore #4
    //   131: goto -> 148
    //   134: aload_0
    //   135: monitorexit
    //   136: iload #4
    //   138: ireturn
    //   139: iload_3
    //   140: istore #5
    //   142: iload_2
    //   143: istore #4
    //   145: iload #5
    //   147: istore_2
    //   148: aload_0
    //   149: getfield markpos : I
    //   152: istore #6
    //   154: iconst_m1
    //   155: istore #5
    //   157: iload #6
    //   159: iconst_m1
    //   160: if_icmpne -> 213
    //   163: iload_2
    //   164: aload #9
    //   166: arraylength
    //   167: if_icmplt -> 213
    //   170: aload #10
    //   172: aload_1
    //   173: iload #4
    //   175: iload_2
    //   176: invokevirtual read : ([BII)I
    //   179: istore #7
    //   181: aload #9
    //   183: astore #8
    //   185: iload #7
    //   187: istore #6
    //   189: iload #7
    //   191: iconst_m1
    //   192: if_icmpne -> 339
    //   195: iload_2
    //   196: iload_3
    //   197: if_icmpne -> 203
    //   200: goto -> 208
    //   203: iload_3
    //   204: iload_2
    //   205: isub
    //   206: istore #5
    //   208: aload_0
    //   209: monitorexit
    //   210: iload #5
    //   212: ireturn
    //   213: aload_0
    //   214: aload #10
    //   216: aload #9
    //   218: invokespecial fillbuf : (Ljava/io/InputStream;[B)I
    //   221: istore #6
    //   223: iload #6
    //   225: iconst_m1
    //   226: if_icmpne -> 247
    //   229: iload_2
    //   230: iload_3
    //   231: if_icmpne -> 237
    //   234: goto -> 242
    //   237: iload_3
    //   238: iload_2
    //   239: isub
    //   240: istore #5
    //   242: aload_0
    //   243: monitorexit
    //   244: iload #5
    //   246: ireturn
    //   247: aload #9
    //   249: astore #8
    //   251: aload #9
    //   253: aload_0
    //   254: getfield buf : [B
    //   257: if_acmpeq -> 278
    //   260: aload_0
    //   261: getfield buf : [B
    //   264: astore #8
    //   266: aload #8
    //   268: ifnull -> 274
    //   271: goto -> 278
    //   274: invokestatic streamClosed : ()Ljava/io/IOException;
    //   277: athrow
    //   278: aload_0
    //   279: getfield count : I
    //   282: istore #5
    //   284: aload_0
    //   285: getfield pos : I
    //   288: istore #6
    //   290: iload #5
    //   292: iload #6
    //   294: isub
    //   295: iload_2
    //   296: if_icmplt -> 305
    //   299: iload_2
    //   300: istore #5
    //   302: goto -> 312
    //   305: iload #5
    //   307: iload #6
    //   309: isub
    //   310: istore #5
    //   312: aload #8
    //   314: iload #6
    //   316: aload_1
    //   317: iload #4
    //   319: iload #5
    //   321: invokestatic arraycopy : (Ljava/lang/Object;ILjava/lang/Object;II)V
    //   324: aload_0
    //   325: aload_0
    //   326: getfield pos : I
    //   329: iload #5
    //   331: iadd
    //   332: putfield pos : I
    //   335: iload #5
    //   337: istore #6
    //   339: iload_2
    //   340: iload #6
    //   342: isub
    //   343: istore_2
    //   344: iload_2
    //   345: ifne -> 352
    //   348: aload_0
    //   349: monitorexit
    //   350: iload_3
    //   351: ireturn
    //   352: aload #10
    //   354: invokevirtual available : ()I
    //   357: istore #5
    //   359: iload #5
    //   361: ifne -> 370
    //   364: aload_0
    //   365: monitorexit
    //   366: iload_3
    //   367: iload_2
    //   368: isub
    //   369: ireturn
    //   370: iload #4
    //   372: iload #6
    //   374: iadd
    //   375: istore #4
    //   377: aload #8
    //   379: astore #9
    //   381: goto -> 148
    //   384: invokestatic streamClosed : ()Ljava/io/IOException;
    //   387: athrow
    //   388: invokestatic streamClosed : ()Ljava/io/IOException;
    //   391: athrow
    //   392: astore_1
    //   393: aload_0
    //   394: monitorexit
    //   395: aload_1
    //   396: athrow
    // Exception table:
    //   from	to	target	type
    //   2	8	392	finally
    //   21	27	392	finally
    //   32	44	392	finally
    //   73	95	392	finally
    //   101	108	392	finally
    //   148	154	392	finally
    //   163	181	392	finally
    //   213	223	392	finally
    //   251	266	392	finally
    //   274	278	392	finally
    //   278	290	392	finally
    //   312	335	392	finally
    //   352	359	392	finally
    //   384	388	392	finally
    //   388	392	392	finally
    //   393	395	392	finally
  }
  
  public void release() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield buf : [B
    //   6: ifnull -> 27
    //   9: aload_0
    //   10: getfield byteArrayPool : Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    //   13: aload_0
    //   14: getfield buf : [B
    //   17: invokeinterface put : (Ljava/lang/Object;)V
    //   22: aload_0
    //   23: aconst_null
    //   24: putfield buf : [B
    //   27: aload_0
    //   28: monitorexit
    //   29: return
    //   30: astore_1
    //   31: aload_0
    //   32: monitorexit
    //   33: aload_1
    //   34: athrow
    // Exception table:
    //   from	to	target	type
    //   2	27	30	finally
    //   31	33	30	finally
  }
  
  public void reset() throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield buf : [B
    //   6: ifnull -> 70
    //   9: aload_0
    //   10: getfield markpos : I
    //   13: istore_1
    //   14: iconst_m1
    //   15: iload_1
    //   16: if_icmpeq -> 27
    //   19: aload_0
    //   20: iload_1
    //   21: putfield pos : I
    //   24: aload_0
    //   25: monitorexit
    //   26: return
    //   27: new com/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream$InvalidMarkException
    //   30: astore_2
    //   31: new java/lang/StringBuilder
    //   34: astore_3
    //   35: aload_3
    //   36: ldc 'Mark has been invalidated, pos: '
    //   38: invokespecial <init> : (Ljava/lang/String;)V
    //   41: aload_2
    //   42: aload_3
    //   43: aload_0
    //   44: getfield pos : I
    //   47: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   50: ldc ' markLimit: '
    //   52: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   55: aload_0
    //   56: getfield marklimit : I
    //   59: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   62: invokevirtual toString : ()Ljava/lang/String;
    //   65: invokespecial <init> : (Ljava/lang/String;)V
    //   68: aload_2
    //   69: athrow
    //   70: new java/io/IOException
    //   73: astore_2
    //   74: aload_2
    //   75: ldc 'Stream is closed'
    //   77: invokespecial <init> : (Ljava/lang/String;)V
    //   80: aload_2
    //   81: athrow
    //   82: astore_2
    //   83: aload_0
    //   84: monitorexit
    //   85: aload_2
    //   86: athrow
    // Exception table:
    //   from	to	target	type
    //   2	14	82	finally
    //   19	24	82	finally
    //   27	70	82	finally
    //   70	82	82	finally
    //   83	85	82	finally
  }
  
  public long skip(long paramLong) throws IOException {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: lload_1
    //   3: lconst_1
    //   4: lcmp
    //   5: ifge -> 12
    //   8: aload_0
    //   9: monitorexit
    //   10: lconst_0
    //   11: lreturn
    //   12: aload_0
    //   13: getfield buf : [B
    //   16: astore #10
    //   18: aload #10
    //   20: ifnull -> 215
    //   23: aload_0
    //   24: getfield in : Ljava/io/InputStream;
    //   27: astore #9
    //   29: aload #9
    //   31: ifnull -> 211
    //   34: aload_0
    //   35: getfield count : I
    //   38: istore_3
    //   39: aload_0
    //   40: getfield pos : I
    //   43: istore #4
    //   45: iload_3
    //   46: iload #4
    //   48: isub
    //   49: i2l
    //   50: lload_1
    //   51: lcmp
    //   52: iflt -> 69
    //   55: aload_0
    //   56: iload #4
    //   58: i2l
    //   59: lload_1
    //   60: ladd
    //   61: l2i
    //   62: putfield pos : I
    //   65: aload_0
    //   66: monitorexit
    //   67: lload_1
    //   68: lreturn
    //   69: iload_3
    //   70: i2l
    //   71: iload #4
    //   73: i2l
    //   74: lsub
    //   75: lstore #5
    //   77: aload_0
    //   78: iload_3
    //   79: putfield pos : I
    //   82: aload_0
    //   83: getfield markpos : I
    //   86: iconst_m1
    //   87: if_icmpeq -> 183
    //   90: lload_1
    //   91: aload_0
    //   92: getfield marklimit : I
    //   95: i2l
    //   96: lcmp
    //   97: ifgt -> 183
    //   100: aload_0
    //   101: aload #9
    //   103: aload #10
    //   105: invokespecial fillbuf : (Ljava/io/InputStream;[B)I
    //   108: istore_3
    //   109: iload_3
    //   110: iconst_m1
    //   111: if_icmpne -> 119
    //   114: aload_0
    //   115: monitorexit
    //   116: lload #5
    //   118: lreturn
    //   119: aload_0
    //   120: getfield count : I
    //   123: istore #4
    //   125: aload_0
    //   126: getfield pos : I
    //   129: istore_3
    //   130: iload #4
    //   132: iload_3
    //   133: isub
    //   134: i2l
    //   135: lload_1
    //   136: lload #5
    //   138: lsub
    //   139: lcmp
    //   140: iflt -> 159
    //   143: aload_0
    //   144: iload_3
    //   145: i2l
    //   146: lload_1
    //   147: ladd
    //   148: lload #5
    //   150: lsub
    //   151: l2i
    //   152: putfield pos : I
    //   155: aload_0
    //   156: monitorexit
    //   157: lload_1
    //   158: lreturn
    //   159: iload #4
    //   161: i2l
    //   162: lstore #7
    //   164: iload_3
    //   165: i2l
    //   166: lstore_1
    //   167: aload_0
    //   168: iload #4
    //   170: putfield pos : I
    //   173: aload_0
    //   174: monitorexit
    //   175: lload #5
    //   177: lload #7
    //   179: ladd
    //   180: lload_1
    //   181: lsub
    //   182: lreturn
    //   183: aload #9
    //   185: lload_1
    //   186: lload #5
    //   188: lsub
    //   189: invokevirtual skip : (J)J
    //   192: lstore_1
    //   193: lload_1
    //   194: lconst_0
    //   195: lcmp
    //   196: ifle -> 204
    //   199: aload_0
    //   200: iconst_m1
    //   201: putfield markpos : I
    //   204: aload_0
    //   205: monitorexit
    //   206: lload #5
    //   208: lload_1
    //   209: ladd
    //   210: lreturn
    //   211: invokestatic streamClosed : ()Ljava/io/IOException;
    //   214: athrow
    //   215: invokestatic streamClosed : ()Ljava/io/IOException;
    //   218: athrow
    //   219: astore #9
    //   221: aload_0
    //   222: monitorexit
    //   223: aload #9
    //   225: athrow
    // Exception table:
    //   from	to	target	type
    //   12	18	219	finally
    //   23	29	219	finally
    //   34	45	219	finally
    //   55	65	219	finally
    //   77	109	219	finally
    //   119	130	219	finally
    //   143	155	219	finally
    //   167	173	219	finally
    //   183	193	219	finally
    //   199	204	219	finally
    //   211	215	219	finally
    //   215	219	219	finally
    //   221	223	219	finally
  }
  
  static class InvalidMarkException extends IOException {
    private static final long serialVersionUID = -4338378848813561757L;
    
    InvalidMarkException(String param1String) {
      super(param1String);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\resource\bitmap\RecyclableBufferedInputStream.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */