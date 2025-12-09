-- liquibase formatted sql
-- changeset HALODB:1764329633893 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_adr_drug_dosage_adr_drug.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_adr_drug_dosage_adr_drug.sql:null:4f118c3a95c17f77112b3611e993f8bccef4c25f:create

alter table halodb.gom_e2br3_g_k_4_r
    add constraint ref_adr_drug_dosage_adr_drug
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;

