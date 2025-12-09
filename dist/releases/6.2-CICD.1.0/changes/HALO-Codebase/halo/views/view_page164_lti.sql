-- liquibase formatted sql
-- changeset HALO:1764329058904 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page164_lti.sql
-- sqlcl_snapshot src/database/halo/views/view_page164_lti.sql:null:89414922f6edce89948892966ab427ef4a976b70:create

create or replace force editionable view halo.view_page164_lti (
    child_id,
    child_revision,
    master_parent_id,
    p164_deviation_id,
    p164_lti_reason,
    p164_lti_conclusion,
    p164_lti_status
) as
    select
        child_id,
        child_revision,
        master_parent_id,
        child_char255_1  p164_deviation_id,
        child_char4000_1 p164_lti_reason,
        child_char4000_2 p164_lti_conclusion,
        child_char255_2
    from
             gom_process_child
        join gom_process_master on master_id = child_id
                                   and revision = child_revision
                                   and nvl(master_deactivated, 0) = 0
                                   and page_id = 164 -- LIT 
                                   and current_revision = 1;

