-- liquibase formatted sql
-- changeset HALODB:1764329278628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_cd_type_e.sql:null:195953fb1e59effd5404cd5782e4f40f93c8d108:create

create index halodb.idx_whodd_c_unit_x_cd_type_e on
    halodb.whodd_c_unit_x_cd (
        cd_type,
        entity_id
    );

