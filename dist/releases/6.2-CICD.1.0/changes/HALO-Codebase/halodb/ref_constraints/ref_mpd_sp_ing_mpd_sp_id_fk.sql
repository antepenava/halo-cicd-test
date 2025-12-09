-- liquibase formatted sql
-- changeset HALODB:1764329637065 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sp_ing_mpd_sp_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sp_ing_mpd_sp_id_fk.sql:null:95f78ef15c390ed805f8bd20501c6082f2ce5480:create

alter table halodb.mpd_sp_ing
    add constraint ref_mpd_sp_ing_mpd_sp_id_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

