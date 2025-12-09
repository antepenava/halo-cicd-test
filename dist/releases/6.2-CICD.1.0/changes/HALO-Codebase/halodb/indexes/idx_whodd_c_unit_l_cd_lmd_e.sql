-- liquibase formatted sql
-- changeset HALODB:1764329277829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_cd_lmd_e.sql:null:1446a9c3af3823d164a1f76951421c78de276f92:create

create index halodb.idx_whodd_c_unit_l_cd_lmd_e on
    halodb.whodd_c_unit_l_cd (
        last_modified_date,
        entity_id
    );

