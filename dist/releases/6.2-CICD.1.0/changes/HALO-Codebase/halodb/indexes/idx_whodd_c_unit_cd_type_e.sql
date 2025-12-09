-- liquibase formatted sql
-- changeset HALODB:1764329277417 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_cd_type_e.sql:null:c4df82edd9504a3ef0bd9a98effa61eef98d731b:create

create index halodb.idx_whodd_c_unit_cd_type_e on
    halodb.whodd_c_unit_cd (
        cd_type,
        entity_id
    );

