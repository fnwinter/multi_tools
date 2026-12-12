package com.yalantis.ucrop.task;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.net.Uri;
import android.os.AsyncTask;
import android.util.Log;
import com.yalantis.ucrop.OkHttpClientStore;
import com.yalantis.ucrop.callback.BitmapLoadCallback;
import com.yalantis.ucrop.model.ExifInfo;
import com.yalantis.ucrop.util.BitmapLoadUtils;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okio.BufferedSource;

public class BitmapLoadTask extends AsyncTask<Void, Void, BitmapLoadTask.BitmapWorkerResult> {
  private static final String TAG = "BitmapWorkerTask";
  
  private final BitmapLoadCallback mBitmapLoadCallback;
  
  private final WeakReference<Context> mContext;
  
  private Uri mInputUri;
  
  private Uri mOutputUri;
  
  private final int mRequiredHeight;
  
  private final int mRequiredWidth;
  
  public BitmapLoadTask(Context paramContext, Uri paramUri1, Uri paramUri2, int paramInt1, int paramInt2, BitmapLoadCallback paramBitmapLoadCallback) {
    this.mContext = new WeakReference<>(paramContext);
    this.mInputUri = paramUri1;
    this.mOutputUri = paramUri2;
    this.mRequiredWidth = paramInt1;
    this.mRequiredHeight = paramInt2;
    this.mBitmapLoadCallback = paramBitmapLoadCallback;
  }
  
  private void downloadFile(Uri paramUri1, Uri paramUri2) throws NullPointerException, IOException {
    Log.d("BitmapWorkerTask", "downloadFile");
    if (paramUri2 != null) {
      Context context = this.mContext.get();
      if (context != null) {
        Exception exception;
        OkHttpClient okHttpClient = OkHttpClientStore.INSTANCE.getClient();
        BufferedSource bufferedSource = null;
        Uri uri = null;
        try {
          Uri uri1;
          Request.Builder builder = new Request.Builder();
          this();
        } finally {
          exception = null;
          paramUri2 = null;
        } 
        BitmapLoadUtils.close((Closeable)bufferedSource);
        BitmapLoadUtils.close((Closeable)paramUri2);
        if (paramUri1 != null)
          BitmapLoadUtils.close((Closeable)paramUri1.body()); 
        okHttpClient.dispatcher().cancelAll();
        this.mInputUri = this.mOutputUri;
        throw exception;
      } 
      throw new NullPointerException("Context is null");
    } 
    throw new NullPointerException("Output Uri is null - cannot download image");
  }
  
  private void processInputUri() throws NullPointerException, IOException {
    String str = this.mInputUri.getScheme();
    Log.d("BitmapWorkerTask", "Uri scheme: " + str);
    if ("http".equals(str) || "https".equals(str)) {
      try {
        downloadFile(this.mInputUri, this.mOutputUri);
        return;
      } catch (NullPointerException nullPointerException) {
      
      } catch (IOException iOException) {}
      Log.e("BitmapWorkerTask", "Downloading failed", iOException);
      throw iOException;
    } 
    if (!"file".equals(iOException) && !"content".equals(iOException)) {
      Log.e("BitmapWorkerTask", "Invalid Uri scheme " + iOException);
      throw new IllegalArgumentException("Invalid Uri scheme" + iOException);
    } 
  }
  
  protected BitmapWorkerResult doInBackground(Void... paramVarArgs) {
    Context context = this.mContext.get();
    if (context == null)
      return new BitmapWorkerResult(new NullPointerException("context is null")); 
    if (this.mInputUri == null)
      return new BitmapWorkerResult(new NullPointerException("Input Uri cannot be null")); 
    try {
      processInputUri();
      BitmapFactory.Options options = new BitmapFactory.Options();
      options.inJustDecodeBounds = true;
      try {
        BitmapFactory.decodeStream(context.getContentResolver().openInputStream(this.mInputUri), null, options);
        options.inSampleSize = BitmapLoadUtils.computeSize(options.outWidth, options.outHeight);
      } catch (Exception null) {
        exception.printStackTrace();
      } 
      int i = 0;
      options.inJustDecodeBounds = false;
      paramVarArgs = null;
      while (!i) {
        Bitmap bitmap;
        Void[] arrayOfVoid = paramVarArgs;
        try {
          Bitmap bitmap1;
          InputStream inputStream = context.getContentResolver().openInputStream(this.mInputUri);
          try {
            Bitmap bitmap2 = BitmapFactory.decodeStream(inputStream, null, options);
            bitmap1 = bitmap2;
            if (options.outWidth != -1) {
              bitmap1 = bitmap2;
              int m = options.outHeight;
              if (m != -1) {
                Bitmap bitmap3 = bitmap2;
                BitmapLoadUtils.close(inputStream);
                bitmap3 = bitmap2;
                boolean bool = BitmapLoadUtils.checkSize(bitmap2, options);
                if (bool) {
                  bitmap1 = bitmap2;
                  continue;
                } 
                i = 1;
                bitmap1 = bitmap2;
                continue;
              } 
            } 
            bitmap1 = bitmap2;
            BitmapWorkerResult bitmapWorkerResult = new BitmapWorkerResult();
            bitmap1 = bitmap2;
            IllegalArgumentException illegalArgumentException = new IllegalArgumentException();
            bitmap1 = bitmap2;
            StringBuilder stringBuilder = new StringBuilder();
            bitmap1 = bitmap2;
            this();
            bitmap1 = bitmap2;
            this(stringBuilder.append("Bounds for bitmap could not be retrieved from the Uri: [").append(this.mInputUri).append("]").toString());
            bitmap1 = bitmap2;
            return bitmapWorkerResult;
          } finally {
            bitmap = bitmap1;
            BitmapLoadUtils.close(inputStream);
            bitmap = bitmap1;
          } 
        } catch (OutOfMemoryError outOfMemoryError) {
          Log.e("BitmapWorkerTask", "doInBackground: BitmapFactory.decodeFileDescriptor: ", outOfMemoryError);
          options.inSampleSize *= 2;
          Bitmap bitmap1 = bitmap;
        } catch (IOException null) {
          Log.e("BitmapWorkerTask", "doInBackground: ImageDecoder.createSource: ", exception);
          return new BitmapWorkerResult(new IllegalArgumentException("Bitmap could not be decoded from the Uri: [" + this.mInputUri + "]", exception));
        } 
      } 
      if (exception == null)
        return new BitmapWorkerResult(new IllegalArgumentException("Bitmap could not be decoded from the Uri: [" + this.mInputUri + "]")); 
      i = BitmapLoadUtils.getExifOrientation(context, this.mInputUri);
      int k = BitmapLoadUtils.exifToDegrees(i);
      int j = BitmapLoadUtils.exifToTranslation(i);
      ExifInfo exifInfo = new ExifInfo(i, k, j);
      Matrix matrix = new Matrix();
      if (k != 0)
        matrix.preRotate(k); 
      if (j != 1)
        matrix.postScale(j, 1.0F); 
      return !matrix.isIdentity() ? new BitmapWorkerResult(BitmapLoadUtils.transformBitmap((Bitmap)exception, matrix), exifInfo) : new BitmapWorkerResult((Bitmap)exception, exifInfo);
    } catch (NullPointerException null) {
    
    } catch (IOException exception) {}
    return new BitmapWorkerResult(exception);
  }
  
  protected void onPostExecute(BitmapWorkerResult paramBitmapWorkerResult) {
    if (paramBitmapWorkerResult.mBitmapWorkerException == null) {
      this.mBitmapLoadCallback.onBitmapLoaded(paramBitmapWorkerResult.mBitmapResult, paramBitmapWorkerResult.mExifInfo, this.mInputUri, this.mOutputUri);
    } else {
      this.mBitmapLoadCallback.onFailure(paramBitmapWorkerResult.mBitmapWorkerException);
    } 
  }
  
  public static class BitmapWorkerResult {
    Bitmap mBitmapResult;
    
    Exception mBitmapWorkerException;
    
    ExifInfo mExifInfo;
    
    public BitmapWorkerResult(Bitmap param1Bitmap, ExifInfo param1ExifInfo) {
      this.mBitmapResult = param1Bitmap;
      this.mExifInfo = param1ExifInfo;
    }
    
    public BitmapWorkerResult(Exception param1Exception) {
      this.mBitmapWorkerException = param1Exception;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\task\BitmapLoadTask.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */