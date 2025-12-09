-- liquibase formatted sql
-- changeset HALODB:1764329630294 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_adr_safety_report_rfi_gom_process_master.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_adr_safety_report_rfi_gom_process_master.sql:null:f43f52e4182cc3c9b8899a51d436256401b896b8:create

alter table halodb.adr_safety_report_rfi
    add constraint fk_adr_safety_report_rfi_gom_process_master
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;

