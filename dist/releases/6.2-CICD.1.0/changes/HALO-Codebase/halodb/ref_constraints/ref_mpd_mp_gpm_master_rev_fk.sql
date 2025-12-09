-- liquibase formatted sql
-- changeset HALODB:1764329636392 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mpd_mp_gpm_master_rev_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mpd_mp_gpm_master_rev_fk.sql:null:1edf043a6bca1ffb4ac91508b8e918b472110069:create

alter table halodb.mpd_mp
    add constraint ref_mpd_mp_gpm_master_rev_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

