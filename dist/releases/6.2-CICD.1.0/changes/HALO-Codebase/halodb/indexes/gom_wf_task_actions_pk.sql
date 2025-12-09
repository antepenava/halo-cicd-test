-- liquibase formatted sql
-- changeset HALODB:1764329099342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_wf_task_actions_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_wf_task_actions_pk.sql:null:60b3aaadfc64d39c05068f1635c6c7c4a1fbf0b3:create

create unique index halodb.gom_wf_task_actions_pk on
    halodb.gom_wf_task_actions (
        id,
        entity_id
    );

