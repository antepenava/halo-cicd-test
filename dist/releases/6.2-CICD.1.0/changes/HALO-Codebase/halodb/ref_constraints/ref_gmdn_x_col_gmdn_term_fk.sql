-- liquibase formatted sql
-- changeset HALODB:1764329634434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_gmdn_x_col_gmdn_term_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_gmdn_x_col_gmdn_term_fk.sql:null:2c4fb5a01d3726212ad1266ecc437c728875675e:create

alter table halodb.gmdn_x_collection
    add constraint ref_gmdn_x_col_gmdn_term_fk
        foreign key ( gmdn_code )
            references halodb.gmdn_term ( gmdn_code )
        enable;

