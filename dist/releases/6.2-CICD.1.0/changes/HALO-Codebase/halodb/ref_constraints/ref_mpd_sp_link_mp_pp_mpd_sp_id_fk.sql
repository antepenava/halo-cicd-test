-- liquibase formatted sql
-- changeset HALODB:1764329637128 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sp_link_mp_pp_mpd_sp_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sp_link_mp_pp_mpd_sp_id_fk.sql:null:b0ad98e1a202618bb5ebd5b26b8495ccec99cf75:create

alter table halodb.mpd_sp_link_mp_pp
    add constraint ref_mpd_sp_link_mp_pp_mpd_sp_id_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

