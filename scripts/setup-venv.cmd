@echo off
py -3 -m venv C:\pyenvs\cse234
call C:\pyenvs\cse234\Scripts\activate.bat
python -m pip install -U pip
pip install -r env\requirements.txt
python -m ipykernel install --user --name cse234 --display-name "Python (cse234 venv)"
echo Done.
