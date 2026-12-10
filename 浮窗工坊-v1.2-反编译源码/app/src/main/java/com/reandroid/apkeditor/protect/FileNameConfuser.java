package com.reandroid.apkeditor.protect;

import com.reandroid.apk.ResFile;
import com.reandroid.apk.UncompressedFiles;
import com.reandroid.apkeditor.utils.CyclicIterator;
import com.reandroid.archive.Archive;

/* loaded from: classes2.dex */
public class FileNameConfuser extends Confuser {
    private final CyclicIterator<String> namesIterator;

    public FileNameConfuser(Protector protector) {
        super(protector, "FileNameConfuser: ");
        this.namesIterator = new CyclicIterator<>(protector.getOptions().loadFileNameDictionary());
    }

    @Override // com.reandroid.apkeditor.protect.Confuser
    public void confuse() {
        logMessage("Confusing ...");
        UncompressedFiles uncompressedFiles = getApkModule().getUncompressedFiles();
        for (ResFile resFile : getApkModule().listResFiles()) {
            int method = resFile.getInputSource().getMethod();
            String generateNewPath = generateNewPath(resFile);
            if (generateNewPath != null) {
                String filePath = resFile.getFilePath();
                if (method == Archive.STORED) {
                    uncompressedFiles.replacePath(filePath, generateNewPath);
                }
                resFile.setFilePath(generateNewPath);
                onPathChanged(filePath, generateNewPath);
            }
        }
    }

    private String generateNewPath(ResFile resFile) {
        if (isKeepType(resFile.pickOne().getTypeName())) {
            return null;
        }
        return generateNewPath(resFile.getFilePath());
    }

    private String generateNewPath(String str) {
        CyclicIterator<String> cyclicIterator = this.namesIterator;
        cyclicIterator.resetCycleCount();
        while (cyclicIterator.getCycleCount() == 0) {
            String replaceSimpleName = replaceSimpleName(str, cyclicIterator.next());
            if (!containsFilePath(replaceSimpleName)) {
                return replaceSimpleName;
            }
        }
        return null;
    }

    private static String replaceSimpleName(String str, String str2) {
        String str3;
        String substring;
        int lastIndexOf = str.lastIndexOf(47);
        if (lastIndexOf < 0) {
            str3 = "";
        } else {
            int i = lastIndexOf + 1;
            String substring2 = str.substring(0, i);
            str = str.substring(i);
            str3 = substring2;
        }
        int lastIndexOf2 = str.lastIndexOf(46);
        if (lastIndexOf2 < 0) {
            substring = ".";
        } else if (str.endsWith(".9.png")) {
            substring = ".9.png";
        } else {
            substring = str.substring(lastIndexOf2);
        }
        return str3 + str2 + substring;
    }
}
