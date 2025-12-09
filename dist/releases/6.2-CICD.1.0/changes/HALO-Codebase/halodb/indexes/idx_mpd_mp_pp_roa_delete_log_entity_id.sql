-- liquibase formatted sql
-- changeset HALODB:1764329228158 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_roa_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_roa_delete_log_entity_id.sql:null:1d9861e00923c1043a5508cb6851903cdc120950:create

create index halodb.idx_mpd_mp_pp_roa_delete_log_entity_id on
    halodb.mpd_mp_pp_roa_delete_log (
        entity_id
    );

