-- liquibase formatted sql
-- changeset HALODB:1764329204133 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_rep_mfr_rep_details_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_rep_mfr_rep_details_fk.sql:null:a7c5358e01049382c9430619eb92e171136c6c36:create

create index halodb.idx_mir_contact_info_rep_mfr_rep_details_fk on
    halodb.mir_contact_info_reporter (
        mir_contact_info_mfr_rep_details_id
    );

