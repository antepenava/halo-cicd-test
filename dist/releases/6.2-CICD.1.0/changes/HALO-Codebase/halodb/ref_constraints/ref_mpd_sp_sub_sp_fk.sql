-- liquibase formatted sql
-- changeset HALODB:1764329637329 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sp_sub_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sp_sub_sp_fk.sql:null:ab47b522554cfc2caa43c9bf9263d1a40d39f893:create

alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_sp_fk
        foreign key ( mpd_sp_subs_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

