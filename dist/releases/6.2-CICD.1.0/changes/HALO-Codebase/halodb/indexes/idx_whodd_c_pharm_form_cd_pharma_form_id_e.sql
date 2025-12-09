-- liquibase formatted sql
-- changeset HALODB:1764329272267 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_cd_pharma_form_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_cd_pharma_form_id_e.sql:null:122868e65b70a1e9aa2bf818df4745d03ec85eed:create

create index halodb.idx_whodd_c_pharm_form_cd_pharma_form_id_e on
    halodb.whodd_c_pharm_form_cd (
        pharma_form_id,
        entity_id
    );

