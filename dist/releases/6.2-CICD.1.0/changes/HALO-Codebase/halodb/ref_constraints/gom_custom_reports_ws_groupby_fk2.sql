-- liquibase formatted sql
-- changeset HALODB:1764329631134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_custom_reports_ws_groupby_fk2.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_custom_reports_ws_groupby_fk2.sql:null:49d5c7540976bf55301c75cc3ccadadbcb1879c5:create

alter table halodb.gom_custom_reports_worksheet_group_by
    add constraint gom_custom_reports_ws_groupby_fk2
        foreign key ( report_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_rpts ( id,
                                                                  analysis_id,
                                                                  entity_id )
                on delete cascade
        enable;

