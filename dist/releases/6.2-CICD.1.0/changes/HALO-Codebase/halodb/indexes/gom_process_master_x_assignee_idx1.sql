-- liquibase formatted sql
-- changeset HALODB:1764329097994 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_assignee_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_assignee_idx1.sql:null:471e51f4c61fcfe37b9f8c5c3fc0276b4b96f123:create

create index halodb.gom_process_master_x_assignee_idx1 on
    halodb.gom_process_master_x_assignee (
        gxa_master_id,
        gxa_revision
    );

