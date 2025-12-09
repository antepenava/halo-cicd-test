-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973435 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_adr_drug_characterisation.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_adr_drug_characterisation.sql:null:4f98a11bc5b79126b09a2d6990aaafecaa53032d:create

create or replace force editionable view interface_datamart.vw_lk_adr_drug_characterisation (
    code,
    description,
    last_modified_date
) as
    select
        lv_numval1     code,
        lv_charval1    description,
        lv_lastchanged last_modified_date
    from
        halodb.vw_gom_lv
    where
        lv_refid = 514
    order by
        lv_sortorder,
        upper(lv_charval1);

