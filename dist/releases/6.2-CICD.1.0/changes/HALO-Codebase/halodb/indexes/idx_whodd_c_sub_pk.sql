-- liquibase formatted sql
-- changeset HALODB:1764329275733 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_sub_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_sub_pk.sql:null:483fceffa0342b6cebd8e76e64d22fd4770f2b5a:create

create unique index halodb.idx_whodd_c_sub_pk on
    halodb.whodd_c_substance (
        whodd_c_substance_id
    );

