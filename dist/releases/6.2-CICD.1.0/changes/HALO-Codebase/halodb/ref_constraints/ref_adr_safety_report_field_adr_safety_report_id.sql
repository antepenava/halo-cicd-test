-- liquibase formatted sql
-- changeset HALODB:1764329634100 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_adr_safety_report_field_adr_safety_report_id.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_adr_safety_report_field_adr_safety_report_id.sql:null:36fb81bf7b637356a391fe2694ca1cef87ecc87e:create

alter table halodb.adr_safety_report_field
    add constraint ref_adr_safety_report_field_adr_safety_report_id
        foreign key ( adr_safety_report_id )
            references halodb.gom_e2br3_c ( id )
        enable;

