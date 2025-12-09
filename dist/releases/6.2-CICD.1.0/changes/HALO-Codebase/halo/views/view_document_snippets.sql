-- liquibase formatted sql
-- changeset HALO:1764329048669 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_document_snippets.sql
-- sqlcl_snapshot src/database/halo/views/view_document_snippets.sql:null:0ea1eb11f248465e8cc4a58f4c45942ac63f7aa2:create

create or replace force editionable view halo.view_document_snippets (
    master_id,
    master_title,
    master_description,
    master_notes,
    master_type_id,
    type,
    master_coreprocess
) as
    select
        gm.master_id,
        gm.master_title,
        gm.master_description,
        gm.master_notes,
        gm.master_type master_type_id,
        typ.type,
        gm.master_coreprocess
    from
        gom_process_master gm
        left join view_master_types  typ on typ.type_id = gm.master_type
    where
        gm.master_wf_id in ( 1001, 1061, 1622 )
        and gm.current_revision = 1
        and nvl(gm.master_deactivated, 0) = 0;

