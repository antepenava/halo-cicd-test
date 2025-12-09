-- liquibase formatted sql
-- changeset HALODB:1764329637398 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sp_sub_str_phf_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sp_sub_str_phf_sp_fk.sql:null:5e6fe7c65133f24cea9342832203bc0609da83c0:create

alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_str_phf_sp_fk
        foreign key ( mpd_sp_subs_str_phf_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

