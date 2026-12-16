# Chl-a Forecast pipeline

Uses Copernicus Marine data and runs it through Gapfree Chl-a trained LightGBM quantile regression models. The pipeline automatically downloads, merges, preprocesses and foreocasts 1-day, 2-day and 3-day Chl-a forecast for the Northern Indian Ocean region.

## Usage

### 1. Download and Extract the Repository

Download the repository archive and unzip it to your preferred working directory, then navigate into the project folder:

```bash
cd /path/to/repository
```

### 2. Install Dependencies

Open a terminal inside the project directory and install the required Python packages:

```bash
pip install -r requirements.txt
```

Alternatively, create and activate the Conda environment:

```bash
conda env create -f environment.yml
conda activate chla-forecast
```

### 3. Configure Copernicus Marine Credentials

In the same terminal session, log in to your Copernicus Marine account:

```bash
copernicusmarine login
```

Enter your username and password when prompted. Your credentials will be saved locally for automated data ingestion.

### 4. Manual Execution and Testing

To manually run and test the pipeline for a specific date, execute `run_daily.py` with the `--date` flag:

```bash
python run_daily.py --bootstrap --date YYYY-MM-DD
python run_daily.py --date YYYY-MM-DD
```

### 5. Automated Daily Scheduling (Linux Crontab)

To automatically run the pipeline every day at **17:32 IST**, ensure `schedule_daily.sh` is executable and register a cron job by running:

```bash
chmod +x /full/path/to/schedule_daily.sh
(crontab -l 2>/dev/null; echo "32 17 * * * /full/path/to/schedule_daily.sh") | crontab -
```

> **Note:** Replace `/full/path/to/schedule_daily.sh` with the actual absolute path to `schedule_daily.sh` on your system (and ensure your system timezone is set to IST).

### 6. Automated Daily Scheduling (Windows Task Scheduler)

Create a daily task in Windows Task Scheduler to run `schedule_daily.bat` at **17:32 IST**:

1. Select **Create Basic Task**, name it `chla-forecast`, and choose a **Daily** trigger at 17:32.
2. Choose **Start a program** and enter:
   - **Program/script:** `C:\Windows\System32\cmd.exe`
   - **Add arguments:** `/c ""C:\path\to\chla-forecast\schedule_daily.bat""`
   - **Start in:** `C:\path\to\chla-forecast`
3. Replace `C:\path\to\chla-forecast` with the repository's actual path. Make sure Windows is using IST, or set the task time to the equivalent local time.
4. Run the task under the same Windows account used for `copernicusmarine login`, so the scheduled run can access the saved credentials.

If using Conda, find the `chla-forecast` path with `conda env list`, then set the variable from PowerShell (replace the example path):

```powershell
setx INCOIS_PYTHON "C:\path\to\envs\chla-forecast\python.exe"
```
