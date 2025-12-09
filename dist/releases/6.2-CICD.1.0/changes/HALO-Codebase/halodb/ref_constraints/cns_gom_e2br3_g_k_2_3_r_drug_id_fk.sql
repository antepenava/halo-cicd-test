-- liquibase formatted sql
-- changeset HALODB:1764329630122 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\cns_gom_e2br3_g_k_2_3_r_drug_id_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/cns_gom_e2br3_g_k_2_3_r_drug_id_fk.sql:null:e1338d1352343f136ebbd9ddf3e59cd8a7c24457:create

alter table halodb.gom_e2br3_g_k_2_3_r
    add constraint cns_gom_e2br3_g_k_2_3_r_drug_id_fk
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;

