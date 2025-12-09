-- liquibase formatted sql
-- changeset HALODB:1764329238042 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_mpd_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_mpd_sp_fk.sql:null:e01b6ad181b62101b50895103e4ebbcddd0c9172:create

create index halodb.idx_mpd_sp_link_mp_pp_mpd_sp_fk on
    halodb.mpd_sp_link_mp_pp (
        mpd_sp_id
    );

