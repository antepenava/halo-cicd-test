-- liquibase formatted sql
-- changeset HALODB:1764329279198 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_version_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_version_pk.sql:null:c25ae93288446543654caedf6245b8914ee4dc58:create

create unique index halodb.idx_whodd_c_version_pk on
    halodb.whodd_c_version (
        whodd_c_version_id
    );

