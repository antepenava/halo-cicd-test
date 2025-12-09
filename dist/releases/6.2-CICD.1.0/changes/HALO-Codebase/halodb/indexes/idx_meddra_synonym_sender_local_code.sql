-- liquibase formatted sql
-- changeset HALODB:1764329199743 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_synonym_sender_local_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_synonym_sender_local_code.sql:null:297e16852315538eec94a143289d68869bd9a37d:create

create index halodb.idx_meddra_synonym_sender_local_code on
    halodb.meddra_synonym (
        sender_local_code
    );

