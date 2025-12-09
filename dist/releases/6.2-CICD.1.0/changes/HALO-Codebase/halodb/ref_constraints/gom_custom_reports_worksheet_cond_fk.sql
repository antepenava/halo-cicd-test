-- liquibase formatted sql
-- changeset HALODB:1764329631026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_custom_reports_worksheet_cond_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_custom_reports_worksheet_cond_fk.sql:null:35a733667f74ee61a327d7109d4962e413db72f8:create

alter table halodb.gom_custom_reports_worksheet_conditions
    add constraint gom_custom_reports_worksheet_cond_fk
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;

