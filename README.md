# Robot Framework Project

This project is set up for Robot Framework tests.

## Run tests

Use the Python environment created in this workspace.

```powershell
cd c:\Growskill_IT\Project\GSIT_project
.\.venv\Scripts\python.exe -m robot robot_framework_project\tests\ExampleTest.robot
```

You can also run the example test from VS Code:
1. Open the Command Palette (`Ctrl+Shift+P`).
2. Run `Tasks: Run Task`.
3. Select `Run Robot ExampleTest`.

## Installed dependencies

- robotframework
- robotframework-seleniumlibrary
- robotframework-requests

## Project files

- `robot_framework_project/tests/ExampleTest.robot` — sample test suite
- `.vscode/settings.json` — configured workspace Python interpreter
- `.vscode/tasks.json` — task to run the sample Robot test

# Robot Framework Login Automation

## Setup

Create Virtual Environment

```bash
python -m venv .venv
```

Activate

```bash
.venv\Scripts\activate
```

Install Dependencies

```bash
pip install -r requirements.txt
```

Run Tests

```bash
robot tests/login_test.robot
```
