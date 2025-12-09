-- liquibase formatted sql
-- changeset HALODB:1764329254564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_cd_whodd_b_new_version_id_e.sql:null:4d05cea1b5668a0a6e841d97c62509913006d526:create

create index halodb.idx_whodd_b_atc_text_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_atc_text_cd (
        whodd_b_new_version_id,
        entity_id
    );

