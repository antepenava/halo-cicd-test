-- liquibase formatted sql
-- changeset HALODB:1764329194755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_seq_soc_term_soc_action_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_seq_soc_term_soc_action_code.sql:null:74dee017095e5eb343b509ed0f038027c736814c:create

create index halodb.idx_meddra_seq_soc_term_soc_action_code on
    halodb.meddra_seq_soc_term (
        soc_action_code
    );

