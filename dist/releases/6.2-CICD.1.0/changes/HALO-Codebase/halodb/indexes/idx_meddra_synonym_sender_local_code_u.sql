-- liquibase formatted sql
-- changeset HALODB:1764329199806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_sender_local_code_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_sender_local_code_u.sql:null:896ba5a11a696d4bacac7a5e8ccd96b6a54ddacb:create

create index halodb.idx_meddra_synonym_sender_local_code_u on
    halodb.meddra_synonym ( upper(sender_local_code) );

