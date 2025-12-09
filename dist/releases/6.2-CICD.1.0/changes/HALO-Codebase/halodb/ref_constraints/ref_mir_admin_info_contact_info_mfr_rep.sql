-- liquibase formatted sql
-- changeset HALODB:1764329634693 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_admin_info_contact_info_mfr_rep.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_admin_info_contact_info_mfr_rep.sql:null:734fe802c669fa2a31dea1b4f6500ea348e872a4:create

alter table halodb.mir_admin_info
    add constraint ref_mir_admin_info_contact_info_mfr_rep
        foreign key ( mir_contact_info_rep_mfr_id )
            references halodb.mir_contact_info_reporter ( mir_contact_info_reporter_id )
        enable;

