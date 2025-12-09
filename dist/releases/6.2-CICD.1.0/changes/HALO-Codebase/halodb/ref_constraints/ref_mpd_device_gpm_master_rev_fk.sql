-- liquibase formatted sql
-- changeset HALODB:1764329636325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_device_gpm_master_rev_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_device_gpm_master_rev_fk.sql:null:081790ce9d6feb8f1423b88ee1ee5a849f2a6a97:create

alter table halodb.mpd_device
    add constraint ref_mpd_device_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

