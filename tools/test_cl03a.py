"""CL-03A: chạy Actions.java thật trên JDK 17, không gọi lệnh hệ thống."""
import pathlib
import subprocess
import tempfile

src = pathlib.Path(__file__).resolve().parents[1] / "mobile/app/src/main/java/vn/nhetenh/Actions.java"
files = {
    "TextUtils.java": "package android.text; public class TextUtils {public static String join(String d,String[] s){return String.join(d,s);}}",
    "Context.java": "package android.content; public class Context { public Context getApplicationContext(){return this;} }",
    "Build.java": "package android.os; public class Build {public static class VERSION {public static int SDK_INT=34;}}",
    "Check.java": r"""
package vn.nhetenh;
import android.content.Context;
import java.util.*;

class Suggestion {
    static final int DISABLE=1, RESTRICT=2, ANIM=3;
    int kind=ANIM;
    String pkg="_anim", label="test";
}
class Report { static void note(String k,String s) {} }
class ShellClient {
    static class Result {
        int code; String out="";
        boolean ok(){return code==0;}
    }
    static boolean validPkg(String s){return false;}
    static void post(Runnable r){r.run();}
    static void runBackground(Runnable r){r.run();}
    static Result execSync(String cmd){
        String[] parts=cmd.split(" ");
        int i=Check.keys.indexOf(parts[3]);
        Result r=new Result();
        boolean apply=parts[4].equals("0.5");
        Check.calls++;
        if (i==(apply?Check.fail:Check.rollbackFail)) r.code=1;
        else Check.values[i]=Float.parseFloat(parts[4]);
        if (apply && i==Check.crash) throw new Interrupted();
        return r;
    }
}
class Interrupted extends Error {}
class Scanner {
    static float readAnimScale(Context c,String k){return Check.values[Check.keys.indexOf(k)];}
}
class ActionLog {
    static class Entry {
        long time; int kind; String pkg,label,prev; boolean undone;
    }
    static Entry saved;
    static boolean add(Context c,Entry e){return store(c,e);}
    static boolean store(Context c,Entry e){
        if (++Check.writes==Check.diskFail) return false;
        saved=new Entry(); saved.time=e.time; saved.kind=e.kind; saved.pkg=e.pkg;
        saved.prev=e.prev; saved.undone=e.undone; return true;
    }
    static boolean markUndone(Context c,long time,int kind,String pkg){
        saved.undone=true; return true;
    }
}
public class Check {
    static final List<String> keys=List.of("window_animation_scale","transition_animation_scale","animator_duration_scale");
    static final float[] original={1f,1.5f,2f};
    static float[] values;
    static boolean partial;
    static int fail,rollbackFail,crash,diskFail,writes,calls,ok,bad;
    static Context ctx=new Context();
    static void reset(){
        values=original.clone(); ActionLog.saved=null;
        fail=rollbackFail=crash=diskFail=-1; calls=writes=ok=bad=0;
    }
    static void apply(){
        Actions.applyAsync(ctx,List.of(new Suggestion()),(i,n)->{},(a,b,p)->{ok=a;bad=b;partial=p;});
    }
    static void undo(){
        Actions.undoAsync(ctx,List.of(ActionLog.saved),(i,n)->{},(a,b)->{ok=a;bad=b;});
    }
    static void require(boolean condition,String msg){
        if(!condition) throw new AssertionError(msg+" "+Arrays.toString(values));
    }
    public static void main(String[] args){
        for(int i=2;i>=0;i--){
            reset();fail=i;apply();
            require(bad==1 && ok==0 && Arrays.equals(values,original),"apply failure "+i);
        }
        reset();apply();require(ok==1 && calls==3,"success");
        undo();require(ok==1 && Arrays.equals(values,original) && ActionLog.saved.undone,"undo");
        reset();fail=2;rollbackFail=0;apply();
        require(bad==1 && partial && ActionLog.saved!=null && !ActionLog.saved.undone,"pending");
        values[2]=3f;rollbackFail=-1;undo();
        require(ok==1 && values[0]==1 && values[1]==1.5 && values[2]==3,"retry only changed keys");
        for(int i=0;i<3;i++){
            reset();crash=i;
            try{apply();throw new AssertionError("expected interruption");}catch(Interrupted expected){}
            require(ActionLog.saved!=null && !ActionLog.saved.undone,"missing journal");
            undo();require(Arrays.equals(values,original),"interrupted "+i);
            reset();diskFail=i+1;apply();
            require(bad==1 && Arrays.equals(values,original),"disk failure "+i);
            if(i==0)require(calls==0,"write without log");
        }
        reset();values[1]=Float.NaN;apply();
        require(bad==1 && values[0]==1 && Float.isNaN(values[1]),"read failure");
        reset();values[1]=0.5f;apply();values[1]=3f;undo();
        require(ok==1 && values[1]==3f,"unchanged key");
        reset();ActionLog.saved=new ActionLog.Entry();
        ActionLog.saved.kind=Suggestion.ANIM;ActionLog.saved.prev="1.0,1.5,2.0,";
        Arrays.fill(values,0.5f);undo();
        require(ok==1 && Arrays.equals(values,original),"legacy");
        System.out.println("CL-03A OK");
    }
}
"""
}
with tempfile.TemporaryDirectory() as tmp:
    for name, text in files.items():
        (pathlib.Path(tmp) / name).write_text(text, encoding="utf-8")
    subprocess.run(["javac", "-encoding", "UTF-8", "-d", tmp, str(src), *files], cwd=tmp, check=True)
    subprocess.run(["java", "-cp", tmp, "vn.nhetenh.Check"], check=True)
