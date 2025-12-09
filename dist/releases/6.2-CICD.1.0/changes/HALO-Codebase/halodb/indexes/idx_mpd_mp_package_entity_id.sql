-- liquibase formatted sql
-- changeset HALODB:1764329226218 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_entity_id.sql:null:b2f20dc863867da2649a747dee1bc778dac9744a:create

create index halodb.idx_mpd_mp_package_entity_id on
    halodb.mpd_mp_package (
        entity_id
    );

