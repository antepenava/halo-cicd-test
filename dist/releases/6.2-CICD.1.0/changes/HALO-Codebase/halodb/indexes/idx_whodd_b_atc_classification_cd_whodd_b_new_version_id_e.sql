-- liquibase formatted sql
-- changeset HALODB:1764329254033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_classification_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_classification_cd_whodd_b_new_version_id_e.sql:null:d8b6561c1a6039c632ddadb28023bdeb5c29d6d0:create

create index halodb.idx_whodd_b_atc_classification_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_atc_classification_cd (
        whodd_b_new_version_id,
        entity_id
    );

