package boox.shortcuts;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Toast;

/** Opens BOOX Notes. NoteActivity isn't exported, so ask the BOOX home to switch to its Notes tab. */
public class Notes extends Activity {
    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        start(this, new Intent("com.onyx.intent.action.MAIN_ACTIVITY").setPackage("com.onyx")
                .putExtra("json", "{\"action\":\"OPEN_NOTE\"}"));
    }

    static void start(Activity a, Intent i) {
        try {
            a.startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        } catch (RuntimeException e) { // not a BOOX, or firmware changed the entry point
            Toast.makeText(a, "Can't open: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
        a.finish();
    }
}
