-- liquibase formatted sql
-- changeset HALODB:1764329227103 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_delete_log_entity_id.sql:null:6bbde7fee809b91f4153a76eb00ef41313a0d629:create

create index halodb.idx_mpd_mp_pp_ing_delete_log_entity_id on
    halodb.mpd_mp_pp_ing_delete_log (
        entity_id
    );

