-- liquibase formatted sql
-- changeset HALODB:1764329100472 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_event_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_event_ak.sql:null:dc4d8274879b9ea14741c22ae258db4155e662c4:create

create index halodb.idx_adr_drug_event_ak on
    halodb.gom_e2br3_g_k_9_i (
        master_id,
        revision,
        product_id,
        event_id
    );

