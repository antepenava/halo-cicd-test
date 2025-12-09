-- liquibase formatted sql
-- changeset HALODB:1764329632869 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rmd_x_rmm_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rmd_x_rmm_fk2.sql:null:7d406ad843c4dd12dfca1f648b31c06112993a68:create

alter table halodb.gom_rmd_x_rmm
    add constraint gom_rmd_x_rmm_fk2
        foreign key ( rxr_rmmid,
                      rmm_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

