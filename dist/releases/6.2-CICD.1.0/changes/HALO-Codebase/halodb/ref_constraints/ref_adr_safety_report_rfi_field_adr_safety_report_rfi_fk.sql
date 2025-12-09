-- liquibase formatted sql
-- changeset HALODB:1764329634167 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_adr_safety_report_rfi_field_adr_safety_report_rfi_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_adr_safety_report_rfi_field_adr_safety_report_rfi_fk.sql:null:27591532e2d15fa6a316196fd47ee55988980392:create

alter table halodb.adr_safety_report_rfi_field
    add constraint ref_adr_safety_report_rfi_field_adr_safety_report_rfi_fk
        foreign key ( adr_safety_report_rfi_id )
            references halodb.adr_safety_report_rfi ( adr_safety_report_rfi_id )
        enable;

