-- liquibase formatted sql
-- changeset HALODB:1764329174038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_pt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_pt.sql:null:c66b508615ce9ad48d94c888dd7a4a6541bc946d:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_pt on
    halodb.mart_dataquery_dec_drug_frequencies (
        event_pt
    );

