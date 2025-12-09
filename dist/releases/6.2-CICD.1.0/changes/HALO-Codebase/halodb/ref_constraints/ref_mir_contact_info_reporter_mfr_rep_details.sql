-- liquibase formatted sql
-- changeset HALODB:1764329635001 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_contact_info_reporter_mfr_rep_details.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_contact_info_reporter_mfr_rep_details.sql:null:5514025911ca6d4712869a049b463aebaec202a5:create

alter table halodb.mir_contact_info_reporter
    add constraint ref_mir_contact_info_reporter_mfr_rep_details
        foreign key ( mir_contact_info_mfr_rep_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;

