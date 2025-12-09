-- liquibase formatted sql
-- changeset HALODB:1764329227594 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_mpd_st_mpd_pharm_form_id_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_mpd_st_mpd_pharm_form_id_fk.sql:null:b3b2bd21d49a47fcc6df30342e1d3acc284fbfbf:create

create index halodb.idx_mpd_mp_pp_mpd_st_mpd_pharm_form_id_fk on
    halodb.mpd_mp_pp (
        mpd_st_pharm_form_id
    );

