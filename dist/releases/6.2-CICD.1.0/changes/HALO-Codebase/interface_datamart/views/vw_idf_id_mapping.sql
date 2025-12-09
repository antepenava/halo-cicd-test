-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329972458 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_idf_id_mapping.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_idf_id_mapping.sql:null:159c1ed1ea835815a096b38793e25159670a4558:create

create or replace force editionable view interface_datamart.vw_idf_id_mapping (
    idf_id_mapping_id,
    dddrcode,
    idfcode,
    who_dde_hd,
    loaded_timestamp,
    last_modified_date,
    source_rowid
) as
    select
        src.idf_id_mapping_id,
        src.dddrcode,
        src.idfcode,
        src.who_dde_hd,
        src.loaded_timestamp,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_idf_id_mapping src;

