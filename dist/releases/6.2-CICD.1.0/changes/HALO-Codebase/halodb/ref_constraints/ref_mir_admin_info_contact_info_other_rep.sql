-- liquibase formatted sql
-- changeset HALODB:1764329634752 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_admin_info_contact_info_other_rep.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_admin_info_contact_info_other_rep.sql:null:65b402ff7c704d196a3bdfb481284691707db2c7:create

alter table halodb.mir_admin_info
    add constraint ref_mir_admin_info_contact_info_other_rep
        foreign key ( mir_contact_info_rep_other_id )
            references halodb.mir_contact_info_reporter ( mir_contact_info_reporter_id )
        enable;

