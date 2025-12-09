-- liquibase formatted sql
-- changeset HALODB:1764329097516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_child_list_idx2.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_child_list_idx2.sql:null:88dd648191f71d22df270d4f6085d7dd07541bb9:create

create index halodb.gom_process_child_list_idx2 on
    halodb.gom_process_child_list (
        master_id,
        master_revision
    );

