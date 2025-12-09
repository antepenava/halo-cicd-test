-- liquibase formatted sql
-- changeset HALODB:1764329636456 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_mp_grp_gpm_master_rev_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_mp_grp_gpm_master_rev_fk.sql:null:69f8046a071b92eb91d4d796f3fe18acbddd98d1:create

alter table halodb.mpd_mp_group
    add constraint ref_mpd_mp_grp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

