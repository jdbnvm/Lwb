package com.reandroid.apkeditor.protect;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.reandroid.apkeditor.Options;
import com.reandroid.jcommand.annotations.CommandOptions;
import com.reandroid.jcommand.annotations.OptionArg;
import com.reandroid.utils.StringsUtil;
import com.reandroid.utils.collection.ArrayCollection;
import com.reandroid.utils.p014io.FileUtil;
import com.reandroid.utils.p014io.IOUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashSet;
import java.util.Set;
import java.util.function.Predicate;

@CommandOptions(alternates = {"protect"}, description = "protect_description", examples = {"protect_example_1"}, name = "p")
/* loaded from: classes2.dex */
public class ProtectorOptions extends Options {
    private static final String KEEP_ALL_TYPES = "all-types";

    @OptionArg(description = "protect_confuse_zip", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-confuse-zip")
    public boolean confuse_zip;

    @OptionArg(description = "dex_protect_level", name = "-dex-level")
    public int dexLevel;

    @OptionArg(description = "protect_dic_dir_name", name = "-dic-dir-names")
    public File dic_dir_name;

    @OptionArg(description = "protect_dic_file_name", name = "-dic-file-names")
    public File dic_file_name;

    @OptionArg(description = "protect_keep_type", name = "-keep-type")
    public final Set<String> keepTypes = new HashSet();

    @OptionArg(description = "protect_skip_manifest", flag = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, name = "-skip-manifest")
    public boolean skipManifest;

    @Override // com.reandroid.apkeditor.Options
    public void validateValues() {
        super.validateValues();
        addDefaultKeepTypes();
    }

    private void addDefaultKeepTypes() {
        Set<String> set = this.keepTypes;
        if (set.isEmpty()) {
            set.add("font");
        }
    }

    @Override // com.reandroid.apkeditor.Options
    public Protector newCommandExecutor() {
        return new Protector(this);
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateInput(boolean z, boolean z2) {
        super.validateInput(true, false);
    }

    @Override // com.reandroid.apkeditor.Options
    public void validateOutput(boolean z) {
        super.validateOutput(true);
    }

    @Override // com.reandroid.apkeditor.Options
    public File generateOutputFromInput(File file) {
        return generateOutputFromInput(file, "_protected.apk");
    }

    public String[] loadDirectoryNameDictionary() {
        return loadDictionary(this.dic_dir_name, "/protect_dic_dir_name.txt");
    }

    public String[] loadFileNameDictionary() {
        return loadDictionary(this.dic_file_name, "/protect_dic_file_name.txt");
    }

    private String[] loadDictionary(File file, String str) {
        InputStream inputStream;
        if (file != null) {
            try {
                inputStream = FileUtil.inputStream(file);
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        } else {
            inputStream = ProtectorOptions.class.getResourceAsStream(str);
        }
        try {
            ArrayCollection arrayCollection = new ArrayCollection(StringsUtil.split(IOUtil.readUtf8(inputStream), '\n', true));
            arrayCollection.removeIf(new Predicate() { // from class: com.reandroid.apkeditor.protect.ProtectorOptions$$ExternalSyntheticLambda0
                @Override // java.util.function.Predicate
                public final boolean test(Object obj) {
                    return StringsUtil.isEmpty((String) obj);
                }
            });
            return (String[]) arrayCollection.toArray(new String[arrayCollection.size()]);
        } catch (IOException e2) {
            throw new RuntimeException(e2);
        }
    }

    public boolean isKeepType(String str) {
        Set<String> set = this.keepTypes;
        return set.contains(str) || set.contains(KEEP_ALL_TYPES);
    }

    public boolean isKeepAllTypes() {
        return this.keepTypes.contains(KEEP_ALL_TYPES);
    }
}
