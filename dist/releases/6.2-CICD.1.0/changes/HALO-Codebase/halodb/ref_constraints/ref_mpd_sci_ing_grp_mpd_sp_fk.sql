-- liquibase formatted sql
-- changeset HALODB:1764329636993 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sci_ing_grp_mpd_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sci_ing_grp_mpd_sp_fk.sql:null:02d7215f4b2fa9157a62ef9a83f053cccffb1c6c:create

alter table halodb.mpd_sci_ing_grp
    add constraint ref_mpd_sci_ing_grp_mpd_sp_fk
        foreign key ( mpd_sp_id )
            references halodb.mpd_sp ( mpd_sp_id )
        enable;

