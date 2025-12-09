-- liquibase formatted sql
-- changeset HALODB:1764329277274 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_cd_id_pk.sql:null:0fbc8dca7a8e9322a69915b16eb09c2f8184fd05:create

create unique index halodb.idx_whodd_c_unit_cd_id_pk on
    halodb.whodd_c_unit_cd (
        whodd_c_unit_cd_id
    );

