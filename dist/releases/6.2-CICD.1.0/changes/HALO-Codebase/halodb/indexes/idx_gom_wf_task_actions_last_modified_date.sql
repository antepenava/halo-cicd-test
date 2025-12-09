-- liquibase formatted sql
-- changeset HALODB:1764329148025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_task_actions_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_task_actions_last_modified_date.sql:null:51409f4a3995ab7155347df695fb213d11efed56:create

create index halodb.idx_gom_wf_task_actions_last_modified_date on
    halodb.gom_wf_task_actions (
        last_modified_date
    );

