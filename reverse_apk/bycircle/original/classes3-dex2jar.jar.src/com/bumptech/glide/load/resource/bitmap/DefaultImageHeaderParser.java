package com.bumptech.glide.load.resource.bitmap;

import android.util.Log;
import com.bumptech.glide.load.ImageHeaderParser;
import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import com.bumptech.glide.util.Preconditions;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;

public final class DefaultImageHeaderParser implements ImageHeaderParser {
  private static final int[] BYTES_PER_FORMAT;
  
  static final int EXIF_MAGIC_NUMBER = 65496;
  
  static final int EXIF_SEGMENT_TYPE = 225;
  
  private static final int GIF_HEADER = 4671814;
  
  private static final int INTEL_TIFF_MAGIC_NUMBER = 18761;
  
  private static final String JPEG_EXIF_SEGMENT_PREAMBLE = "Exif\000\000";
  
  static final byte[] JPEG_EXIF_SEGMENT_PREAMBLE_BYTES = "Exif\000\000".getBytes(Charset.forName("UTF-8"));
  
  private static final int MARKER_EOI = 217;
  
  private static final int MOTOROLA_TIFF_MAGIC_NUMBER = 19789;
  
  private static final int ORIENTATION_TAG_TYPE = 274;
  
  private static final int PNG_HEADER = -1991225785;
  
  private static final int RIFF_HEADER = 1380533830;
  
  private static final int SEGMENT_SOS = 218;
  
  static final int SEGMENT_START_ID = 255;
  
  private static final String TAG = "DfltImageHeaderParser";
  
  private static final int VP8_HEADER = 1448097792;
  
  private static final int VP8_HEADER_MASK = -256;
  
  private static final int VP8_HEADER_TYPE_EXTENDED = 88;
  
  private static final int VP8_HEADER_TYPE_LOSSLESS = 76;
  
  private static final int VP8_HEADER_TYPE_MASK = 255;
  
  private static final int WEBP_EXTENDED_ALPHA_FLAG = 16;
  
  private static final int WEBP_HEADER = 1464156752;
  
  private static final int WEBP_LOSSLESS_ALPHA_FLAG = 8;
  
  static {
    BYTES_PER_FORMAT = new int[] { 
        0, 1, 1, 2, 4, 8, 1, 1, 2, 4, 
        8, 4, 8 };
  }
  
  private static int calcTagOffset(int paramInt1, int paramInt2) {
    return paramInt1 + 2 + paramInt2 * 12;
  }
  
  private int getOrientation(Reader paramReader, ArrayPool paramArrayPool) throws IOException {
    try {
      int i = paramReader.getUInt16();
      boolean bool = handles(i);
      if (!bool) {
        if (Log.isLoggable("DfltImageHeaderParser", 3)) {
          null = new StringBuilder();
          this("Parser doesn't handle magic number: ");
          Log.d("DfltImageHeaderParser", null.append(i).toString());
        } 
        return -1;
      } 
      i = moveToExifSegmentAndGetLength((Reader)null);
      if (i == -1) {
        if (Log.isLoggable("DfltImageHeaderParser", 3))
          Log.d("DfltImageHeaderParser", "Failed to parse exif segment length, or exif segment not found"); 
        return -1;
      } 
      byte[] arrayOfByte = (byte[])paramArrayPool.get(i, byte[].class);
      try {
        i = parseExifSegment((Reader)null, arrayOfByte, i);
        return i;
      } finally {
        paramArrayPool.put(arrayOfByte);
      } 
    } catch (EndOfFileException endOfFileException) {
      return -1;
    } 
  }
  
  private ImageHeaderParser.ImageType getType(Reader paramReader) throws IOException {
    try {
      int i = paramReader.getUInt16();
      if (i == 65496)
        return ImageHeaderParser.ImageType.JPEG; 
      i = i << 8 | paramReader.getUInt8();
      if (i == 4671814)
        return ImageHeaderParser.ImageType.GIF; 
      i = i << 8 | paramReader.getUInt8();
      if (i == -1991225785) {
        paramReader.skip(21L);
        try {
          if (paramReader.getUInt8() >= 3) {
            null = ImageHeaderParser.ImageType.PNG_A;
          } else {
            null = ImageHeaderParser.ImageType.PNG;
          } 
          return null;
        } catch (EndOfFileException endOfFileException) {
          return ImageHeaderParser.ImageType.PNG;
        } 
      } 
      if (i != 1380533830)
        return ImageHeaderParser.ImageType.UNKNOWN; 
      endOfFileException.skip(4L);
      if ((endOfFileException.getUInt16() << 16 | endOfFileException.getUInt16()) != 1464156752)
        return ImageHeaderParser.ImageType.UNKNOWN; 
      i = endOfFileException.getUInt16() << 16 | endOfFileException.getUInt16();
      if ((i & 0xFFFFFF00) != 1448097792)
        return ImageHeaderParser.ImageType.UNKNOWN; 
      i &= 0xFF;
      if (i == 88) {
        endOfFileException.skip(4L);
        if ((endOfFileException.getUInt8() & 0x10) != 0) {
          null = ImageHeaderParser.ImageType.WEBP_A;
        } else {
          null = ImageHeaderParser.ImageType.WEBP;
        } 
        return null;
      } 
      if (i == 76) {
        null.skip(4L);
        if ((null.getUInt8() & 0x8) != 0) {
          null = ImageHeaderParser.ImageType.WEBP_A;
        } else {
          null = ImageHeaderParser.ImageType.WEBP;
        } 
        return null;
      } 
      return ImageHeaderParser.ImageType.WEBP;
    } catch (EndOfFileException endOfFileException) {
      return ImageHeaderParser.ImageType.UNKNOWN;
    } 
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
  
  private int moveToExifSegmentAndGetLength(Reader paramReader) throws IOException {
    while (true) {
      short s = paramReader.getUInt8();
      if (s != 255) {
        if (Log.isLoggable("DfltImageHeaderParser", 3))
          Log.d("DfltImageHeaderParser", "Unknown segmentId=" + s); 
        return -1;
      } 
      s = paramReader.getUInt8();
      if (s == 218)
        return -1; 
      if (s == 217) {
        if (Log.isLoggable("DfltImageHeaderParser", 3))
          Log.d("DfltImageHeaderParser", "Found MARKER_EOI in exif segment"); 
        return -1;
      } 
      int i = paramReader.getUInt16() - 2;
      if (s != 225) {
        long l1 = i;
        long l2 = paramReader.skip(l1);
        if (l2 != l1) {
          if (Log.isLoggable("DfltImageHeaderParser", 3))
            Log.d("DfltImageHeaderParser", "Unable to skip enough data, type: " + s + ", wanted to skip: " + i + ", but actually skipped: " + l2); 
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
    if (s != 18761) {
      if (s != 19789) {
        if (Log.isLoggable("DfltImageHeaderParser", 3))
          Log.d("DfltImageHeaderParser", "Unknown endianness = " + s); 
        byteOrder = ByteOrder.BIG_ENDIAN;
      } else {
        byteOrder = ByteOrder.BIG_ENDIAN;
      } 
    } else {
      byteOrder = ByteOrder.LITTLE_ENDIAN;
    } 
    paramRandomAccessReader.order(byteOrder);
    int j = paramRandomAccessReader.getInt32(i + 4) + i;
    s = paramRandomAccessReader.getInt16(j);
    for (i = 0; i < s; i++) {
      int k = calcTagOffset(j, i);
      short s1 = paramRandomAccessReader.getInt16(k);
      if (s1 == 274) {
        short s2 = paramRandomAccessReader.getInt16(k + 2);
        if (s2 < 1 || s2 > 12) {
          if (Log.isLoggable("DfltImageHeaderParser", 3))
            Log.d("DfltImageHeaderParser", "Got invalid format code = " + s2); 
        } else {
          int m = paramRandomAccessReader.getInt32(k + 4);
          if (m < 0) {
            if (Log.isLoggable("DfltImageHeaderParser", 3))
              Log.d("DfltImageHeaderParser", "Negative tiff component count"); 
          } else {
            if (Log.isLoggable("DfltImageHeaderParser", 3))
              Log.d("DfltImageHeaderParser", "Got tagIndex=" + i + " tagType=" + s1 + " formatCode=" + s2 + " componentCount=" + m); 
            m += BYTES_PER_FORMAT[s2];
            if (m > 4) {
              if (Log.isLoggable("DfltImageHeaderParser", 3))
                Log.d("DfltImageHeaderParser", "Got byte count > 4, not orientation, continuing, formatCode=" + s2); 
            } else {
              int n = k + 8;
              if (n < 0 || n > paramRandomAccessReader.length()) {
                if (Log.isLoggable("DfltImageHeaderParser", 3))
                  Log.d("DfltImageHeaderParser", "Illegal tagValueOffset=" + n + " tagType=" + s1); 
              } else if (m < 0 || m + n > paramRandomAccessReader.length()) {
                if (Log.isLoggable("DfltImageHeaderParser", 3))
                  Log.d("DfltImageHeaderParser", "Illegal number of bytes for TI tag data tagType=" + s1); 
              } else {
                return paramRandomAccessReader.getInt16(n);
              } 
            } 
          } 
        } 
      } 
    } 
    return -1;
  }
  
  private int parseExifSegment(Reader paramReader, byte[] paramArrayOfbyte, int paramInt) throws IOException {
    int i = paramReader.read(paramArrayOfbyte, paramInt);
    if (i != paramInt) {
      if (Log.isLoggable("DfltImageHeaderParser", 3))
        Log.d("DfltImageHeaderParser", "Unable to read exif segment data, length: " + paramInt + ", actually read: " + i); 
      return -1;
    } 
    if (hasJpegExifPreamble(paramArrayOfbyte, paramInt))
      return parseExifSegment(new RandomAccessReader(paramArrayOfbyte, paramInt)); 
    if (Log.isLoggable("DfltImageHeaderParser", 3))
      Log.d("DfltImageHeaderParser", "Missing jpeg exif preamble"); 
    return -1;
  }
  
  public int getOrientation(InputStream paramInputStream, ArrayPool paramArrayPool) throws IOException {
    return getOrientation(new StreamReader((InputStream)Preconditions.checkNotNull(paramInputStream)), (ArrayPool)Preconditions.checkNotNull(paramArrayPool));
  }
  
  public int getOrientation(ByteBuffer paramByteBuffer, ArrayPool paramArrayPool) throws IOException {
    return getOrientation(new ByteBufferReader((ByteBuffer)Preconditions.checkNotNull(paramByteBuffer)), (ArrayPool)Preconditions.checkNotNull(paramArrayPool));
  }
  
  public ImageHeaderParser.ImageType getType(InputStream paramInputStream) throws IOException {
    return getType(new StreamReader((InputStream)Preconditions.checkNotNull(paramInputStream)));
  }
  
  public ImageHeaderParser.ImageType getType(ByteBuffer paramByteBuffer) throws IOException {
    return getType(new ByteBufferReader((ByteBuffer)Preconditions.checkNotNull(paramByteBuffer)));
  }
  
  private static final class ByteBufferReader implements Reader {
    private final ByteBuffer byteBuffer;
    
    ByteBufferReader(ByteBuffer param1ByteBuffer) {
      this.byteBuffer = param1ByteBuffer;
      param1ByteBuffer.order(ByteOrder.BIG_ENDIAN);
    }
    
    public int getUInt16() throws DefaultImageHeaderParser.Reader.EndOfFileException {
      return getUInt8() << 8 | getUInt8();
    }
    
    public short getUInt8() throws DefaultImageHeaderParser.Reader.EndOfFileException {
      if (this.byteBuffer.remaining() >= 1)
        return (short)(this.byteBuffer.get() & 0xFF); 
      throw new DefaultImageHeaderParser.Reader.EndOfFileException();
    }
    
    public int read(byte[] param1ArrayOfbyte, int param1Int) {
      param1Int = Math.min(param1Int, this.byteBuffer.remaining());
      if (param1Int == 0)
        return -1; 
      this.byteBuffer.get(param1ArrayOfbyte, 0, param1Int);
      return param1Int;
    }
    
    public long skip(long param1Long) {
      int i = (int)Math.min(this.byteBuffer.remaining(), param1Long);
      ByteBuffer byteBuffer = this.byteBuffer;
      byteBuffer.position(byteBuffer.position() + i);
      return i;
    }
  }
  
  private static final class RandomAccessReader {
    private final ByteBuffer data;
    
    RandomAccessReader(byte[] param1ArrayOfbyte, int param1Int) {
      this.data = (ByteBuffer)ByteBuffer.wrap(param1ArrayOfbyte).order(ByteOrder.BIG_ENDIAN).limit(param1Int);
    }
    
    private boolean isAvailable(int param1Int1, int param1Int2) {
      boolean bool;
      if (this.data.remaining() - param1Int1 >= param1Int2) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    short getInt16(int param1Int) {
      byte b;
      if (isAvailable(param1Int, 2)) {
        b = this.data.getShort(param1Int);
      } else {
        b = -1;
      } 
      return b;
    }
    
    int getInt32(int param1Int) {
      if (isAvailable(param1Int, 4)) {
        param1Int = this.data.getInt(param1Int);
      } else {
        param1Int = -1;
      } 
      return param1Int;
    }
    
    int length() {
      return this.data.remaining();
    }
    
    void order(ByteOrder param1ByteOrder) {
      this.data.order(param1ByteOrder);
    }
  }
  
  private static interface Reader {
    int getUInt16() throws IOException;
    
    short getUInt8() throws IOException;
    
    int read(byte[] param1ArrayOfbyte, int param1Int) throws IOException;
    
    long skip(long param1Long) throws IOException;
    
    public static final class EndOfFileException extends IOException {
      private static final long serialVersionUID = 1L;
      
      EndOfFileException() {
        super("Unexpectedly reached end of a file");
      }
    }
  }
  
  public static final class EndOfFileException extends IOException {
    private static final long serialVersionUID = 1L;
    
    EndOfFileException() {
      super("Unexpectedly reached end of a file");
    }
  }
  
  private static final class StreamReader implements Reader {
    private final InputStream is;
    
    StreamReader(InputStream param1InputStream) {
      this.is = param1InputStream;
    }
    
    public int getUInt16() throws IOException {
      return getUInt8() << 8 | getUInt8();
    }
    
    public short getUInt8() throws IOException {
      int i = this.is.read();
      if (i != -1)
        return (short)i; 
      throw new DefaultImageHeaderParser.Reader.EndOfFileException();
    }
    
    public int read(byte[] param1ArrayOfbyte, int param1Int) throws IOException {
      int k;
      int j = 0;
      int i = 0;
      while (true) {
        k = i;
        if (j < param1Int) {
          i = this.is.read(param1ArrayOfbyte, j, param1Int - j);
          k = i;
          if (i != -1) {
            j += i;
            continue;
          } 
        } 
        break;
      } 
      if (j != 0 || k != -1)
        return j; 
      throw new DefaultImageHeaderParser.Reader.EndOfFileException();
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\resource\bitmap\DefaultImageHeaderParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */