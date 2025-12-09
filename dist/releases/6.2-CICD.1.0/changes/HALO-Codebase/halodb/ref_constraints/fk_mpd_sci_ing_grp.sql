-- liquibase formatted sql
-- changeset HALODB:1764329630579 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_mpd_sci_ing_grp.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_mpd_sci_ing_grp.sql:null:cd893d420bd29a59622badc8d9e862c00e902b5d:create

alter table halodb.mpd_pi
    add constraint fk_mpd_sci_ing_grp
        foreign key ( mpd_sci_ing_grp_id )
            references halodb.mpd_sci_ing_grp ( mpd_sci_ing_grp_id )
        enable;

