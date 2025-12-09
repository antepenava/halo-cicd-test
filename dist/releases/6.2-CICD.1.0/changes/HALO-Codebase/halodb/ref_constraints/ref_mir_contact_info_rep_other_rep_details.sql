-- liquibase formatted sql
-- changeset HALODB:1764329634940 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_contact_info_rep_other_rep_details.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_contact_info_rep_other_rep_details.sql:null:d685c758b656b368bef6e364c73ae469bd331592:create

alter table halodb.mir_contact_info_reporter
    add constraint ref_mir_contact_info_rep_other_rep_details
        foreign key ( mir_contact_info_other_rep_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;

