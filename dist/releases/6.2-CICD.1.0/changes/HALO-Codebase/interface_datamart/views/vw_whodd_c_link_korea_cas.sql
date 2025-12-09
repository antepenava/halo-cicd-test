-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996648 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_link_korea_cas.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_link_korea_cas.sql:null:fd903242ad6eef369289af06a60c06241eb36fbf:create

create or replace force editionable view interface_datamart.vw_whodd_c_link_korea_cas (
    whodd_c_link_korea_cas_id,
    whodd_c_link_korea_version_id,
    cas_num,
    kr_substance_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_link_korea_cas_id,
        src.whodd_c_link_korea_version_id,
        src.cas_num,
        src.kr_substance_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_link_korea_cas src;

