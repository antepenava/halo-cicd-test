-- liquibase formatted sql
-- changeset HALODB:1764329204191 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_rep_other_rep_details_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_rep_other_rep_details_fk.sql:null:3d136760874d4fd0d7e26146802bca912c1c611c:create

create index halodb.idx_mir_contact_info_rep_other_rep_details_fk on
    halodb.mir_contact_info_reporter (
        mir_contact_info_other_rep_details_id
    );

