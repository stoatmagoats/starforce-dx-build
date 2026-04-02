#!/bin/bash
set -e
exec < /dev/null
shopt -s nocasematch 2>/dev/null || true

_TEMP="_temp"
_ROM_IN="_rom/dragon-us.nds"
_ROM_PEGASUS="_rom/pegasus-us.nds"
_ROM_LEO="_rom/leo-us.nds"
_ROM_DRAGON="_rom/dragon-us.nds"
_ROM_MMSF2="_rom/mmsf2.nds"
_ROM_MMSF3="_rom/mmsf3.nds"
_ROM_OUT="_rom/MegaManStarForceDX.nds"
_LZSS_FLAGS="-ewn"

_SYM_OUT="${_ROM_OUT%.*}.sym"
_TEMP_OUT="${_ROM_OUT%.*}.temp"
_TPL_OUT="${_ROM_OUT%.*}.tpl"
_TXT_OUT="${_ROM_OUT%.*}.txt"

mkdir -p "$_TEMP" 2> nul
pushd "$_TEMP"
rm -rf * 2> nul
popd


mkdir -p "$_TEMP/pegasus" 2> nul
mkdir -p "$_TEMP/leo" 2> nul
mkdir -p "$_TEMP/dragon" 2> nul
mkdir -p "$_TEMP/mmsf2" 2> nul
mkdir -p "$_TEMP/mmsf3" 2> nul


echo Extracting ROMs...
_tools/ndstool -x "$_ROM_IN" \
-9  "$_TEMP/arm9.bin" \
-7  "$_TEMP/arm7.bin" \
-d  "$_TEMP/data" \
-y  "$_TEMP/overlay" \
-h  "$_TEMP/header.bin" \
-y9 "$_TEMP/y9.bin" \
-y7 "$_TEMP/y7.bin" \
-t  "$_TEMP/banner.bin" || exit 1
_tools/ndstool -x "$_ROM_PEGASUS" \
-d "$_TEMP/pegasus/data" || exit 1
_tools/ndstool -x "$_ROM_LEO" \
-d "$_TEMP/leo/data" || exit 1
_tools/ndstool -x "$_ROM_DRAGON" \
-d "$_TEMP/dragon/data" || exit 1
_tools/ndstool -x "$_ROM_MMSF2" \
-d "$_TEMP/mmsf2/data" || exit 1
_tools/ndstool -x "$_ROM_MMSF3" \
-d "$_TEMP/mmsf3/data" || exit 1

echo Extracting archives...
wine tools/sfarctool.exe -x -i "$_TEMP/pegasus/data/datbin/com/capcomlogo.bin" -o "$_TEMP/pegasus/capcomlogo" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/pegasus/data/datbin/com/subscreen.bin" -o "$_TEMP/pegasus/subscreen" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/pegasus/data/datbin/eng/subscreen_local.bin" -o "$_TEMP/pegasus/subscreen_local" || exit 1

wine tools/sfarctool.exe -x -i "$_TEMP/leo/data/datbin/com/capcomlogo.bin" -o "$_TEMP/leo/capcomlogo" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/leo/data/datbin/com/subscreen.bin" -o "$_TEMP/leo/subscreen" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/leo/data/datbin/eng/subscreen_local.bin" -o "$_TEMP/leo/subscreen_local" || exit 1

wine tools/sfarctool.exe -x -i "$_TEMP/dragon/data/datbin/com/capcomlogo.bin" -o "$_TEMP/dragon/capcomlogo" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/dragon/data/datbin/com/subscreen.bin" -o "$_TEMP/dragon/subscreen" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/dragon/data/datbin/eng/subscreen_local.bin" -o "$_TEMP/dragon/subscreen_local" || exit 1

wine tools/sfarctool.exe -d -x -i "$_TEMP/mmsf2/data/datbin/com/models.bin" -o "$_TEMP/mmsf2/models" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/mmsf2/data/datbin/com/motions.bin" -o "$_TEMP/mmsf2/motions" || exit 1

wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/battlecard.bin" -o "$_TEMP/battlecard" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/capcomlogo.bin" -o "$_TEMP/capcomlogo" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/field.bin" -o "$_TEMP/field" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/fieldcardforce.bin" -o "$_TEMP/fieldcardforce" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/fieldcockpit.bin" -o "$_TEMP/fieldcockpit" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/fieldface.bin" -o "$_TEMP/fieldface" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/fieldminigame.bin" -o "$_TEMP/fieldminigame" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/fieldobj.bin" -o "$_TEMP/fieldobj" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/models.bin" -o "$_TEMP/models" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/motions.bin" -o "$_TEMP/motions" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/screen_common.bin" -o "$_TEMP/screen_common" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/stages.bin" -o "$_TEMP/stages" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/subscreen.bin" -o "$_TEMP/subscreen" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/subscreen_face.bin" -o "$_TEMP/subscreen_face" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/com/subscreen_record.bin" -o "$_TEMP/subscreen_record" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/field_local.bin" -o "$_TEMP/field_local" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/fieldcardforce_local.bin" -o "$_TEMP/fieldcardforce_local" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/mess.bin" -o "$_TEMP/mess" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/subscreen_local.bin" -o "$_TEMP/subscreen_local" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/subscreen_face_local.bin" -o "$_TEMP/subscreen_face_local" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/subscreen_record_local.bin" -o "$_TEMP/subscreen_record_local" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/screen_local.bin" -o "$_TEMP/screen_local" || exit 1
wine tools/sfarctool.exe -x -i "$_TEMP/data/datbin/eng/shop_local.bin" -o "$_TEMP/shop_local" || exit 1

echo Pre-processing files...
_tools/armips "src_pre.asm" \
-strequ TEMP "$_TEMP" || exit 1

echo Decompressing files...
# TODO: Most of these are not needed
_tools/lzss -d "$_TEMP/pegasus/capcomlogo/capcomlogo_01.bin"
_tools/lzss -d "$_TEMP/leo/capcomlogo/capcomlogo_01.bin"
_tools/lzss -d "$_TEMP/dragon/capcomlogo/capcomlogo_01.bin"
_tools/lzss -d "$_TEMP/pegasus/capcomlogo/capcomlogo_02.bin"
_tools/lzss -d "$_TEMP/leo/capcomlogo/capcomlogo_02.bin"
_tools/lzss -d "$_TEMP/dragon/capcomlogo/capcomlogo_02.bin"
_tools/lzss -d "$_TEMP/pegasus/capcomlogo/capcomlogo_03.bin"
_tools/lzss -d "$_TEMP/leo/capcomlogo/capcomlogo_03.bin"
_tools/lzss -d "$_TEMP/dragon/capcomlogo/capcomlogo_03.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_000.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_001.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_003.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_020.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_021.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_022.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_023.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_025.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_030.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen/subscreen_032.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_000.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_006.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_012.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_014.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_016.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_018.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_020.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_022.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_023.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_025.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_027.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_029.bin"
_tools/lzss -d "$_TEMP/pegasus/subscreen_local/subscreen_local_031.bin"

cp -f "$_TEMP/overlay/overlay_0000.bin" "$_TEMP/overlay_0000.bin"
cp -f "$_TEMP/overlay/overlay_0002.bin" "$_TEMP/overlay_0002.bin"
cp -f "$_TEMP/overlay/overlay_0003.bin" "$_TEMP/overlay_0003.bin"
cp -f "$_TEMP/overlay/overlay_0007.bin" "$_TEMP/overlay_0007.bin"
cp -f "$_TEMP/overlay/overlay_0010.bin" "$_TEMP/overlay_0010.bin"
cp -f "$_TEMP/overlay/overlay_0012.bin" "$_TEMP/overlay_0012.bin"
cp -f "$_TEMP/overlay/overlay_0013.bin" "$_TEMP/overlay_0013.bin"
cp -f "$_TEMP/overlay/overlay_0014.bin" "$_TEMP/overlay_0014.bin"
cp -f "$_TEMP/overlay/overlay_0015.bin" "$_TEMP/overlay_0015.bin"
cp -f "$_TEMP/overlay/overlay_0016.bin" "$_TEMP/overlay_0016.bin"
cp -f "$_TEMP/overlay/overlay_0017.bin" "$_TEMP/overlay_0017.bin"
cp -f "$_TEMP/overlay/overlay_0018.bin" "$_TEMP/overlay_0018.bin"
cp -f "$_TEMP/overlay/overlay_0019.bin" "$_TEMP/overlay_0019.bin"
cp -f "$_TEMP/overlay/overlay_0020.bin" "$_TEMP/overlay_0020.bin"
cp -f "$_TEMP/overlay/overlay_0021.bin" "$_TEMP/overlay_0021.bin"
cp -f "$_TEMP/overlay/overlay_0024.bin" "$_TEMP/overlay_0024.bin"
cp -f "$_TEMP/overlay/overlay_0025.bin" "$_TEMP/overlay_0025.bin"
cp -f "$_TEMP/overlay/overlay_0027.bin" "$_TEMP/overlay_0027.bin"
cp -f "$_TEMP/overlay/overlay_0028.bin" "$_TEMP/overlay_0028.bin"
cp -f "$_TEMP/overlay/overlay_0029.bin" "$_TEMP/overlay_0029.bin"
cp -f "$_TEMP/overlay/overlay_0036.bin" "$_TEMP/overlay_0036.bin"
cp -f "$_TEMP/overlay/overlay_0082.bin" "$_TEMP/overlay_0082.bin"
cp -f "$_TEMP/overlay/overlay_0107.bin" "$_TEMP/overlay_0107.bin"
cp -f "$_TEMP/overlay/overlay_0116.bin" "$_TEMP/overlay_0116.bin"
cp -f "$_TEMP/overlay/overlay_0133.bin" "$_TEMP/overlay_0133.bin"
cp -f "$_TEMP/overlay/overlay_0134.bin" "$_TEMP/overlay_0134.bin"
cp -f "$_TEMP/overlay/overlay_0139.bin" "$_TEMP/overlay_0139.bin"
cp -f "$_TEMP/overlay/overlay_0145.bin" "$_TEMP/overlay_0145.bin"
cp -f "$_TEMP/overlay/overlay_0146.bin" "$_TEMP/overlay_0146.bin"
cp -f "$_TEMP/overlay/overlay_0147.bin" "$_TEMP/overlay_0147.bin"
cp -f "$_TEMP/overlay/overlay_0150.bin" "$_TEMP/overlay_0150.bin"
cp -f "$_TEMP/overlay/overlay_0157.bin" "$_TEMP/overlay_0157.bin"
cp -f "$_TEMP/overlay/overlay_0159.bin" "$_TEMP/overlay_0159.bin"
cp -f "$_TEMP/overlay/overlay_0161.bin" "$_TEMP/overlay_0161.bin"
cp -f "$_TEMP/overlay/overlay_0162.bin" "$_TEMP/overlay_0162.bin"
cp -f "$_TEMP/overlay/overlay_0167.bin" "$_TEMP/overlay_0167.bin"
cp -f "$_TEMP/overlay/overlay_0172.bin" "$_TEMP/overlay_0172.bin"
cp -f "$_TEMP/overlay/overlay_0177.bin" "$_TEMP/overlay_0177.bin"
cp -f "$_TEMP/overlay/overlay_0178.bin" "$_TEMP/overlay_0178.bin"
cp -f "$_TEMP/overlay/overlay_0179.bin" "$_TEMP/overlay_0179.bin"
cp -f "$_TEMP/overlay/overlay_0180.bin" "$_TEMP/overlay_0180.bin"
cp -f "$_TEMP/overlay/overlay_0181.bin" "$_TEMP/overlay_0181.bin"
cp -f "$_TEMP/overlay/overlay_0182.bin" "$_TEMP/overlay_0182.bin"
cp -f "$_TEMP/overlay/overlay_0183.bin" "$_TEMP/overlay_0183.bin"
cp -f "$_TEMP/overlay/overlay_0184.bin" "$_TEMP/overlay_0184.bin"
cp -f "$_TEMP/overlay/overlay_0185.bin" "$_TEMP/overlay_0185.bin"
cp -f "$_TEMP/overlay/overlay_0186.bin" "$_TEMP/overlay_0186.bin"
cp -f "$_TEMP/overlay/overlay_0187.bin" "$_TEMP/overlay_0187.bin"
cp -f "$_TEMP/overlay/overlay_0188.bin" "$_TEMP/overlay_0188.bin"
cp -f "$_TEMP/overlay/overlay_0189.bin" "$_TEMP/overlay_0189.bin"
cp -f "$_TEMP/overlay/overlay_0190.bin" "$_TEMP/overlay_0190.bin"
cp -f "$_TEMP/overlay/overlay_0191.bin" "$_TEMP/overlay_0191.bin"
cp -f "$_TEMP/overlay/overlay_0193.bin" "$_TEMP/overlay_0193.bin"
cp -f "$_TEMP/overlay/overlay_0197.bin" "$_TEMP/overlay_0197.bin"
cp -f "$_TEMP/overlay/overlay_0198.bin" "$_TEMP/overlay_0198.bin"
cp -f "$_TEMP/overlay/overlay_0200.bin" "$_TEMP/overlay_0200.bin"
cp -f "$_TEMP/overlay/overlay_0201.bin" "$_TEMP/overlay_0201.bin"
cp -f "$_TEMP/overlay/overlay_0202.bin" "$_TEMP/overlay_0202.bin"
cp -f "$_TEMP/overlay/overlay_0203.bin" "$_TEMP/overlay_0203.bin"
cp -f "$_TEMP/overlay/overlay_0204.bin" "$_TEMP/overlay_0204.bin"
cp -f "$_TEMP/overlay/overlay_0205.bin" "$_TEMP/overlay_0205.bin"
cp -f "$_TEMP/overlay/overlay_0207.bin" "$_TEMP/overlay_0207.bin"
cp -f "$_TEMP/overlay/overlay_0208.bin" "$_TEMP/overlay_0208.bin"
cp -f "$_TEMP/overlay/overlay_0210.bin" "$_TEMP/overlay_0210.bin"
cp -f "$_TEMP/overlay/overlay_0211.bin" "$_TEMP/overlay_0211.bin"
cp -f "$_TEMP/overlay/overlay_0213.bin" "$_TEMP/overlay_0213.bin"
cp -f "$_TEMP/overlay/overlay_0219.bin" "$_TEMP/overlay_0219.bin"
cp -f "$_TEMP/overlay/overlay_0220.bin" "$_TEMP/overlay_0220.bin"
cp -f "$_TEMP/overlay/overlay_0221.bin" "$_TEMP/overlay_0221.bin"
cp -f "$_TEMP/overlay/overlay_0235.bin" "$_TEMP/overlay_0235.bin"
cp -f "$_TEMP/overlay/overlay_0238.bin" "$_TEMP/overlay_0238.bin"
cp -f "$_TEMP/overlay/overlay_0260.bin" "$_TEMP/overlay_0260.bin"
cp -f "$_TEMP/overlay/overlay_0269.bin" "$_TEMP/overlay_0269.bin"
cp -f "$_TEMP/overlay/overlay_0277.bin" "$_TEMP/overlay_0277.bin"
cp -f "$_TEMP/overlay/overlay_0286.bin" "$_TEMP/overlay_0286.bin"
cp -f "$_TEMP/overlay/overlay_0287.bin" "$_TEMP/overlay_0287.bin"
cp -f "$_TEMP/overlay/overlay_0293.bin" "$_TEMP/overlay_0293.bin"
cp -f "$_TEMP/overlay/overlay_0298.bin" "$_TEMP/overlay_0298.bin"
cp -f "$_TEMP/overlay/overlay_0320.bin" "$_TEMP/overlay_0320.bin"
cp -f "$_TEMP/overlay/overlay_0322.bin" "$_TEMP/overlay_0322.bin"
cp -f "$_TEMP/overlay/overlay_0333.bin" "$_TEMP/overlay_0333.bin"
cp -f "$_TEMP/overlay/overlay_0376.bin" "$_TEMP/overlay_0376.bin"
cp -f "$_TEMP/overlay/overlay_0391.bin" "$_TEMP/overlay_0391.bin"
cp -f "$_TEMP/overlay/overlay_0426.bin" "$_TEMP/overlay_0426.bin"
cp -f "$_TEMP/overlay/overlay_0445.bin" "$_TEMP/overlay_0445.bin"
cp -f "$_TEMP/overlay/overlay_0449.bin" "$_TEMP/overlay_0449.bin"
cp -f "$_TEMP/overlay/overlay_0453.bin" "$_TEMP/overlay_0453.bin"
cp -f "$_TEMP/overlay/overlay_0463.bin" "$_TEMP/overlay_0463.bin"
cp -f "$_TEMP/overlay/overlay_0464.bin" "$_TEMP/overlay_0464.bin"
cp -f "$_TEMP/overlay/overlay_0465.bin" "$_TEMP/overlay_0465.bin"
cp -f "$_TEMP/overlay/overlay_0466.bin" "$_TEMP/overlay_0466.bin"
cp -f "$_TEMP/overlay/overlay_0467.bin" "$_TEMP/overlay_0467.bin"
cp -f "$_TEMP/overlay/overlay_0468.bin" "$_TEMP/overlay_0468.bin"
cp -f "$_TEMP/overlay/overlay_0469.bin" "$_TEMP/overlay_0469.bin"
cp -f "$_TEMP/overlay/overlay_0470.bin" "$_TEMP/overlay_0470.bin"
cp -f "$_TEMP/overlay/overlay_0471.bin" "$_TEMP/overlay_0471.bin"
cp -f "$_TEMP/overlay/overlay_0480.bin" "$_TEMP/overlay_0480.bin"
cp -f "$_TEMP/overlay/overlay_0511.bin" "$_TEMP/overlay_0511.bin"
cp -f "$_TEMP/overlay/overlay_0512.bin" "$_TEMP/overlay_0512.bin"
cp -f "$_TEMP/overlay/overlay_0517.bin" "$_TEMP/overlay_0517.bin"
cp -f "$_TEMP/overlay/overlay_0518.bin" "$_TEMP/overlay_0518.bin"
cp -f "$_TEMP/overlay/overlay_0519.bin" "$_TEMP/overlay_0519.bin"
cp -f "$_TEMP/overlay/overlay_0520.bin" "$_TEMP/overlay_0520.bin"
cp -f "$_TEMP/overlay/overlay_0521.bin" "$_TEMP/overlay_0521.bin"
cp -f "$_TEMP/overlay/overlay_0522.bin" "$_TEMP/overlay_0522.bin"
cp -f "$_TEMP/overlay/overlay_0523.bin" "$_TEMP/overlay_0523.bin"
cp -f "$_TEMP/overlay/overlay_0524.bin" "$_TEMP/overlay_0524.bin"
cp -f "$_TEMP/overlay/overlay_0525.bin" "$_TEMP/overlay_0525.bin"
cp -f "$_TEMP/overlay/overlay_0526.bin" "$_TEMP/overlay_0526.bin"
cp -f "$_TEMP/overlay/overlay_0527.bin" "$_TEMP/overlay_0527.bin"
cp -f "$_TEMP/overlay/overlay_0528.bin" "$_TEMP/overlay_0528.bin"
cp -f "$_TEMP/overlay/overlay_0530.bin" "$_TEMP/overlay_0530.bin"
cp -f "$_TEMP/overlay/overlay_0535.bin" "$_TEMP/overlay_0535.bin"
cp -f "$_TEMP/overlay/overlay_0536.bin" "$_TEMP/overlay_0536.bin"
cp -f "$_TEMP/overlay/overlay_0537.bin" "$_TEMP/overlay_0537.bin"
cp -f "$_TEMP/overlay/overlay_0538.bin" "$_TEMP/overlay_0538.bin"
cp -f "$_TEMP/overlay/overlay_0539.bin" "$_TEMP/overlay_0539.bin"
cp -f "$_TEMP/overlay/overlay_0540.bin" "$_TEMP/overlay_0540.bin"
cp -f "$_TEMP/overlay/overlay_0541.bin" "$_TEMP/overlay_0541.bin"
cp -f "$_TEMP/overlay/overlay_0542.bin" "$_TEMP/overlay_0542.bin"
cp -f "$_TEMP/overlay/overlay_0543.bin" "$_TEMP/overlay_0543.bin"
cp -f "$_TEMP/overlay/overlay_0544.bin" "$_TEMP/overlay_0544.bin"
cp -f "$_TEMP/overlay/overlay_0551.bin" "$_TEMP/overlay_0551.bin"
cp -f "$_TEMP/overlay/overlay_0556.bin" "$_TEMP/overlay_0556.bin"
cp -f "$_TEMP/overlay/overlay_0559.bin" "$_TEMP/overlay_0559.bin"
cp -f "$_TEMP/overlay/overlay_0566.bin" "$_TEMP/overlay_0566.bin"
cp -f "$_TEMP/overlay/overlay_0573.bin" "$_TEMP/overlay_0573.bin"
cp -f "$_TEMP/overlay/overlay_0577.bin" "$_TEMP/overlay_0577.bin"
cp -f "$_TEMP/overlay/overlay_0578.bin" "$_TEMP/overlay_0578.bin"
cp -f "$_TEMP/overlay/overlay_0579.bin" "$_TEMP/overlay_0579.bin"
cp -f "$_TEMP/overlay/overlay_0580.bin" "$_TEMP/overlay_0580.bin"
cp -f "$_TEMP/overlay/overlay_0581.bin" "$_TEMP/overlay_0581.bin"
cp -f "$_TEMP/overlay/overlay_0582.bin" "$_TEMP/overlay_0582.bin"
cp -f "$_TEMP/overlay/overlay_0599.bin" "$_TEMP/overlay_0599.bin"
cp -f "$_TEMP/overlay/overlay_0600.bin" "$_TEMP/overlay_0600.bin"
cp -f "$_TEMP/overlay/overlay_0601.bin" "$_TEMP/overlay_0601.bin"
cp -f "$_TEMP/overlay/overlay_0602.bin" "$_TEMP/overlay_0602.bin"
cp -f "$_TEMP/overlay/overlay_0603.bin" "$_TEMP/overlay_0603.bin"
cp -f "$_TEMP/overlay/overlay_0604.bin" "$_TEMP/overlay_0604.bin"
cp -f "$_TEMP/overlay/overlay_0605.bin" "$_TEMP/overlay_0605.bin"
cp -f "$_TEMP/overlay/overlay_0606.bin" "$_TEMP/overlay_0606.bin"
cp -f "$_TEMP/overlay/overlay_0607.bin" "$_TEMP/overlay_0607.bin"
cp -f "$_TEMP/overlay/overlay_0608.bin" "$_TEMP/overlay_0608.bin"
cp -f "$_TEMP/overlay/overlay_0609.bin" "$_TEMP/overlay_0609.bin"
cp -f "$_TEMP/overlay/overlay_0610.bin" "$_TEMP/overlay_0610.bin"
cp -f "$_TEMP/overlay/overlay_0611.bin" "$_TEMP/overlay_0611.bin"
cp -f "$_TEMP/overlay/overlay_0624.bin" "$_TEMP/overlay_0624.bin"
cp -f "$_TEMP/overlay/overlay_0625.bin" "$_TEMP/overlay_0625.bin"
cp -f "$_TEMP/overlay/overlay_0627.bin" "$_TEMP/overlay_0627.bin"
cp -f "$_TEMP/field_094_tiles1.bin" "$_TEMP/field_094_tiles1.dec"
cp -f "$_TEMP/field_098_tiles1.bin" "$_TEMP/field_098_tiles1.dec"
cp -f "$_TEMP/models/models_131.bin" "$_TEMP/models_taurus.nsbmd"
cp -f "$_TEMP/models/models_132.bin" "$_TEMP/models_cygnus.nsbmd"
cp -f "$_TEMP/models/models_133.bin" "$_TEMP/models_harp.nsbmd"
cp -f "$_TEMP/models/models_134.bin" "$_TEMP/models_libra.nsbmd"
cp -f "$_TEMP/models/models_135.bin" "$_TEMP/models_ophiuca.nsbmd"
cp -f "$_TEMP/models/models_136.bin" "$_TEMP/models_gemini_b.nsbmd"
cp -f "$_TEMP/models/models_137.bin" "$_TEMP/models_gemini_w.nsbmd"
cp -f "$_TEMP/models/models_140.bin" "$_TEMP/models_cancer.nsbmd"
cp -f "$_TEMP/models/models_141.bin" "$_TEMP/models_wolf.nsbmd"
cp -f "$_TEMP/models/models_142.bin" "$_TEMP/models_crown.nsbmd"
cp -f "$_TEMP/models/models_146.bin" "$_TEMP/models_leo.nsbmd"
cp -f "$_TEMP/models/models_151.bin" "$_TEMP/models_megaman.nsbmd"
cp -f "$_TEMP/models/models_152.bin" "$_TEMP/models_megaman_charge.nsbmd"
cp -f "$_TEMP/models/models_154.bin" "$_TEMP/models_pegasus_charge.nsbmd"
cp -f "$_TEMP/models/models_156.bin" "$_TEMP/models_leo_charge.nsbmd"
cp -f "$_TEMP/models/models_158.bin" "$_TEMP/models_dragon_charge.nsbmd"
cp -f "$_TEMP/models/models_206.bin" "$_TEMP/models_harp_speaker.nsbmd"
cp -f "$_TEMP/models/models_228.bin" "$_TEMP/models_cancer_claw.nsbmd"
cp -f "$_TEMP/models/models_233.bin" "$_TEMP/models_wolf_claw1.nsbmd"
cp -f "$_TEMP/models/models_237.bin" "$_TEMP/models_wolf_claw2.nsbmd"
cp -f "$_TEMP/models/models_240.bin" "$_TEMP/models_leo_claw.nsbmd"
cp -f "$_TEMP/models/models_262.bin" "$_TEMP/models_cygnus_feather.nsbmd"
cp -f "$_TEMP/models/models_290.bin" "$_TEMP/models_bustercharge1.nsbmd"
cp -f "$_TEMP/models/models_291.bin" "$_TEMP/models_bustercharge2.nsbmd"
cp -f "$_TEMP/models/models_287.bin" "$_TEMP/models_busterchargefire.nsbmd"
cp -f "$_TEMP/models/models_311.bin" "$_TEMP/models_bustershot.nsbmd"
cp -f "$_TEMP/models/models_353.bin" "$_TEMP/models_guard.nsbmd"
_tools/blz -d "$_TEMP/arm9.dec" || exit 1
_tools/blz -d "$_TEMP/overlay_0000.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0002.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0003.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0007.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0010.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0012.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0013.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0014.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0015.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0016.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0017.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0018.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0019.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0020.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0021.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0024.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0025.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0027.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0028.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0029.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0036.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0082.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0107.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0116.bin" || exit 1
# tools\blz.exe -d "%_TEMP%\overlay_0133.bin" || goto :error
# tools\blz.exe -d "%_TEMP%\overlay_0134.bin" || goto :error
_tools/blz -d "$_TEMP/overlay_0139.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0145.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0146.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0147.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0150.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0157.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0159.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0161.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0162.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0167.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0172.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0177.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0178.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0179.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0180.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0181.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0182.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0183.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0184.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0185.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0186.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0187.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0188.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0189.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0190.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0191.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0193.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0197.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0198.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0200.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0201.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0202.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0203.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0204.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0205.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0207.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0208.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0210.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0211.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0213.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0219.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0220.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0221.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0235.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0238.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0260.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0269.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0277.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0286.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0287.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0293.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0298.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0320.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0322.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0333.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0376.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0391.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0426.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0445.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0449.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0453.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0463.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0464.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0465.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0466.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0467.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0468.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0469.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0470.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0471.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0480.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0511.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0512.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0517.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0518.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0519.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0520.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0521.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0522.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0523.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0524.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0525.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0526.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0527.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0528.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0530.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0535.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0536.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0537.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0538.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0539.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0540.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0541.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0542.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0543.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0544.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0551.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0556.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0559.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0566.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0573.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0577.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0578.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0579.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0580.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0581.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0582.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0599.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0600.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0601.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0602.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0603.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0604.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0605.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0606.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0607.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0608.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0609.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0610.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0611.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0624.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0625.bin" || exit 1
_tools/blz -d "$_TEMP/overlay_0627.bin" || exit 1
_tools/lzss -d "$_TEMP/field_094_tiles0.dec" || exit 1
_tools/lzss -d "$_TEMP/field_094_tiles1.dec" || exit 1
_tools/lzss -d "$_TEMP/field_095_layer0.dec" || exit 1
_tools/lzss -d "$_TEMP/field_096_blocks.dec" || exit 1
_tools/lzss -d "$_TEMP/field_098_tiles0.dec" || exit 1
_tools/lzss -d "$_TEMP/field_098_tiles1.dec" || exit 1
_tools/lzss -d "$_TEMP/field_099_layer0.dec" || exit 1
_tools/lzss -d "$_TEMP/field_100_blocks.dec" || exit 1
_tools/lzss -d "$_TEMP/field_223_blocks.dec" || exit 1
_tools/lzss -d "$_TEMP/field_265_blocks.dec" || exit 1
_tools/lzss -d "$_TEMP/fieldcardforce/fieldcardforce_13.bin" || exit 1
_tools/lzss -d "$_TEMP/fieldcardforce/fieldcardforce_15.bin" || exit 1
_tools/lzss -d "$_TEMP/fieldcardforce/fieldcardforce_20.bin" || exit 1
_tools/lzss -d "$_TEMP/fieldcardforce_local/fieldcardforce_local_12.bin" || exit 1
_tools/lzss -d "$_TEMP/screen_common/screen_common_18.bin" || exit 1
_tools/lzss -d "$_TEMP/screen_local/screen_local_00.bin" || exit 1
_tools/lzss -d "$_TEMP/subscreen/subscreen_162.bin" || exit 1
_tools/lzss -d "$_TEMP/subscreen_local/subscreen_local_036.bin" || exit 1
_tools/lzss -d "$_TEMP/subscreen_record_local/subscreen_record_local_0.bin" || exit 1
_tools/lzss -d "$_TEMP/models_taurus.nsbmd"
_tools/lzss -d "$_TEMP/models_cygnus.nsbmd"
_tools/lzss -d "$_TEMP/models_harp.nsbmd"
_tools/lzss -d "$_TEMP/models_libra.nsbmd"
_tools/lzss -d "$_TEMP/models_ophiuca.nsbmd"
_tools/lzss -d "$_TEMP/models_gemini_b.nsbmd"
_tools/lzss -d "$_TEMP/models_gemini_w.nsbmd"
_tools/lzss -d "$_TEMP/models_cancer.nsbmd"
_tools/lzss -d "$_TEMP/models_wolf.nsbmd"
_tools/lzss -d "$_TEMP/models_crown.nsbmd"
_tools/lzss -d "$_TEMP/models_leo.nsbmd"
_tools/lzss -d "$_TEMP/models_megaman.nsbmd"
_tools/lzss -d "$_TEMP/models_harp_speaker.nsbmd"
_tools/lzss -d "$_TEMP/models_cancer_claw.nsbmd"
_tools/lzss -d "$_TEMP/models_wolf_claw1.nsbmd"
_tools/lzss -d "$_TEMP/models_wolf_claw2.nsbmd"
_tools/lzss -d "$_TEMP/models_leo_claw.nsbmd"
_tools/lzss -d "$_TEMP/models_cygnus_feather.nsbmd"
_tools/lzss -d "$_TEMP/models_megaman.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_megaman_charge.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_pegasus_charge.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_leo_charge.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_dragon_charge.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_bustercharge1.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_bustercharge2.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_busterchargefire.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_bustershot.nsbmd" || exit 1
_tools/lzss -d "$_TEMP/models_guard.nsbmd" || exit 1
cp -f "$_TEMP/field_096_blocks.dec" "$_TEMP/field_096_blocks.bak.dec"
cp -f "$_TEMP/field_100_blocks.dec" "$_TEMP/field_100_blocks.bak.dec"
cp -f "$_TEMP/field_223_blocks.dec" "$_TEMP/field_223_blocks.bak.dec"
cp -f "$_TEMP/field_265_blocks.dec" "$_TEMP/field_265_blocks.bak.dec"

echo Extracting fonts...
wine tools/PixelPet.exe Import-Bytes "$_TEMP/arm9.dec" -o 0xCB608 -l 0x8800 Export-Bytes "$_TEMP/font0.bin" || exit 1
wine tools/PixelPet.exe Import-Bytes "$_TEMP/arm9.dec" -o 0xD3E08 -l 0x8800 Export-Bytes "$_TEMP/font1.bin" || exit 1
wine tools/PixelPet.exe Import-Bytes "$_TEMP/arm9.dec" -o 0xDC608 -l 0xF180 Export-Bytes "$_TEMP/font2.bin" || exit 1

echo Generating graphics...
./gfx.sh || exit 1

echo Generating sprites...
_tools/armips "sprite/mirror.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/mettenna.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/mettenna-simple.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/musicbox.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/omegaxis.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/cepheus.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/mrhertz.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/mrhertz-gold.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
# tools\armips.exe "sprite/mrfamous.spr.asm" ^
# 	-strequ TEMP "%_TEMP%" || goto :error
_tools/armips "sprite/mrfamous-face.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/transer.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1
_tools/armips "sprite/titlescreen-ui.spr.asm" \
-strequ TEMP "$_TEMP" || exit 1

echo Importing text...
wine tools/TextPet.exe \
Load-Plugins "tools/plugins" \
Game MMSF1 \
Read-Text-Archives "$_TEMP/mess" --format msg \
Read-Text-Archives "tpl" --format tpl --patch \
Insert-Text-Boxes "txt" --recursive \
Write-Text-Archives "$_TPL_OUT" --format tpl --single \
Write-Text-Archives "$_TXT_OUT" --format txt --single \
Write-Text-Archives "$_TEMP/mess_out" --format msg || exit 1

echo Importing sound...
_tools/venv/bin/python sound.py "$_TEMP" || exit 1

echo Importing textures...
python texture.py "$_TEMP" || exit 1

echo Importing files...
# Banner
cp -f imports/banner.bin "$_TEMP/banner.bin"
# Pat mugshot
cp -f imports/sprites_face_pat.spr.bin "$_TEMP/subscreen/subscreen_169.bin"
# Personal Screen tiles
cp -f "$_TEMP/personal-pegasus.img.bin" "$_TEMP/subscreen/subscreen_170.bin"
cp -f "$_TEMP/personal-leo.img.bin" "$_TEMP/subscreen/subscreen_171.bin"
cp -f "$_TEMP/personal-dragon.img.bin" "$_TEMP/subscreen/subscreen_172.bin"
# Personal Screen tilemap
cp -f "$_TEMP/personal.map.bin" "$_TEMP/subscreen/subscreen_015.bin"
# Personal Screen palette
cp -f "$_TEMP/personal-pegasus.pal.bin" "$_TEMP/subscreen/subscreen_173.bin"
cp -f "$_TEMP/personal-leo.pal.bin" "$_TEMP/subscreen/subscreen_174.bin"
cp -f "$_TEMP/personal-dragon.pal.bin" "$_TEMP/subscreen/subscreen_175.bin"
# Personal Screen Geo palette
cp -f "$_TEMP/pegasus/subscreen/subscreen_012.bin" "$_TEMP/subscreen/subscreen_176.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_012.bin" "$_TEMP/subscreen/subscreen_177.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_012.bin" "$_TEMP/subscreen/subscreen_178.bin"
# Personal Screen Mega Man palette
cp -f "$_TEMP/pegasus/subscreen/subscreen_018.bin" "$_TEMP/subscreen/subscreen_179.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_018.bin" "$_TEMP/subscreen/subscreen_180.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_018.bin" "$_TEMP/subscreen/subscreen_181.bin"
# Transer Screen admin icon palette
cp -f "$_TEMP/pegasus/subscreen/subscreen_004.bin" "$_TEMP/subscreen/subscreen_182.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_004.bin" "$_TEMP/subscreen/subscreen_183.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_004.bin" "$_TEMP/subscreen/subscreen_184.bin"
# Transer Screen admin icon tiles
cp -f "$_TEMP/pegasus/subscreen/subscreen_003.bin" "$_TEMP/subscreen/subscreen_185.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_003.bin" "$_TEMP/subscreen/subscreen_186.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_003.bin" "$_TEMP/subscreen/subscreen_187.bin"
# Transer Screen background palette
cp -f "$_TEMP/pegasus/subscreen/subscreen_002.bin" "$_TEMP/subscreen/subscreen_188.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_002.bin" "$_TEMP/subscreen/subscreen_189.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_002.bin" "$_TEMP/subscreen/subscreen_190.bin"
# Transer Screen background tilemap
cp -f "$_TEMP/pegasus/subscreen/subscreen_001.bin" "$_TEMP/subscreen/subscreen_191.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_001.bin" "$_TEMP/subscreen/subscreen_192.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_001.bin" "$_TEMP/subscreen/subscreen_193.bin"
# Transer Screen background tiles
cp -f "$_TEMP/pegasus/subscreen/subscreen_000.bin" "$_TEMP/subscreen/subscreen_194.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_000.bin" "$_TEMP/subscreen/subscreen_195.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_000.bin" "$_TEMP/subscreen/subscreen_196.bin"
# Transer Screen admin icon tilemap 1
cp -f "$_TEMP/pegasus/subscreen/subscreen_005.bin" "$_TEMP/subscreen/subscreen_197.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_005.bin" "$_TEMP/subscreen/subscreen_198.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_005.bin" "$_TEMP/subscreen/subscreen_199.bin"
# Transer Screen admin icon tilemap 2
cp -f "$_TEMP/pegasus/subscreen/subscreen_006.bin" "$_TEMP/subscreen/subscreen_200.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_006.bin" "$_TEMP/subscreen/subscreen_201.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_006.bin" "$_TEMP/subscreen/subscreen_202.bin"
# Transer Screen admin icon tilemap 3
cp -f "$_TEMP/pegasus/subscreen/subscreen_007.bin" "$_TEMP/subscreen/subscreen_203.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_007.bin" "$_TEMP/subscreen/subscreen_204.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_007.bin" "$_TEMP/subscreen/subscreen_205.bin"
# Transer Screen admin icon tilemap 4
cp -f "$_TEMP/pegasus/subscreen/subscreen_008.bin" "$_TEMP/subscreen/subscreen_206.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_008.bin" "$_TEMP/subscreen/subscreen_207.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_008.bin" "$_TEMP/subscreen/subscreen_208.bin"
# Transer Screen admin icon tilemap 5
cp -f "$_TEMP/pegasus/subscreen/subscreen_009.bin" "$_TEMP/subscreen/subscreen_209.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_009.bin" "$_TEMP/subscreen/subscreen_210.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_009.bin" "$_TEMP/subscreen/subscreen_211.bin"
# Transer Screen admin icon tilemap 6
cp -f "$_TEMP/pegasus/subscreen/subscreen_010.bin" "$_TEMP/subscreen/subscreen_212.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_010.bin" "$_TEMP/subscreen/subscreen_213.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_010.bin" "$_TEMP/subscreen/subscreen_214.bin"
# Mega Screen background tiles
cp -f "$_TEMP/megascreen-pegasus.img.bin" "$_TEMP/subscreen/subscreen_215.bin"
cp -f "$_TEMP/megascreen-leo.img.bin" "$_TEMP/subscreen/subscreen_216.bin"
cp -f "$_TEMP/megascreen-dragon.img.bin" "$_TEMP/subscreen/subscreen_217.bin"
# Mega Screen background map
cp -f "$_TEMP/megascreen.map.bin" "$_TEMP/subscreen/subscreen_028.bin"
# Mega Screen background palette
cp -f "$_TEMP/pegasus/subscreen/subscreen_029.bin" "$_TEMP/subscreen/subscreen_218.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_029.bin" "$_TEMP/subscreen/subscreen_219.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_029.bin" "$_TEMP/subscreen/subscreen_220.bin"
# Mega Screen Transer System tiles
cp -f "$_TEMP/pegasus/subscreen/subscreen_030.bin" "$_TEMP/subscreen/subscreen_221.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_030.bin" "$_TEMP/subscreen/subscreen_222.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_030.bin" "$_TEMP/subscreen/subscreen_223.bin"
# Mega Screen Transer System palette
cp -f "$_TEMP/pegasus/subscreen/subscreen_032.bin" "$_TEMP/subscreen/subscreen_224.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_032.bin" "$_TEMP/subscreen/subscreen_225.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_032.bin" "$_TEMP/subscreen/subscreen_226.bin"
# Brother Screen buttons 1
cp -f "$_TEMP/pegasus/subscreen/subscreen_021.bin" "$_TEMP/subscreen/subscreen_227.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_021.bin" "$_TEMP/subscreen/subscreen_228.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_021.bin" "$_TEMP/subscreen/subscreen_229.bin"
# Brother Screen buttons 2
cp -f "$_TEMP/pegasus/subscreen/subscreen_022.bin" "$_TEMP/subscreen/subscreen_230.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_022.bin" "$_TEMP/subscreen/subscreen_231.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_022.bin" "$_TEMP/subscreen/subscreen_232.bin"
# Brother Screen background tiles
cp -f "$_TEMP/pegasus/subscreen/subscreen_023.bin" "$_TEMP/subscreen/subscreen_233.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_023.bin" "$_TEMP/subscreen/subscreen_234.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_023.bin" "$_TEMP/subscreen/subscreen_235.bin"
# Brother Screen background palette
cp -f "$_TEMP/pegasus/subscreen/subscreen_025.bin" "$_TEMP/subscreen/subscreen_236.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_025.bin" "$_TEMP/subscreen/subscreen_237.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_025.bin" "$_TEMP/subscreen/subscreen_238.bin"
# Brother Screen admin sprite
cp -f "$_TEMP/pegasus/subscreen/subscreen_020.bin" "$_TEMP/subscreen/subscreen_239.bin"
cp -f "$_TEMP/leo/subscreen/subscreen_020.bin" "$_TEMP/subscreen/subscreen_240.bin"
cp -f "$_TEMP/dragon/subscreen/subscreen_020.bin" "$_TEMP/subscreen/subscreen_241.bin"
# Mega Screen (empty) background map
cp -f "$_TEMP/megascreen-empty.map.bin" "$_TEMP/subscreen/subscreen_243.bin"
# Personal Screen Level tiles
cp -f "$_TEMP/personal-pegasus-lv.img.bin" "$_TEMP/subscreen_local/subscreen_local_139.bin"
cp -f "$_TEMP/personal-leo-lv.img.bin" "$_TEMP/subscreen_local/subscreen_local_140.bin"
cp -f "$_TEMP/personal-dragon-lv.img.bin" "$_TEMP/subscreen_local/subscreen_local_141.bin"
# Personal Screen Exit tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_006.bin" "$_TEMP/subscreen_local/subscreen_local_142.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_006.bin" "$_TEMP/subscreen_local/subscreen_local_143.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_006.bin" "$_TEMP/subscreen_local/subscreen_local_144.bin"
# Personal Screen HP tiles
cp -f "$_TEMP/personal-pegasus-hp.img.bin" "$_TEMP/subscreen_local/subscreen_local_145.bin"
cp -f "$_TEMP/personal-leo-hp.img.bin" "$_TEMP/subscreen_local/subscreen_local_146.bin"
cp -f "$_TEMP/personal-dragon-hp.img.bin" "$_TEMP/subscreen_local/subscreen_local_147.bin"
# Personal Screen Favorite tiles
cp -f "$_TEMP/personal-pegasus-favorite.img.bin" "$_TEMP/subscreen_local/subscreen_local_148.bin"
cp -f "$_TEMP/personal-leo-favorite.img.bin" "$_TEMP/subscreen_local/subscreen_local_149.bin"
cp -f "$_TEMP/personal-dragon-favorite.img.bin" "$_TEMP/subscreen_local/subscreen_local_150.bin"
# Transer Screen Equip 1 tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_012.bin" "$_TEMP/subscreen_local/subscreen_local_151.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_012.bin" "$_TEMP/subscreen_local/subscreen_local_152.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_012.bin" "$_TEMP/subscreen_local/subscreen_local_153.bin"
# Transer Screen Equip 2 tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_014.bin" "$_TEMP/subscreen_local/subscreen_local_154.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_014.bin" "$_TEMP/subscreen_local/subscreen_local_155.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_014.bin" "$_TEMP/subscreen_local/subscreen_local_156.bin"
# Transer Screen Equip 3 tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_016.bin" "$_TEMP/subscreen_local/subscreen_local_157.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_016.bin" "$_TEMP/subscreen_local/subscreen_local_158.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_016.bin" "$_TEMP/subscreen_local/subscreen_local_159.bin"
# Transer Screen HP tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_018.bin" "$_TEMP/subscreen_local/subscreen_local_160.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_018.bin" "$_TEMP/subscreen_local/subscreen_local_161.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_018.bin" "$_TEMP/subscreen_local/subscreen_local_162.bin"
# Transer Screen Zenny tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_020.bin" "$_TEMP/subscreen_local/subscreen_local_163.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_020.bin" "$_TEMP/subscreen_local/subscreen_local_164.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_020.bin" "$_TEMP/subscreen_local/subscreen_local_165.bin"
# Transer Screen Buttons
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_022.bin" "$_TEMP/subscreen_local/subscreen_local_166.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_022.bin" "$_TEMP/subscreen_local/subscreen_local_167.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_022.bin" "$_TEMP/subscreen_local/subscreen_local_168.bin"
# Mega Screen Ability tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_023.bin" "$_TEMP/subscreen_local/subscreen_local_169.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_023.bin" "$_TEMP/subscreen_local/subscreen_local_170.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_023.bin" "$_TEMP/subscreen_local/subscreen_local_171.bin"
# Mega Screen Exit tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_025.bin" "$_TEMP/subscreen_local/subscreen_local_172.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_025.bin" "$_TEMP/subscreen_local/subscreen_local_173.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_025.bin" "$_TEMP/subscreen_local/subscreen_local_174.bin"
# Mega Screen Mega Man tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_027.bin" "$_TEMP/subscreen_local/subscreen_local_175.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_027.bin" "$_TEMP/subscreen_local/subscreen_local_176.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_027.bin" "$_TEMP/subscreen_local/subscreen_local_177.bin"
# Mega Screen Weapon tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_029.bin" "$_TEMP/subscreen_local/subscreen_local_178.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_029.bin" "$_TEMP/subscreen_local/subscreen_local_179.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_029.bin" "$_TEMP/subscreen_local/subscreen_local_180.bin"
# Mega Screen Mega tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_031.bin" "$_TEMP/subscreen_local/subscreen_local_181.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_031.bin" "$_TEMP/subscreen_local/subscreen_local_182.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_031.bin" "$_TEMP/subscreen_local/subscreen_local_183.bin"
# Brother Screen Exit tiles
cp -f "$_TEMP/pegasus/subscreen_local/subscreen_local_000.bin" "$_TEMP/subscreen_local/subscreen_local_184.bin"
cp -f "$_TEMP/leo/subscreen_local/subscreen_local_000.bin" "$_TEMP/subscreen_local/subscreen_local_185.bin"
cp -f "$_TEMP/dragon/subscreen_local/subscreen_local_000.bin" "$_TEMP/subscreen_local/subscreen_local_186.bin"
# Records buttons
cp -f imports/sprites_record.spr.bin "$_TEMP/subscreen_record/subscreen_record_4.bin"
# Title Screen
cp -f "$_TEMP/titlescreen.img.bin" "$_TEMP/screen_common/screen_common_15.bin"
cp -f "$_TEMP/titlescreen.map.bin" "$_TEMP/screen_common/screen_common_16.bin"
# Mega Screen Scanner options
cp -f "$_TEMP/subscreen/subscreen_162.bin" "$_TEMP/subscreen_local/subscreen_local_187.bin"
# Battle Card icons
cp -f "$_TEMP/cardicons.img.bin" "$_TEMP/subscreen/subscreen_088.bin"
cp -f "$_TEMP/cardicons.pal.bin" "$_TEMP/subscreen/subscreen_089.bin"
cp -f "$_TEMP/cardicons-star.img.bin" "$_TEMP/subscreen/subscreen_242.bin"
# Satellite Admin overworld sprites
cp -f imports/fieldobj_pegasusmagic.spr.bin "$_TEMP/fieldobj/fieldobj_369.bin"
cp -f imports/fieldobj_leokingdom.spr.bin "$_TEMP/fieldobj/fieldobj_370.bin"
cp -f imports/fieldobj_dragonsky.spr.bin "$_TEMP/fieldobj/fieldobj_371.bin"
# Mirror overworld sprite
cp -f "$_TEMP/mirror.spr.bin" "$_TEMP/fieldobj/fieldobj_372.bin"
# Mettenna overworld sprite
cp -f "$_TEMP/mettenna.spr.bin" "$_TEMP/fieldobj/fieldobj_373.bin"
cp -f "$_TEMP/mettenna-simple.spr.bin" "$_TEMP/fieldobj/fieldobj_114.bin"
# Brother Data
cp -f imports/brodata-boktai1-aaron.bin "$_TEMP/field_local/field_local_09.bin"
cp -f imports/brodata-boktai2-lucian.bin "$_TEMP/field_local/field_local_10.bin"
cp -f imports/brodata-boktai3-toasty.bin "$_TEMP/field_local/field_local_11.bin"
cp -f imports/brodata-boktai4-nero.bin "$_TEMP/field_local/field_local_12.bin"
cp -f imports/brodata-boktai5-bea.bin "$_TEMP/field_local/field_local_13.bin"
cp -f imports/brodata-boktai6-lisbeth.bin "$_TEMP/field_local/field_local_14.bin"
# Mega Man mugshot
cp -f "imports/fieldface_megaman.spr.bin" "$_TEMP/fieldface/fieldface_061.bin"
# Omega-Xis mugshot
cp -f "$_TEMP/omegaxis.spr.bin" "$_TEMP/fieldface/fieldface_062.bin"
# Cepheus mugshot
cp -f "$_TEMP/cepheus.spr.bin" "$_TEMP/fieldface/fieldface_082.bin"
# Mr. Hertz mugshot
cp -f "$_TEMP/mrhertz.spr.bin" "$_TEMP/fieldface/fieldface_084.bin"
cp -f "$_TEMP/mrhertz-gold.spr.bin" "$_TEMP/fieldface/fieldface_102.bin"
# Mr. Famous field object
# copy /Y "%_TEMP%\mrfamous.spr.bin" "%_TEMP%\fieldobj\fieldobj_374.bin"
cp -f imports/fieldobj_mrfamous.spr.bin "$_TEMP/fieldobj/fieldobj_374.bin"
# Mr. Famous mugshot
cp -f "$_TEMP/mrfamous-face.spr.bin" "$_TEMP/fieldface/fieldface_107.bin"
# Transer field object
cp -f "$_TEMP/transer.spr.bin" "$_TEMP/fieldobj/fieldobj_144.bin"
# Station Comp cursor
cp -f "$_TEMP/stationcomp-cursor.img.bin" "$_TEMP/fieldminigame/fieldminigame_12.bin"
# Hollow files
cp -f "$_TEMP/models_hollow.nsbmd" "$_TEMP/models/models_468.bin"
# Hollow sparks
cp -f "$_TEMP/mmsf2/models/models_651.bin" "$_TEMP/models/models_469.bin"
# Hollow barrier
cp -f "$_TEMP/mmsf2/models/models_653.bin" "$_TEMP/models/models_470.bin"
# Hollow magic
cp -f "$_TEMP/mmsf2/models/models_654.bin" "$_TEMP/models/models_471.bin"
# Hollow bazooka
cp -f "$_TEMP/models_hollowbazooka.nsbmd" "$_TEMP/models/models_472.bin"
# Hollow charge yellow
cp -f "$_TEMP/mmsf2/models/models_658.bin" "$_TEMP/models/models_473.bin"
# Hollow charge black
cp -f "$_TEMP/mmsf2/models/models_659.bin" "$_TEMP/models/models_474.bin"
# Hollow beam black
cp -f "$_TEMP/mmsf2/models/models_451.bin" "$_TEMP/models/models_475.bin"
# Hollow fan
cp -f "$_TEMP/mmsf2/models/models_454.bin" "$_TEMP/models/models_476.bin"
# Hollow hands yellow
cp -f "$_TEMP/mmsf2/models/models_660.bin" "$_TEMP/models/models_477.bin"
# Hollow hands black
cp -f "$_TEMP/mmsf2/models/models_661.bin" "$_TEMP/models/models_478.bin"
# Hollow bolt black
cp -f "$_TEMP/mmsf2/models/models_468.bin" "$_TEMP/models/models_479.bin"
# Hollow animations
cp -f "$_TEMP/mmsf2/motions/motions_0277.bin" "$_TEMP/motions/motions_850.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0278.bin" "$_TEMP/motions/motions_851.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0279.bin" "$_TEMP/motions/motions_852.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0280.bin" "$_TEMP/motions/motions_853.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0281.bin" "$_TEMP/motions/motions_854.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0282.bin" "$_TEMP/motions/motions_855.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0283.bin" "$_TEMP/motions/motions_856.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0284.bin" "$_TEMP/motions/motions_857.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0285.bin" "$_TEMP/motions/motions_858.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0286.bin" "$_TEMP/motions/motions_859.bin"
# Hollow sparks animation
cp -f "$_TEMP/mmsf2/motions/motions_1025.bin" "$_TEMP/motions/motions_860.bin"
# Hollow barrier animations
cp -f "$_TEMP/mmsf2/motions/motions_1026.bin" "$_TEMP/motions/motions_861.bin"
cp -f "$_TEMP/mmsf2/motions/motions_1027.bin" "$_TEMP/motions/motions_862.bin"
# Hollow magic animation
cp -f "$_TEMP/mmsf2/motions/motions_1028.bin" "$_TEMP/motions/motions_863.bin"
# Hollow bazooka animations
cp -f "$_TEMP/mmsf2/motions/motions_0682.bin" "$_TEMP/motions/motions_864.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0683.bin" "$_TEMP/motions/motions_865.bin"
# Hollow charge animation
cp -f "$_TEMP/mmsf2/motions/motions_1034.bin" "$_TEMP/motions/motions_866.bin"
cp -f "$_TEMP/mmsf2/motions/motions_1035.bin" "$_TEMP/motions/motions_867.bin"
# Hollow hands animation
cp -f "$_TEMP/mmsf2/motions/motions_1036.bin" "$_TEMP/motions/motions_868.bin"
# Hollow bolt animations
cp -f "$_TEMP/mmsf2/motions/motions_0872.bin" "$_TEMP/motions/motions_869.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0873.bin" "$_TEMP/motions/motions_870.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0874.bin" "$_TEMP/motions/motions_871.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0876.bin" "$_TEMP/motions/motions_872.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0877.bin" "$_TEMP/motions/motions_873.bin"
cp -f "$_TEMP/mmsf2/motions/motions_0878.bin" "$_TEMP/motions/motions_874.bin"
cp -f "$_TEMP/stages_hollow.nsbmd" "$_TEMP/stages/stages_33.bin"
# Virus database files
cp -f "$_TEMP/counter-hit.pal.bin" "$_TEMP/subscreen_record_local/subscreen_record_local_6.bin"
cp -f "$_TEMP/counter-hit.img.bin" "$_TEMP/subscreen_record_local/subscreen_record_local_7.bin"
cp -f "$_TEMP/database.map.bin" "$_TEMP/subscreen_record_local/subscreen_record_local_8.bin"
# Title Screen UI
cp -f "$_TEMP/titlescreen-ui.spr.bin" "$_TEMP/screen_local/screen_local_01.bin"
# Mega Man model
cp -f "$_TEMP/models_megaman_sf3hair.nsbmd" "$_TEMP/models/models_151.bin"
# Heat/Aqua Armor
cp -f "$_TEMP/models_heatarmor.nsbmd" "$_TEMP/models/models_480.bin"
cp -f "$_TEMP/models_aquaarmor.nsbmd" "$_TEMP/models/models_481.bin"
cp -f "$_TEMP/models_elecarmor.nsbmd" "$_TEMP/models/models_482.bin"
cp -f "$_TEMP/models_woodarmor.nsbmd" "$_TEMP/models/models_483.bin"
# Card Trader
cp -f "imports/fieldobj_cardtrader.spr.bin" "$_TEMP/fieldobj/fieldobj_254.bin"
# 1000 Note Challenge
cp -f "$_TEMP/notegame-sprites.img.bin" "$_TEMP/fieldminigame/fieldminigame_13.bin"
cp -f "$_TEMP/notegame-sprites.pal.bin" "$_TEMP/fieldminigame/fieldminigame_14.bin"
# Music box field object
cp -f "$_TEMP/musicbox.spr.bin" "$_TEMP/fieldobj/fieldobj_375.bin"
# Star Frag shop
cp -f "$_TEMP/starfrag-shop.map.bin" "$_TEMP/shop_local/shop_local_4.bin"
cp -f "$_TEMP/starfrag-shop.img.bin" "$_TEMP/shop_local/shop_local_5.bin"
# Mystery Wave
cp -f "imports/fieldobj_mysterywave.spr.bin" "$_TEMP/fieldobj/fieldobj_142.bin"
# Ken Suther
cp -f imports/fieldobj_kensuther.spr.bin "$_TEMP/fieldobj/fieldobj_015.bin"
# Boss panel
cp -f imports/fieldobj_bosspanel.spr.bin "$_TEMP/fieldobj/fieldobj_117.bin"
# Mega Man
cp -f imports/fieldobj_megaman-full.spr.bin "$_TEMP/fieldobj/fieldobj_073.bin"
# Thunderbolt
cp -f imports/fieldobj_thunderbolt.spr.bin "$_TEMP/fieldobj/fieldobj_376.bin"
# Hollow
cp -f imports/fieldobj_hollow.spr.bin "$_TEMP/fieldobj/fieldobj_377.bin"
# Hollow mugshot
cp -f imports/fieldface_hollow.spr.bin "$_TEMP/fieldface/fieldface_108.bin"
# Wave ball
cp -f imports/fieldobj_waveball.spr.bin "$_TEMP/fieldobj/fieldobj_125.bin"
# ThermoMan
cp -f "$_TEMP/thermoman.img.bin" "$_TEMP/fieldcardforce/fieldcardforce_13.bin"
cp -f "$_TEMP/thermoman.pal.bin" "$_TEMP/fieldcardforce/fieldcardforce_14.bin"
cp -f "$_TEMP/thermoman.map.bin" "$_TEMP/fieldcardforce/fieldcardforce_15.bin"
# Credits
cp -f "$_TEMP/credits-pegasus.img.bin" "$_TEMP/capcomlogo/capcomlogo_96.bin"
cp -f "$_TEMP/credits-leo.img.bin" "$_TEMP/capcomlogo/capcomlogo_97.bin"
cp -f "$_TEMP/credits-dragon.img.bin" "$_TEMP/capcomlogo/capcomlogo_98.bin"
cp -f "$_TEMP/credits-pegasus.map.bin" "$_TEMP/capcomlogo/capcomlogo_99.bin"
cp -f "$_TEMP/credits-leo.map.bin" "$_TEMP/capcomlogo/capcomlogo_100.bin"
cp -f "$_TEMP/credits-dragon.map.bin" "$_TEMP/capcomlogo/capcomlogo_101.bin"
# Extra premade face pics
cp -f imports/broface_geohappy.spr.bin "$_TEMP/subscreen_face/subscreen_face_53.bin"
cp -f imports/broface_hope.spr.bin "$_TEMP/subscreen_face/subscreen_face_54.bin"
cp -f imports/broface_kelvin.spr.bin "$_TEMP/subscreen_face/subscreen_face_55.bin"
cp -f imports/broface_boreal.spr.bin "$_TEMP/subscreen_face/subscreen_face_56.bin"
cp -f imports/broface_shepar.spr.bin "$_TEMP/subscreen_face/subscreen_face_57.bin"
cp -f imports/broface_pat.spr.bin "$_TEMP/subscreen_face/subscreen_face_58.bin"
cp -f imports/broface_cepheus.spr.bin "$_TEMP/subscreen_face/subscreen_face_59.bin"
cp -f imports/broface_megaman.spr.bin "$_TEMP/subscreen_face/subscreen_face_60.bin"
cp -f imports/broface_icepegasus.spr.bin "$_TEMP/subscreen_face/subscreen_face_61.bin"
cp -f imports/broface_fireleo.spr.bin "$_TEMP/subscreen_face/subscreen_face_62.bin"
cp -f imports/broface_greendragon.spr.bin "$_TEMP/subscreen_face/subscreen_face_63.bin"
cp -f imports/broface_spacesuit.spr.bin "$_TEMP/subscreen_face/subscreen_face_64.bin"
# SPECIAL name for extra premade face pics
cp -f imports/sprites_premade_face.spr.bin "$_TEMP/subscreen_face_local/subscreen_face_local_01.bin"
# Connect menu sprites
cp -f imports/sprites_connect.spr.bin "$_TEMP/screen_local/screen_local_08.bin"
# On Air menu sprites
cp -f imports/sprites_onair.spr.bin "$_TEMP/subscreen_local/subscreen_local_099.bin"
# Keyboard prerendered tiles
cp -f "$_TEMP/keyboard.img.bin" "$_TEMP/subscreen_local/subscreen_local_188.bin"
# Mail menu sprites
cp -f imports/sprites_mail.spr.bin "$_TEMP/subscreen_local/subscreen_local_101.bin"
# Mail sort menu
cp -f "$_TEMP/mailsort.img.bin" "$_TEMP/subscreen/subscreen_244.bin"
cp -f "$_TEMP/mailsort.map.bin" "$_TEMP/subscreen/subscreen_245.bin"
cp -f "$_TEMP/mailsort.pal.bin" "$_TEMP/subscreen/subscreen_246.bin"
# Folder button labels
cp -f imports/sprites_folder_labels.spr.bin "$_TEMP/subscreen_local/subscreen_local_036.bin"
# Boktai Brother page (English)
cp -f imports/sprites_boktai_brother.spr.bin "$_TEMP/subscreen_local/subscreen_local_135.bin"
cp -f "$_TEMP/boktai-brother-eng.img.bin" "$_TEMP/subscreen_local/subscreen_local_136.bin"
cp -f imports/boktai-brother.pal.bin "$_TEMP/subscreen_local/subscreen_local_137.bin"
cp -f "$_TEMP/boktai-brother-eng.map.bin" "$_TEMP/subscreen_local/subscreen_local_138.bin"
# Wave Scanner data page sprites (English)
cp -f imports/sprites_scannerdata.spr.bin "$_TEMP/subscreen_local/subscreen_local_187.bin"
# King Hertz
cp -f imports/fieldobj_kinghertz.spr.bin "$_TEMP/fieldobj/fieldobj_378.bin"
# King Hertz mugshot
cp -f imports/fieldface_kinghertz_blue.spr.bin "$_TEMP/fieldface/fieldface_109.bin"
cp -f imports/fieldface_kinghertz_yellow.spr.bin "$_TEMP/fieldface/fieldface_110.bin"
# Cygnus
cp -f imports/fieldobj_cygnus.spr.bin "$_TEMP/fieldobj/fieldobj_088.bin"
# Libra
cp -f imports/fieldobj_libra.spr.bin "$_TEMP/fieldobj/fieldobj_090.bin"
# Walking Jammer
cp -f imports/fieldobj_jammer_walking.spr.bin "$_TEMP/fieldobj/fieldobj_379.bin"
# Star Frag counter
cp -f "$_TEMP/starfrag-counter.img.bin" "$_TEMP/fieldcockpit/fieldcockpit_20.bin"
cp -f "$_TEMP/starfrag-counter.pal.bin" "$_TEMP/fieldcockpit/fieldcockpit_21.bin"
# Version
cp -f imports/version.spr.bin "$_TEMP/screen_common/screen_common_18.bin"
# Gemini sprite
cp -f imports/fieldobj_gemini.spr.bin "$_TEMP/fieldobj/fieldobj_092.bin"
cp -f imports/fieldobj_gemini_dash.spr.bin "$_TEMP/fieldobj/fieldobj_341.bin"
# Star Card Trader
cp -f imports/fieldobj_trader_starcard.spr.bin "$_TEMP/fieldobj/fieldobj_380.bin"
# Star Frag Trader
cp -f imports/fieldobj_trader_starfrag.spr.bin "$_TEMP/fieldobj/fieldobj_381.bin"
# Sheridan shadow mugshot
cp -f imports/fieldface_sheridan_shadow.spr.bin "$_TEMP/fieldface/fieldface_111.bin"
# Shin shadow mugshot
cp -f imports/fieldface_shin_shadow.spr.bin "$_TEMP/fieldface/fieldface_112.bin"
# Geo Color Mega Man
cp -f "$_TEMP/models_megaman_sf3hair_red.nsbmd" "$_TEMP/models/models_484.bin"
cp -f "$_TEMP/models_megaman_charge_cyan.nsbmd" "$_TEMP/models/models_485.bin"
cp -f "$_TEMP/models_pegasus_charge_cyan.nsbmd" "$_TEMP/models/models_486.bin"
cp -f "$_TEMP/models_leo_charge_cyan.nsbmd" "$_TEMP/models/models_487.bin"
cp -f "$_TEMP/models_dragon_charge_cyan.nsbmd" "$_TEMP/models/models_488.bin"
cp -f "$_TEMP/models_bustercharge1_cyan.nsbmd" "$_TEMP/models/models_489.bin"
cp -f "$_TEMP/models_bustercharge2_cyan.nsbmd" "$_TEMP/models/models_490.bin"
cp -f "$_TEMP/models_busterchargefire_cyan.nsbmd" "$_TEMP/models/models_491.bin"
cp -f "$_TEMP/models_bustershot_cyan.nsbmd" "$_TEMP/models/models_492.bin"
# Zack
cp -f "imports/fieldobj_zack.spr.bin" "$_TEMP/fieldobj/fieldobj_009.bin"
cp -f "imports/fieldobj_zack2.spr.bin" "$_TEMP/fieldobj/fieldobj_062.bin"
cp -f "imports/fieldobj_zack256.spr.bin" "$_TEMP/fieldobj/fieldobj_063.bin"
# DX bosses
cp -f "$_TEMP/models_taurus_dx.nsbmd" "$_TEMP/models/models_493.bin"
cp -f "$_TEMP/models_cygnus_dx.nsbmd" "$_TEMP/models/models_494.bin"
cp -f "$_TEMP/models_harp_dx.nsbmd" "$_TEMP/models/models_495.bin"
cp -f "$_TEMP/models_harp_speaker_dx.nsbmd" "$_TEMP/models/models_496.bin"
cp -f "$_TEMP/models_libra_dx.nsbmd" "$_TEMP/models/models_497.bin"
cp -f "$_TEMP/models_ophiuca_dx.nsbmd" "$_TEMP/models/models_498.bin"
cp -f "$_TEMP/models_gemini_b_dx.nsbmd" "$_TEMP/models/models_499.bin"
cp -f "$_TEMP/models_gemini_w_dx.nsbmd" "$_TEMP/models/models_500.bin"
cp -f "$_TEMP/models_cancer_dx.nsbmd" "$_TEMP/models/models_501.bin"
cp -f "$_TEMP/models_cancer_claw_dx.nsbmd" "$_TEMP/models/models_502.bin"
cp -f "$_TEMP/models_wolf_dx.nsbmd" "$_TEMP/models/models_503.bin"
cp -f "$_TEMP/models_wolf_claw1_dx.nsbmd" "$_TEMP/models/models_504.bin"
cp -f "$_TEMP/models_wolf_claw2_dx.nsbmd" "$_TEMP/models/models_505.bin"
cp -f "$_TEMP/models_crown_dx.nsbmd" "$_TEMP/models/models_506.bin"
cp -f "imports/texture_cygnus_bird_dx.nsbtx" "$_TEMP/models/models_507.bin"
cp -f "$_TEMP/models_cygnus_feather_dx.nsbmd" "$_TEMP/models/models_508.bin"
cp -f "imports/texture_pegasus_dx.nsbtx" "$_TEMP/models/models_509.bin"
cp -f "imports/texture_dragon_dx.nsbtx" "$_TEMP/models/models_510.bin"
cp -f "imports/texture_andromeda_dx.nsbtx" "$_TEMP/models/models_511.bin"
cp -f "$_TEMP/models_leo_dx.nsbmd" "$_TEMP/models/models_512.bin"
cp -f "$_TEMP/models_leo_claw_dx.nsbmd" "$_TEMP/models/models_513.bin"
cp -f "$_TEMP/models_hollow_dx.nsbmd" "$_TEMP/models/models_514.bin"
cp -f "$_TEMP/models_hollowbazooka_dx.nsbmd" "$_TEMP/models/models_515.bin"
# DX Mega Man
cp -f "$_TEMP/models_megaman_sf3hair_gold.nsbmd" "$_TEMP/models/models_516.bin"
cp -f "$_TEMP/models_megaman_charge_gold.nsbmd" "$_TEMP/models/models_517.bin"
cp -f "$_TEMP/models_pegasus_charge_gold.nsbmd" "$_TEMP/models/models_518.bin"
cp -f "$_TEMP/models_leo_charge_gold.nsbmd" "$_TEMP/models/models_519.bin"
cp -f "$_TEMP/models_dragon_charge_gold.nsbmd" "$_TEMP/models/models_520.bin"
cp -f "$_TEMP/models_bustercharge1_gold.nsbmd" "$_TEMP/models/models_521.bin"
cp -f "$_TEMP/models_bustercharge2_gold.nsbmd" "$_TEMP/models/models_522.bin"
cp -f "$_TEMP/models_busterchargefire_gold.nsbmd" "$_TEMP/models/models_523.bin"
cp -f "$_TEMP/models_bustershot_gold.nsbmd" "$_TEMP/models/models_524.bin"
# Library NEW
cp -f "$_TEMP/library-new.img.bin" "$_TEMP/subscreen/subscreen_148.bin"
# Library controls
cp -f "$_TEMP/library-controls.img.bin" "$_TEMP/subscreen_local/subscreen_local_103.bin"
cp -f "$_TEMP/library-controls.map.bin" "$_TEMP/subscreen_local/subscreen_local_104.bin"
# Game Over screen
cp -f "$_TEMP/pegasus/capcomlogo/capcomlogo_03.bin" "$_TEMP/capcomlogo/capcomlogo_102.bin"
cp -f "$_TEMP/leo/capcomlogo/capcomlogo_03.bin" "$_TEMP/capcomlogo/capcomlogo_103.bin"
cp -f "$_TEMP/dragon/capcomlogo/capcomlogo_03.bin" "$_TEMP/capcomlogo/capcomlogo_104.bin"
cp -f "$_TEMP/pegasus/capcomlogo/capcomlogo_04.bin" "$_TEMP/capcomlogo/capcomlogo_105.bin"
cp -f "$_TEMP/leo/capcomlogo/capcomlogo_04.bin" "$_TEMP/capcomlogo/capcomlogo_106.bin"
cp -f "$_TEMP/dragon/capcomlogo/capcomlogo_04.bin" "$_TEMP/capcomlogo/capcomlogo_107.bin"
cp -f "$_TEMP/pegasus/capcomlogo/capcomlogo_05.bin" "$_TEMP/capcomlogo/capcomlogo_108.bin"
cp -f "$_TEMP/leo/capcomlogo/capcomlogo_05.bin" "$_TEMP/capcomlogo/capcomlogo_109.bin"
cp -f "$_TEMP/dragon/capcomlogo/capcomlogo_05.bin" "$_TEMP/capcomlogo/capcomlogo_110.bin"
# Geo special sprites
cp -f imports/fieldobj_geospecial_visualizer.spr.bin "$_TEMP/fieldobj/fieldobj_382.bin"
# Blaze Charge
cp -f "$_TEMP/models_overcharge1.nsbmd" "$_TEMP/models/models_525.bin"
cp -f "$_TEMP/models_overcharge2.nsbmd" "$_TEMP/models/models_526.bin"
cp -f "$_TEMP/models_overcharge1_cyan.nsbmd" "$_TEMP/models/models_527.bin"
cp -f "$_TEMP/models_overcharge1_gold.nsbmd" "$_TEMP/models/models_528.bin"

echo Patching files...
_tools/armips "src_patch.asm" \
-strequ TEMP "$_TEMP" || exit 1

echo Compressing files...
cp -f "$_TEMP/arm9.dec" "$_TEMP/arm9.bin"
cp -f "$_TEMP/overlay_0000.bin" "$_TEMP/overlay/overlay_0000.bin"
cp -f "$_TEMP/overlay_0002.bin" "$_TEMP/overlay/overlay_0002.bin"
cp -f "$_TEMP/overlay_0003.bin" "$_TEMP/overlay/overlay_0003.bin"
cp -f "$_TEMP/overlay_0007.bin" "$_TEMP/overlay/overlay_0007.bin"
cp -f "$_TEMP/overlay_0010.bin" "$_TEMP/overlay/overlay_0010.bin"
cp -f "$_TEMP/overlay_0012.bin" "$_TEMP/overlay/overlay_0012.bin"
cp -f "$_TEMP/overlay_0013.bin" "$_TEMP/overlay/overlay_0013.bin"
cp -f "$_TEMP/overlay_0014.bin" "$_TEMP/overlay/overlay_0014.bin"
cp -f "$_TEMP/overlay_0015.bin" "$_TEMP/overlay/overlay_0015.bin"
cp -f "$_TEMP/overlay_0016.bin" "$_TEMP/overlay/overlay_0016.bin"
cp -f "$_TEMP/overlay_0017.bin" "$_TEMP/overlay/overlay_0017.bin"
cp -f "$_TEMP/overlay_0018.bin" "$_TEMP/overlay/overlay_0018.bin"
cp -f "$_TEMP/overlay_0019.bin" "$_TEMP/overlay/overlay_0019.bin"
cp -f "$_TEMP/overlay_0020.bin" "$_TEMP/overlay/overlay_0020.bin"
cp -f "$_TEMP/overlay_0021.bin" "$_TEMP/overlay/overlay_0021.bin"
cp -f "$_TEMP/overlay_0024.bin" "$_TEMP/overlay/overlay_0024.bin"
cp -f "$_TEMP/overlay_0025.bin" "$_TEMP/overlay/overlay_0025.bin"
cp -f "$_TEMP/overlay_0027.bin" "$_TEMP/overlay/overlay_0027.bin"
cp -f "$_TEMP/overlay_0028.bin" "$_TEMP/overlay/overlay_0028.bin"
cp -f "$_TEMP/overlay_0029.bin" "$_TEMP/overlay/overlay_0029.bin"
cp -f "$_TEMP/overlay_0036.bin" "$_TEMP/overlay/overlay_0036.bin"
cp -f "$_TEMP/overlay_0082.bin" "$_TEMP/overlay/overlay_0082.bin"
cp -f "$_TEMP/overlay_0107.bin" "$_TEMP/overlay/overlay_0107.bin"
cp -f "$_TEMP/overlay_0116.bin" "$_TEMP/overlay/overlay_0116.bin"
cp -f "$_TEMP/overlay_0133.bin" "$_TEMP/overlay/overlay_0133.bin"
cp -f "$_TEMP/overlay_0134.bin" "$_TEMP/overlay/overlay_0134.bin"
cp -f "$_TEMP/overlay_0139.bin" "$_TEMP/overlay/overlay_0139.bin"
cp -f "$_TEMP/overlay_0145.bin" "$_TEMP/overlay/overlay_0145.bin"
cp -f "$_TEMP/overlay_0146.bin" "$_TEMP/overlay/overlay_0146.bin"
cp -f "$_TEMP/overlay_0147.bin" "$_TEMP/overlay/overlay_0147.bin"
cp -f "$_TEMP/overlay_0150.bin" "$_TEMP/overlay/overlay_0150.bin"
cp -f "$_TEMP/overlay_0157.bin" "$_TEMP/overlay/overlay_0157.bin"
cp -f "$_TEMP/overlay_0159.bin" "$_TEMP/overlay/overlay_0159.bin"
cp -f "$_TEMP/overlay_0161.bin" "$_TEMP/overlay/overlay_0161.bin"
cp -f "$_TEMP/overlay_0162.bin" "$_TEMP/overlay/overlay_0162.bin"
cp -f "$_TEMP/overlay_0167.bin" "$_TEMP/overlay/overlay_0167.bin"
cp -f "$_TEMP/overlay_0172.bin" "$_TEMP/overlay/overlay_0172.bin"
cp -f "$_TEMP/overlay_0177.bin" "$_TEMP/overlay/overlay_0177.bin"
cp -f "$_TEMP/overlay_0178.bin" "$_TEMP/overlay/overlay_0178.bin"
cp -f "$_TEMP/overlay_0179.bin" "$_TEMP/overlay/overlay_0179.bin"
cp -f "$_TEMP/overlay_0180.bin" "$_TEMP/overlay/overlay_0180.bin"
cp -f "$_TEMP/overlay_0181.bin" "$_TEMP/overlay/overlay_0181.bin"
cp -f "$_TEMP/overlay_0182.bin" "$_TEMP/overlay/overlay_0182.bin"
cp -f "$_TEMP/overlay_0183.bin" "$_TEMP/overlay/overlay_0183.bin"
cp -f "$_TEMP/overlay_0184.bin" "$_TEMP/overlay/overlay_0184.bin"
cp -f "$_TEMP/overlay_0185.bin" "$_TEMP/overlay/overlay_0185.bin"
cp -f "$_TEMP/overlay_0186.bin" "$_TEMP/overlay/overlay_0186.bin"
cp -f "$_TEMP/overlay_0187.bin" "$_TEMP/overlay/overlay_0187.bin"
cp -f "$_TEMP/overlay_0188.bin" "$_TEMP/overlay/overlay_0188.bin"
cp -f "$_TEMP/overlay_0189.bin" "$_TEMP/overlay/overlay_0189.bin"
cp -f "$_TEMP/overlay_0190.bin" "$_TEMP/overlay/overlay_0190.bin"
cp -f "$_TEMP/overlay_0191.bin" "$_TEMP/overlay/overlay_0191.bin"
cp -f "$_TEMP/overlay_0193.bin" "$_TEMP/overlay/overlay_0193.bin"
cp -f "$_TEMP/overlay_0197.bin" "$_TEMP/overlay/overlay_0197.bin"
cp -f "$_TEMP/overlay_0198.bin" "$_TEMP/overlay/overlay_0198.bin"
cp -f "$_TEMP/overlay_0200.bin" "$_TEMP/overlay/overlay_0200.bin"
cp -f "$_TEMP/overlay_0201.bin" "$_TEMP/overlay/overlay_0201.bin"
cp -f "$_TEMP/overlay_0202.bin" "$_TEMP/overlay/overlay_0202.bin"
cp -f "$_TEMP/overlay_0203.bin" "$_TEMP/overlay/overlay_0203.bin"
cp -f "$_TEMP/overlay_0204.bin" "$_TEMP/overlay/overlay_0204.bin"
cp -f "$_TEMP/overlay_0205.bin" "$_TEMP/overlay/overlay_0205.bin"
cp -f "$_TEMP/overlay_0207.bin" "$_TEMP/overlay/overlay_0207.bin"
cp -f "$_TEMP/overlay_0208.bin" "$_TEMP/overlay/overlay_0208.bin"
cp -f "$_TEMP/overlay_0210.bin" "$_TEMP/overlay/overlay_0210.bin"
cp -f "$_TEMP/overlay_0211.bin" "$_TEMP/overlay/overlay_0211.bin"
cp -f "$_TEMP/overlay_0213.bin" "$_TEMP/overlay/overlay_0213.bin"
cp -f "$_TEMP/overlay_0219.bin" "$_TEMP/overlay/overlay_0219.bin"
cp -f "$_TEMP/overlay_0220.bin" "$_TEMP/overlay/overlay_0220.bin"
cp -f "$_TEMP/overlay_0221.bin" "$_TEMP/overlay/overlay_0221.bin"
cp -f "$_TEMP/overlay_0235.bin" "$_TEMP/overlay/overlay_0235.bin"
cp -f "$_TEMP/overlay_0238.bin" "$_TEMP/overlay/overlay_0238.bin"
cp -f "$_TEMP/overlay_0260.bin" "$_TEMP/overlay/overlay_0260.bin"
cp -f "$_TEMP/overlay_0269.bin" "$_TEMP/overlay/overlay_0269.bin"
cp -f "$_TEMP/overlay_0277.bin" "$_TEMP/overlay/overlay_0277.bin"
cp -f "$_TEMP/overlay_0286.bin" "$_TEMP/overlay/overlay_0286.bin"
cp -f "$_TEMP/overlay_0287.bin" "$_TEMP/overlay/overlay_0287.bin"
cp -f "$_TEMP/overlay_0293.bin" "$_TEMP/overlay/overlay_0293.bin"
cp -f "$_TEMP/overlay_0298.bin" "$_TEMP/overlay/overlay_0298.bin"
cp -f "$_TEMP/overlay_0320.bin" "$_TEMP/overlay/overlay_0320.bin"
cp -f "$_TEMP/overlay_0322.bin" "$_TEMP/overlay/overlay_0322.bin"
cp -f "$_TEMP/overlay_0333.bin" "$_TEMP/overlay/overlay_0333.bin"
cp -f "$_TEMP/overlay_0376.bin" "$_TEMP/overlay/overlay_0376.bin"
cp -f "$_TEMP/overlay_0391.bin" "$_TEMP/overlay/overlay_0391.bin"
cp -f "$_TEMP/overlay_0426.bin" "$_TEMP/overlay/overlay_0426.bin"
cp -f "$_TEMP/overlay_0445.bin" "$_TEMP/overlay/overlay_0445.bin"
cp -f "$_TEMP/overlay_0449.bin" "$_TEMP/overlay/overlay_0449.bin"
cp -f "$_TEMP/overlay_0453.bin" "$_TEMP/overlay/overlay_0453.bin"
cp -f "$_TEMP/overlay_0463.bin" "$_TEMP/overlay/overlay_0463.bin"
cp -f "$_TEMP/overlay_0464.bin" "$_TEMP/overlay/overlay_0464.bin"
cp -f "$_TEMP/overlay_0465.bin" "$_TEMP/overlay/overlay_0465.bin"
cp -f "$_TEMP/overlay_0466.bin" "$_TEMP/overlay/overlay_0466.bin"
cp -f "$_TEMP/overlay_0467.bin" "$_TEMP/overlay/overlay_0467.bin"
cp -f "$_TEMP/overlay_0468.bin" "$_TEMP/overlay/overlay_0468.bin"
cp -f "$_TEMP/overlay_0469.bin" "$_TEMP/overlay/overlay_0469.bin"
cp -f "$_TEMP/overlay_0470.bin" "$_TEMP/overlay/overlay_0470.bin"
cp -f "$_TEMP/overlay_0471.bin" "$_TEMP/overlay/overlay_0471.bin"
cp -f "$_TEMP/overlay_0479.bin" "$_TEMP/overlay/overlay_0479.bin"
cp -f "$_TEMP/overlay_0480.bin" "$_TEMP/overlay/overlay_0480.bin"
cp -f "$_TEMP/overlay_0511.bin" "$_TEMP/overlay/overlay_0511.bin"
cp -f "$_TEMP/overlay_0512.bin" "$_TEMP/overlay/overlay_0512.bin"
cp -f "$_TEMP/overlay_0517.bin" "$_TEMP/overlay/overlay_0517.bin"
cp -f "$_TEMP/overlay_0518.bin" "$_TEMP/overlay/overlay_0518.bin"
cp -f "$_TEMP/overlay_0519.bin" "$_TEMP/overlay/overlay_0519.bin"
cp -f "$_TEMP/overlay_0520.bin" "$_TEMP/overlay/overlay_0520.bin"
cp -f "$_TEMP/overlay_0521.bin" "$_TEMP/overlay/overlay_0521.bin"
cp -f "$_TEMP/overlay_0522.bin" "$_TEMP/overlay/overlay_0522.bin"
cp -f "$_TEMP/overlay_0523.bin" "$_TEMP/overlay/overlay_0523.bin"
cp -f "$_TEMP/overlay_0524.bin" "$_TEMP/overlay/overlay_0524.bin"
cp -f "$_TEMP/overlay_0525.bin" "$_TEMP/overlay/overlay_0525.bin"
cp -f "$_TEMP/overlay_0526.bin" "$_TEMP/overlay/overlay_0526.bin"
cp -f "$_TEMP/overlay_0527.bin" "$_TEMP/overlay/overlay_0527.bin"
cp -f "$_TEMP/overlay_0528.bin" "$_TEMP/overlay/overlay_0528.bin"
cp -f "$_TEMP/overlay_0530.bin" "$_TEMP/overlay/overlay_0530.bin"
cp -f "$_TEMP/overlay_0535.bin" "$_TEMP/overlay/overlay_0535.bin"
cp -f "$_TEMP/overlay_0536.bin" "$_TEMP/overlay/overlay_0536.bin"
cp -f "$_TEMP/overlay_0537.bin" "$_TEMP/overlay/overlay_0537.bin"
cp -f "$_TEMP/overlay_0538.bin" "$_TEMP/overlay/overlay_0538.bin"
cp -f "$_TEMP/overlay_0539.bin" "$_TEMP/overlay/overlay_0539.bin"
cp -f "$_TEMP/overlay_0540.bin" "$_TEMP/overlay/overlay_0540.bin"
cp -f "$_TEMP/overlay_0541.bin" "$_TEMP/overlay/overlay_0541.bin"
cp -f "$_TEMP/overlay_0542.bin" "$_TEMP/overlay/overlay_0542.bin"
cp -f "$_TEMP/overlay_0543.bin" "$_TEMP/overlay/overlay_0543.bin"
cp -f "$_TEMP/overlay_0544.bin" "$_TEMP/overlay/overlay_0544.bin"
cp -f "$_TEMP/overlay_0551.bin" "$_TEMP/overlay/overlay_0551.bin"
cp -f "$_TEMP/overlay_0556.bin" "$_TEMP/overlay/overlay_0556.bin"
cp -f "$_TEMP/overlay_0559.bin" "$_TEMP/overlay/overlay_0559.bin"
cp -f "$_TEMP/overlay_0566.bin" "$_TEMP/overlay/overlay_0566.bin"
cp -f "$_TEMP/overlay_0573.bin" "$_TEMP/overlay/overlay_0573.bin"
cp -f "$_TEMP/overlay_0577.bin" "$_TEMP/overlay/overlay_0577.bin"
cp -f "$_TEMP/overlay_0578.bin" "$_TEMP/overlay/overlay_0578.bin"
cp -f "$_TEMP/overlay_0579.bin" "$_TEMP/overlay/overlay_0579.bin"
cp -f "$_TEMP/overlay_0580.bin" "$_TEMP/overlay/overlay_0580.bin"
cp -f "$_TEMP/overlay_0581.bin" "$_TEMP/overlay/overlay_0581.bin"
cp -f "$_TEMP/overlay_0582.bin" "$_TEMP/overlay/overlay_0582.bin"
cp -f "$_TEMP/overlay_0599.bin" "$_TEMP/overlay/overlay_0599.bin"
cp -f "$_TEMP/overlay_0600.bin" "$_TEMP/overlay/overlay_0600.bin"
cp -f "$_TEMP/overlay_0601.bin" "$_TEMP/overlay/overlay_0601.bin"
cp -f "$_TEMP/overlay_0602.bin" "$_TEMP/overlay/overlay_0602.bin"
cp -f "$_TEMP/overlay_0603.bin" "$_TEMP/overlay/overlay_0603.bin"
cp -f "$_TEMP/overlay_0604.bin" "$_TEMP/overlay/overlay_0604.bin"
cp -f "$_TEMP/overlay_0605.bin" "$_TEMP/overlay/overlay_0605.bin"
cp -f "$_TEMP/overlay_0606.bin" "$_TEMP/overlay/overlay_0606.bin"
cp -f "$_TEMP/overlay_0607.bin" "$_TEMP/overlay/overlay_0607.bin"
cp -f "$_TEMP/overlay_0608.bin" "$_TEMP/overlay/overlay_0608.bin"
cp -f "$_TEMP/overlay_0609.bin" "$_TEMP/overlay/overlay_0609.bin"
cp -f "$_TEMP/overlay_0610.bin" "$_TEMP/overlay/overlay_0610.bin"
cp -f "$_TEMP/overlay_0611.bin" "$_TEMP/overlay/overlay_0611.bin"
cp -f "$_TEMP/overlay_0624.bin" "$_TEMP/overlay/overlay_0624.bin"
cp -f "$_TEMP/overlay_0625.bin" "$_TEMP/overlay/overlay_0625.bin"
cp -f "$_TEMP/overlay_0627.bin" "$_TEMP/overlay/overlay_0627.bin"
cp -f "$_TEMP/overlay_0646.bin" "$_TEMP/overlay/overlay_0646.bin"
cp -f "$_TEMP/overlay_0647.bin" "$_TEMP/overlay/overlay_0647.bin"
cp -f "$_TEMP/overlay_0648.bin" "$_TEMP/overlay/overlay_0648.bin"
cp -f "$_TEMP/overlay_0649.bin" "$_TEMP/overlay/overlay_0649.bin"
cp -f "$_TEMP/overlay_0650.bin" "$_TEMP/overlay/overlay_0650.bin"
cp -f "$_TEMP/overlay_0651.bin" "$_TEMP/overlay/overlay_0651.bin"
cp -f "$_TEMP/overlay_0652.bin" "$_TEMP/overlay/overlay_0652.bin"
cp -f "$_TEMP/overlay_0653.bin" "$_TEMP/overlay/overlay_0653.bin"
cp -f "$_TEMP/overlay_0654.bin" "$_TEMP/overlay/overlay_0654.bin"
cp -f "$_TEMP/overlay_0655.bin" "$_TEMP/overlay/overlay_0655.bin"
cp -f "$_TEMP/overlay_0656.bin" "$_TEMP/overlay/overlay_0656.bin"
cp -f "$_TEMP/overlay_0657.bin" "$_TEMP/overlay/overlay_0657.bin"
cp -f "$_TEMP/overlay_0658.bin" "$_TEMP/overlay/overlay_0658.bin"
cp -f "$_TEMP/overlay_0659.bin" "$_TEMP/overlay/overlay_0659.bin"
cp -f "$_TEMP/overlay_0660.bin" "$_TEMP/overlay/overlay_0660.bin"
cp -f "$_TEMP/overlay_0661.bin" "$_TEMP/overlay/overlay_0661.bin"
cp -f "$_TEMP/overlay_0662.bin" "$_TEMP/overlay/overlay_0662.bin"
cp -f "$_TEMP/overlay_0663.bin" "$_TEMP/overlay/overlay_0663.bin"
cp -f "$_TEMP/field_094_tiles0.dec" "$_TEMP/field_094_tiles0.bin"
cp -f "$_TEMP/field_098_tiles0.dec" "$_TEMP/field_098_tiles0.bin"
_tools/blz -en9 "$_TEMP/arm9.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0000.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0002.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0003.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0007.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0010.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0012.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0013.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0014.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0015.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0016.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0017.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0018.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0019.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0020.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0021.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0024.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0025.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0027.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0028.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0029.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0036.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0082.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0107.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0116.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0133.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0134.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0139.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0145.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0146.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0147.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0150.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0157.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0159.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0161.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0162.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0167.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0172.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0177.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0178.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0179.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0180.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0181.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0182.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0183.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0184.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0185.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0186.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0187.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0188.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0189.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0190.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0191.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0193.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0197.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0198.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0200.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0201.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0202.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0203.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0204.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0205.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0207.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0208.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0210.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0211.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0213.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0219.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0220.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0221.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0235.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0238.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0260.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0269.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0277.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0286.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0287.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0293.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0298.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0320.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0322.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0333.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0376.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0391.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0426.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0445.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0449.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0453.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0463.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0464.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0465.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0466.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0467.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0468.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0469.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0470.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0471.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0479.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0480.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0511.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0512.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0517.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0518.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0519.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0520.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0521.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0522.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0523.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0524.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0525.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0526.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0527.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0528.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0530.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0535.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0536.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0537.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0538.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0539.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0540.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0541.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0542.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0543.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0544.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0551.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0556.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0559.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0566.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0573.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0577.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0578.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0579.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0580.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0581.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0582.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0599.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0600.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0601.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0602.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0603.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0604.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0605.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0606.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0607.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0608.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0609.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0610.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0611.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0624.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0625.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0627.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0646.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0647.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0648.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0649.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0650.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0651.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0652.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0653.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0654.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0655.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0656.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0657.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0658.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0659.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0660.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0661.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0662.bin" || exit 1
_tools/blz -en "$_TEMP/overlay/overlay_0663.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/capcomlogo/capcomlogo_102.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/capcomlogo/capcomlogo_103.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/capcomlogo/capcomlogo_104.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_094_tiles0.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_095_layer0.dec" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_096_blocks.dec" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_098_tiles0.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_099_layer0.dec" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_100_blocks.dec" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_223_blocks.dec" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_265_blocks.dec" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_local/field_local_09.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_local/field_local_10.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_local/field_local_11.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_local/field_local_12.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_local/field_local_13.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/field_local/field_local_14.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldcardforce/fieldcardforce_13.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldcardforce/fieldcardforce_15.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldcardforce/fieldcardforce_20.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldcardforce_local/fieldcardforce_local_12.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldcockpit/fieldcockpit_20.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldminigame/fieldminigame_12.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldminigame/fieldminigame_13.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_009.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_062.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_063.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_073.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_088.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_090.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_092.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_254.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_341.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_369.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_370.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_371.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_372.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_373.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_374.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_375.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_376.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_377.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_378.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_379.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_380.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_381.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/fieldobj/fieldobj_382.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_151.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_468.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_469.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_470.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_471.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_472.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_473.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_474.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_475.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_476.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_477.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_478.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_479.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_480.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_481.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_482.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_483.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_484.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_485.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_486.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_487.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_488.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_489.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_490.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_491.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_492.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_493.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_494.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_495.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_496.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_497.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_498.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_499.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_500.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_501.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_502.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_503.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_504.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_505.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_506.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_507.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_508.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_509.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_510.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_511.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_512.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_513.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_514.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_515.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_516.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_517.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_518.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_519.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_520.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_521.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_522.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_523.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/models/models_524.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/screen_common/screen_common_15.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/screen_common/screen_common_16.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/screen_common/screen_common_18.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/screen_local/screen_local_00.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/shop_local/shop_local_4.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/shop_local/shop_local_5.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_028.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_051.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_052.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_053.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_054.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_055.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_056.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_057.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_058.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_059.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_060.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_061.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_062.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_074.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_075.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_215.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_216.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_217.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_243.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_244.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen/subscreen_245.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_local/subscreen_local_036.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_local/subscreen_local_101.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_local/subscreen_local_103.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_record/subscreen_record_4.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_record/subscreen_record_7.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_record/subscreen_record_8.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_record/subscreen_record_9.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_record_local/subscreen_record_local_0.bin" || exit 1
_tools/lzss $_LZSS_FLAGS "$_TEMP/subscreen_record_local/subscreen_record_local_7.bin" || exit 1

echo Post-processing files...
_tools/armips "src_post.asm" \
-strequ TEMP "$_TEMP" || exit 1

echo Packing archives...
wine tools/sfarctool.exe -p -i "$_TEMP/battlecard" -o "$_TEMP/data/datbin/com/battlecard.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/capcomlogo" -o "$_TEMP/data/datbin/com/capcomlogo.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/field" -o "$_TEMP/data/datbin/com/field.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/fieldcardforce" -o "$_TEMP/data/datbin/com/fieldcardforce.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/fieldcockpit" -o "$_TEMP/data/datbin/com/fieldcockpit.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/fieldface" -o "$_TEMP/data/datbin/com/fieldface.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/fieldminigame" -o "$_TEMP/data/datbin/com/fieldminigame.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/fieldobj" -o "$_TEMP/data/datbin/com/fieldobj.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/models" -o "$_TEMP/data/datbin/com/models.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/motions" -o "$_TEMP/data/datbin/com/motions.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/screen_common" -o "$_TEMP/data/datbin/com/screen_common.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/stages" -o "$_TEMP/data/datbin/com/stages.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/subscreen" -o "$_TEMP/data/datbin/com/subscreen.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/subscreen_face" -o "$_TEMP/data/datbin/com/subscreen_face.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/subscreen_record" -o "$_TEMP/data/datbin/com/subscreen_record.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/field_local" -o "$_TEMP/data/datbin/eng/field_local.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/fieldcardforce_local" -o "$_TEMP/data/datbin/eng/fieldcardforce_local.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/mess_out" -o "$_TEMP/data/datbin/eng/mess.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/subscreen_local" -o "$_TEMP/data/datbin/eng/subscreen_local.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/subscreen_record_local" -o "$_TEMP/data/datbin/eng/subscreen_record_local.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/subscreen_face_local" -o "$_TEMP/data/datbin/eng/subscreen_face_local.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/screen_local" -o "$_TEMP/data/datbin/eng/screen_local.bin" || exit 1
wine tools/sfarctool.exe -p -i "$_TEMP/shop_local" -o "$_TEMP/data/datbin/eng/shop_local.bin" || exit 1

echo Creating ROM...
_tools/ndstool -c "$_ROM_OUT" \
-9 "$_TEMP/arm9.bin" \
-7 "$_TEMP/arm7.bin" \
-d "$_TEMP/data" \
-y "$_TEMP/overlay" \
-h "$_TEMP/header.bin" \
-y9 "$_TEMP/y9.bin" \
-y7 "$_TEMP/y7.bin" \
-t "$_TEMP/banner.bin" || exit 1
_tools/armips "fixheader.asm" \
-strequ ROM_IN "$_ROM_IN" \
-strequ ROM_OUT "$_ROM_OUT" \
-definelabel PASS 1 || exit 1
_tools/ndstool -f "$_ROM_OUT" || exit 1
_tools/armips "fixheader.asm" \
-strequ ROM_IN "$_ROM_IN" \
-strequ ROM_OUT "$_ROM_OUT" \
-definelabel PASS 2 || exit 1

echo ""
exit 0 # :done
echo "Done."
exit 0

exit 0 # :error