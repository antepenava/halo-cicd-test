-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995546 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_atc_text.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_atc_text.sql:null:b0e800d924fbb03a6bd238f4fddc1efee0ff450c:create

create or replace force editionable view interface_datamart.vw_whodd_b_atc_text (
    whodd_b_atc_text_id,
    whodd_b_version_id,
    atc_code,
    atc_level,
    atc_text,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_atc_text_id,
        src.whodd_b_version_id,
        src.atc_code,
        src.atc_level,
        src.atc_text,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_atc_text src;

