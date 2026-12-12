package com.bumptech.glide.load.resource.bitmap;

import android.graphics.Bitmap;
import com.bumptech.glide.load.EncodeStrategy;
import com.bumptech.glide.load.Option;
import com.bumptech.glide.load.Options;
import com.bumptech.glide.load.ResourceEncoder;
import com.bumptech.glide.load.engine.Resource;
import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import java.io.File;

public class BitmapEncoder implements ResourceEncoder<Bitmap> {
  public static final Option<Bitmap.CompressFormat> COMPRESSION_FORMAT;
  
  public static final Option<Integer> COMPRESSION_QUALITY = Option.memory("com.bumptech.glide.load.resource.bitmap.BitmapEncoder.CompressionQuality", Integer.valueOf(90));
  
  private static final String TAG = "BitmapEncoder";
  
  private final ArrayPool arrayPool = null;
  
  static {
    COMPRESSION_FORMAT = Option.memory("com.bumptech.glide.load.resource.bitmap.BitmapEncoder.CompressionFormat");
  }
  
  @Deprecated
  public BitmapEncoder() {}
  
  public BitmapEncoder(ArrayPool paramArrayPool) {}
  
  private Bitmap.CompressFormat getFormat(Bitmap paramBitmap, Options paramOptions) {
    Bitmap.CompressFormat compressFormat = (Bitmap.CompressFormat)paramOptions.get(COMPRESSION_FORMAT);
    return (compressFormat != null) ? compressFormat : (paramBitmap.hasAlpha() ? Bitmap.CompressFormat.PNG : Bitmap.CompressFormat.JPEG);
  }
  
  public boolean encode(Resource<Bitmap> paramResource, File paramFile, Options paramOptions) {
    // Byte code:
    //   0: aload_1
    //   1: invokeinterface get : ()Ljava/lang/Object;
    //   6: checkcast android/graphics/Bitmap
    //   9: astore #13
    //   11: aload_0
    //   12: aload #13
    //   14: aload_3
    //   15: invokespecial getFormat : (Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/Options;)Landroid/graphics/Bitmap$CompressFormat;
    //   18: astore #12
    //   20: ldc 'encode: [%dx%d] %s'
    //   22: aload #13
    //   24: invokevirtual getWidth : ()I
    //   27: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   30: aload #13
    //   32: invokevirtual getHeight : ()I
    //   35: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   38: aload #12
    //   40: invokestatic beginSectionFormat : (Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    //   43: invokestatic getLogTime : ()J
    //   46: lstore #5
    //   48: aload_3
    //   49: getstatic com/bumptech/glide/load/resource/bitmap/BitmapEncoder.COMPRESSION_QUALITY : Lcom/bumptech/glide/load/Option;
    //   52: invokevirtual get : (Lcom/bumptech/glide/load/Option;)Ljava/lang/Object;
    //   55: checkcast java/lang/Integer
    //   58: invokevirtual intValue : ()I
    //   61: istore #4
    //   63: aconst_null
    //   64: astore #11
    //   66: aconst_null
    //   67: astore #10
    //   69: aload #10
    //   71: astore_1
    //   72: aload #11
    //   74: astore #9
    //   76: new java/io/FileOutputStream
    //   79: astore #8
    //   81: aload #10
    //   83: astore_1
    //   84: aload #11
    //   86: astore #9
    //   88: aload #8
    //   90: aload_2
    //   91: invokespecial <init> : (Ljava/io/File;)V
    //   94: aload_0
    //   95: getfield arrayPool : Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    //   98: ifnull -> 118
    //   101: new com/bumptech/glide/load/data/BufferedOutputStream
    //   104: astore_2
    //   105: aload_2
    //   106: aload #8
    //   108: aload_0
    //   109: getfield arrayPool : Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    //   112: invokespecial <init> : (Ljava/io/OutputStream;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)V
    //   115: goto -> 121
    //   118: aload #8
    //   120: astore_2
    //   121: aload_2
    //   122: astore_1
    //   123: aload_2
    //   124: astore #9
    //   126: aload #13
    //   128: aload #12
    //   130: iload #4
    //   132: aload_2
    //   133: invokevirtual compress : (Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    //   136: pop
    //   137: aload_2
    //   138: astore_1
    //   139: aload_2
    //   140: astore #9
    //   142: aload_2
    //   143: invokevirtual close : ()V
    //   146: aload_2
    //   147: invokevirtual close : ()V
    //   150: iconst_1
    //   151: istore #7
    //   153: goto -> 215
    //   156: astore_2
    //   157: aload #8
    //   159: astore_1
    //   160: goto -> 309
    //   163: astore_1
    //   164: aload #8
    //   166: astore #9
    //   168: aload_1
    //   169: astore_2
    //   170: goto -> 178
    //   173: astore_2
    //   174: goto -> 309
    //   177: astore_2
    //   178: aload #9
    //   180: astore_1
    //   181: ldc 'BitmapEncoder'
    //   183: iconst_3
    //   184: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   187: ifeq -> 202
    //   190: aload #9
    //   192: astore_1
    //   193: ldc 'BitmapEncoder'
    //   195: ldc 'Failed to encode Bitmap'
    //   197: aload_2
    //   198: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   201: pop
    //   202: aload #9
    //   204: ifnull -> 212
    //   207: aload #9
    //   209: invokevirtual close : ()V
    //   212: iconst_0
    //   213: istore #7
    //   215: ldc 'BitmapEncoder'
    //   217: iconst_2
    //   218: invokestatic isLoggable : (Ljava/lang/String;I)Z
    //   221: ifeq -> 303
    //   224: new java/lang/StringBuilder
    //   227: astore_1
    //   228: aload_1
    //   229: ldc 'Compressed with type: '
    //   231: invokespecial <init> : (Ljava/lang/String;)V
    //   234: ldc 'BitmapEncoder'
    //   236: aload_1
    //   237: aload #12
    //   239: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   242: ldc ' of size '
    //   244: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   247: aload #13
    //   249: invokestatic getBitmapByteSize : (Landroid/graphics/Bitmap;)I
    //   252: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   255: ldc ' in '
    //   257: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   260: lload #5
    //   262: invokestatic getElapsedMillis : (J)D
    //   265: invokevirtual append : (D)Ljava/lang/StringBuilder;
    //   268: ldc ', options format: '
    //   270: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   273: aload_3
    //   274: getstatic com/bumptech/glide/load/resource/bitmap/BitmapEncoder.COMPRESSION_FORMAT : Lcom/bumptech/glide/load/Option;
    //   277: invokevirtual get : (Lcom/bumptech/glide/load/Option;)Ljava/lang/Object;
    //   280: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   283: ldc ', hasAlpha: '
    //   285: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   288: aload #13
    //   290: invokevirtual hasAlpha : ()Z
    //   293: invokevirtual append : (Z)Ljava/lang/StringBuilder;
    //   296: invokevirtual toString : ()Ljava/lang/String;
    //   299: invokestatic v : (Ljava/lang/String;Ljava/lang/String;)I
    //   302: pop
    //   303: invokestatic endSection : ()V
    //   306: iload #7
    //   308: ireturn
    //   309: aload_1
    //   310: ifnull -> 317
    //   313: aload_1
    //   314: invokevirtual close : ()V
    //   317: aload_2
    //   318: athrow
    //   319: astore_1
    //   320: invokestatic endSection : ()V
    //   323: aload_1
    //   324: athrow
    //   325: astore_1
    //   326: goto -> 150
    //   329: astore_1
    //   330: goto -> 212
    //   333: astore_1
    //   334: goto -> 317
    // Exception table:
    //   from	to	target	type
    //   43	63	319	finally
    //   76	81	177	java/io/IOException
    //   76	81	173	finally
    //   88	94	177	java/io/IOException
    //   88	94	173	finally
    //   94	115	163	java/io/IOException
    //   94	115	156	finally
    //   126	137	177	java/io/IOException
    //   126	137	173	finally
    //   142	146	177	java/io/IOException
    //   142	146	173	finally
    //   146	150	325	java/io/IOException
    //   146	150	319	finally
    //   181	190	173	finally
    //   193	202	173	finally
    //   207	212	329	java/io/IOException
    //   207	212	319	finally
    //   215	303	319	finally
    //   313	317	333	java/io/IOException
    //   313	317	319	finally
    //   317	319	319	finally
  }
  
  public EncodeStrategy getEncodeStrategy(Options paramOptions) {
    return EncodeStrategy.TRANSFORMED;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\resource\bitmap\BitmapEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */