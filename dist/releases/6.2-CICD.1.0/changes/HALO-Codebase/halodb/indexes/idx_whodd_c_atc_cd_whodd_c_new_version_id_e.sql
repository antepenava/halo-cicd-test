-- liquibase formatted sql
-- changeset HALODB:1764329261879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_cd_whodd_c_new_version_id_e.sql:null:5c0a52b0406225760c045743ca2447c39ec4b25c:create

create index halodb.idx_whodd_c_atc_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_atc_cd (
        whodd_c_new_version_id,
        entity_id
    );

