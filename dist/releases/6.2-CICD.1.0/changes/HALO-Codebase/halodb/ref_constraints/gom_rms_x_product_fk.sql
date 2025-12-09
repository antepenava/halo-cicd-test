-- liquibase formatted sql
-- changeset HALODB:1764329632985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_rms_x_product_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_rms_x_product_fk.sql:null:4d0759e473968194619c707556fae5a98602ded6:create

alter table halodb.gom_rms_x_product
    add constraint gom_rms_x_product_fk
        foreign key ( rxp_rmsid,
                      rms_revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

