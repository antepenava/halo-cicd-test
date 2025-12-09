-- liquibase formatted sql
-- changeset HALODB:1764329237006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_delete_log_entity_id.sql:null:11a2f69c965ab0253f384aa2a08f20b37188164c:create

create index halodb.idx_mpd_sp_ing_delete_log_entity_id on
    halodb.mpd_sp_ing_delete_log (
        entity_id
    );

