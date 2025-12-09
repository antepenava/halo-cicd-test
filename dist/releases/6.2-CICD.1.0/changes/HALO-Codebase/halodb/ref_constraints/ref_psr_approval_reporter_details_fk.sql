-- liquibase formatted sql
-- changeset HALODB:1764329637728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_psr_approval_reporter_details_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_psr_approval_reporter_details_fk.sql:null:b1d0c6c8e9a40eab396f70e39fa25b07c3148985:create

alter table halodb.psr_approval
    add constraint ref_psr_approval_reporter_details_fk
        foreign key ( mir_reporter_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;

