-- liquibase formatted sql
-- changeset HALODB:1764329254631 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_cd_whodd_b_old_version_id_e.sql:null:ce5c9afe60862128b9eaa0bcda970c0fa0bc6584:create

create index halodb.idx_whodd_b_atc_text_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_atc_text_cd (
        whodd_b_old_version_id,
        entity_id
    );

