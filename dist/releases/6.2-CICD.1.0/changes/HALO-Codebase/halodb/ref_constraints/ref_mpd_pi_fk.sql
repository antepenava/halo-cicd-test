-- liquibase formatted sql
-- changeset HALODB:1764329636719 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_pi_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_pi_fk.sql:null:a266218d469a5dbd1947f7a410023cd3c11451d0:create

alter table halodb.mpd_sp
    add constraint ref_mpd_pi_fk
        foreign key ( mpd_pi_id )
            references halodb.mpd_pi ( mpd_pi_id )
        enable;

