-- liquibase formatted sql
-- changeset HALODB:1764329633956 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_adr_drug_event_adr_drug.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_adr_drug_event_adr_drug.sql:null:575b6647cd90f5a03fca202861e7351c2d9d7e71:create

alter table halodb.gom_e2br3_g_k_9_i
    add constraint ref_adr_drug_event_adr_drug
        foreign key ( product_id )
            references halodb.gom_e2br3_g_k ( id )
                on delete cascade
        enable;

