-- liquibase formatted sql
-- changeset HALODB:1764329632811 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rmd_x_rmm_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rmd_x_rmm_fk.sql:null:37b74e1789d9d49c6de5b51b13115a18d8ae6215:create

alter table halodb.gom_rmd_x_rmm
    add constraint gom_rmd_x_rmm_fk
        foreign key ( rxr_rmdid,
                      rmd_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

