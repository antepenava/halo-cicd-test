-- liquibase formatted sql
-- changeset HALODB:1764329634629 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_admin_info_contact_info_auth_rep.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_admin_info_contact_info_auth_rep.sql:null:2091a6f8d28c0a464783caf5ad1774655a9ae6f5:create

alter table halodb.mir_admin_info
    add constraint ref_mir_admin_info_contact_info_auth_rep
        foreign key ( mir_contact_info_rep_ar_id )
            references halodb.mir_contact_info_reporter ( mir_contact_info_reporter_id )
        enable;

