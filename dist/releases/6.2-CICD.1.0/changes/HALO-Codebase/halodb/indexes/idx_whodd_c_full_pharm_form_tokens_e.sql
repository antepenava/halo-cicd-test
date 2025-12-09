-- liquibase formatted sql
-- changeset HALODB:1764329264625 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_pharm_form_tokens_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_pharm_form_tokens_e.sql:null:006a14464cd0c94fd03404f28873e17963525416:create

create index halodb.idx_whodd_c_full_pharm_form_tokens_e on
    halodb.whodd_c_full (
        pharm_form_tokens,
        whodd_c_version_id,
        entity_id
    );

