-- liquibase formatted sql
-- changeset HALO:1764329012838 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_master_metadata_issues.sql
-- sqlcl_snapshot src/database/halo/views/gom_master_metadata_issues.sql:null:b0679da05c372edc7e415824efcbe3bebc1ab984:create

create or replace force editionable view halo.gom_master_metadata_issues (
    id,
    element,
    error,
    page_id,
    score,
    val_type,
    master_id,
    master_revision,
    dataelement_value,
    dataelement_id
) as
    select
        m.id,
        elem.lv_charval1                     element,
        val.lv_charval3                      error,
        form_element_link.lv_numval1         page,
        m.score,
        decode(m.score_type, 1, 'Confidence', 2, 'Quality',
               3, 'Extension', 5, 'Warning') val_type,
        m.master_id,
        m.master_revision,
        m.dataelement_value,
        m.dataelement_id
    from
             gom_lv form_element_link
        join gom_lv              elem on elem.lv_refid = 103
                            and elem.lv_numval1 = form_element_link.lv_numval2
        join gom_lv              val on val.lv_refid = 104
                           and val.lv_numval1 = form_element_link.lv_numval3
        join gom_master_metadata m on m.dataelement_id = form_element_link.lv_id
                                      and m.score_type in ( 2, 5 )
                                      and nvl(verified_state, 0) = 0 -- Exclude accepted and rejected issues
    where
        form_element_link.lv_refid = 102;

