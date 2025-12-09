-- liquibase formatted sql
-- changeset HALODB:1764329098059 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_assignee_idx2.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_assignee_idx2.sql:null:5b4ec818b80b13a30a7981b13a594f78a41eb5a6:create

create index halodb.gom_process_master_x_assignee_idx2 on
    halodb.gom_process_master_x_assignee (
        gxa_master_id,
        gxa_revision,
        assignment_type_id
    );

