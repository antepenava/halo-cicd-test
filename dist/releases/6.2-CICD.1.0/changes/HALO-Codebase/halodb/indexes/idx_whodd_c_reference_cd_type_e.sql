-- liquibase formatted sql
-- changeset HALODB:1764329274944 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_reference_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_reference_cd_type_e.sql:null:041878ef277591352a9cc10d176c6270a98b6fb5:create

create index halodb.idx_whodd_c_reference_cd_type_e on
    halodb.whodd_c_reference_cd (
        cd_type,
        entity_id
    );

