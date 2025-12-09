-- liquibase formatted sql
-- changeset HALODB:1764329944844 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_med_prod_replacement.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_med_prod_replacement.sql:null:c11546e74e4491c337ad915dfc5750441442be42:create

create or replace force editionable view halodb.vw_whodd_c_med_prod_replacement (
    whodd_c_med_prod_replacement_id,
    whodd_c_version_id,
    language_code,
    med_prod_id_old,
    year_quarter,
    med_prod_id_new,
    last_modified_date,
    entity_id
) as
    select
        whodd_c_med_prod_replacement_id,
        whodd_c_version_id,
        language_code,
        med_prod_id_old,
        year_quarter,
        med_prod_id_new,
        last_modified_date,
        entity_id
    from
        halodb.whodd_c_med_prod_replacement;

