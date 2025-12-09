-- liquibase formatted sql
-- changeset HALODB:1764329264561 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_pharm_form_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_pharm_form_e.sql:null:960706f7f29342a4a78664966870ab4cef4a077c:create

create index halodb.idx_whodd_c_full_pharm_form_e on
    halodb.whodd_c_full (
        pharm_form,
        whodd_c_version_id,
        entity_id
    );

