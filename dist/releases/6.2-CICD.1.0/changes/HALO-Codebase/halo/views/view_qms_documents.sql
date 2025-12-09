-- liquibase formatted sql
-- changeset HALO:1764329073036 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_qms_documents.sql
-- sqlcl_snapshot src/database/halo/views/view_qms_documents.sql:null:b25e29a0fdf049b2c0fc4f27abb661aef8bf4ff6:create

create or replace force editionable view halo.view_qms_documents (
    master_id,
    master_title,
    document_no,
    document_version,
    effective_date,
    type,
    keywords
) as
    select
        master_id,
        master_title,
        child_char255_1 document_no,
        child_char255_2 document_version,
        child_date_1    effective_date,
        master_type,
        child_char4000_1
    from
        gom_process_master
        left join gom_process_child on child_id = master_id
                                       and child_revision = revision
    where
            master_wf_id = 623
        and nvl(master_deactivated, 0) = 0
        and current_revision = 1;

