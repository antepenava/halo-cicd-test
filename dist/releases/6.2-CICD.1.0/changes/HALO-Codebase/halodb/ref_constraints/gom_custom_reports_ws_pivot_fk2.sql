-- liquibase formatted sql
-- changeset HALODB:1764329631250 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_custom_reports_ws_pivot_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_custom_reports_ws_pivot_fk2.sql:null:4a907e9187b1a7ae09ddd1eacbbf89bc77f051f9:create

alter table halodb.gom_custom_reports_worksheet_pivot
    add constraint gom_custom_reports_ws_pivot_fk2
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;

