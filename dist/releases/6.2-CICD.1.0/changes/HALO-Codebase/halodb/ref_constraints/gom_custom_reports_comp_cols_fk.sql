-- liquibase formatted sql
-- changeset HALODB:1764329630970 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_custom_reports_comp_cols_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_custom_reports_comp_cols_fk.sql:null:e157ec7b225a78d89323dc3fe1798e9eb7fe3969:create

alter table halodb.gom_custom_reports_worksheet_computation
    add constraint gom_custom_reports_comp_cols_fk
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;

