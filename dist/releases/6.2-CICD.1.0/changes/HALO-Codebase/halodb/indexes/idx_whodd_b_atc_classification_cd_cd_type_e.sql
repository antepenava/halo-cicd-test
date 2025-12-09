-- liquibase formatted sql
-- changeset HALODB:1764329253782 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_classification_cd_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_classification_cd_cd_type_e.sql:null:9b15d6dbe8c79319d13067a191366e9b772c0abb:create

create index halodb.idx_whodd_b_atc_classification_cd_cd_type_e on
    halodb.whodd_b_atc_classification_cd (
        cd_type,
        entity_id
    );

