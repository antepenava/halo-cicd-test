-- liquibase formatted sql
-- changeset HALODB:1764329099492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_instance_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_instance_idx1.sql:null:95a9af09163108a6ad83034ed0e1564ee4e36dc1:create

create index halodb.gom_wf_task_instance_idx1 on
    halodb.gom_wf_task_instance (
        wf_task_processrecordid,
        process_record_revision
    );

