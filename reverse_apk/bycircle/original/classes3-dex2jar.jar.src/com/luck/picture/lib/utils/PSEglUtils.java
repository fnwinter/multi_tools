package com.luck.picture.lib.utils;

import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.opengl.GLES10;
import android.opengl.GLES20;
import android.util.Log;
import javax.microedition.khronos.egl.EGL10;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.egl.EGLContext;
import javax.microedition.khronos.egl.EGLDisplay;
import javax.microedition.khronos.egl.EGLSurface;

public class PSEglUtils {
  private static final String TAG = "EglUtils";
  
  private static int getMaxTextureEgl10() {
    EGL10 eGL10 = (EGL10)EGLContext.getEGL();
    EGLDisplay eGLDisplay = eGL10.eglGetDisplay(EGL10.EGL_DEFAULT_DISPLAY);
    eGL10.eglInitialize(eGLDisplay, new int[2]);
    EGLConfig[] arrayOfEGLConfig = new EGLConfig[1];
    int[] arrayOfInt1 = new int[1];
    eGL10.eglChooseConfig(eGLDisplay, new int[] { 12351, 12430, 12329, 0, 12339, 1, 12344 }, arrayOfEGLConfig, 1, arrayOfInt1);
    if (arrayOfInt1[0] == 0)
      return 0; 
    EGLConfig eGLConfig = arrayOfEGLConfig[0];
    EGLSurface eGLSurface = eGL10.eglCreatePbufferSurface(eGLDisplay, eGLConfig, new int[] { 12375, 64, 12374, 64, 12344 });
    EGLContext eGLContext = eGL10.eglCreateContext(eGLDisplay, eGLConfig, EGL10.EGL_NO_CONTEXT, new int[] { 12440, 1, 12344 });
    eGL10.eglMakeCurrent(eGLDisplay, eGLSurface, eGLSurface, eGLContext);
    int[] arrayOfInt2 = new int[1];
    GLES10.glGetIntegerv(3379, arrayOfInt2, 0);
    eGL10.eglMakeCurrent(eGLDisplay, EGL10.EGL_NO_SURFACE, EGL10.EGL_NO_SURFACE, EGL10.EGL_NO_CONTEXT);
    eGL10.eglDestroySurface(eGLDisplay, eGLSurface);
    eGL10.eglDestroyContext(eGLDisplay, eGLContext);
    eGL10.eglTerminate(eGLDisplay);
    return arrayOfInt2[0];
  }
  
  private static int getMaxTextureEgl14() {
    EGLDisplay eGLDisplay = EGL14.eglGetDisplay(0);
    int[] arrayOfInt1 = new int[2];
    EGL14.eglInitialize(eGLDisplay, arrayOfInt1, 0, arrayOfInt1, 1);
    EGLConfig[] arrayOfEGLConfig = new EGLConfig[1];
    arrayOfInt1 = new int[1];
    EGL14.eglChooseConfig(eGLDisplay, new int[] { 12351, 12430, 12329, 0, 12352, 4, 12339, 1, 12344 }, 0, arrayOfEGLConfig, 0, 1, arrayOfInt1, 0);
    if (arrayOfInt1[0] == 0)
      return 0; 
    EGLConfig eGLConfig = arrayOfEGLConfig[0];
    EGLSurface eGLSurface = EGL14.eglCreatePbufferSurface(eGLDisplay, eGLConfig, new int[] { 12375, 64, 12374, 64, 12344 }, 0);
    EGLContext eGLContext = EGL14.eglCreateContext(eGLDisplay, eGLConfig, EGL14.EGL_NO_CONTEXT, new int[] { 12440, 2, 12344 }, 0);
    EGL14.eglMakeCurrent(eGLDisplay, eGLSurface, eGLSurface, eGLContext);
    int[] arrayOfInt2 = new int[1];
    GLES20.glGetIntegerv(3379, arrayOfInt2, 0);
    EGL14.eglMakeCurrent(eGLDisplay, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT);
    EGL14.eglDestroySurface(eGLDisplay, eGLSurface);
    EGL14.eglDestroyContext(eGLDisplay, eGLContext);
    EGL14.eglTerminate(eGLDisplay);
    return arrayOfInt2[0];
  }
  
  public static int getMaxTextureSize() {
    try {
      return getMaxTextureEgl14();
    } catch (Exception exception) {
      Log.d("EglUtils", "getMaxTextureSize: ", exception);
      return 0;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\PSEglUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */