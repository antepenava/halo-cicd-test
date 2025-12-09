-- liquibase formatted sql
-- changeset HALODB:1764329254504 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_cd_type_e.sql:null:0581c099a721618d34683049803326bb59a103e5:create

create index halodb.idx_whodd_b_atc_text_cd_type_e on
    halodb.whodd_b_atc_text_cd (
        cd_type,
        entity_id
    );

