# path.py
import os
from pathlib import Path
import getpass

# ---------------------------------------------------------------------------
# 1. Resolve user home (this is the only variable part)
# ---------------------------------------------------------------------------

HOME = Path.home()

# ---------------------------------------------------------------------------
# 2. Build the fixed NENP project root (username-agnostic)
# ---------------------------------------------------------------------------

ROOT = (
    HOME
    / "Natural History Museum"
    / "Education Nature Park Programme - Documents"
    / "Community Science incl digital tools"
    / "5. Research planning and data analysis"
    / "NENP_habitat_analysis"
)

INPUTS  = ROOT / "inputs"
OUTPUTS = ROOT / "outputs"

# ---------------------------------------------------------------------------
# 3. Diagnostics (fast, no scanning)
# ---------------------------------------------------------------------------

print("Detected user:", getpass.getuser())
print("Project ROOT:", ROOT)
print("INPUTS exists:", INPUTS.exists())
print("OUTPUTS exists:", OUTPUTS.exists())

# ---------------------------------------------------------------------------
# 4. GDAL helper
# ---------------------------------------------------------------------------

def get_gpkg_vsizip_path(zip_file: Path, gpkg_inside_zip: str = "Data/opmplc_gb.gpkg") -> str:
    """
    Builds the GDAL /vsizip path. Use forward slashes via as_posix().
    If your .gpkg sits at the zip root, set gpkg_inside_zip="opmplc_gb.gpkg".
    """
    return f"/vsizip/{zip_file.as_posix()}/{gpkg_inside_zip}"

# ---------------------------------------------------------------------------
# 5. Resolve the main ZIP file (with environment override)
# ---------------------------------------------------------------------------

def resolve_data_zip_with_fallback() -> Path:
    """
    Resolves the location of the opmplc_gpkg_gb.zip file.

    Priority:
    1. If NENP_DATA_REPO is set, use that.
    2. Otherwise, use the fixed ROOT/inputs folder.
    """

    override_repo = os.environ.get("NENP_DATA_REPO")
    if override_repo:
        z = (
            Path(override_repo).expanduser()
            / "NENP_habitat_analysis"
            / "inputs"
            / "opmplc_gpkg_gb.zip"
        )
        if z.exists():
            return z
        raise FileNotFoundError(
            f"NENP_DATA_REPO set to {override_repo}, but zip not found at:\n{z}"
        )

    # Default: use fixed INPUTS path
    z = INPUTS / "opmplc_gpkg_gb.zip"
    if not z.exists():
        raise FileNotFoundError(
            f"Could not find the zip at:\n{z}\n"
            "Ensure the SharePoint/OneDrive library is synced locally, or set "
            "NENP_DATA_REPO to the data repo path as a fallback."
        )

    return z

# ---------------------------------------------------------------------------
# 6. Find GDAL share directory (environment-aware, no searching)
# ---------------------------------------------------------------------------

def find_gdal_share() -> Path:
    """
    Returns the GDAL 'share/gdal' directory inside the active conda environment.
    Works for any user and any machine.
    """

    conda_prefix = os.environ.get("CONDA_PREFIX")
    if conda_prefix:
        gdal = Path(conda_prefix) / "Library" / "share" / "gdal"
        if gdal.exists():
            return gdal

    raise RuntimeError("Could not locate GDAL share directory in active conda environment.")

# ---------------------------------------------------------------------------
# 7. Find .env file (fixed structure, username-agnostic)
# ---------------------------------------------------------------------------

def find_env_file() -> Path:
    """
    Returns the path to the .env file inside the OneDrive/Nature Park folder.
    Works for any Windows user whose OneDrive sync root contains that structure.
    """

    env_path = (
        HOME
        / "OneDrive - Natural History Museum"
        / "Nature Park"
        / "Python"
        / ".env"
    )

    if env_path.exists():
        return env_path

    raise FileNotFoundError(
        f"Could not locate .env file at expected location:\n{env_path}\n"
        "Ensure the OneDrive library is synced."
    )
