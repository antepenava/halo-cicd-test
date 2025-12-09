-- liquibase formatted sql
-- changeset HALODB:1764329631187 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_custom_reports_ws_pivot_agg_fk1.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_custom_reports_ws_pivot_agg_fk1.sql:null:5139c4790f509fdc7034f1cdaf10cdea274be877:create

alter table halodb.gom_custom_reports_worksheet_pivot_agg
    add constraint gom_custom_reports_ws_pivot_agg_fk1
        foreign key ( pivot_id,
                      analysis_id,
                      entity_id )
            references halodb.gom_custom_reports_worksheet_pivot ( id,
                                                                   analysis_id,
                                                                   entity_id )
                on delete cascade
        enable;

