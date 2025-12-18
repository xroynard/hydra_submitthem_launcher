# PBS Example

Example of using Hydra with the submitthem PBS (Portable Batch System) launcher plugin.

This example demonstrates how to use Hydra with the submitthem launcher
to submit jobs to a PBS cluster.

## Usage

Run this example with:

```bash
# Single task
python my_app.py task=1

# Parameter sweep (multirun)
python my_app.py task=1,2,3 --multirun

# Explicit launcher selection
python my_app.py hydra/launcher=submitthem_pbs task=1
```

## Configuration

The `config.yaml` file specifies:

- `defaults` - Uses the submitthem_pbs launcher
- `task` - The task parameter (can be overridden at runtime)

## Expected Output

When you run the application, it will:

1. Submit job(s) to the PBS cluster
2. Log the process ID and job environment information
3. Execute the task(s) on the cluster nodes
4. Return the results back to your local machine
