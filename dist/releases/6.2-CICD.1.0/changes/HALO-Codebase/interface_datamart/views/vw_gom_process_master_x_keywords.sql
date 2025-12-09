-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966024 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_master_x_keywords.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_master_x_keywords.sql:null:e9658ddd90572e5d2a1b75fdd2a69f80dc4b75c5:create

create or replace force editionable view interface_datamart.vw_gom_process_master_x_keywords (
    gom_process_master_x_keywords_id,
    master_id,
    keyword,
    context,
    confidence,
    create_time,
    modified_time,
    score,
    modified_by,
    last_modified_date,
    source_rowid
) as
    select
        src.id            as gom_process_master_x_keywords_id,
        src.master_id,
        src.keyword,
        src.context,
   --SRC.CONTEXT_TIME,   -- Novartis only
        src.confidence,
        src.create_time,
        src.modified_time,
        src.score,
        src.modified_by,
        src.modified_time as last_modified_date,
        src.rowid         as source_rowid
    from
        halodb.vw_gom_process_master_x_keywords src;

