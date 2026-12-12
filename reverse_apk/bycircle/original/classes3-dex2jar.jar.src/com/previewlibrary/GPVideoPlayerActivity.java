package com.previewlibrary;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.media.MediaPlayer;
import android.os.Bundle;
import android.widget.Toast;
import android.widget.VideoView;

public class GPVideoPlayerActivity extends Activity {
  VideoView videoView;
  
  public static void startActivity(Context paramContext, String paramString) {
    Intent intent = new Intent(paramContext, GPVideoPlayerActivity.class);
    intent.putExtra("url", paramString);
    paramContext.startActivity(intent);
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    setContentView(R.layout.activity_gpvideoplayer);
    VideoView videoView = (VideoView)findViewById(R.id.gpVideo);
    this.videoView = videoView;
    videoView.setVideoPath(getIntent().getStringExtra("url"));
    this.videoView.setOnErrorListener(new MediaPlayer.OnErrorListener() {
          final GPVideoPlayerActivity this$0;
          
          public boolean onError(MediaPlayer param1MediaPlayer, int param1Int1, int param1Int2) {
            Toast.makeText((Context)GPVideoPlayerActivity.this, R.string.Playback_failed, 0).show();
            return false;
          }
        });
    this.videoView.start();
  }
  
  protected void onDestroy() {
    super.onDestroy();
    this.videoView.stopPlayback();
  }
  
  protected void onPause() {
    super.onPause();
    this.videoView.pause();
  }
  
  protected void onResume() {
    super.onResume();
    if (!this.videoView.isPlaying())
      this.videoView.start(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\GPVideoPlayerActivity.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */