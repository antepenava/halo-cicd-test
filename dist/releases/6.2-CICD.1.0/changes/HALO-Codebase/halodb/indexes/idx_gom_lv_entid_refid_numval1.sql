-- liquibase formatted sql
-- changeset HALODB:1764329131020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_entid_refid_numval1.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_entid_refid_numval1.sql:null:573414eb239263f65c31758c3064b605b0d51f77:create

create index halodb.idx_gom_lv_entid_refid_numval1 on
    halodb.gom_lv (
        entity_id,
        lv_refid,
        lv_numval1
    );

