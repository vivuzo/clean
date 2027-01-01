package vn.nhetenh;

import android.content.Context;
import android.os.Build;

import java.util.List;

/** Ap dung va hoan tac thay doi qua Shizuku. Moi lenh deu dung ten goi da kiem tra, khong noi chuoi tu nguoi dung. */
public final class Actions {

    /** Gọi trên luồng chính trước khi xử lý mục thứ i (tính từ 1). */
    public interface Step { void onStep(int i, String name); }
    public interface Done { void onDone(int ok, int fail); }

    private Actions() { }

    private static String appops() { return Build.VERSION.SDK_INT >= 26 ? "cmd appops" : "appops"; }
    private static String bgOp() { return Build.VERSION.SDK_INT >= 28 ? "RUN_ANY_IN_BACKGROUND" : "RUN_IN_BACKGROUND"; }

    private static boolean run(String what, String cmd) {
        ShellClient.Result r = ShellClient.execSync(cmd);
        if (!r.ok() && r.code != -2) Report.note("cmd-" + what, "exit " + r.code + ": " + r.out);
        return r.ok();
    }

    private static String[] animKeys() {
        return new String[]{"window_animation_scale", "transition_animation_scale", "animator_duration_scale"};
    }

    public interface ApplyDone { void onDone(int ok, int fail, boolean partial); }

    private static boolean validScale(String value) {
        return value.matches("[0-9]+([.][0-9]+)?");
    }

    // Mỗi vị trí trống là một khóa không cần phục hồi. Đọc được cả bộ ba cũ có dấu phẩy cuối.
    private static boolean restore(Context app, ActionLog.Entry e) {
        String[] keys = animKeys();
        String[] values = e.prev.split(",", -1);
        if (values.length < keys.length) return false;
        boolean pending = false;
        for (int i = 0; i < keys.length; i++) {
            String v = values[i];
            if (v.isEmpty()) continue;
            if (validScale(v) &&
                    ShellClient.execSync("settings put global " + keys[i] + " " + v).ok()) {
                values[i] = "";
            } else {
                pending = true;
            }
        }
        if (!pending) return ActionLog.markUndone(app, e.time, e.kind, e.pkg);
        e.prev = android.text.TextUtils.join(",", values);
        ActionLog.store(app, e);
        return false;
    }

    private enum Outcome { OK, FAILED, PARTIAL }

    private static Outcome animate(Context app, Suggestion s) {
        ActionLog.Entry e = new ActionLog.Entry();
        e.time = System.currentTimeMillis();
        e.kind = s.kind;
        e.pkg = s.pkg;
        e.label = s.label;
        String[] keys = animKeys();
        String[] values = {"", "", ""};
        boolean logged = false;
        for (int i = 0; i < keys.length; i++) {
            float before = Scanner.readAnimScale(app, keys[i]);
            if (before == 0.5f) continue;
            // Ghi bền vững trước mỗi lệnh để vẫn có thể hoàn tác nếu tiến trình bị đóng.
            values[i] = Float.toString(before);
            e.prev = android.text.TextUtils.join(",", values);
            if (!validScale(values[i]) ||
                    !(logged ? ActionLog.store(app, e) : ActionLog.add(app, e))) {
                values[i] = "";
                e.prev = android.text.TextUtils.join(",", values);
                return !logged || restore(app, e) ? Outcome.FAILED : Outcome.PARTIAL;
            }
            logged = true;
            if (!ShellClient.execSync("settings put global " + keys[i] + " 0.5").ok()) {
                if (Scanner.readAnimScale(app, keys[i]) == before) values[i] = "";
                e.prev = android.text.TextUtils.join(",", values);
                return restore(app, e) ? Outcome.FAILED : Outcome.PARTIAL;
            }
        }
        return Outcome.OK;
    }

    public static void applyAsync(Context ctx, List<Suggestion> list, Step step, ApplyDone cb) {
        Context app = ctx.getApplicationContext();
        ShellClient.runBackground(() -> {
            int ok = 0, fail = 0, n = 0;
            boolean partial = false;
            for (Suggestion s : list) {
                int at = ++n;
                ShellClient.post(() -> step.onStep(at, s.label));
                boolean good = false;
                if (s.kind == Suggestion.DISABLE && ShellClient.validPkg(s.pkg)) {
                    good = run("disable", "pm disable-user --user 0 " + s.pkg);
                } else if (s.kind == Suggestion.RESTRICT && ShellClient.validPkg(s.pkg)) {
                    good = run("restrict", appops() + " set " + s.pkg + " " + bgOp() + " ignore");
                } else if (s.kind == Suggestion.ANIM) {
                    Outcome result = animate(app, s);
                    if (result == Outcome.OK) ok++;
                    else fail++;
                    if (result == Outcome.PARTIAL) partial = true;
                    continue;
                }
                if (good) {
                    ActionLog.Entry e = new ActionLog.Entry();
                    e.time = System.currentTimeMillis();
                    e.kind = s.kind;
                    e.pkg = s.pkg;
                    e.label = s.label;
                    e.prev = "";
                    ActionLog.add(app, e);
                    ok++;
                } else {
                    fail++;
                }
            }
            int fo = ok, ff = fail;
            boolean fp = partial;
            ShellClient.post(() -> cb.onDone(fo, ff, fp));
        });
    }

    public static void undoAsync(Context ctx, List<ActionLog.Entry> list, Step step, Done cb) {
        Context app = ctx.getApplicationContext();
        ShellClient.runBackground(() -> {
            int ok = 0, fail = 0, n = 0;
            for (ActionLog.Entry e : list) {
                int at = ++n;
                ShellClient.post(() -> step.onStep(at, e.label));
                if (e.undone) continue;
                boolean good = false;
                if (e.kind == Suggestion.DISABLE && ShellClient.validPkg(e.pkg)) {
                    good = run("enable", "pm enable --user 0 " + e.pkg);
                } else if (e.kind == Suggestion.RESTRICT && ShellClient.validPkg(e.pkg)) {
                    good = run("unrestrict", appops() + " set " + e.pkg + " " + bgOp() + " default");
                } else if (e.kind == Suggestion.ANIM) {
                    if (restore(app, e)) ok++;
                    else fail++;
                    continue;
                }
                if (good) {
                    ActionLog.markUndone(app, e.time, e.kind, e.pkg);
                    ok++;
                } else {
                    fail++;
                }
            }
            int fo = ok, ff = fail;
            ShellClient.post(() -> cb.onDone(fo, ff));
        });
    }
}
