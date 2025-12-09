-- liquibase formatted sql
-- changeset HALODB:1764329263253 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_country_tokens_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_country_tokens_e.sql:null:bd5261709c6dea3e1212294e1a667ba394bc118f:create

create index halodb.idx_whodd_c_full_country_tokens_e on
    halodb.whodd_c_full (
        country_tokens,
        whodd_c_version_id,
        entity_id
    );

