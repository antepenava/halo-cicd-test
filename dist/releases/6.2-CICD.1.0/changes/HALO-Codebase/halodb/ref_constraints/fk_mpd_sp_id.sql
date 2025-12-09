-- liquibase formatted sql
-- changeset HALODB:1764329630631 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_mpd_sp_id.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_mpd_sp_id.sql:null:49489d70bc96a8e0bd8f610c82f5ab166cd5fd25:create

alter table halodb.mpd_pi
    add constraint fk_mpd_sp_id
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

