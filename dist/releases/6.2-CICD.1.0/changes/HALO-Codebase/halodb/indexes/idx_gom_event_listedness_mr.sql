-- liquibase formatted sql
-- changeset HALODB:1764329129867 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_mr.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_mr.sql:null:e9f6e75ced74c5d9c955cba048fc80f69c546615:create

create index halodb.idx_gom_event_listedness_mr on
    halodb.gom_event_listedness (
        master_id,
        revision
    );

