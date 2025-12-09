-- liquibase formatted sql
-- changeset HALODB:1764329199918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_standard_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_standard_name_u.sql:null:1620e1daa773a80620eaf085dc72c563df5dfdf1:create

create index halodb.idx_meddra_synonym_standard_name_u on
    halodb.meddra_synonym ( upper(standard_name) );

