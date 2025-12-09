-- liquibase formatted sql
-- changeset HALODB:1764329253909 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_classification_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_classification_cd_id_pk.sql:null:a3d095d52858b0f41b514fcb8a1dd0b8b7158178:create

create unique index halodb.idx_whodd_b_atc_classification_cd_id_pk on
    halodb.whodd_b_atc_classification_cd (
        whodd_b_atc_classification_cd_id
    );

