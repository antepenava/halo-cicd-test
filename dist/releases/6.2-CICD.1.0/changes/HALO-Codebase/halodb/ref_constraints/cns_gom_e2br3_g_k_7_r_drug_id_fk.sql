-- liquibase formatted sql
-- changeset HALODB:1764329630174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\cns_gom_e2br3_g_k_7_r_drug_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/cns_gom_e2br3_g_k_7_r_drug_id_fk.sql:null:2c7d02a1bb633d4e0732a1d000b0a199e6b49feb:create

alter table halodb.gom_e2br3_g_k_7_r
    add constraint cns_gom_e2br3_g_k_7_r_drug_id_fk
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;

