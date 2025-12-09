-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995904 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_link_korea_cas.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_link_korea_cas.sql:null:819fd432674c788b61eb9d6eb09407c5598493da:create

create or replace force editionable view interface_datamart.vw_whodd_b_link_korea_cas (
    whodd_b_link_korea_cas_id,
    whodd_b_link_korea_version_id,
    cas_num,
    kr_substance_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_link_korea_cas_id,
        src.whodd_b_link_korea_version_id,
        src.cas_num,
        src.kr_substance_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_link_korea_cas src;

