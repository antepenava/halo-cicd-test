-- liquibase formatted sql
-- changeset HALODB:1764329253723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_classification_cd_atc_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_classification_cd_atc_code_e.sql:null:adb70e09804aae64ad76cf58cc6c9104df76127a:create

create index halodb.idx_whodd_b_atc_classification_cd_atc_code_e on
    halodb.whodd_b_atc_classification_cd (
        atc_code,
        entity_id
    );

