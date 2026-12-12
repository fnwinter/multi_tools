package com.bumptech.glide.load;

import com.bumptech.glide.load.data.ParcelFileDescriptorRewinder;
import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import com.bumptech.glide.load.resource.bitmap.RecyclableBufferedInputStream;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.List;

public final class ImageHeaderParserUtils {
  private static final int MARK_READ_LIMIT = 5242880;
  
  public static int getOrientation(List<ImageHeaderParser> paramList, final ParcelFileDescriptorRewinder parcelFileDescriptorRewinder, final ArrayPool byteArrayPool) throws IOException {
    return getOrientationInternal(paramList, new OrientationReader() {
          final ArrayPool val$byteArrayPool;
          
          final ParcelFileDescriptorRewinder val$parcelFileDescriptorRewinder;
          
          public int getOrientation(ImageHeaderParser param1ImageHeaderParser) throws IOException {
            RecyclableBufferedInputStream recyclableBufferedInputStream = null;
            try {
              RecyclableBufferedInputStream recyclableBufferedInputStream1 = new RecyclableBufferedInputStream();
              FileInputStream fileInputStream = new FileInputStream();
              this(parcelFileDescriptorRewinder.rewindAndGet().getFileDescriptor());
              this(fileInputStream, byteArrayPool);
              try {
                int i = param1ImageHeaderParser.getOrientation((InputStream)recyclableBufferedInputStream1, byteArrayPool);
              } finally {
                param1ImageHeaderParser = null;
              } 
            } finally {}
            if (recyclableBufferedInputStream != null)
              try {
                recyclableBufferedInputStream.close();
              } catch (IOException iOException) {} 
            parcelFileDescriptorRewinder.rewindAndGet();
            throw param1ImageHeaderParser;
          }
        });
  }
  
  public static int getOrientation(List<ImageHeaderParser> paramList, InputStream paramInputStream, final ArrayPool byteArrayPool) throws IOException {
    final RecyclableBufferedInputStream finalIs;
    if (paramInputStream == null)
      return -1; 
    InputStream inputStream = paramInputStream;
    if (!paramInputStream.markSupported())
      recyclableBufferedInputStream = new RecyclableBufferedInputStream(paramInputStream, byteArrayPool); 
    recyclableBufferedInputStream.mark(5242880);
    return getOrientationInternal(paramList, new OrientationReader() {
          final ArrayPool val$byteArrayPool;
          
          final InputStream val$finalIs;
          
          public int getOrientation(ImageHeaderParser param1ImageHeaderParser) throws IOException {
            try {
              return param1ImageHeaderParser.getOrientation(finalIs, byteArrayPool);
            } finally {
              finalIs.reset();
            } 
          }
        });
  }
  
  private static int getOrientationInternal(List<ImageHeaderParser> paramList, OrientationReader paramOrientationReader) throws IOException {
    int i = paramList.size();
    for (byte b = 0; b < i; b++) {
      int j = paramOrientationReader.getOrientation(paramList.get(b));
      if (j != -1)
        return j; 
    } 
    return -1;
  }
  
  public static ImageHeaderParser.ImageType getType(List<ImageHeaderParser> paramList, final ParcelFileDescriptorRewinder parcelFileDescriptorRewinder, final ArrayPool byteArrayPool) throws IOException {
    return getTypeInternal(paramList, new TypeReader() {
          final ArrayPool val$byteArrayPool;
          
          final ParcelFileDescriptorRewinder val$parcelFileDescriptorRewinder;
          
          public ImageHeaderParser.ImageType getType(ImageHeaderParser param1ImageHeaderParser) throws IOException {
            RecyclableBufferedInputStream recyclableBufferedInputStream = null;
            try {
              RecyclableBufferedInputStream recyclableBufferedInputStream1 = new RecyclableBufferedInputStream();
              FileInputStream fileInputStream = new FileInputStream();
              this(parcelFileDescriptorRewinder.rewindAndGet().getFileDescriptor());
              this(fileInputStream, byteArrayPool);
              try {
                ImageHeaderParser.ImageType imageType = param1ImageHeaderParser.getType((InputStream)recyclableBufferedInputStream1);
              } finally {
                param1ImageHeaderParser = null;
              } 
            } finally {}
            if (recyclableBufferedInputStream != null)
              try {
                recyclableBufferedInputStream.close();
              } catch (IOException iOException) {} 
            parcelFileDescriptorRewinder.rewindAndGet();
            throw param1ImageHeaderParser;
          }
        });
  }
  
  public static ImageHeaderParser.ImageType getType(List<ImageHeaderParser> paramList, InputStream paramInputStream, ArrayPool paramArrayPool) throws IOException {
    final RecyclableBufferedInputStream finalIs;
    if (paramInputStream == null)
      return ImageHeaderParser.ImageType.UNKNOWN; 
    InputStream inputStream = paramInputStream;
    if (!paramInputStream.markSupported())
      recyclableBufferedInputStream = new RecyclableBufferedInputStream(paramInputStream, paramArrayPool); 
    recyclableBufferedInputStream.mark(5242880);
    return getTypeInternal(paramList, new TypeReader() {
          final InputStream val$finalIs;
          
          public ImageHeaderParser.ImageType getType(ImageHeaderParser param1ImageHeaderParser) throws IOException {
            try {
              return param1ImageHeaderParser.getType(finalIs);
            } finally {
              finalIs.reset();
            } 
          }
        });
  }
  
  public static ImageHeaderParser.ImageType getType(List<ImageHeaderParser> paramList, final ByteBuffer buffer) throws IOException {
    return (buffer == null) ? ImageHeaderParser.ImageType.UNKNOWN : getTypeInternal(paramList, new TypeReader() {
          final ByteBuffer val$buffer;
          
          public ImageHeaderParser.ImageType getType(ImageHeaderParser param1ImageHeaderParser) throws IOException {
            return param1ImageHeaderParser.getType(buffer);
          }
        });
  }
  
  private static ImageHeaderParser.ImageType getTypeInternal(List<ImageHeaderParser> paramList, TypeReader paramTypeReader) throws IOException {
    int i = paramList.size();
    for (byte b = 0; b < i; b++) {
      ImageHeaderParser.ImageType imageType = paramTypeReader.getType(paramList.get(b));
      if (imageType != ImageHeaderParser.ImageType.UNKNOWN)
        return imageType; 
    } 
    return ImageHeaderParser.ImageType.UNKNOWN;
  }
  
  private static interface OrientationReader {
    int getOrientation(ImageHeaderParser param1ImageHeaderParser) throws IOException;
  }
  
  private static interface TypeReader {
    ImageHeaderParser.ImageType getType(ImageHeaderParser param1ImageHeaderParser) throws IOException;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\ImageHeaderParserUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */