-- liquibase formatted sql
-- changeset HALODB:1764329262137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_code_par_atc_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_code_par_atc_code_ver_e.sql:null:4f6b9a6dc16ceafd3ea7924d947fa61857f739ec:create

create index halodb.idx_whodd_c_atc_code_par_atc_code_ver_e on
    halodb.whodd_c_atc (
        parent_atc_code,
        whodd_c_version_id,
        entity_id
    );

