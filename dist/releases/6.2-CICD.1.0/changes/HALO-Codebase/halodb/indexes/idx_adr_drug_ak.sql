-- liquibase formatted sql
-- changeset HALODB:1764329100271 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_drug_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_drug_ak.sql:null:791bd392d00c3b603ac0538beab50baa53fb68a3:create

create index halodb.idx_adr_drug_ak on
    halodb.gom_e2br3_g_k (
        master_id,
        revision
    );

