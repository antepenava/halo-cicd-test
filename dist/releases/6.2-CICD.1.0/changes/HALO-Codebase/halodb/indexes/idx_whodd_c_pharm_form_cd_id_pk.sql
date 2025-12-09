-- liquibase formatted sql
-- changeset HALODB:1764329272151 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_cd_id_pk.sql:null:18cb0f373b665153b2f1ee00a79287e99113f7ae:create

create unique index halodb.idx_whodd_c_pharm_form_cd_id_pk on
    halodb.whodd_c_pharm_form_cd (
        whodd_c_pharm_form_cd_id
    );

