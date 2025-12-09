-- liquibase formatted sql
-- changeset HALODB:1764329272499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_id_ver_e.sql:null:2aad3d59b47d7fa39a86e35621f0b51d0ea140d9:create

create unique index halodb.idx_whodd_c_pharm_form_id_ver_e on
    halodb.whodd_c_pharm_form (
        pharma_form_id,
        whodd_c_version_id,
        entity_id
    );

