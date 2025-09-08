# Inhuman Insurance Inc. AIS Robot

This robot automates the processing of traffic data for Inhuman Insurance Inc.'s Artificial Intelligence System. It downloads traffic statistics, filters and processes the data, and posts it to the sales system API for insurance risk assessment.

[Automation Certification Level III: Work data management - Python](https://sema4.ai/docs/automation/courses/work-data-management-python)

## What This Robot Does

**Data Processing Pipeline**: Implements a producer-consumer pattern for processing traffic data

**Traffic Data Analysis**: Downloads and processes traffic statistics from WHO data sources with:
- Country-based filtering
- Rate-based filtering (traffic fatality rates < 5.0)
- Gender aggregation (both genders combined)
- Latest data extraction by country

**API Integration**: Posts processed traffic data to the sales system API for insurance risk assessment

**Work Item Management**: Uses Robocorp work items for reliable data processing and error handling

## Robot Workflow

### Producer Task (`producer.py`)
1. **Download Data**: Fetches traffic statistics from WHO data source (RS_198.json)
2. **Data Processing**: 
   - Converts JSON data to table format
   - Filters data by traffic fatality rate (< 5.0)
   - Filters for combined gender data (BTSX)
   - Sorts by year (latest first)
   - Groups by country and extracts latest data
3. **Work Item Creation**: Creates work items with processed traffic data payloads

### Consumer Task (`consumer.py`)
1. **Process Work Items**: Iterates through all input work items
2. **Data Validation**: Validates country codes (3-character format)
3. **API Integration**: Posts valid traffic data to sales system API
4. **Error Handling**: Marks items as done or failed based on processing results

# Template: Python - Minimal

This template leverages the new [Python framework](https://github.com/robocorp/robocorp), the [libraries](https://github.com/robocorp/robocorp/blob/master/docs/README.md#python-libraries) from to same project as well.

The template provides you with the basic structure of a Python project: logging out of the box and controlling your tasks without fiddling with the base Python stuff. The environment contains the most used libraries, so you do not have to start thinking about those right away. 

👉 Other templates are available as well via our tooling and on our [Portal](https://robocorp.com/portal/tag/template)

## Running

#### VS Code
1. Get [Robocorp Code](https://robocorp.com/docs/developer-tools/visual-studio-code/extension-features) -extension for VS Code.
1. You'll get an easy-to-use side panel and powerful command-palette commands for running, debugging, code completion, docs, etc.

#### Command line

1. [Get RCC](https://github.com/robocorp/rcc?tab=readme-ov-file#getting-started)
1. Use the command: `rcc run`

## Results

🚀 After running the bot, check out the `log.html` under the `output` -folder.

## Pushing to Robocorp Cloud

### Prerequisites
1. **RCC installed** and configured
2. **Robocorp account** with access to Control Room
3. **Workspace** created in Robocorp Control Room

### Step 1: Configure RCC Credentials
```bash
rcc configure credentials YOUR_CREDENTIALS_HERE
```

Get your credentials from Control Room → User Settings → Access Credentials

### Step 2: Find Your Workspace ID
```bash
rcc cloud workspace
```

### Step 3: Create Robot in Workspace (if needed)
```bash
rcc cloud new -r inhuman-insurance-ais-robot -w YOUR_WORKSPACE_ID
```

This will return the robot identity, which is used in the next step.

### Step 4: Upload Your Robot
```bash
rcc cloud push -r YOUR_ROBOT_ID -w YOUR_WORKSPACE_ID
```

## Dependencies

We strongly recommend getting familiar with adding your dependencies in [conda.yaml](conda.yaml) to control your Python dependencies and the whole Python environment for your automation.

<details>
  <summary>🙋‍♂️ "Why not just pip install...?"</summary>

Think of [conda.yaml](conda.yaml) as an equivalent of the requirements.txt, but much better. 👩‍💻 With `conda.yaml`, you are not just controlling your PyPI dependencies; you control the complete Python environment, which makes things repeatable and easy.

👉 You will probably need to run your code on another machine quite soon, so by using `conda.yaml`:
- You can avoid `Works on my machine` -cases
- You do not need to manage Python installations on all the machines
- You can control exactly which version of Python your automation will run on 
  - You'll also control the pip version to avoid dep. resolution changes
- No need for venv, pyenv, ... tooling and knowledge sharing inside your team.
- Define dependencies in conda.yaml, let our tooling do the heavy lifting.
- You get all the content of [conda-forge](https://prefix.dev/channels/conda-forge) without any extra tooling

> Dive deeper with [these](https://github.com/robocorp/rcc/blob/master/docs/recipes.md#what-is-in-condayaml) resources.

</details>
<br/>

> The full power of [rpaframework](https://robocorp.com/docs/python/rpa-framework) -libraries is also available on Python as a backup while we implement the new Python libraries.

## What now?

🚀 Now, go get'em

Start writing Python and remember that the AI/LLM's out there are getting really good and creating Python code specifically.

👉 Try out [Robocorp ReMark 💬](https://chat.robocorp.com)

For more information, do not forget to check out the following:
- [Robocorp Documentation -site](https://robocorp.com/docs)
- [Portal for more examples](https://robocorp.com/portal)
- Follow our main [robocorp -repository](https://github.com/robocorp/robocorp) as it is the main location where we developed the libraries and the framework.