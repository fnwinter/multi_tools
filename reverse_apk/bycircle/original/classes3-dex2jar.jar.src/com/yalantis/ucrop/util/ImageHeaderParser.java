package com.yalantis.ucrop.util;

import android.content.Context;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.text.TextUtils;
import android.util.Log;
import androidx.exifinterface.media.ExifInterface;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;

public class ImageHeaderParser {
  private static final int[] BYTES_PER_FORMAT;
  
  private static final int EXIF_MAGIC_NUMBER = 65496;
  
  private static final int EXIF_SEGMENT_TYPE = 225;
  
  private static final int INTEL_TIFF_MAGIC_NUMBER = 18761;
  
  private static final String JPEG_EXIF_SEGMENT_PREAMBLE = "Exif\000\000";
  
  private static final byte[] JPEG_EXIF_SEGMENT_PREAMBLE_BYTES = "Exif\000\000".getBytes(Charset.forName("UTF-8"));
  
  private static final int MARKER_EOI = 217;
  
  private static final int MOTOROLA_TIFF_MAGIC_NUMBER = 19789;
  
  private static final int ORIENTATION_TAG_TYPE = 274;
  
  private static final int SEGMENT_SOS = 218;
  
  private static final int SEGMENT_START_ID = 255;
  
  private static final String TAG = "ImageHeaderParser";
  
  public static final int UNKNOWN_ORIENTATION = -1;
  
  private final Reader reader;
  
  static {
    BYTES_PER_FORMAT = new int[] { 
        0, 1, 1, 2, 4, 8, 1, 1, 2, 4, 
        8, 4, 8 };
  }
  
  public ImageHeaderParser(InputStream paramInputStream) {
    this.reader = new StreamReader(paramInputStream);
  }
  
  private static int calcTagOffset(int paramInt1, int paramInt2) {
    return paramInt1 + 2 + paramInt2 * 12;
  }
  
  public static void copyExif(Context paramContext, int paramInt1, int paramInt2, Uri paramUri1, Uri paramUri2) {
    // Byte code:
    //   0: aload_0
    //   1: ifnonnull -> 13
    //   4: ldc 'ImageHeaderParser'
    //   6: ldc 'context is null'
    //   8: invokestatic d : (Ljava/lang/String;Ljava/lang/String;)I
    //   11: pop
    //   12: return
    //   13: aconst_null
    //   14: astore #8
    //   16: aconst_null
    //   17: astore #5
    //   19: aconst_null
    //   20: astore #7
    //   22: aconst_null
    //   23: astore #9
    //   25: aload_0
    //   26: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   29: aload_3
    //   30: invokevirtual openInputStream : (Landroid/net/Uri;)Ljava/io/InputStream;
    //   33: astore #6
    //   35: aload #9
    //   37: astore #5
    //   39: aload #8
    //   41: astore_3
    //   42: new androidx/exifinterface/media/ExifInterface
    //   45: astore #7
    //   47: aload #9
    //   49: astore #5
    //   51: aload #8
    //   53: astore_3
    //   54: aload #7
    //   56: aload #6
    //   58: invokespecial <init> : (Ljava/io/InputStream;)V
    //   61: aload #9
    //   63: astore #5
    //   65: aload #8
    //   67: astore_3
    //   68: aload_0
    //   69: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   72: aload #4
    //   74: ldc 'rw'
    //   76: invokevirtual openFileDescriptor : (Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    //   79: astore_0
    //   80: aload_0
    //   81: astore #5
    //   83: aload_0
    //   84: astore_3
    //   85: new androidx/exifinterface/media/ExifInterface
    //   88: astore #4
    //   90: aload_0
    //   91: astore #5
    //   93: aload_0
    //   94: astore_3
    //   95: aload #4
    //   97: aload_0
    //   98: invokevirtual getFileDescriptor : ()Ljava/io/FileDescriptor;
    //   101: invokespecial <init> : (Ljava/io/FileDescriptor;)V
    //   104: aload_0
    //   105: astore #5
    //   107: aload_0
    //   108: astore_3
    //   109: aload #7
    //   111: aload #4
    //   113: iload_1
    //   114: iload_2
    //   115: invokestatic copyExifAttributes : (Landroidx/exifinterface/media/ExifInterface;Landroidx/exifinterface/media/ExifInterface;II)V
    //   118: aload #6
    //   120: ifnull -> 143
    //   123: aload #6
    //   125: invokevirtual close : ()V
    //   128: goto -> 143
    //   131: astore_3
    //   132: ldc 'ImageHeaderParser'
    //   134: aload_3
    //   135: invokevirtual getMessage : ()Ljava/lang/String;
    //   138: aload_3
    //   139: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   142: pop
    //   143: aload_0
    //   144: ifnull -> 249
    //   147: aload_0
    //   148: invokevirtual close : ()V
    //   151: goto -> 249
    //   154: astore_3
    //   155: aload #5
    //   157: astore #4
    //   159: aload #6
    //   161: astore_0
    //   162: goto -> 258
    //   165: astore #4
    //   167: aload #6
    //   169: astore_0
    //   170: goto -> 190
    //   173: astore_3
    //   174: aconst_null
    //   175: astore #4
    //   177: aload #7
    //   179: astore_0
    //   180: goto -> 258
    //   183: astore #4
    //   185: aconst_null
    //   186: astore_3
    //   187: aload #5
    //   189: astore_0
    //   190: ldc 'ImageHeaderParser'
    //   192: aload #4
    //   194: invokevirtual getMessage : ()Ljava/lang/String;
    //   197: aload #4
    //   199: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   202: pop
    //   203: aload_0
    //   204: ifnull -> 226
    //   207: aload_0
    //   208: invokevirtual close : ()V
    //   211: goto -> 226
    //   214: astore_0
    //   215: ldc 'ImageHeaderParser'
    //   217: aload_0
    //   218: invokevirtual getMessage : ()Ljava/lang/String;
    //   221: aload_0
    //   222: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   225: pop
    //   226: aload_3
    //   227: ifnull -> 249
    //   230: aload_3
    //   231: invokevirtual close : ()V
    //   234: goto -> 249
    //   237: astore_0
    //   238: ldc 'ImageHeaderParser'
    //   240: aload_0
    //   241: invokevirtual getMessage : ()Ljava/lang/String;
    //   244: aload_0
    //   245: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   248: pop
    //   249: return
    //   250: astore #5
    //   252: aload_3
    //   253: astore #4
    //   255: aload #5
    //   257: astore_3
    //   258: aload_0
    //   259: ifnull -> 281
    //   262: aload_0
    //   263: invokevirtual close : ()V
    //   266: goto -> 281
    //   269: astore_0
    //   270: ldc 'ImageHeaderParser'
    //   272: aload_0
    //   273: invokevirtual getMessage : ()Ljava/lang/String;
    //   276: aload_0
    //   277: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   280: pop
    //   281: aload #4
    //   283: ifnull -> 306
    //   286: aload #4
    //   288: invokevirtual close : ()V
    //   291: goto -> 306
    //   294: astore_0
    //   295: ldc 'ImageHeaderParser'
    //   297: aload_0
    //   298: invokevirtual getMessage : ()Ljava/lang/String;
    //   301: aload_0
    //   302: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   305: pop
    //   306: aload_3
    //   307: athrow
    // Exception table:
    //   from	to	target	type
    //   25	35	183	java/io/IOException
    //   25	35	173	finally
    //   42	47	165	java/io/IOException
    //   42	47	154	finally
    //   54	61	165	java/io/IOException
    //   54	61	154	finally
    //   68	80	165	java/io/IOException
    //   68	80	154	finally
    //   85	90	165	java/io/IOException
    //   85	90	154	finally
    //   95	104	165	java/io/IOException
    //   95	104	154	finally
    //   109	118	165	java/io/IOException
    //   109	118	154	finally
    //   123	128	131	java/io/IOException
    //   147	151	237	java/io/IOException
    //   190	203	250	finally
    //   207	211	214	java/io/IOException
    //   230	234	237	java/io/IOException
    //   262	266	269	java/io/IOException
    //   286	291	294	java/io/IOException
  }
  
  public static void copyExif(Context paramContext, int paramInt1, int paramInt2, Uri paramUri, String paramString) {
    if (paramContext == null) {
      Log.d("ImageHeaderParser", "context is null");
      return;
    } 
    InputStream inputStream2 = null;
    InputStream inputStream1 = null;
    try {
      InputStream inputStream = paramContext.getContentResolver().openInputStream(paramUri);
      inputStream1 = inputStream;
      inputStream2 = inputStream;
      ExifInterface exifInterface2 = new ExifInterface();
      inputStream1 = inputStream;
      inputStream2 = inputStream;
      this(inputStream);
      inputStream1 = inputStream;
      inputStream2 = inputStream;
      ExifInterface exifInterface1 = new ExifInterface();
      inputStream1 = inputStream;
      inputStream2 = inputStream;
      this(paramString);
      inputStream1 = inputStream;
      inputStream2 = inputStream;
      copyExifAttributes(exifInterface2, exifInterface1, paramInt1, paramInt2);
      if (inputStream != null)
        try {
          inputStream.close();
        } catch (IOException iOException) {
          Log.d("ImageHeaderParser", iOException.getMessage(), iOException);
        }  
    } catch (IOException iOException) {
      inputStream1 = inputStream2;
      Log.d("ImageHeaderParser", iOException.getMessage(), iOException);
      if (inputStream2 != null)
        inputStream2.close(); 
    } finally {}
  }
  
  public static void copyExif(Context paramContext, ExifInterface paramExifInterface, int paramInt1, int paramInt2, Uri paramUri) {
    if (paramContext == null) {
      Log.d("ImageHeaderParser", "context is null");
      return;
    } 
    ParcelFileDescriptor parcelFileDescriptor2 = null;
    ParcelFileDescriptor parcelFileDescriptor1 = null;
    try {
      ParcelFileDescriptor parcelFileDescriptor = paramContext.getContentResolver().openFileDescriptor(paramUri, "rw");
      parcelFileDescriptor1 = parcelFileDescriptor;
      parcelFileDescriptor2 = parcelFileDescriptor;
      ExifInterface exifInterface = new ExifInterface();
      parcelFileDescriptor1 = parcelFileDescriptor;
      parcelFileDescriptor2 = parcelFileDescriptor;
      this(parcelFileDescriptor.getFileDescriptor());
      parcelFileDescriptor1 = parcelFileDescriptor;
      parcelFileDescriptor2 = parcelFileDescriptor;
      copyExifAttributes(paramExifInterface, exifInterface, paramInt1, paramInt2);
      if (parcelFileDescriptor != null)
        try {
          parcelFileDescriptor.close();
        } catch (IOException iOException) {
          Log.d("ImageHeaderParser", iOException.getMessage(), iOException);
        }  
    } catch (IOException iOException) {
      parcelFileDescriptor1 = parcelFileDescriptor2;
      Log.d("ImageHeaderParser", iOException.getMessage());
      if (parcelFileDescriptor2 != null)
        parcelFileDescriptor2.close(); 
    } finally {}
  }
  
  public static void copyExif(ExifInterface paramExifInterface, int paramInt1, int paramInt2, String paramString) {
    try {
      ExifInterface exifInterface = new ExifInterface();
      this(paramString);
      copyExifAttributes(paramExifInterface, exifInterface, paramInt1, paramInt2);
    } catch (IOException iOException) {
      Log.d("ImageHeaderParser", iOException.getMessage());
    } 
  }
  
  private static void copyExifAttributes(ExifInterface paramExifInterface1, ExifInterface paramExifInterface2, int paramInt1, int paramInt2) throws IOException {
    for (byte b = 0; b < 22; b++) {
      (new String[22])[0] = "FNumber";
      (new String[22])[1] = "DateTime";
      (new String[22])[2] = "DateTimeDigitized";
      (new String[22])[3] = "ExposureTime";
      (new String[22])[4] = "Flash";
      (new String[22])[5] = "FocalLength";
      (new String[22])[6] = "GPSAltitude";
      (new String[22])[7] = "GPSAltitudeRef";
      (new String[22])[8] = "GPSDateStamp";
      (new String[22])[9] = "GPSLatitude";
      (new String[22])[10] = "GPSLatitudeRef";
      (new String[22])[11] = "GPSLongitude";
      (new String[22])[12] = "GPSLongitudeRef";
      (new String[22])[13] = "GPSProcessingMethod";
      (new String[22])[14] = "GPSTimeStamp";
      (new String[22])[15] = "PhotographicSensitivity";
      (new String[22])[16] = "Make";
      (new String[22])[17] = "Model";
      (new String[22])[18] = "SubSecTime";
      (new String[22])[19] = "SubSecTimeDigitized";
      (new String[22])[20] = "SubSecTimeOriginal";
      (new String[22])[21] = "WhiteBalance";
      String str2 = (new String[22])[b];
      String str1 = paramExifInterface1.getAttribute(str2);
      if (!TextUtils.isEmpty(str1))
        paramExifInterface2.setAttribute(str2, str1); 
    } 
    paramExifInterface2.setAttribute("ImageWidth", String.valueOf(paramInt1));
    paramExifInterface2.setAttribute("ImageLength", String.valueOf(paramInt2));
    paramExifInterface2.setAttribute("Orientation", "0");
    paramExifInterface2.saveAttributes();
  }
  
  private static boolean handles(int paramInt) {
    return ((paramInt & 0xFFD8) == 65496 || paramInt == 19789 || paramInt == 18761);
  }
  
  private boolean hasJpegExifPreamble(byte[] paramArrayOfbyte, int paramInt) {
    boolean bool1;
    boolean bool2 = false;
    if (paramArrayOfbyte != null && paramInt > JPEG_EXIF_SEGMENT_PREAMBLE_BYTES.length) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (bool1) {
      paramInt = 0;
      while (true) {
        byte[] arrayOfByte = JPEG_EXIF_SEGMENT_PREAMBLE_BYTES;
        if (paramInt < arrayOfByte.length) {
          if (paramArrayOfbyte[paramInt] != arrayOfByte[paramInt]) {
            bool1 = bool2;
            break;
          } 
          paramInt++;
          continue;
        } 
        break;
      } 
    } 
    return bool1;
  }
  
  private int moveToExifSegmentAndGetLength() throws IOException {
    while (true) {
      short s1 = this.reader.getUInt8();
      if (s1 != 255) {
        if (Log.isLoggable("ImageHeaderParser", 3))
          Log.d("ImageHeaderParser", "Unknown segmentId=" + s1); 
        return -1;
      } 
      short s2 = this.reader.getUInt8();
      if (s2 == 218)
        return -1; 
      if (s2 == 217) {
        if (Log.isLoggable("ImageHeaderParser", 3))
          Log.d("ImageHeaderParser", "Found MARKER_EOI in exif segment"); 
        return -1;
      } 
      int i = this.reader.getUInt16() - 2;
      if (s2 != 225) {
        Reader reader = this.reader;
        long l1 = i;
        long l2 = reader.skip(l1);
        if (l2 != l1) {
          if (Log.isLoggable("ImageHeaderParser", 3))
            Log.d("ImageHeaderParser", "Unable to skip enough data, type: " + s2 + ", wanted to skip: " + i + ", but actually skipped: " + l2); 
          return -1;
        } 
        continue;
      } 
      return i;
    } 
  }
  
  private static int parseExifSegment(RandomAccessReader paramRandomAccessReader) {
    ByteOrder byteOrder;
    int i = "Exif\000\000".length();
    short s = paramRandomAccessReader.getInt16(i);
    if (s == 19789) {
      byteOrder = ByteOrder.BIG_ENDIAN;
    } else if (s == 18761) {
      byteOrder = ByteOrder.LITTLE_ENDIAN;
    } else {
      if (Log.isLoggable("ImageHeaderParser", 3))
        Log.d("ImageHeaderParser", "Unknown endianness = " + s); 
      byteOrder = ByteOrder.BIG_ENDIAN;
    } 
    paramRandomAccessReader.order(byteOrder);
    int j = paramRandomAccessReader.getInt32(i + 4) + i;
    i = paramRandomAccessReader.getInt16(j);
    for (s = 0; s < i; s++) {
      int k = calcTagOffset(j, s);
      short s1 = paramRandomAccessReader.getInt16(k);
      if (s1 == 274) {
        short s2 = paramRandomAccessReader.getInt16(k + 2);
        if (s2 < 1 || s2 > 12) {
          if (Log.isLoggable("ImageHeaderParser", 3))
            Log.d("ImageHeaderParser", "Got invalid format code = " + s2); 
        } else {
          int m = paramRandomAccessReader.getInt32(k + 4);
          if (m < 0) {
            if (Log.isLoggable("ImageHeaderParser", 3))
              Log.d("ImageHeaderParser", "Negative tiff component count"); 
          } else {
            if (Log.isLoggable("ImageHeaderParser", 3))
              Log.d("ImageHeaderParser", "Got tagIndex=" + s + " tagType=" + s1 + " formatCode=" + s2 + " componentCount=" + m); 
            m += BYTES_PER_FORMAT[s2];
            if (m > 4) {
              if (Log.isLoggable("ImageHeaderParser", 3))
                Log.d("ImageHeaderParser", "Got byte count > 4, not orientation, continuing, formatCode=" + s2); 
            } else {
              k += 8;
              if (k < 0 || k > paramRandomAccessReader.length()) {
                if (Log.isLoggable("ImageHeaderParser", 3))
                  Log.d("ImageHeaderParser", "Illegal tagValueOffset=" + k + " tagType=" + s1); 
              } else if (m < 0 || m + k > paramRandomAccessReader.length()) {
                if (Log.isLoggable("ImageHeaderParser", 3))
                  Log.d("ImageHeaderParser", "Illegal number of bytes for TI tag data tagType=" + s1); 
              } else {
                return paramRandomAccessReader.getInt16(k);
              } 
            } 
          } 
        } 
      } 
    } 
    return -1;
  }
  
  private int parseExifSegment(byte[] paramArrayOfbyte, int paramInt) throws IOException {
    int i = this.reader.read(paramArrayOfbyte, paramInt);
    if (i != paramInt) {
      if (Log.isLoggable("ImageHeaderParser", 3))
        Log.d("ImageHeaderParser", "Unable to read exif segment data, length: " + paramInt + ", actually read: " + i); 
      return -1;
    } 
    if (hasJpegExifPreamble(paramArrayOfbyte, paramInt))
      return parseExifSegment(new RandomAccessReader(paramArrayOfbyte, paramInt)); 
    if (Log.isLoggable("ImageHeaderParser", 3))
      Log.d("ImageHeaderParser", "Missing jpeg exif preamble"); 
    return -1;
  }
  
  public int getOrientation() throws IOException {
    int i = this.reader.getUInt16();
    if (!handles(i)) {
      if (Log.isLoggable("ImageHeaderParser", 3))
        Log.d("ImageHeaderParser", "Parser doesn't handle magic number: " + i); 
      return -1;
    } 
    i = moveToExifSegmentAndGetLength();
    if (i == -1) {
      if (Log.isLoggable("ImageHeaderParser", 3))
        Log.d("ImageHeaderParser", "Failed to parse exif segment length, or exif segment not found"); 
      return -1;
    } 
    return parseExifSegment(new byte[i], i);
  }
  
  private static class RandomAccessReader {
    private final ByteBuffer data;
    
    public RandomAccessReader(byte[] param1ArrayOfbyte, int param1Int) {
      this.data = (ByteBuffer)ByteBuffer.wrap(param1ArrayOfbyte).order(ByteOrder.BIG_ENDIAN).limit(param1Int);
    }
    
    public short getInt16(int param1Int) {
      return this.data.getShort(param1Int);
    }
    
    public int getInt32(int param1Int) {
      return this.data.getInt(param1Int);
    }
    
    public int length() {
      return this.data.remaining();
    }
    
    public void order(ByteOrder param1ByteOrder) {
      this.data.order(param1ByteOrder);
    }
  }
  
  private static interface Reader {
    int getUInt16() throws IOException;
    
    short getUInt8() throws IOException;
    
    int read(byte[] param1ArrayOfbyte, int param1Int) throws IOException;
    
    long skip(long param1Long) throws IOException;
  }
  
  private static class StreamReader implements Reader {
    private final InputStream is;
    
    public StreamReader(InputStream param1InputStream) {
      this.is = param1InputStream;
    }
    
    public int getUInt16() throws IOException {
      return this.is.read() << 8 & 0xFF00 | this.is.read() & 0xFF;
    }
    
    public short getUInt8() throws IOException {
      return (short)(this.is.read() & 0xFF);
    }
    
    public int read(byte[] param1ArrayOfbyte, int param1Int) throws IOException {
      int i = param1Int;
      while (i > 0) {
        int j = this.is.read(param1ArrayOfbyte, param1Int - i, i);
        if (j != -1)
          i -= j; 
      } 
      return param1Int - i;
    }
    
    public long skip(long param1Long) throws IOException {
      if (param1Long < 0L)
        return 0L; 
      long l;
      for (l = param1Long; l > 0L; l -= l1) {
        long l1 = this.is.skip(l);
        if (l1 <= 0L) {
          if (this.is.read() == -1)
            break; 
          l1 = 1L;
        } 
      } 
      return param1Long - l;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\ImageHeaderParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */