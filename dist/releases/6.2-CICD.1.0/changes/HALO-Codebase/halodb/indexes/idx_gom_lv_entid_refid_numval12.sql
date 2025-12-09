-- liquibase formatted sql
-- changeset HALODB:1764329131083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_entid_refid_numval12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_entid_refid_numval12.sql:null:e1f57582715bc960d3244673d6c773c31011d29f:create

create index halodb.idx_gom_lv_entid_refid_numval12 on
    halodb.gom_lv (
        entity_id,
        lv_refid,
        lv_numval1,
        lv_numval2
    );

