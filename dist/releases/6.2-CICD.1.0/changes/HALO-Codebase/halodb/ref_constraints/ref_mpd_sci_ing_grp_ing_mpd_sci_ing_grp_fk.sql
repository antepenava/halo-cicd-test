-- liquibase formatted sql
-- changeset HALODB:1764329636920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sci_ing_grp_ing_mpd_sci_ing_grp_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sci_ing_grp_ing_mpd_sci_ing_grp_fk.sql:null:2b29bc5a622a55789b6774ca7aa83d5bea828ba4:create

alter table halodb.mpd_sci_ing_grp_ing
    add constraint ref_mpd_sci_ing_grp_ing_mpd_sci_ing_grp_fk
        foreign key ( mpd_sci_ing_grp_id )
            references halodb.mpd_sci_ing_grp ( mpd_sci_ing_grp_id )
        enable;

