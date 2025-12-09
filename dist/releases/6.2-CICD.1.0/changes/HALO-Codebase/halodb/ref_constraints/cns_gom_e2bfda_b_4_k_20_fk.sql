-- liquibase formatted sql
-- changeset HALODB:1764329630014 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\cns_gom_e2bfda_b_4_k_20_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/cns_gom_e2bfda_b_4_k_20_fk.sql:null:677e61af883c4e199cfa844d84fabfbe7a25f5a9:create

alter table halodb.gom_e2bfda_b_4_k_20
    add constraint cns_gom_e2bfda_b_4_k_20_fk
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;

