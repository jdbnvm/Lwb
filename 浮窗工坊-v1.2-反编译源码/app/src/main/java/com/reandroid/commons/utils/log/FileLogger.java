package com.reandroid.commons.utils.log;

import com.reandroid.utils.ObjectsUtil;
import com.reandroid.utils.p014io.FileUtil;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes2.dex */
public class FileLogger extends WriterLogger {
    private static final int MAX_LINES = 25000;
    private File mFile;
    private final Object mLock;

    public FileLogger(File file) throws IOException {
        super(createWriter(file), countLines(file));
        this.mLock = new Object();
        this.mFile = file;
    }

    public File getFile() {
        return this.mFile;
    }

    public boolean setFile(File file) throws IOException {
        File file2 = getFile();
        if (ObjectsUtil.equals(file2, file)) {
            return false;
        }
        synchronized (this.mLock) {
            Writer createWriter = createWriter(file);
            super.setWriter(createWriter);
            super.resetCount();
            createWriter.write("// Previous file: " + file2);
            createWriter.flush();
            this.mFile = file;
        }
        return true;
    }

    @Override // com.reandroid.commons.utils.log.WriterLogger
    void onTotalCount(Writer writer, int i) {
        if (i >= MAX_LINES) {
            try {
                if (setFile(getNextNumberedFile(getLastNumberedFile(getFile())))) {
                    writer.close();
                }
            } catch (IOException unused) {
            }
        }
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return ObjectsUtil.equals(getFile(), ((FileLogger) obj).getFile());
    }

    public int hashCode() {
        return ObjectsUtil.hash(getFile());
    }

    public String toString() {
        return "FileLogger{" + getFile() + '}';
    }

    private static Writer createWriter(File file) throws IOException {
        return new OutputStreamWriter(FileUtil.outputStream(file), StandardCharsets.UTF_8);
    }

    public static FileLogger create(File file) {
        try {
            FileLogger fileLogger = new FileLogger(prepare(getLastNumberedFile(file)));
            fileLogger.setEnable(true);
            fileLogger.setIgnoreSameLine(true);
            return fileLogger;
        } catch (IOException unused) {
            return null;
        }
    }

    public static File prepare(File file) {
        FileUtil.ensureParentDirectory(file);
        if (countLines(file) >= MAX_LINES) {
            File nextNumberedFile = getNextNumberedFile(file);
            if (!file.equals(nextNumberedFile)) {
                return prepare(nextNumberedFile);
            }
        }
        return file;
    }

    private static int countLines(File file) {
        try {
            return countContentLines(file);
        } catch (IOException unused) {
            return 0;
        }
    }

    private static int countContentLines(File file) throws IOException {
        if (file == null) {
            throw new IOException("file == null");
        }
        int i = 0;
        if (!file.isFile()) {
            return 0;
        }
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file)));
        while (bufferedReader.readLine() != null) {
            i++;
        }
        bufferedReader.close();
        return i;
    }

    public static File getNextNumberedFile(File file) {
        String str;
        if (file == null) {
            return null;
        }
        String name = file.getName();
        int lastIndexOf = name.lastIndexOf(".");
        if (lastIndexOf <= 0) {
            str = "";
        } else {
            str = name.substring(lastIndexOf);
            name = name.substring(0, lastIndexOf);
        }
        int lastNum = getLastNum(name) + 1;
        return new File(file.getParentFile(), buildNumberFileName(removeLastNum(name), lastNum, str));
    }

    public static File getLastNumberedFile(File file) {
        String str;
        int lastNum;
        if (file == null) {
            return null;
        }
        if (file.isFile()) {
            String name = file.getName();
            int lastIndexOf = name.lastIndexOf(".");
            if (lastIndexOf <= 0) {
                str = "";
            } else {
                str = name.substring(lastIndexOf);
                name = name.substring(0, lastIndexOf);
            }
            File[] listFiles = file.getParentFile().listFiles();
            if (listFiles != null) {
                int lastNum2 = getLastNum(name) + 1;
                String removeLastNum = removeLastNum(name);
                for (File file2 : listFiles) {
                    if (file2.isFile()) {
                        String name2 = file2.getName();
                        if (name2.startsWith(removeLastNum) && name2.endsWith(str) && (lastNum = getLastNum(file2)) > lastNum2) {
                            file = file2;
                            lastNum2 = lastNum;
                        }
                    }
                }
                return file;
            }
        }
        return file;
    }

    private static int getLastNum(File file) {
        String name = file.getName();
        int lastIndexOf = name.lastIndexOf(".");
        if (lastIndexOf > 0) {
            name = name.substring(0, lastIndexOf);
        }
        Matcher matcher = Pattern.compile("^.+_([0-9]{1,6})$").matcher(name);
        if (matcher.find()) {
            return Integer.parseInt(matcher.group(1));
        }
        return 0;
    }

    private static String buildNumberFileName(String str, int i, String str2) {
        String valueOf;
        if (i < 10000) {
            valueOf = String.format("%04d", Integer.valueOf(i));
        } else {
            valueOf = String.valueOf(i);
        }
        return str + "_" + valueOf + str2;
    }

    private static String removeLastNum(String str) {
        Matcher matcher = Pattern.compile("^.+(_[0-9]{1,6})$").matcher(str);
        if (!matcher.find()) {
            return str;
        }
        return str.substring(0, str.length() - matcher.group(1).length());
    }

    private static int getLastNum(String str) {
        Matcher matcher = Pattern.compile("^.+_([0-9]{1,6})$").matcher(str);
        if (matcher.find()) {
            return Integer.parseInt(matcher.group(1));
        }
        return 0;
    }
}
