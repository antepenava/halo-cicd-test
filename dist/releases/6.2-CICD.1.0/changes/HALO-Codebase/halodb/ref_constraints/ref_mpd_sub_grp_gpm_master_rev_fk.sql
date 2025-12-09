-- liquibase formatted sql
-- changeset HALODB:1764329637531 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_sub_grp_gpm_master_rev_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_sub_grp_gpm_master_rev_fk.sql:null:0aba12b185973edf98a21259dfe34eabd0d0e405:create

alter table halodb.mpd_substance_group
    add constraint ref_mpd_sub_grp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

