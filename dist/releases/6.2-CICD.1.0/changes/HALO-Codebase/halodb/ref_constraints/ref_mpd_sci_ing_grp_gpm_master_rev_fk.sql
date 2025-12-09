-- liquibase formatted sql
-- changeset HALODB:1764329636851 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sci_ing_grp_gpm_master_rev_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sci_ing_grp_gpm_master_rev_fk.sql:null:43961d53befbcdcea5c159845f0b8b738e435185:create

alter table halodb.mpd_sci_ing_grp
    add constraint ref_mpd_sci_ing_grp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

