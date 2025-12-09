-- liquibase formatted sql
-- changeset HALODB:1764329237730 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_delete_log_entity_id.sql:null:df7b8c64f019a9817f36b62ba662d2d35ed0a2c4:create

create index halodb.idx_mpd_sp_link_mp_pp_delete_log_entity_id on
    halodb.mpd_sp_link_mp_pp_delete_log (
        entity_id
    );

