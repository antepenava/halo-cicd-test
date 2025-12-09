-- liquibase formatted sql
-- changeset HALODB:1764329636780 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sci_ing_grp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sci_ing_grp_fk.sql:null:63273157a7c5347728d3905b4c8c63d2e560629d:create

alter table halodb.mpd_sp
    add constraint ref_mpd_sci_ing_grp_fk
        foreign key ( mpd_sci_ing_grp_id )
            references halodb.mpd_sci_ing_grp ( mpd_sci_ing_grp_id )
        enable;

