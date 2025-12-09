-- liquibase formatted sql
-- changeset HALODB:1764329250431 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_ref_initial_rep_info_mir_rep_details_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_ref_initial_rep_info_mir_rep_details_fk.sql:null:61c6adef35d04508613ca8de3004b34aa562819d:create

create index halodb.idx_ref_initial_rep_info_mir_rep_details_fk on
    halodb.mir_initial_reporter_info (
        mir_reporter_details_id
    );

