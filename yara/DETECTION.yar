import "hash"

rule MHLW_Provided_APK_Exact
{
    meta:
        scope = "Exact submitted APK, SHA-256"
    condition:
        filesize == 30884055 and
        hash.sha256(0, filesize) == "42b384d5602b6b0181f024018850e1a01314c30f6ad68c86749fc0fb0e9e1c94"
}

rule MHLW_Dropper_Zip_Layout_Hunt
{
    meta:
        scope = "Candidate stage-one packaging pattern. Triage with extracted payload and package signature."
    strings:
        $manifest = "AndroidManifest.xml" ascii
        $odd_path = "resources.arsc/" ascii
        $dex = "classes.dex" ascii
        $sign = "APK Sig Block 42" ascii
    condition:
        uint32(0) == 0x04034b50 and filesize < 160MB and
        $dex and $sign and #odd_path >= 120 and
        for any i in (1..#manifest) : (
            @manifest[i] >= 46 and uint32(@manifest[i] - 46) == 0x02014b50 and
            uint16(@manifest[i] - 18) == 19 and uint16(@manifest[i] - 36) == 8 and
            uint32(@manifest[i] - 22) >= 24MB and uint32(@manifest[i] - 26) > 0 and
            uint32(@manifest[i] - 26) * 100 < uint32(@manifest[i] - 22)
        )
}

rule MHLW_Android_Stage2_Component_Set_Hunt
{
    meta:
        scope = "Candidate second-stage component set. No attribution on match alone."
    strings:
        $lib1 = /PK\x01\x02.{24}\x17\x00.{16}lib\/arm64-v8a\/libdxs\.so/s
        $lib2 = /PK\x01\x02.{24}\x19\x00.{16}lib\/arm64-v8a\/libnmmqa\.so/s
        $lib3 = /PK\x01\x02.{24}\x18\x00.{16}lib\/arm64-v8a\/libnmcl\.so/s
        $lib4 = /PK\x01\x02.{24}\x1a\x00.{16}lib\/arm64-v8a\/libspake2\.so/s
        $cfg1 = /PK\x01\x02.{24}\x1c\x00.{16}assets\/acc_guide_shield\.html/s
        $cfg2 = /PK\x01\x02.{24}\x19\x00.{16}assets\/server_config\.json/s
        $cfg3 = /PK\x01\x02.{24}\x18\x00.{16}assets\/locateValues\.json/s
    condition:
        uint32(0) == 0x04034b50 and filesize < 180MB and
        all of ($lib*) and 2 of ($cfg*)
}

rule MHLW_Inner_APK_Exact
{
    meta:
        scope = "Exact inner APK shared by both local acquisition chains"
    condition:
        filesize == 27179953 and hash.sha256(0,filesize) == "524112c65afa6313f761eded1ea94b054a4770aee10a62e08db27afe7784b214"
}

rule MHLW_Core_Dex_Triage
{
    meta:
        scope = "Scan unpacked DEX; package-independent combination. Other campaigns untested."
    strings:
        $dxs = "/features/dxs/DxsSetupFlow;"
        $screen = "/features/screen/ScreenModule;"
        $cache = "last_cipher_data"
        $state = "last_cipher_uploaded"
    condition:
        uint32(0)==0x0a786564 and uint32(32)==filesize and filesize < 64MB and
        all of them
}

rule MHLW_Core_Protected_ELF_Exact
{
    meta:
        scope = "Identity of an extracted case artifact; corroborate with package and device evidence"
    condition:
        uint32(0) == 0x464c457f and (
            (filesize == 1206328 and hash.sha256(0, filesize) == "a355f6d99ee83130ddba5a566134c3748d958f59557dd6eae34826ad21567cae") or
            (filesize == 302408 and hash.sha256(0, filesize) == "30664ece4e30b6733ce64357d8c7fe8e7016844ea2635233255f3fac938d6c19")
        )
}

rule MHLW_Localization_Asset_Exact
{
    meta:
        scope = "Identity of an extracted case artifact; corroborate with package and device evidence"
    condition:
        filesize > 0 and (
            (filesize == 911542 and hash.sha256(0, filesize) == "f874f8467a8e20732532ed5b19a289d6f35c68e9fc46f6e17d55a7bd82753eaa")
        )
}

rule MHLW_Secondary_Dex_Kotlin_Metadata_Hunt
{
    meta:
        scope = "Secondary DEX triage using two pairs of retained coroutine class and source names; corroborate with parent SHA and signer"
    strings:
        $c1 = "com.boltsw.dot2z.flow.features.setup.CommonGrantSteps$"
        $c2 = "com.boltsw.dot2z.flow.features.setup.brands.OppoGrantFlow$"
        $s1 = "CommonGrantSteps.kt"
        $s2 = "OppoGrantFlow.kt"
    condition:
        filesize > 112 and filesize < 64MB and uint32(0) == 0x0a786564 and
        uint32(32) == filesize and uint32(36) == 112 and all of them
}
