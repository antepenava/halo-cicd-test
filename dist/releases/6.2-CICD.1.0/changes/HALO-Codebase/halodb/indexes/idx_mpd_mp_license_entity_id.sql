-- liquibase formatted sql
-- changeset HALODB:1764329224229 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_entity_id.sql:null:649520c5424900e477b5545809e072bbc4607b30:create

create index halodb.idx_mpd_mp_license_entity_id on
    halodb.mpd_mp_license (
        entity_id
    );

