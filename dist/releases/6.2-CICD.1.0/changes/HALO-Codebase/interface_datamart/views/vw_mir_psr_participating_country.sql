-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986152 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_psr_participating_country.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_psr_participating_country.sql:null:a25248634dff016ab7a5d69fb27960175d6adc95:create

create or replace force editionable view interface_datamart.vw_mir_psr_participating_country (
    mir_psr_participating_country_id,
    mir_psr_id,
    country_value,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_psr_participating_country_id,
        src.mir_psr_id,
        src.country_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_psr_participating_country src;

