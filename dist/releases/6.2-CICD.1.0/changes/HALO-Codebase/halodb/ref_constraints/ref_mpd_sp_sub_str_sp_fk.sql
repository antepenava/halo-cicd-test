-- liquibase formatted sql
-- changeset HALODB:1764329637463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sp_sub_str_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sp_sub_str_sp_fk.sql:null:84d95e5d9babf553c1ea6ad2cb7478e983327eef:create

alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_str_sp_fk
        foreign key ( mpd_sp_subs_str_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

