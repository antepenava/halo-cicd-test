-- liquibase formatted sql
-- changeset HALODB:1764329632443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_master_x_territory_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_master_x_territory_fk.sql:null:e14c2f80e335368d3cc169d1b5cfa961a1bf7447:create

alter table halodb.gom_process_master_x_territory
    add constraint gom_process_master_x_territory_fk
        foreign key ( gxt_master_id,
                      gxt_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

