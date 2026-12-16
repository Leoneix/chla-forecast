from pathlib import Path
import xarray as xr

for path in sorted(Path("data/forecasts").glob("*/*.nc")):
    print(f"\n=== {path} ===")
    with xr.open_dataset(path) as ds:
        print(ds)
        print("Data variables:", list(ds.data_vars))
        print("DataFrame columns:", ds.to_dataframe().reset_index().columns.tolist())