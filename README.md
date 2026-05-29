# AI Planning with PDDL and ROSPlan

PDDL (Planning Domain Definition Language) domains and problems for autonomous robot task planning, integrated with the ROSPlan framework for execution on a Turtlebot. Also includes a planetary rover planning domain as a standalone PDDL study.

## What is PDDL?

PDDL is the standard language for expressing AI planning problems. A planner (e.g. POPF, FF) reads a **domain** (actions, preconditions, effects) and a **problem** (objects, initial state, goal) and automatically generates a sequence of actions to reach the goal.

## Domains (USC — ROSPlan integration)

Five domains of increasing complexity, all designed for a cleaning robot navigating a map of waypoints:

| File | Actions | Complexity |
|---|---|---|
| `domain1.pddl` | `move` | Basic navigation between connected waypoints |
| `domain2.pddl` | `move`, `clean` | Navigation + cleaning dirty cells |
| `domain3.pddl` | `move`, `clean`, `empty` | Adds a dustbin with limited capacity |
| `domain5.pddl` | `move` (durative), `clean` (durative), `empty` (durative) | **Durative actions** with explicit time durations — temporal planning |

`domain5.pddl` is the most advanced: uses `:durative-actions` with `at start` / `at end` condition/effect qualifiers, enabling the planner to reason about overlapping actions and time constraints.

Each domain has one or more matching problem files (`problem1.1.pddl`, `problem2.1.pddl`, etc.) defining the map topology, initial dirt locations, and goal state.

## ROSPlan integration scripts (`scripts/`)

Bash scripts that interface with the ROSPlan ROS service pipeline:

```
turtlebot_plan.bash          # Top-level entry point (calls turtlebot_plan_common.bash)
turtlebot_plan_common.bash   # Full pipeline: generate problem → call planner → parse → dispatch
plan.bash                    # Standalone planner call
rosplan_plan.bash            # ROSPlan-specific planner call variant
updateKB.bash                # Updates the ROSPlan Knowledge Base with new facts
```

The planning pipeline works as follows:
1. **Problem generation**: ROSPlan reads the current robot state from ROS topics and generates a PDDL problem file.
2. **Planning**: calls an external planner (POPF by default) which outputs a plan.
3. **Parsing**: converts the plan into a structured action sequence.
4. **Dispatch**: sends actions one by one to their ROS action interfaces and waits for completion.

## Planetary rover domain (`pddl_rovers_notebook.ipynb` — UNIR)

A standalone PDDL modeling study for a planetary rover mission (inspired by the IPC Rovers benchmark). The notebook implements:

- **Domain**: 9 actions including `navigate`, `sample_soil`, `sample_rock`, `calibrate`, `take_image`, `communicate_soil_data`, `communicate_rock_data`, `communicate_image_data`
- **Problem**: 1 rover, 4 waypoints, 2 scientific objectives, communication via lander
- Interactive execution using a PDDL solver called from within the notebook

## Project structure

```
15_pddl_ai_planning/
├── domains/
│   ├── domain1.pddl … domain5.pddl    # Cleaning robot domains (incremental complexity)
│   └── problem1.1.pddl … problem5.1.pddl
├── scripts/
│   ├── turtlebot_plan.bash
│   ├── turtlebot_plan_common.bash
│   ├── plan.bash
│   ├── rosplan_plan.bash
│   └── updateKB.bash
├── ros_package/
│   ├── CMakeLists.txt   # ROS package build file
│   └── package.xml      # ROS package manifest
├── pddl_rovers_notebook.ipynb
└── README.md
```

## Running the standalone PDDL domains

You can test the domains without ROS using any PDDL planner. With [POPF](https://github.com/aldukeman/popf):

```bash
popf domains/domain1.pddl domains/problem1.1.pddl
```

Or online via [editor.planning.domains](http://editor.planning.domains) — paste the domain and problem files directly.

## Running with ROSPlan (ROS Noetic)

```bash
# 1. Install ROSPlan
sudo apt-get install ros-noetic-rosplan

# 2. Build the ROS package
cd ros_package/
catkin_make

# 3. Launch ROSPlan with the desired domain
roslaunch rosplan_planning_system popf.launch \
  domain:=$(pwd)/../domains/domain5.pddl

# 4. In a new terminal, run the planning pipeline
bash scripts/turtlebot_plan.bash
```
