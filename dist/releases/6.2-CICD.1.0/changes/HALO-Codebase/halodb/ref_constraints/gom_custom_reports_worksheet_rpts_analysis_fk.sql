-- liquibase formatted sql
-- changeset HALODB:1764329631079 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_custom_reports_worksheet_rpts_analysis_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_custom_reports_worksheet_rpts_analysis_fk.sql:null:913e304c9d33b9671aaf9d24370671bdaf28e9ab:create

alter table halodb.gom_custom_reports_worksheet_rpts
    add constraint gom_custom_reports_worksheet_rpts_analysis_fk
        foreign key ( analysis_id,
                      entity_id )
            references halodb.gom_custom_report_analysis ( id,
                                                           entity_id )
                on delete cascade
        enable;

