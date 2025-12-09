-- liquibase formatted sql
-- changeset HALODB:1764329266690 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_link_korea_cas_cd_cas_num_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_link_korea_cas_cd_cas_num_e.sql:null:2d93bbb04c9451b60e06d159e8d3765df7291246:create

create index halodb.idx_whodd_c_link_korea_cas_cd_cas_num_e on
    halodb.whodd_c_link_korea_cas_cd (
        cas_num,
        entity_id
    );

