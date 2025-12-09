-- liquibase formatted sql
-- changeset HALODB:1764329096486 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_lv_entid_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_lv_entid_id.sql:null:e7cd9560edfb0afdfc6f1105de63dd568aea4fc6:create

create unique index halodb.gom_lv_entid_id on
    halodb.gom_lv (
        lv_id,
        entity_id
    );

