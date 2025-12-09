-- liquibase formatted sql
-- changeset HALO:1764329064138 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_139_qms_documents.sql
-- sqlcl_snapshot src/database/halo/views/view_page_139_qms_documents.sql:null:6964a751fcece391c1da825e671596ec928830b0:create

create or replace force editionable view halo.view_page_139_qms_documents (
    master_id,
    revision,
    current_revision,
    document_no,
    document_version,
    effective_date,
    published_date,
    keywords
) as
    select
        child_id               as master_id,
        child_revision         as revision,
        child_current_revision as current_revision,
        child_char255_1        as document_no,
        child_char255_2        as document_version,
        child_date_1           as effective_date,
        child_date_2           as published_date,
        child_char4000_1       as keywords
    from
        gom_process_child
    where
            child_current_revision = 1
        and page_id = 139;

