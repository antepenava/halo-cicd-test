-- liquibase formatted sql
-- changeset HALODB:1764329260266 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_mfr_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_mfr_lmd_e.sql:null:9b9a122541a741f2a36df02f062f3bac6fed036c:create

create index halodb.idx_whodd_b_mfr_lmd_e on
    halodb.whodd_b_manufacturers (
        last_modified_date,
        entity_id
    );

