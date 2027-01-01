package vn.nhetenh;

import android.content.Context;
import android.util.AtomicFile;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;

/** Nhat ky cac thay doi da ap dung, dung de hoan tac. Luu tai filesDir/actions.json. */
public final class ActionLog {

    public static final class Entry {
        public long time;
        public int kind;
        public String pkg;
        public String label;
        public String prev;
        public boolean undone;
    }

    private ActionLog() { }

    private static File file(Context c) { return new File(c.getFilesDir(), "actions.json"); }

    public static synchronized List<Entry> list(Context c) {
        List<Entry> entries = read(c);
        return entries != null ? entries : new ArrayList<>();
    }

    // Không ghi đè lịch sử nếu đọc thất bại.
    private static List<Entry> read(Context c) {
        List<Entry> out = new ArrayList<>();
        File f = file(c);
        if (!f.exists() && !new File(f.getPath() + ".bak").exists()) return out;
        try {
            byte[] b = new AtomicFile(f).readFully();
            JSONArray arr = new JSONArray(new String(b, "UTF-8"));
            for (int i = arr.length() - 1; i >= 0; i--) {
                JSONObject o = arr.getJSONObject(i);
                Entry e = new Entry();
                e.time = o.getLong("t");
                e.kind = o.getInt("k");
                e.pkg = o.getString("p");
                e.label = o.optString("l", e.pkg);
                e.prev = o.optString("v", "");
                e.undone = o.optBoolean("u", false);
                out.add(e);
            }
        } catch (Exception ignored) { return null; }
        return out;
    }

    private static boolean save(Context c, List<Entry> newestFirst) {
        AtomicFile log = new AtomicFile(file(c));
        FileOutputStream out = null;
        try {
            JSONArray arr = new JSONArray();
            for (int i = newestFirst.size() - 1; i >= 0; i--) {
                Entry e = newestFirst.get(i);
                JSONObject o = new JSONObject();
                o.put("t", e.time); o.put("k", e.kind); o.put("p", e.pkg);
                o.put("l", e.label); o.put("v", e.prev); o.put("u", e.undone);
                arr.put(o);
            }
            out = log.startWrite();
            byte[] expected = arr.toString().getBytes("UTF-8");
            out.write(expected);
            out.getFD().sync();
            log.finishWrite(out);
            out = null;
            // AtomicFile có thể chỉ ghi log khi đổi tên thất bại. Kiểm tra lại trước khi đổi hệ thống.
            return java.util.Arrays.equals(log.readFully(), expected);
        } catch (Exception ignored) {
            if (out != null) log.failWrite(out);
            return false;
        }
    }

    public static synchronized boolean add(Context c, Entry e) {
        List<Entry> l = read(c);
        if (l == null) return false;
        for (Entry old : l) {
            if (old.kind == e.kind && old.pkg.equals(e.pkg) && old.time >= e.time) e.time = old.time + 1;
        }
        l.add(0, e);
        return save(c, l);
    }

    public static synchronized boolean store(Context c, Entry entry) {
        List<Entry> l = read(c);
        if (l == null) return false;
        for (Entry e : l) {
            if (e.time == entry.time && e.kind == entry.kind && e.pkg.equals(entry.pkg)) {
                e.prev = entry.prev;
                e.undone = entry.undone;
                return save(c, l);
            }
        }
        return false;
    }

    public static synchronized boolean markUndone(Context c, long time, int kind, String pkg) {
        List<Entry> l = read(c);
        if (l == null) return false;
        for (Entry e : l) {
            if (e.time == time && e.kind == kind && e.pkg.equals(pkg)) e.undone = true;
        }
        return save(c, l);
    }
}
