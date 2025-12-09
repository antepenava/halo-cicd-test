-- liquibase formatted sql
-- changeset HALODB:1764329272322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_cd_type_e.sql:null:20f87c51a14f15c23bc6f299815a121a9fe437ca:create

create index halodb.idx_whodd_c_pharm_form_cd_type_e on
    halodb.whodd_c_pharm_form_cd (
        cd_type,
        entity_id
    );

