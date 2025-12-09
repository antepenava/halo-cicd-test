-- liquibase formatted sql
-- changeset HALO:1764329078802 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_adr_drug_characterisation.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_adr_drug_characterisation.sql:null:66acffb336d25296a0202646b8997d12d1fd2c75:create

create or replace force editionable view halo.vw_lk_adr_drug_characterisation (
    code,
    description
) as
    select
        lv_numval1  code,
        lv_charval1 description
    from
        halo.gom_lv
    where
        lv_refid = 514
    order by
        lv_sortorder,
        upper(lv_charval1);

