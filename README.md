# Snowflake DCM Projects demo: define, plan, deploy from Git

A small but complete [Snowflake DCM Project](https://docs.snowflake.com/en/user-guide/dcm-projects/dcm-projects-overview), plus one notebook that deploys it straight from this repo.

DCM Projects let you describe the Snowflake objects you want in plain SQL files (`DEFINE TABLE`, `DEFINE VIEW`, `GRANT ...`). Snowflake compares them with your account and works out the `CREATE`, `ALTER` and `DROP` for you. The flow is **define → plan → deploy**, native to Snowflake.

## What's inside

```
meetup_ops/                        the DCM project
├── manifest.yml                   DEV and PROD targets + variables
└── sources/definitions/
    ├── infrastructure.sql         warehouse, database, schemas
    ├── raw.sql                    landing tables
    ├── analytics.sql              dynamic table + views
    ├── access.sql                 analyst role + grants
    └── expectations.sql           data quality rules
notebooks/
└── dcm_projects_meetup_ops.ipynb  runs the whole lifecycle from Git
```

Tags:
- `v1`: the first version of the project
- `v2`: one commit later. Adds `RSVP_SOURCE` to `RSVPS`, adds `V_SHOW_UP_BY_CHANNEL`, removes `V_DEBUG_RSVPS`

## What the notebook shows

1. **Setup**: a `DCM_DEVELOPER` role and read access to GitHub
2. **Connect Git**: this repo as a Snowflake `GIT REPOSITORY`, plus one DCM project per environment
3. **Plan + deploy v1** from tag `v1`
4. **Ship v2**: diff `v1` vs `v2` from Git, plan shows `ALTER` / `CREATE` / `DROP`, deploy
5. **Drift**: a warehouse resized by hand, caught by the next plan, fixed by a deploy
6. **PROD**: `main` deployed with PROD settings, side by side with DEV
7. **Data quality**: expectations that fail on bad rows (`TEST ALL`)
8. **Audit trail**: `SHOW DEPLOYMENTS`

## What it looks like

Plan for `v2`, read straight from Git: the grants, one `ALTER TABLE`, one `CREATE VIEW`, one `DROP VIEW`. None of it written by hand.

![Plan for v2](images/06_plan_v2.png)

A warehouse resized by hand, caught by the next plan:

![Drift caught by plan](images/07_drift_plan.png)

More screenshots from the run are in [`images/`](images/).

## Run it (trial account is fine)

1. In Snowsight, go to **Workspaces** → **Add new** → **Upload files**, and upload `notebooks/dcm_projects_meetup_ops.ipynb`.
   Or create a Workspace from this Git repo and open the notebook there.
2. Click **Connect**, choose role **ACCOUNTADMIN** and warehouse **COMPUTE_WH**.
3. Run the cells top to bottom.

The notebook reads this public repo directly, so you don't need to fork it. To deploy your own changes, fork it and change the repo URL in sections 1 and 2.

All data is generated sample data. When you're done, the last cell has the cleanup (`EXECUTE DCM PROJECT ... PURGE`).

To run it again from the top, run the cleanup first: a deployment name (`DEPLOY AS "..."`) can only be used once per project.

## Learn more

- [DCM Projects overview](https://docs.snowflake.com/en/user-guide/dcm-projects/dcm-projects-overview)
- [DCM Projects files and templates](https://docs.snowflake.com/en/user-guide/dcm-projects/dcm-projects-files)
- [EXECUTE DCM PROJECT](https://docs.snowflake.com/en/sql-reference/sql/execute-dcm-project)
- [Snowflake Labs DCM Projects quickstarts](https://github.com/Snowflake-Labs/snowflake-dcm-projects)

Built by [Vivek Sunny](https://www.linkedin.com/in/vivek-sunny-vs/). Not an official Snowflake project.
