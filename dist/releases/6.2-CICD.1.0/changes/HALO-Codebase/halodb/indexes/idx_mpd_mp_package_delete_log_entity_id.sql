-- liquibase formatted sql
-- changeset HALODB:1764329226098 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_delete_log_entity_id.sql:null:fbc9541eb5f650034454beffed3aaf619393e189:create

create index halodb.idx_mpd_mp_package_delete_log_entity_id on
    halodb.mpd_mp_package_delete_log (
        entity_id
    );

