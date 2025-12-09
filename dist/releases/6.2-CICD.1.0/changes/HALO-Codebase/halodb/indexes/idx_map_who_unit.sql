-- liquibase formatted sql
-- changeset HALODB:1764329172857 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_who_unit.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_who_unit.sql:null:b89ae38731fe8f026c1b7c4b45373d717afc4bd0:create

create unique index halodb.idx_map_who_unit on
    halodb.map_who_unit (
        who_unit_id,
        gom_lv_numval1
    );

