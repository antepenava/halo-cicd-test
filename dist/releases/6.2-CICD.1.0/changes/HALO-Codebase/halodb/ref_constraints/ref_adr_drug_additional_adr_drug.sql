-- liquibase formatted sql
-- changeset HALODB:1764329633834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_adr_drug_additional_adr_drug.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_adr_drug_additional_adr_drug.sql:null:9c534b33b83e17a079db769edaed7be549fc62e4:create

alter table halodb.gom_e2br3_g_k_10_r
    add constraint ref_adr_drug_additional_adr_drug
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;

