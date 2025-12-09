-- liquibase formatted sql
-- changeset HALODB:1764329134355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_src_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_src_slc.sql:null:ed12730fc9a8f877c825ef08ec3fbf7ffaf92f77:create

create index halodb.idx_gom_orgentities_src_slc on
    halodb.gom_orgentities (
        mpd_st_source_id,
        sender_local_code
    );

