package com.reandroid.commons.utils.log;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes2.dex */
public class ConsoleUtil {
    private static final int DEFAULT_WIDTH;
    private static final boolean IS_WINDOWS;
    private static boolean issue_logged;
    private static Boolean succeedOnce;

    static {
        String property = System.getProperty("os.name");
        if (property == null) {
            property = "";
        }
        IS_WINDOWS = property.toLowerCase().contains("windows");
        DEFAULT_WIDTH = 80;
    }

    public static int getConsoleWidth() {
        if (IS_WINDOWS) {
            try {
                return attemptMode();
            } catch (Throwable unused) {
                succeedOnce = false;
            }
        } else {
            try {
                return attemptStty();
            } catch (Exception unused2) {
                succeedOnce = false;
            }
        }
        return DEFAULT_WIDTH;
    }

    public static boolean isConsole() {
        Boolean bool = succeedOnce;
        if (bool == null) {
            getConsoleWidth();
            bool = succeedOnce;
        }
        return bool != null && bool.booleanValue();
    }

    public static Boolean getSucceedOnce() {
        return succeedOnce;
    }

    private static int attemptStty() {
        String attemptCommand = attemptCommand(new String[]{"sh", "-c", "stty size < /dev/tty"});
        if (attemptCommand == null) {
            succeedOnce = false;
            return DEFAULT_WIDTH;
        }
        String[] split = attemptCommand.trim().split(" ");
        if (split.length < 2) {
            logWidthIssue(attemptCommand);
            succeedOnce = false;
            return DEFAULT_WIDTH;
        }
        try {
            int parseInt = Integer.parseInt(split[1]);
            if (parseInt > 0) {
                Boolean bool = succeedOnce;
                if (bool != null && bool.booleanValue()) {
                    return parseInt;
                }
                succeedOnce = true;
                return parseInt;
            }
        } catch (NumberFormatException unused) {
        }
        logWidthIssue(attemptCommand);
        succeedOnce = false;
        return DEFAULT_WIDTH;
    }

    private static int attemptMode() {
        int parseInt;
        String attemptCommand = attemptCommand(new String[]{"mode", "con"});
        if (attemptCommand == null) {
            succeedOnce = false;
            return DEFAULT_WIDTH;
        }
        Matcher matcher = Pattern.compile("Columns:\\S*(\\d+)").matcher(attemptCommand);
        if (matcher.find() && (parseInt = Integer.parseInt(matcher.group(1))) > 0) {
            Boolean bool = succeedOnce;
            if (bool != null && bool.booleanValue()) {
                return parseInt;
            }
            succeedOnce = true;
            return parseInt;
        }
        logWidthIssue(attemptCommand);
        succeedOnce = false;
        return DEFAULT_WIDTH;
    }

    public static String attemptCommand(String[] strArr) {
        try {
            Process exec = Runtime.getRuntime().exec(strArr);
            exec.waitFor();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(exec.getInputStream()));
            StringBuffer stringBuffer = null;
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                if (stringBuffer == null) {
                    stringBuffer = new StringBuffer();
                }
                stringBuffer.append(readLine);
            }
            if (stringBuffer != null) {
                return stringBuffer.toString();
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    private static void logWidthIssue(String str) {
        if (issue_logged) {
            return;
        }
        issue_logged = true;
        System.err.println("Failed to parse console width\nPlease create issue at https://github.com/REAndroid/APKEditor\nos.name=" + System.getProperty("os.name") + "\nCommand output=" + str);
    }
}
