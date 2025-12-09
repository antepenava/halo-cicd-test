-- liquibase formatted sql
-- changeset HALODB:1764329637262 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sp_sub_phf_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sp_sub_phf_sp_fk.sql:null:0ec506d4812516959ea0a5eda5048e7dc8258fd5:create

alter table halodb.mpd_sp
    add constraint ref_mpd_sp_sub_phf_sp_fk
        foreign key ( mpd_sp_subs_phf_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

