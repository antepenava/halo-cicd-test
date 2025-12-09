-- liquibase formatted sql
-- changeset HALODB:1764329264370 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_marketing_auth_withdrawal_date_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_marketing_auth_withdrawal_date_e.sql:null:e2b6c571aab52dcc96327957ae11f603395a2646:create

create index halodb.idx_whodd_c_full_marketing_auth_withdrawal_date_e on
    halodb.whodd_c_full (
        marketing_auth_withdrawal_date,
        whodd_c_version_id,
        entity_id
    );

