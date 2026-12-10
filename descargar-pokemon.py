from pathlib import Path
from urllib.request import urlretrieve
folder = Path(__file__).resolve().parent / "assets" / "pokemon"
folder.mkdir(parents=True, exist_ok=True)
for id in (25, 700, 196, 143, 94, 448):
    urlretrieve(f"https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/{id}.png", folder / f"{id}.png")
    print(f"PNG {id} descargado")
