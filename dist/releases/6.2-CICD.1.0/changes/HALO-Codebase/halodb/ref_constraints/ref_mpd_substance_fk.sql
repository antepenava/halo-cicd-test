-- liquibase formatted sql
-- changeset HALODB:1764329637595 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_substance_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_substance_fk.sql:null:bd5cc87f1cd69fb6780916d3768aa93b702245ea:create

alter table halodb.mpd_sp
    add constraint ref_mpd_substance_fk
        foreign key ( mpd_substance_id )
            references halodb.mpd_substance ( mpd_substance_id )
        disable;

