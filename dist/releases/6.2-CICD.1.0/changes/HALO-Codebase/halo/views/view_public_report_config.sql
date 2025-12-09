-- liquibase formatted sql
-- changeset HALO:1764329072869 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_public_report_config.sql
-- sqlcl_snapshot src/database/halo/views/view_public_report_config.sql:null:810aac08126a962452167d02d9aadbbc374edd8a:create

create or replace force editionable view halo.view_public_report_config (
    report_name,
    report_id,
    form_label,
    column_identifier,
    display_order
) as
    select
        report_name,
        report_id,
        form_label,
        column_identifier,
        display_order
    from
        (
            select
                rpt.report_name,
                rpt.report_id,
                col.form_label,
                col.column_identifier,
                col.display_order
            from
                     apex_application_page_ir_rpt rpt
                join apex_application_page_ir_col col on col.interactive_report_id = rpt.interactive_report_id
            where
                rpt.report_name is not null
                and rpt.status = 'PUBLIC'
                and rpt.page_id = 86
                and col.display_text_as != 'HIDDEN'
                and ( upper(rpt.report_name) like '%ANNEX%'
                      or upper(rpt.report_name) like '%PSMF%'
                      or upper(rpt.report_name) like '%CHAPT%'
                      or upper(rpt.report_name) like '%B.3%' )
            union all
            select
                rpt.report_name,
                rpt.report_id,
                comp.computation_form_label || ' [Computation]',
                computation_expression,
                null
            from
                     apex_application_page_ir_rpt rpt
                join apex_application_page_ir_comp comp on comp.report_id = rpt.report_id
            where
                rpt.report_name is not null
                and rpt.status = 'PUBLIC'
                and rpt.page_id = 86
                and ( upper(rpt.report_name) like '%ANNEX%'
                      or upper(rpt.report_name) like '%PSMF%'
                      or upper(rpt.report_name) like '%CHAPT%'
                      or upper(rpt.report_name) like '%B.3%' )
        )
    order by
        1,
        2;

