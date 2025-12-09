-- liquibase formatted sql
-- changeset HALODB:1764329099417 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_instance_active.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_instance_active.sql:null:82ba2c5cd19be09c8b91f7ddf2ae8fe88b6d7631:create

create unique index halodb.gom_wf_task_instance_active on
    halodb.gom_wf_task_instance (
            case
            wf_task_instance_completed
            when 0 then
                    wf_task_processrecordid
            else
                null
            end
    );

