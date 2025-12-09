-- liquibase formatted sql
-- changeset HALODB:1764329632315 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_master_x_product_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_master_x_product_fk.sql:null:0581444471d9e6c1379c3e928f7c9b049c74fd7e:create

alter table halodb.gom_process_master_x_product
    add constraint gom_process_master_x_product_fk
        foreign key ( gxp_master_id,
                      gxp_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

