-- liquibase formatted sql
-- changeset HALODB:1764329130886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_entid_refid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_entid_refid.sql:null:8582cc101fa6121cb949b6a0bc5c0881761720ab:create

create index halodb.idx_gom_lv_entid_refid on
    halodb.gom_lv (
        entity_id,
        lv_refid
    );

