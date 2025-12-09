-- liquibase formatted sql
-- changeset HALO:1764246554099 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_update_classification_test.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_update_classification_test.sql:null:df089ffda3281f4888d1ab6abee2d81ce87c4b12:create

create or replace procedure halo.gom_update_classification_test (
    p_form_name     in varchar2,
    p_form_id       in varchar2,
    p_attachment_id in number
) is
begin
    update gom_attachment
    set
        keywords = upper(p_form_name),
        reference_notes = p_form_id
    where
        id = p_attachment_id;

    commit;
    halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 2,
                             'DATA updated into gom_attachment keywords: ' || p_form_name);

exception
    when others then
        halo_db_logger.write_log('CI', 'HALO', 'DOCUMENT_CLASSIFICATION', 'GOM_DOCUMENT_CLASSIFICATION', 4,
                                 'Error while updating data: ' || sqlerrm);
        -- optionally you can raise again or pass the error forward
        raise;
end;
/

