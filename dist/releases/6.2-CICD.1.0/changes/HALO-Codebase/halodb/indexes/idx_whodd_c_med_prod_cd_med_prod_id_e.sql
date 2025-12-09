-- liquibase formatted sql
-- changeset HALODB:1764329269092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_cd_med_prod_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_cd_med_prod_id_e.sql:null:bd65e86409c31f9560c7587932342b7286ba9846:create

create index halodb.idx_whodd_c_med_prod_cd_med_prod_id_e on
    halodb.whodd_c_med_prod_cd (
        med_prod_id,
        entity_id
    );

