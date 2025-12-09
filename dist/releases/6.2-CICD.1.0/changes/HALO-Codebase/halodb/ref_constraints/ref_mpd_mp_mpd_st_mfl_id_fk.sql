-- liquibase formatted sql
-- changeset HALODB:1764329636517 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_mp_mpd_st_mfl_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_mp_mpd_st_mfl_id_fk.sql:null:3d81a6e7e65a45397b847d9bf95cd4d0580aec83:create

alter table halodb.mpd_mp
    add constraint ref_mpd_mp_mpd_st_mfl_id_fk
        foreign key ( mpd_st_mfl_id )
            references halodb.mpd_st_mfl ( mpd_st_mfl_id )
        disable;

