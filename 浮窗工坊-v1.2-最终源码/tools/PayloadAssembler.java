import brut.androlib.mod.SmaliMod;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;
import com.android.tools.smali.dexlib2.writer.io.FileDataStore;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public final class PayloadAssembler {
    public static void main(String[] args) throws Exception {
        if (args.length != 3) {
            throw new IllegalArgumentException("Usage: PayloadAssembler <smali-dir> <output.dex> <api>");
        }

        Path source = Paths.get(args[0]);
        Path output = Paths.get(args[1]);
        int api = Integer.parseInt(args[2]);
        DexBuilder dexBuilder = new DexBuilder(new Opcodes(api, -1));

        List<Path> files;
        try (Stream<Path> paths = Files.walk(source)) {
            files = paths.filter(path -> path.toString().endsWith(".smali"))
                    .sorted()
                    .collect(Collectors.toList());
        }
        for (Path file : files) {
            if (!SmaliMod.assembleSmaliFile(file.toFile(), dexBuilder, api)) {
                throw new IllegalStateException("Could not assemble " + file);
            }
        }

        Files.deleteIfExists(output);
        FileDataStore dataStore = new FileDataStore(output.toFile());
        try {
            dexBuilder.writeTo(dataStore);
        } finally {
            dataStore.raf.close();
        }
    }
}
