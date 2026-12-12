package com.luck.picture.lib.utils;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import android.text.TextUtils;
import com.luck.picture.lib.basic.PictureContentResolver;
import com.luck.picture.lib.config.PictureMimeType;
import com.luck.picture.lib.interfaces.OnCallbackListener;
import com.luck.picture.lib.thread.PictureThreadUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.net.URL;

public class DownloadFileUtils {
  public static void saveLocalFile(final Context context, final String path, final String mimeType, final OnCallbackListener<String> listener) {
    PictureThreadUtils.executeByIo((PictureThreadUtils.Task)new PictureThreadUtils.SimpleTask<String>() {
          final Context val$context;
          
          final OnCallbackListener val$listener;
          
          final String val$mimeType;
          
          final String val$path;
          
          public String doInBackground() {
            try {
              Uri uri;
              StringBuilder stringBuilder;
              ContentValues contentValues = new ContentValues();
              this();
              String str = ValueOf.toString(Long.valueOf(System.currentTimeMillis()));
              boolean bool = PictureMimeType.isHasAudio(mimeType);
              if (bool) {
                String str1;
                contentValues.put("_display_name", DateUtils.getCreateFileName("AUD_"));
                if (TextUtils.isEmpty(mimeType) || mimeType.startsWith("video") || mimeType.startsWith("image")) {
                  str1 = "audio/mpeg";
                } else {
                  str1 = mimeType;
                } 
                contentValues.put("mime_type", str1);
                if (SdkVersionUtils.isQ()) {
                  contentValues.put("datetaken", str);
                  contentValues.put("relative_path", Environment.DIRECTORY_MUSIC);
                } else {
                  File file;
                  if (TextUtils.equals(Environment.getExternalStorageState(), "mounted")) {
                    file = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MUSIC);
                  } else {
                    file = new File(FileDirMap.getFileDirPath(context, 3));
                  } 
                  stringBuilder = new StringBuilder();
                  this();
                  contentValues.put("_data", stringBuilder.append(file.getAbsolutePath()).append(File.separator).append(DateUtils.getCreateFileName("AUD_")).append(".amr").toString());
                } 
                uri = context.getContentResolver().insert(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, contentValues);
              } else {
                bool = PictureMimeType.isHasVideo(mimeType);
                if (bool) {
                  String str1;
                  contentValues.put("_display_name", DateUtils.getCreateFileName("VID_"));
                  if (TextUtils.isEmpty(mimeType) || mimeType.startsWith("audio") || mimeType.startsWith("image")) {
                    str1 = "video/mp4";
                  } else {
                    str1 = mimeType;
                  } 
                  contentValues.put("mime_type", str1);
                  if (SdkVersionUtils.isQ()) {
                    contentValues.put("datetaken", (String)stringBuilder);
                    contentValues.put("relative_path", Environment.DIRECTORY_MOVIES);
                  } else {
                    File file;
                    if (TextUtils.equals(Environment.getExternalStorageState(), "mounted")) {
                      file = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MOVIES);
                    } else {
                      file = new File(FileDirMap.getFileDirPath(context, 2));
                    } 
                    stringBuilder = new StringBuilder();
                    this();
                    contentValues.put("_data", stringBuilder.append(file.getAbsolutePath()).append(File.separator).append(DateUtils.getCreateFileName("VID_")).append(".mp4").toString());
                  } 
                  uri = context.getContentResolver().insert(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, contentValues);
                } else {
                  String str1;
                  contentValues.put("_display_name", DateUtils.getCreateFileName("IMG_"));
                  if (TextUtils.isEmpty(mimeType) || mimeType.startsWith("audio") || mimeType.startsWith("video")) {
                    str1 = "image/jpeg";
                  } else {
                    str1 = mimeType;
                  } 
                  contentValues.put("mime_type", str1);
                  if (SdkVersionUtils.isQ()) {
                    contentValues.put("datetaken", (String)stringBuilder);
                    contentValues.put("relative_path", "DCIM/Camera");
                  } else if (PictureMimeType.isHasGif(mimeType) || PictureMimeType.isUrlHasGif(path)) {
                    File file;
                    if (TextUtils.equals(Environment.getExternalStorageState(), "mounted")) {
                      file = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES);
                    } else {
                      file = new File(FileDirMap.getFileDirPath(context, 1));
                    } 
                    stringBuilder = new StringBuilder();
                    this();
                    contentValues.put("_data", stringBuilder.append(file.getAbsolutePath()).append(File.separator).append(DateUtils.getCreateFileName("IMG_")).append(".gif").toString());
                  } 
                  uri = context.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues);
                } 
              } 
              if (uri != null) {
                InputStream inputStream;
                if (PictureMimeType.isHasHttp(path)) {
                  URL uRL = new URL();
                  this(path);
                  inputStream = uRL.openStream();
                } else if (PictureMimeType.isContent(path)) {
                  inputStream = PictureContentResolver.openInputStream(context, Uri.parse(path));
                } else {
                  inputStream = new FileInputStream(path);
                } 
                if (PictureFileUtils.writeFileFromIS(inputStream, PictureContentResolver.openOutputStream(context, uri)))
                  return PictureFileUtils.getPath(context, uri); 
              } 
            } catch (Exception exception) {
              exception.printStackTrace();
            } 
            return null;
          }
          
          public void onSuccess(String param1String) {
            PictureThreadUtils.cancel((PictureThreadUtils.Task)this);
            OnCallbackListener onCallbackListener = listener;
            if (onCallbackListener != null)
              onCallbackListener.onCall(param1String); 
          }
        });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\DownloadFileUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */