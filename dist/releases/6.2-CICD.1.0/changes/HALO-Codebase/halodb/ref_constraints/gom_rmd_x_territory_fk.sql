-- liquibase formatted sql
-- changeset HALODB:1764329632927 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rmd_x_territory_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rmd_x_territory_fk.sql:null:a02c72508473d00fd573405c8539356377e0a134:create

alter table halodb.gom_rmd_x_territory
    add constraint gom_rmd_x_territory_fk
        foreign key ( rxt_rmdid,
                      rmd_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

