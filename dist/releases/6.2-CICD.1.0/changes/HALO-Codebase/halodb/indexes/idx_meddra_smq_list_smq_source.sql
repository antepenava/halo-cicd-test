-- liquibase formatted sql
-- changeset HALODB:1764329197331 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_source.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_source.sql:null:548bba1e57cbdcaf9555888244ec90cc0bc43e46:create

create index halodb.idx_meddra_smq_list_smq_source on
    halodb.meddra_smq_list (
        smq_source
    );

