-- liquibase formatted sql
-- changeset HALODB:1764329174233 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_drug_frequencies_source.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_drug_frequencies_source.sql:null:768240be9885248cc5d37118aac30d5f3ce13332:create

create index halodb.idx_mart_dataquery_dec_drug_frequencies_source on
    halodb.mart_dataquery_dec_drug_frequencies (
        source
    );

