package boox.shortcuts;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;

/** Opens the BOOX Library. Its LibraryActivity closes itself unless started with this action. */
public class Library extends Activity {
    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        Notes.start(this, new Intent("com.onyx.action.LIBRARY").setPackage("com.onyx"));
    }
}
