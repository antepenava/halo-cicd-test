-- liquibase formatted sql
-- changeset HALODB:1764329917236 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_adr_drug_characterisation.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_adr_drug_characterisation.sql:null:2f844268437cc9686641223c0de5e22bdb25f7d3:create

create or replace force editionable view halodb.vw_lk_adr_drug_characterisation (
    code,
    description
) as
    select
        lv_numval1  code,
        lv_charval1 description
    from
        halodb.vw_gom_lv src
    where
            src.lv_refid = 514
        and src.entity_id = 1
    order by
        lv_sortorder,
        upper(lv_charval1);

