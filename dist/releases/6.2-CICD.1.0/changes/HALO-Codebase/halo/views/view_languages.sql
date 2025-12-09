-- liquibase formatted sql
-- changeset HALO:1764329056623 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_languages.sql
-- sqlcl_snapshot src/database/halo/views/view_languages.sql:null:29983821f7b52248f3cab392617da15766f2a523:create

create or replace force editionable view halo.view_languages (
    language,
    iso2
) as
    select
        lv_charval2 language,
        lv_charval1 iso2
    from
        gom_lv
    where
        lv_refid = 521;

