-- liquibase formatted sql
-- changeset HALODB:1764329631309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_custom_reports_ws_pivot_sort_fk1.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_custom_reports_ws_pivot_sort_fk1.sql:null:1586df8a50c46a9ff354e9ac779eb101bc0a255d:create

alter table halodb.gom_custom_reports_worksheet_pivot_sort
    add constraint gom_custom_reports_ws_pivot_sort_fk1
        foreign key ( pivot_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_pivot ( id,
                                                                   analysis_id,
                                                                   entity_id )
                on delete cascade
        enable;

