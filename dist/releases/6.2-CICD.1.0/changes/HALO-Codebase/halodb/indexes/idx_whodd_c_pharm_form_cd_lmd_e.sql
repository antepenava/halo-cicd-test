-- liquibase formatted sql
-- changeset HALODB:1764329272210 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_cd_lmd_e.sql:null:6fe21f4e006f84edb4d007913d9518a7d204ecd8:create

create index halodb.idx_whodd_c_pharm_form_cd_lmd_e on
    halodb.whodd_c_pharm_form_cd (
        last_modified_date,
        entity_id
    );

