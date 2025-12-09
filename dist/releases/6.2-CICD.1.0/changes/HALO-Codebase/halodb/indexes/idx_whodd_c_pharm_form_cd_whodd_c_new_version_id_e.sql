-- liquibase formatted sql
-- changeset HALODB:1764329272379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_cd_whodd_c_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_cd_whodd_c_new_version_id_e.sql:null:9b13fcb74417e4a954251556447a3c59706da067:create

create index halodb.idx_whodd_c_pharm_form_cd_whodd_c_new_version_id_e on
    halodb.whodd_c_pharm_form_cd (
        whodd_c_new_version_id,
        entity_id
    );

