-- liquibase formatted sql
-- changeset HALODB:1764329634878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_contact_info_rep_ar_details.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_contact_info_rep_ar_details.sql:null:a16dad58fa5ecd5c2de6aff0a959ffe2592ab591:create

alter table halodb.mir_contact_info_reporter
    add constraint ref_mir_contact_info_rep_ar_details
        foreign key ( mir_contact_info_auth_rep_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;

