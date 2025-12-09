-- liquibase formatted sql
-- changeset HALODB:1764329197274 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_smq_list_smq_note_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_smq_list_smq_note_u.sql:null:08e2bec28373b5817019eeb34dd8918f8ed65093:create

create index halodb.idx_meddra_smq_list_smq_note_u on
    halodb.meddra_smq_list ( upper(smq_note) );

