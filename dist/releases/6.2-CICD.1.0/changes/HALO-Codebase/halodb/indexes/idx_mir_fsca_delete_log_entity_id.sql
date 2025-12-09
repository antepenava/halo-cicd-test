-- liquibase formatted sql
-- changeset HALODB:1764329209940 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_fsca_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_fsca_delete_log_entity_id.sql:null:8be23324e3d5b16b03813f4521dd7203ce00aa02:create

create index halodb.idx_mir_fsca_delete_log_entity_id on
    halodb.mir_fsca_delete_log (
        entity_id
    );

