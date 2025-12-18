# Hydra Submitthem Launcher Examples

This directory contains examples of how to use the Hydra Submitthem Launcher plugin to submit jobs to different cluster schedulers.

## Directory Structure

- **slurm/** - Example using the Slurm scheduler
- **pbs/** - Example using the PBS (Portable Batch System) scheduler

## Quick Start

### Slurm Example

```bash
cd slurm
python my_app.py task=1
python my_app.py task=1,2,3 --multirun
```

### PBS Example

```bash
cd pbs
python my_app.py task=1
python my_app.py task=1,2,3 --multirun
```

## What These Examples Show

Each example demonstrates:

1. **Basic Hydra integration** - Using `@hydra.main()` decorator to integrate with Hydra
2. **Launcher selection** - Using the appropriate launcher via `hydra/launcher` in the config
3. **Job environment** - Accessing job information through `submitthem.JobEnvironment()`
4. **Single and multi-run** - Running single tasks and parameter sweeps

## Configuration

The `config.yaml` in each folder specifies:

- `defaults` - Which launcher to use (submitthem_slurm or submitthem_pbs)
- `task` - The task parameter that can be swept over

You can override these at the command line:

```bash
# Override the task parameter
python my_app.py task=5

# Use multirun to sweep over multiple values
python my_app.py task=1,2,3,4,5 --multirun

# Change launcher
python my_app.py hydra/launcher=submitthem_pbs task=1
```

## Launcher Configuration

To configure the launcher parameters, you can pass them as command-line overrides:

```bash
# Slurm example
python my_app.py hydra/launcher=submitthem_slurm task=1 hydra.launcher.timeout_min=60 hydra.launcher.cpus_per_task=4

# PBS example
python my_app.py hydra/launcher=submitthem_pbs task=1 hydra.launcher.pbs_time=60 hydra.launcher.cpus_per_task=4
```

For more information about launcher configuration, see the [Hydra Submitthem Launcher documentation](../README.md).
