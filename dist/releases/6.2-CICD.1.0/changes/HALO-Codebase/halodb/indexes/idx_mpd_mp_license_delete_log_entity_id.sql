-- liquibase formatted sql
-- changeset HALODB:1764329224091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_delete_log_entity_id.sql:null:efe2a5e1eeb0971a32ca8f0235895ac31b36ea2d:create

create index halodb.idx_mpd_mp_license_delete_log_entity_id on
    halodb.mpd_mp_license_delete_log (
        entity_id
    );

