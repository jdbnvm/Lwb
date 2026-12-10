package org.p017jf.dexlib2;

import java.util.EnumMap;
import java.util.HashMap;
import org.p017jf.dexlib2.OpcodeVersion;

/* loaded from: classes3.dex */
public class Opcodes {
    public final int api;
    public final int artVersion;
    private final EnumMap<Opcode, Short> opcodeValues;
    private final HashMap<String, Opcode> opcodesByName;
    private final Opcode[] opcodesByValue = new Opcode[256];

    public static Opcodes forApi(int i) {
        return new Opcodes(i, -1);
    }

    public static Opcodes forArtVersion(int i) {
        return new Opcodes(-1, i);
    }

    public static Opcodes forDexVersion(int i) {
        int mapDexVersionToApi = VersionMap.mapDexVersionToApi(i);
        if (mapDexVersionToApi == -1) {
            throw new RuntimeException("Unsupported dex version " + i);
        }
        return new Opcodes(mapDexVersionToApi, -1);
    }

    public static Opcodes getDefault() {
        return forApi(20);
    }

    private Opcodes(int i, int i2) {
        OpcodeVersion.VersionRangeMap versionRangeMap;
        if (i >= 21) {
            this.api = i;
            i2 = VersionMap.mapApiToArtVersion(i);
            this.artVersion = i2;
        } else if (i2 >= 0 && i2 < 39) {
            i = VersionMap.mapArtVersionToApi(i2);
            this.api = i;
            this.artVersion = i2;
        } else {
            this.api = i;
            this.artVersion = i2;
        }
        this.opcodeValues = new EnumMap<>(Opcode.class);
        this.opcodesByName = new HashMap<>();
        i = isArt() ? i2 : i;
        for (Opcode opcode : Opcode.values()) {
            if (isArt()) {
                versionRangeMap = opcode.artVersionToValueMap;
            } else {
                versionRangeMap = opcode.apiToValueMap;
            }
            Short sh = versionRangeMap.get(i);
            if (sh != null) {
                if (!opcode.format.isPayloadFormat) {
                    this.opcodesByValue[sh.shortValue()] = opcode;
                }
                this.opcodeValues.put((EnumMap<Opcode, Short>) opcode, (Opcode) sh);
                this.opcodesByName.put(opcode.name.toLowerCase(), opcode);
            }
        }
    }

    public Opcode getOpcodeByName(String str) {
        return this.opcodesByName.get(str.toLowerCase());
    }

    public Opcode getOpcodeByValue(int i) {
        if (i == 256) {
            return Opcode.PACKED_SWITCH_PAYLOAD;
        }
        if (i == 512) {
            return Opcode.SPARSE_SWITCH_PAYLOAD;
        }
        if (i == 768) {
            return Opcode.ARRAY_PAYLOAD;
        }
        if (i < 0) {
            return null;
        }
        Opcode[] opcodeArr = this.opcodesByValue;
        if (i < opcodeArr.length) {
            return opcodeArr[i];
        }
        return null;
    }

    public Short getOpcodeValue(Opcode opcode) {
        return this.opcodeValues.get(opcode);
    }

    public boolean isArt() {
        return this.artVersion != -1;
    }
}
