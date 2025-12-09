-- liquibase formatted sql
-- changeset HALODB:1764329099624 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_instance_idx3.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_instance_idx3.sql:null:8fdc5ceda11233445a56ce15217f466a4408aacd:create

create index halodb.gom_wf_task_instance_idx3 on
    halodb.gom_wf_task_instance (
        wf_id
    );

