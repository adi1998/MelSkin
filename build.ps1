param([switch]$local)

if ($local) {
    deppth2 hpk -c BC7 -s .\textures\portraits -t .\data\zerp-MelSkinPortraits
    deppth2 hpk -c BC7 -s .\textures\portraits -t .\data\720p\zerp-MelSkinPortraits -lR
    deppth2 hpk-3d -s .\textures\skins -t .\data\zerp-MelSkin
} else {
    # cg3h based script instead of deppth2 for building in github actions
    python build_pkg.py -s .\textures\skins -t .\data\zerp-MelSkin
}

deppth2 hpk -s .\textures\obstacles -t .\data\zerp-MelSkinObstacles
deppth2 hpk -s .\textures\obstacles -t .\data\720p\zerp-MelSkinObstacles -lR

mkdir data/Custom -force
cp data/None.png data/Custom/custom.png
python build_pkg.py -s .\data\Custom -t .\data\zerp-MelSkinCustom

rm -force -recurse data/zerp-MelSkinPortraits -ErrorAction SilentlyContinue
rm -force -recurse data/720p/zerp-MelSkinPortraits -ErrorAction SilentlyContinue
rm -force -recurse data/zerp-MelSkinObstacles -ErrorAction SilentlyContinue
rm -force -recurse data/720p/zerp-MelSkinObstacles -ErrorAction SilentlyContinue

rm -force data/update -ErrorAction SilentlyContinue

tcli build