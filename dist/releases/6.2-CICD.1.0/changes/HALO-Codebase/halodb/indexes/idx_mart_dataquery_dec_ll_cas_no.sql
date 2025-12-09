-- liquibase formatted sql
-- changeset HALODB:1764329174305 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_dataquery_dec_ll_cas_no.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_dataquery_dec_ll_cas_no.sql:null:9519d2f79836e285c22624cc784ddba6b5d1a8a9:create

create index halodb.idx_mart_dataquery_dec_ll_cas_no on
    halodb.mart_dataquery_dec_ll (
        case_number
    );

