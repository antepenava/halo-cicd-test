-- liquibase formatted sql
-- changeset HALODB:1764329273238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharma_prod_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharma_prod_cd_whodd_c_old_version_id_e.sql:null:cec21a423ee198069947fcffa4e0cb4073ca5571:create

create index halodb.idx_whodd_c_pharma_prod_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_pharma_prod_cd (
        whodd_c_old_version_id,
        entity_id
    );

