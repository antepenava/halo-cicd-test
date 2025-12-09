-- liquibase formatted sql
-- changeset HALODB:1764329637201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sp_link_pi_mpd_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sp_link_pi_mpd_sp_fk.sql:null:015a2174e6320f7b05e97c022702d3e95c131b2e:create

alter table halodb.mpd_sp_link_pi
    add constraint ref_mpd_sp_link_pi_mpd_sp_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

