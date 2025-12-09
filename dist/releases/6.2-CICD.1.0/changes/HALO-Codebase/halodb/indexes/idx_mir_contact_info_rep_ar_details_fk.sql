-- liquibase formatted sql
-- changeset HALODB:1764329204074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_rep_ar_details_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_rep_ar_details_fk.sql:null:458c385db7b811ab91cd89007e4a26d3093d79ae:create

create index halodb.idx_mir_contact_info_rep_ar_details_fk on
    halodb.mir_contact_info_reporter (
        mir_contact_info_auth_rep_details_id
    );

