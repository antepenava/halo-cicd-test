-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329976303 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_legal_basis.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_legal_basis.sql:null:659e417f9ad3ea4c43121e98d24d58a13771a805:create

create or replace force editionable view interface_datamart.vw_lk_mpd_legal_basis (
    legal_basis_id,
    legal_basis_code,
    legal_basis_name,
    last_modified_date
) as
    select
        src.lk_mpd_legal_basis_id   as legal_basis_id,
        src.lk_mpd_legal_basis_code as legal_basis_code,
        src.lk_mpd_legal_basis_name as legal_basis_name,
        src.last_modified_date      as last_modified_date
    from
        halodb.vw_lk_mpd_legal_basis src;

